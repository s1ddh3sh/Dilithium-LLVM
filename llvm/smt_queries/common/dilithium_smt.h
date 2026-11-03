// dilithium_smt.h -- shared plumbing for the Dilithium ineffective/correction
// SMT queries (ineffective_multi_query.cpp / correction_multi_query.cpp).
//
// Adapted from Kyber-LLVM/llvm/smt_queries/common/kyber_smt.h. The
// per-function parameters come from the SAME files the Unicorn simulation
// reads (test_qemu/dist_tests/dilithium/run_combined_unicorn.sh):
//
//   dilithium.json                          secret-buf / eph_secret /
//                                           fixed-scalars
//   tests_dilithium/<fn>/qemu_witness.json    argument layout (role, length,
//                                             distribution, scalar anchors)
//   tests_dilithium/<fn>/active_lengths.json  bytes of each input filled
//
// Instead of sampling a handful of public backgrounds p (one per seed), the
// queries quantify over p symbolically. Every active input is drawn from the
// same domain the simulation's sample_for_distribution() draws from
// (dist_tests/dilithium/setup/distributions_unicorn.py): a coefficient-shaped
// buffer is one int32 SMT variable per coefficient, constrained to its
// distribution's range ([0, q), [-eta, eta], (-gamma1, gamma1], ..., plus the
// TAU / OMEGA weight of a challenge / hint); a byte-string buffer is one
// 8-bit variable per byte. Only the swept secret is fixed per query: as in
// collect_dist_unicorn.py's _dilithium_override_hook, --secret-pos is a BYTE
// position and, for a coefficient-shaped secret, the WHOLE int32 coefficient
// containing it is overridden. The swept values are domain_values(secret
// distribution, --field-mod) exactly as in early_stop_sweep_unicorn.py.
//
// Outputs are compared per word like the simulation: int32 coefficients for
// a coefficient-shaped output (diff-mode mod-sub, modulus q = 8380417), the
// scalar's own width for a scalar output, raw bytes otherwise (diff-mode
// xor).
//
// To make the inputs symbolic, the driver prelude that llvmbmc encodes
// (dilithium_memset -> zero-filling lambda, then `store i8 <const>` for the
// baked-in function_inputs value) is rewritten: the lambda of every input
// region yields a fresh array `__in_<region>_<correct|faulty>` over the
// region's active bytes, and the constant stores into the active part of
// input regions are dropped. Bytes beyond the active length keep the
// driver's values, as in the simulation (which only overwrites the active
// prefix). Output-only regions keep their zero fill.
#pragma once

#include "z3++.h"

#include <algorithm>
#include <atomic>
#include <chrono>
#include <cctype>
#include <cstring>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <exception>
#include <functional>
#include <iomanip>
#include <iostream>
#include <map>
#include <pthread.h>
#include <mutex>
#include <regex>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <thread>
#include <tuple>
#include <unordered_set>
#include <utility>
#include <vector>

namespace dilithium_smt {

using std::map;
using std::pair;
using std::runtime_error;
using std::set;
using std::string;
using std::to_string;
using std::vector;
namespace fs = std::filesystem;

// =====================================================================
// Small utilities
// =====================================================================

inline string read_file(const string &path) {
  std::ifstream ifs(path);
  if (!ifs)
    throw runtime_error("Cannot open: " + path);
  return string((std::istreambuf_iterator<char>(ifs)),
                std::istreambuf_iterator<char>());
}

inline vector<string> split_csv(const string &s) {
  vector<string> out;
  string cur;
  std::istringstream iss(s);
  while (std::getline(iss, cur, ','))
    if (!cur.empty())
      out.push_back(cur);
  return out;
}

inline bool starts_with(const string &s, const string &p) {
  return s.rfind(p, 0) == 0;
}
inline bool ends_with(const string &s, const string &suf) {
  return s.size() >= suf.size() &&
         s.compare(s.size() - suf.size(), suf.size(), suf) == 0;
}

template <class T>
inline string join_vals(const vector<T> &v, size_t limit = SIZE_MAX) {
  std::ostringstream o;
  o << "[";
  for (size_t i = 0; i < v.size() && i < limit; i++)
    o << (i ? ", " : "") << v[i];
  if (v.size() > limit)
    o << ", ... +" << v.size() - limit;
  o << "]";
  return o.str();
}

// Balanced-paren match starting at s[open] == '('.
inline size_t match_paren(const string &s, size_t open) {
  int depth = 0;
  for (size_t i = open; i < s.size(); i++) {
    if (s[i] == '(')
      depth++;
    else if (s[i] == ')') {
      if (--depth == 0)
        return i;
    }
  }
  return string::npos;
}

// Runs f(0..n-1) on `jobs` threads. The first exception is rethrown.
template <class F> void parallel_for(size_t n, unsigned jobs, F f) {
  std::atomic<size_t> next{0};
  std::mutex errMu;
  string err;
  unsigned nt = (unsigned)std::max<size_t>(1, std::min<size_t>(jobs, n));
  vector<std::thread> ts;
  for (unsigned j = 0; j < nt; j++)
    ts.emplace_back([&] {
      for (size_t k; (k = next++) < n;) {
        try {
          f(k);
        } catch (const z3::exception &e) {
          std::lock_guard<std::mutex> g(errMu);
          if (err.empty())
            err = string("z3: ") + e.msg();
        } catch (const std::exception &e) {
          std::lock_guard<std::mutex> g(errMu);
          if (err.empty())
            err = e.what();
        }
      }
    });
  for (auto &t : ts)
    t.join();
  if (!err.empty())
    throw runtime_error(err);
}

// Caps `want` parallel solver instances so that their estimated footprint
// stays within 60% of MemAvailable. A Z3 context holding trace copies takes
// ~40x the SMT text size; 60x is used for headroom.
inline unsigned mem_safe_jobs(unsigned want, size_t textBytesPerInstance,
                              const char *what) {
  std::ifstream mi("/proc/meminfo");
  string key;
  size_t kb = 0, availKb = 0;
  string unit;
  while (mi >> key >> kb >> unit)
    if (key == "MemAvailable:") {
      availKb = kb;
      break;
    }
  if (availKb == 0 || want <= 1)
    return std::max(1u, want);
  double est = 60.0 * (double)textBytesPerInstance;
  unsigned fit = (unsigned)std::max(1.0, 0.6 * availKb * 1024.0 / est);
  if (fit < want) {
    std::cout << "[i] " << what << ": limiting to " << fit
              << " parallel job(s) (~" << (size_t)(est / (1 << 20))
              << " MB each, " << availKb / 1024 << " MB available)\n";
    return fit;
  }
  return want;
}

// =====================================================================
// Minimal JSON (objects keep insertion order -- the witness layout's
// order IS the function's parameter order).
// =====================================================================

struct Json {
  enum Type { Null, Bool, Num, Str, Arr, Obj } type = Null;
  bool b = false;
  string text; // number literal or string value
  vector<Json> arr;
  vector<pair<string, Json>> obj;

  const Json *get(const string &k) const {
    if (type != Obj)
      return nullptr;
    for (auto &kv : obj)
      if (kv.first == k)
        return &kv.second;
    return nullptr;
  }
  string str(const string &k, const string &dflt = "") const {
    const Json *v = get(k);
    return (v && v->type == Str) ? v->text : dflt;
  }
  long long integer(const string &k, long long dflt) const {
    const Json *v = get(k);
    if (!v || v->type != Num)
      return dflt;
    try {
      return std::stoll(v->text);
    } catch (...) {
      return dflt;
    }
  }
  bool boolean(const string &k) const {
    const Json *v = get(k);
    return v && v->type == Bool && v->b;
  }
};

class JsonParser {
public:
  explicit JsonParser(const string &s) : s_(s) {}
  Json parse() {
    Json v = value();
    ws();
    if (i_ != s_.size())
      fail("trailing characters");
    return v;
  }

private:
  const string &s_;
  size_t i_ = 0;

  [[noreturn]] void fail(const string &m) {
    throw runtime_error("JSON parse error at offset " + to_string(i_) + ": " +
                        m);
  }
  void ws() {
    while (i_ < s_.size() && isspace((unsigned char)s_[i_]))
      i_++;
  }
  string strlit() {
    if (s_[i_] != '"')
      fail("expected string");
    string out;
    for (i_++; i_ < s_.size() && s_[i_] != '"'; i_++) {
      if (s_[i_] == '\\' && i_ + 1 < s_.size())
        i_++;
      out += s_[i_];
    }
    if (i_ >= s_.size())
      fail("unterminated string");
    i_++;
    return out;
  }
  Json value() {
    ws();
    if (i_ >= s_.size())
      fail("unexpected end");
    Json v;
    char c = s_[i_];
    if (c == '{') {
      v.type = Json::Obj;
      i_++;
      ws();
      if (s_[i_] == '}') {
        i_++;
        return v;
      }
      while (true) {
        ws();
        string k = strlit();
        ws();
        if (s_[i_++] != ':')
          fail("expected ':'");
        v.obj.push_back({k, value()});
        ws();
        if (s_[i_] == ',') {
          i_++;
          continue;
        }
        if (s_[i_] == '}') {
          i_++;
          return v;
        }
        fail("expected ',' or '}'");
      }
    }
    if (c == '[') {
      v.type = Json::Arr;
      i_++;
      ws();
      if (s_[i_] == ']') {
        i_++;
        return v;
      }
      while (true) {
        v.arr.push_back(value());
        ws();
        if (s_[i_] == ',') {
          i_++;
          continue;
        }
        if (s_[i_] == ']') {
          i_++;
          return v;
        }
        fail("expected ',' or ']'");
      }
    }
    if (c == '"') {
      v.type = Json::Str;
      v.text = strlit();
      return v;
    }
    if (s_.compare(i_, 4, "true") == 0) {
      v.type = Json::Bool;
      v.b = true;
      i_ += 4;
      return v;
    }
    if (s_.compare(i_, 5, "false") == 0) {
      v.type = Json::Bool;
      i_ += 5;
      return v;
    }
    if (s_.compare(i_, 4, "null") == 0) {
      i_ += 4;
      return v;
    }
    size_t st = i_;
    while (i_ < s_.size() && (isdigit((unsigned char)s_[i_]) ||
                              strchr("+-.eE", s_[i_])))
      i_++;
    if (st == i_)
      fail("unexpected character");
    v.type = Json::Num;
    v.text = s_.substr(st, i_ - st);
    return v;
  }
};

inline Json load_json(const string &path) {
  return JsonParser(read_file(path)).parse();
}

// =====================================================================
// Dilithium distributions -- port of the _MODE_PARAMS /
// _DISTRIBUTION_TABLE / infer_field_mod / domain_bounds / domain_values
// block of test_qemu/dist_tests/dilithium/setup/distributions_unicorn.py.
// Keep the two in sync.
// =====================================================================

constexpr long DILITHIUM_Q = 8380417;
constexpr long DILITHIUM_D = 13;
constexpr unsigned COEFF_BYTES = 4; // int32_t poly.coeffs

// _MODE_PARAMS: mode -> (K, L, ETA, TAU, BETA, GAMMA1, GAMMA2, OMEGA)
struct ModeParams {
  int mode = 2;
  long k, l, eta, tau, beta, gamma1, gamma2, omega;
};

inline ModeParams mode_params(int mode) {
  switch (mode) {
  case 3:
    return {3, 6, 5, 4, 49, 196, 1L << 19, (DILITHIUM_Q - 1) / 32, 55};
  case 5:
    return {5, 8, 7, 2, 60, 120, 1L << 19, (DILITHIUM_Q - 1) / 32, 75};
  default:
    return {2, 4, 4, 2, 39, 78, 1L << 17, (DILITHIUM_Q - 1) / 88, 80};
  }
}

struct Dist {
  enum Kind {
    Unknown, // no / unrecognized distribution: uniform [0, field_mod) bytes
    Bytes,
    UniformEta,
    PolyModQ,
    PolySigned, // [-extra, extra]
    Gamma1,
    W1,
    Challenge,
    Hint,
    T0,
    T1
  };
  Kind kind = Unknown;
  long extra = 0; // bound for PolySigned
  string name;
  long lo = 0, hi = 255; // domain_bounds() of one coefficient (or byte)
  long weight = 0;       // TAU (challenge) / OMEGA (hint) budget

  // Coefficient-shaped: int32_t coefficients (4 bytes each).
  bool coeffShaped() const { return kind != Unknown && kind != Bytes; }
};

// _normalize(): lowercase, whitespace runs collapsed, trimmed.
inline string normalize_dist(const string &n) {
  string out;
  bool sp = false;
  for (char c : n) {
    if (isspace((unsigned char)c)) {
      sp = !out.empty();
      continue;
    }
    if (sp)
      out += ' ';
    sp = false;
    out += (char)tolower((unsigned char)c);
  }
  return out;
}

inline Dist lookup_dist(const string &name, const ModeParams &mp) {
  static const map<string, pair<Dist::Kind, int>> table = {
      // extra code for PolySigned: 0 = Q-1, 1 = Q/2, 2 = GAMMA1-BETA,
      // 3 = GAMMA2-BETA, 4 = BETA, 5 = GAMMA2
      {"uniform in [-eta, eta]", {Dist::UniformEta, 0}},
      {"uniform in [-eta,eta]", {Dist::UniformEta, 0}},
      {"secret key polynomial, uniform in [-eta, eta]", {Dist::UniformEta, 0}},
      {"centered binomial distribution, eta", {Dist::UniformEta, 0}},
      {"r_q = z_q[x]/(x^n + 1)", {Dist::PolyModQ, 0}},
      {"r_q = z_q[x]/(x^n + 1), coefficient domain", {Dist::PolyModQ, 0}},
      {"r_q = z_q[x]/(x^n + 1), ntt domain", {Dist::PolyModQ, 0}},
      {"r_q = z_q[x]/(x^n + 1), montgomery domain", {Dist::PolySigned, 0}},
      {"r_q = z_q[x]/(x^n + 1), reduced coefficients", {Dist::PolySigned, 1}},
      {"r_q = z_q[x]/(x^n + 1), reduced", {Dist::PolySigned, 1}},
      {"uniform polynomial matrix in r_q", {Dist::PolyModQ, 0}},
      {"uniform polynomial in r_q", {Dist::PolyModQ, 0}},
      {"uniform in (-gamma1, gamma1]", {Dist::Gamma1, 0}},
      {"masking vector y, uniform in (-gamma1, gamma1]", {Dist::Gamma1, 0}},
      {"z = y + c*s1, coefficients bounded by gamma1 - beta",
       {Dist::PolySigned, 2}},
      {"coefficients bounded by gamma1 - beta", {Dist::PolySigned, 2}},
      {"coefficients bounded by gamma2 - beta", {Dist::PolySigned, 3}},
      {"c*s1, coefficients bounded by beta", {Dist::PolySigned, 4}},
      {"coefficients bounded by beta", {Dist::PolySigned, 4}},
      {"high bits w1, coefficients in [0, (q-1)/(2*gamma2))", {Dist::W1, 0}},
      {"w1 high bits", {Dist::W1, 0}},
      {"low bits w0, coefficients bounded by gamma2", {Dist::PolySigned, 5}},
      {"challenge polynomial with tau +-1 coefficients", {Dist::Challenge, 0}},
      {"sparse challenge polynomial", {Dist::Challenge, 0}},
      {"hint polynomial, 0/1 coefficients", {Dist::Hint, 0}},
      {"hint vector with at most omega nonzero coefficients",
       {Dist::Hint, 0}},
      {"t0, coefficients in (-2^(d-1), 2^(d-1)]", {Dist::T0, 0}},
      {"t1, coefficients in [0, 2^10)", {Dist::T1, 0}},
      {"uniform 256-bit byte string", {Dist::Bytes, 0}},
      {"uniform byte string", {Dist::Bytes, 0}},
      {"seed byte string", {Dist::Bytes, 0}},
      {"message byte string", {Dist::Bytes, 0}},
      {"randomness byte string", {Dist::Bytes, 0}},
      {"crh byte string", {Dist::Bytes, 0}},
      {"tr byte string", {Dist::Bytes, 0}},
      {"dilithium public key byte string", {Dist::Bytes, 0}},
      {"dilithium secret key byte string", {Dist::Bytes, 0}},
      {"dilithium signature byte string", {Dist::Bytes, 0}},
      {"packed polynomial byte string", {Dist::Bytes, 0}},
      {"keccak state", {Dist::Bytes, 0}},
  };
  static const std::regex qualifier(
      R"(\s+(poly|polynomial|polyvec|polyveck|polyvecl|vector|matrix)$)");
  Dist d;
  d.name = name;
  if (name.empty())
    return d;
  string key = normalize_dist(name);
  auto it = table.find(key);
  if (it == table.end()) {
    string stripped = std::regex_replace(key, qualifier, "");
    if (stripped != key)
      it = table.find(stripped);
  }
  if (it == table.end())
    return d; // unrecognized: plain uniform byte fill, as the simulation
  d.kind = it->second.first;
  int code = it->second.second;
  const long Q = DILITHIUM_Q;
  switch (d.kind) {
  case Dist::UniformEta:
    d.lo = -mp.eta, d.hi = mp.eta;
    break;
  case Dist::PolyModQ:
    d.lo = 0, d.hi = Q - 1;
    break;
  case Dist::PolySigned: {
    const long bounds[] = {Q - 1,           Q / 2,           mp.gamma1 - mp.beta,
                           mp.gamma2 - mp.beta, mp.beta,     mp.gamma2};
    d.extra = bounds[code];
    d.lo = -d.extra, d.hi = d.extra;
    break;
  }
  case Dist::Gamma1:
    d.lo = -mp.gamma1 + 1, d.hi = mp.gamma1;
    break;
  case Dist::W1:
    d.lo = 0, d.hi = (Q - 1) / (2 * mp.gamma2) - 1;
    break;
  case Dist::Challenge:
    d.lo = -1, d.hi = 1, d.weight = mp.tau;
    break;
  case Dist::Hint:
    d.lo = 0, d.hi = 1, d.weight = mp.omega;
    break;
  case Dist::T0:
    d.lo = -(1L << (DILITHIUM_D - 1)) + 1, d.hi = 1L << (DILITHIUM_D - 1);
    break;
  case Dist::T1:
    d.lo = 0, d.hi = (1L << 10) - 1;
    break;
  default:
    break;
  }
  return d;
}

// infer_field_mod(): values one coefficient can take (hi - lo + 1); 256 for
// byte strings and unknown distributions.
inline long infer_field_mod(const Dist &d) { return d.hi - d.lo + 1; }

// domain_values(): at most `count` secret values inside the distribution's
// range -- 0 first, the rest evenly spaced over the whole range (endpoints
// included); every value (0 first, then increasing) if count >= the range.
inline vector<long> domain_values(const Dist &d, long count) {
  long lo = d.lo, hi = d.hi;
  long size = hi - lo + 1;
  bool zeroIn = lo <= 0 && 0 <= hi;
  vector<long> out;
  if (count >= size) {
    if (zeroIn)
      out.push_back(0);
    for (long v = lo; v <= hi; v++)
      if (!(zeroIn && v == 0))
        out.push_back(v);
    return out;
  }
  set<long> seen;
  auto add = [&](long v) {
    if (!seen.count(v) && (long)out.size() < count) {
      seen.insert(v);
      out.push_back(v);
    }
  };
  if (zeroIn)
    add(0);
  long n = std::max(count, 2L);
  for (long i = 0; i < n; i++)
    add(lo + (long)(((__int128)i * (size - 1)) / (n - 1)));
  for (long v = lo; (long)out.size() < count; v++)
    add(v);
  return out;
}

// =====================================================================
// Trace layout (the `;; Array <name> <start> <end>` comments)
// =====================================================================

struct Region {
  string name;
  uint64_t start = 0, end = 0; // inclusive
  uint64_t size() const { return end - start + 1; }
};

struct TraceLayout {
  vector<Region> regions; // file order
  string initialMem, finalMem;

  const Region *find(const string &n) const {
    for (auto &r : regions)
      if (r.name == n)
        return &r;
    return nullptr;
  }
};

inline TraceLayout parse_trace_layout(const string &src) {
  TraceLayout L;
  static const std::regex arr(
      R"(;;\s*Array\s+([A-Za-z_][A-Za-z0-9_.]*)\s+(\d+)\s+(\d+))");
  for (auto it = std::sregex_iterator(src.begin(), src.end(), arr);
       it != std::sregex_iterator(); ++it) {
    Region r{(*it)[1].str(), std::stoull((*it)[2].str()),
             std::stoull((*it)[3].str())};
    if (r.end < r.start)
      throw runtime_error("Malformed region '" + r.name + "'");
    if (!L.find(r.name))
      L.regions.push_back(r);
  }
  if (L.regions.empty())
    throw runtime_error("No ';; Array <name> <start> <end>' comments in trace");
  std::smatch m;
  static const std::regex ini(R"(;;\s*Initial_Memory\s+(\S+))");
  static const std::regex fin(R"(;;\s*Final_Memory\s+(\S+))");
  if (std::regex_search(src, m, ini))
    L.initialMem = m[1].str();
  if (!std::regex_search(src, m, fin))
    throw runtime_error("No ';; Final_Memory <symbol>' comment in trace -- "
                        "regenerate it with ./run_faults.sh (llvmbmc "
                        "--memory-granularity 8 --smt-only)");
  L.finalMem = m[1].str();
  return L;
}

inline void check_layouts_match(const TraceLayout &a, const TraceLayout &b) {
  if (a.regions.size() != b.regions.size())
    throw runtime_error("correct/faulty traces declare different regions");
  for (auto &r : a.regions) {
    const Region *o = b.find(r.name);
    if (!o || o->start != r.start || o->end != r.end)
      throw runtime_error("Region '" + r.name +
                          "' differs between correct and faulty trace");
  }
}

// =====================================================================
// Function configuration: dilithium.json + qemu_witness.json +
// active_lengths.json
// =====================================================================

// One independently sampled unit of an input: an int32 coefficient
// (bytes == 4) or a single byte.
struct Slot {
  uint64_t off;
  unsigned bytes;
};

struct InputBuf {
  string param, region;
  uint64_t start = 0, regionLen = 0, active = 0;
  bool secret = false, eph = false;
  // A scalar argument the simulation randomizes: the driver passes it from
  // __VERIFIER_nondet_iN (a bv_<N>_nondet symbol in the trace), not memory.
  bool scalar = false;
  unsigned bits = 0;
  // A "scalar_ptr" argument: the simulation writes its witness init_value
  // (only the swept secret word, if it is the secret, varies).
  bool fixedInit = false;
  uint64_t initValue = 0;
  Dist dist;
  // Name stem of this input's public SMT variables.
  string key() const { return scalar ? "arg_" + param : region; }

  // sample_for_distribution(): a coefficient-shaped buffer is active/4
  // int32 coefficients (plus raw trailing bytes if active is not a multiple
  // of 4); anything else is active bytes.
  vector<Slot> slots() const {
    vector<Slot> s;
    uint64_t k = 0;
    if (dist.coeffShaped())
      for (; k + COEFF_BYTES <= active; k += COEFF_BYTES)
        s.push_back({k, COEFF_BYTES});
    for (; k < active; k++)
      s.push_back({k, 1});
    return s;
  }
  // Number of whole coefficients (the n_coeffs a challenge / hint weight
  // budget is taken over).
  uint64_t coeffs() const { return dist.coeffShaped() ? active / COEFF_BYTES : 0; }
};

struct OutputBuf {
  string param, region;
  uint64_t start = 0, length = 0; // bytes
  unsigned wordSize = 1;          // 1, 2 or 4
  bool modSub = false;            // diff-mode mod-sub (else xor)
  uint64_t words() const { return length / wordSize; }
};

struct FuncConfig {
  string fn;
  string secretParam;
  uint64_t secretPos = 0;      // BYTE position inside the secret buffer
  unsigned secretWordSize = 1; // 4 for a coefficient-shaped secret
  vector<long> secretValues;   // swept values, domain_values() order
  long bgFieldMod = 256;       // fill domain of unknown-distribution bytes
  long modulus = DILITHIUM_Q;  // for diff-mode mod-sub
  ModeParams mode = mode_params(2);
  vector<InputBuf> inputs;
  vector<OutputBuf> outputs;
  vector<string> ephParams;
  vector<string> notes;

  const InputBuf &secret() const {
    for (auto &i : inputs)
      if (i.secret)
        return i;
    throw runtime_error("no secret input");
  }
  bool hasEph() const {
    for (auto &i : inputs)
      if (i.eph)
        return true;
    return false;
  }
  // Offset of the overridden word: _dilithium_override_hook overwrites the
  // whole coefficient containing secretPos; a byte secret just that byte.
  uint64_t secretByteOff() const {
    return (secretPos / secretWordSize) * secretWordSize;
  }
  // The secret word's encoding for one swept value (two's complement, LE).
  uint64_t secretBits(long v) const {
    return secretWordSize == 4 ? (uint64_t)(v & 0xFFFFFFFFL)
                               : (uint64_t)(v & 0xFF);
  }
};

// The harness's buffers, in ascending address order == argument order.
inline vector<const Region *> buffer_regions(const TraceLayout &L) {
  vector<const Region *> out;
  for (auto &r : L.regions)
    if (!starts_with(r.name, "__mbc_") && !ends_with(r.name, "_blocker"))
      out.push_back(&r);
  std::sort(out.begin(), out.end(), [](const Region *a, const Region *b) {
    return a->start < b->start;
  });
  return out;
}

struct ConfigOverrides {
  string secretBuf;
  uint64_t secretPos = 0;
  long fieldMod = 256; // cap on the number of swept secret values
  string outBuf;       // "" = first role:output (as the simulation); "all"
  unsigned outWordSize = 0; // 0 = derive
  string diffMode;          // "" = derive
  long modulus = DILITHIUM_Q;
  int dilithiumMode = 0; // 0 = from the function name
};

// run_combined_unicorn.sh: dilithium3/5 from the name, else 2.
inline int dilithium_mode_from_name(const string &fn) {
  if (fn.find("dilithium3") != string::npos)
    return 3;
  if (fn.find("dilithium5") != string::npos)
    return 5;
  return 2;
}

inline FuncConfig resolve_config(const string &fn,
                                 const string &dilithiumJsonPath,
                                 const string &witnessPath,
                                 const string &activePath,
                                 const TraceLayout &L,
                                 const ConfigOverrides &ov) {
  FuncConfig cfg;
  cfg.fn = fn;
  cfg.secretPos = ov.secretPos;
  cfg.modulus = ov.modulus;
  cfg.mode = mode_params(ov.dilithiumMode ? ov.dilithiumMode
                                          : dilithium_mode_from_name(fn));

  Json dil = load_json(dilithiumJsonPath);
  const Json *entry = dil.get(fn);
  if (!entry && ov.secretBuf.empty())
    throw runtime_error("'" + fn + "' not found in " + dilithiumJsonPath +
                        " and no --secret-buf given");
  Json empty;
  empty.type = Json::Obj;
  if (!entry)
    entry = &empty;

  cfg.secretParam =
      ov.secretBuf.empty() ? entry->str("secret-buf") : ov.secretBuf;
  if (cfg.secretParam.empty())
    throw runtime_error("no secret-buf for '" + fn + "'");
  vector<string> fixedV = split_csv(entry->str("fixed-scalars"));
  set<string> fixed(fixedV.begin(), fixedV.end());
  cfg.ephParams = split_csv(entry->str("eph_secret"));
  set<string> eph(cfg.ephParams.begin(), cfg.ephParams.end());

  Json witness = load_json(witnessPath);
  const Json *layout = witness.get("layout");
  if (!layout || layout->type != Json::Obj)
    throw runtime_error(witnessPath + " has no \"layout\" object");
  const Json *secSpec = layout->get(cfg.secretParam);
  if (!secSpec)
    throw runtime_error("secret-buf '" + cfg.secretParam +
                        "' is not in the witness layout of '" + fn + "'");
  auto dist_of = [&](const string &param, const Json &spec) {
    Dist d = lookup_dist(spec.str("distribution"), cfg.mode);
    if (!spec.str("distribution").empty() && d.kind == Dist::Unknown)
      cfg.notes.push_back("'" + param + "': unrecognized distribution '" +
                          spec.str("distribution") +
                          "' -- uniform byte fill, as the simulation");
    return d;
  };
  Dist secDist = dist_of(cfg.secretParam, *secSpec);
  // early_stop_sweep_unicorn.py: background bytes of unknown distribution
  // are drawn mod the secret's natural field size; the swept values are
  // domain_values(secret distribution, --field-mod).
  cfg.secretWordSize = secDist.coeffShaped() ? COEFF_BYTES : 1;
  cfg.bgFieldMod = infer_field_mod(secDist);
  cfg.secretValues = domain_values(secDist, ov.fieldMod);
  if (cfg.secretValues.size() < 2)
    throw runtime_error("fewer than 2 secret values to sweep");

  Json active;
  active.type = Json::Obj;
  if (fs::exists(activePath))
    active = load_json(activePath);
  else
    cfg.notes.push_back("no " + activePath +
                        " -- using full witness lengths as active lengths");

  // Pointer parameters <-> trace buffer regions, positionally.
  vector<pair<string, const Json *>> ptrParams;
  for (auto &kv : layout->obj)
    if (kv.second.str("type") != "scalar")
      ptrParams.push_back({kv.first, &kv.second});
  vector<const Region *> bufs = buffer_regions(L);
  if (ptrParams.size() != bufs.size()) {
    string ps, rs;
    for (auto &p : ptrParams)
      ps += " " + p.first;
    for (auto *r : bufs)
      rs += " " + r->name;
    throw runtime_error("Cannot map witness pointer params (" + ps +
                        " ) onto trace buffer regions (" + rs +
                        " ): counts differ");
  }

  // Output word size / diff mode, as derive_all() in
  // run_combined_unicorn.sh: a scalar uses its own width (xor), a
  // coefficient-shaped output is int32 words compared mod q, anything else
  // raw bytes (xor).
  auto makeOutput = [&](const string &param, const Json &spec,
                        const Region &r, uint64_t len) {
    OutputBuf o{param, r.name, r.start, std::min<uint64_t>(len, r.size())};
    string od = spec.str("output_distribution");
    if (od.empty())
      od = spec.str("distribution");
    if (spec.str("type") == "scalar") {
      o.wordSize = (len == 1 || len == 2 || len == 4) ? (unsigned)len : 1;
    } else if (lookup_dist(od, cfg.mode).coeffShaped()) {
      o.wordSize = COEFF_BYTES;
      o.modSub = true;
    }
    if (ov.outWordSize)
      o.wordSize = ov.outWordSize;
    if (!ov.diffMode.empty())
      o.modSub = ov.diffMode == "mod-sub";
    return o;
  };

  for (size_t i = 0; i < ptrParams.size(); i++) {
    const string &param = ptrParams[i].first;
    const Json &spec = *ptrParams[i].second;
    const Region &r = *bufs[i];
    uint64_t wlen = (uint64_t)spec.integer("length", (long long)r.size());
    if (wlen != r.size())
      cfg.notes.push_back("'" + param + "' has length " + to_string(wlen) +
                          " in the witness but region '" + r.name + "' is " +
                          to_string(r.size()) + " bytes in the trace");
    string role = spec.str("role");
    bool asInput = role == "input" || spec.boolean("also_input");
    if (asInput) {
      InputBuf in;
      in.param = param;
      in.region = r.name;
      in.start = r.start;
      in.regionLen = r.size();
      in.secret = param == cfg.secretParam;
      in.eph = eph.count(param) > 0;
      in.dist = dist_of(param, spec);
      if (spec.str("type") == "scalar_ptr") {
        // run_trial(): init_value over the declared width, no sampling.
        in.fixedInit = true;
        in.initValue = (uint64_t)spec.integer("init_value", 0);
        in.active = wlen;
      } else {
        in.active = (uint64_t)active.integer(param, (long long)wlen);
      }
      if (in.active > r.size()) {
        cfg.notes.push_back("active length of '" + param + "' (" +
                            to_string(in.active) + ") clamped to region size " +
                            to_string(r.size()));
        in.active = r.size();
      }
      cfg.inputs.push_back(in);
    }
    if (role == "output")
      cfg.outputs.push_back(makeOutput(param, spec, r, wlen));
  }

  // Scalars: outputs read from their anchor. Inputs in fixed-scalars are
  // folded to their init_value by llvmbmc (--fold-readonly-globals); the
  // others (secret included) are symbolic nondet values in traces generated
  // by the current generators (fault-types/bmc_variant.h). The simulation
  // fills a scalar over its whole width (no active length).
  for (auto &kv : layout->obj) {
    const Json &spec = kv.second;
    if (spec.str("type") != "scalar")
      continue;
    string anchor = spec.str("anchor");
    if (spec.str("role") == "output") {
      const Region *r = L.find(anchor);
      Region pseudo{anchor, 0, 0};
      uint64_t len = (uint64_t)spec.integer("length", 1);
      if (!r) {
        // Held in registers only: read from its final SSA symbol.
        pseudo.end = len - 1;
        r = &pseudo;
      }
      cfg.outputs.push_back(makeOutput(kv.first, spec, *r, len));
      if (r == &pseudo)
        cfg.outputs.back().start = 0;
      continue;
    }
    if (!fixed.count(kv.first) || kv.first == cfg.secretParam) {
      InputBuf in;
      in.param = kv.first;
      in.scalar = true;
      uint64_t len = (uint64_t)spec.integer("length", 4);
      in.bits = (unsigned)(8 * len);
      in.regionLen = len;
      in.active = len;
      in.secret = kv.first == cfg.secretParam;
      in.eph = eph.count(kv.first) > 0;
      in.dist = dist_of(kv.first, spec);
      cfg.inputs.push_back(in);
      continue;
    }
    if (L.find(anchor))
      cfg.notes.push_back("scalar anchor region '" + anchor +
                          "' is present in the trace; its value is not "
                          "constrained by this query");
  }

  bool found = false;
  for (auto &in : cfg.inputs)
    if (in.secret)
      found = true;
  if (!found)
    throw runtime_error("secret-buf '" + cfg.secretParam +
                        "' is not an input of '" + fn + "'");
  for (auto &e : cfg.ephParams) {
    bool ok = false;
    for (auto &in : cfg.inputs)
      ok |= in.param == e;
    if (!ok)
      cfg.notes.push_back("eph_secret '" + e +
                          "' is not an input buffer -- ignored");
  }
  if (cfg.outputs.empty())
    throw runtime_error("no role:output entry in " + witnessPath);
  if (ov.outBuf.empty() && cfg.outputs.size() > 1) {
    cfg.notes.push_back("multiple outputs; analysing the first ('" +
                        cfg.outputs[0].param +
                        "') like the simulation -- --out-buf NAME|all to "
                        "change");
    cfg.outputs.resize(1);
  } else if (!ov.outBuf.empty() && ov.outBuf != "all") {
    vector<OutputBuf> keep;
    for (auto &o : cfg.outputs)
      if (o.param == ov.outBuf)
        keep.push_back(o);
    if (keep.empty())
      throw runtime_error("--out-buf '" + ov.outBuf + "' is not an output");
    cfg.outputs = keep;
  }

  const InputBuf &sec = cfg.secret();
  // A coefficient-shaped scalar_ptr / scalar narrower than one coefficient
  // falls back to the plain byte override (the hook's slice is clipped).
  if (cfg.secretWordSize > 1 && sec.coeffs() == 0)
    cfg.secretWordSize = 1;
  if (cfg.secretByteOff() + cfg.secretWordSize > sec.active)
    throw runtime_error("--secret-pos " + to_string(cfg.secretPos) +
                        " is outside the active length (" +
                        to_string(sec.active) + " bytes) of '" + sec.param +
                        "'");
  return cfg;
}

inline string dist_desc(const InputBuf &in, long bgFieldMod) {
  if (in.fixedInit)
    return "fixed init_value " + to_string(in.initValue);
  const Dist &d = in.dist;
  if (d.kind == Dist::Bytes)
    return "bytes";
  if (d.kind == Dist::Unknown)
    return bgFieldMod < 256 ? "bytes in [0, " + to_string(bgFieldMod - 1) + "]"
                            : "bytes";
  string s = "int32 coeffs in [" + to_string(d.lo) + ", " + to_string(d.hi) +
             "]";
  if (d.kind == Dist::Challenge)
    s += ", exactly " + to_string(d.weight) + " nonzero";
  if (d.kind == Dist::Hint)
    s += ", at most " + to_string(d.weight) + " ones";
  return s;
}

inline void print_config(const FuncConfig &cfg, std::ostream &o) {
  o << "[i] dilithium mode: " << cfg.mode.mode << " (eta " << cfg.mode.eta
    << ", gamma1 " << cfg.mode.gamma1 << ", gamma2 " << cfg.mode.gamma2
    << ", tau " << cfg.mode.tau << ", omega " << cfg.mode.omega << ")\n";
  for (auto &in : cfg.inputs)
    o << "[arg] " << in.param
      << (in.scalar ? " -> symbolic scalar (" + to_string(in.bits) + "-bit)"
                    : " -> region " + in.region + " [" + to_string(in.start) +
                          ".." + to_string(in.start + in.regionLen - 1) + "]")
      << ", " << in.active << " active byte(s), " << dist_desc(in, cfg.bgFieldMod)
      << (in.secret
              ? "  <-- SECRET, " +
                    string(cfg.secretWordSize == COEFF_BYTES
                               ? "coefficient " +
                                     to_string(cfg.secretByteOff() /
                                               COEFF_BYTES) +
                                     " (bytes " +
                                     to_string(cfg.secretByteOff()) + ".." +
                                     to_string(cfg.secretByteOff() + 3) + ")"
                               : "byte " + to_string(cfg.secretPos)) +
                    " swept over " + to_string(cfg.secretValues.size()) +
                    " value(s) " + join_vals(cfg.secretValues, 6)
              : string())
      << (in.eph ? "  <-- EPHEMERAL secret" : "") << "\n";
  for (auto &out : cfg.outputs)
    o << "[out] " << out.param << " -> region " << out.region << " ["
      << out.start << ".." << out.start + out.length - 1 << "], "
      << out.words() << " word(s) of " << out.wordSize << " byte(s), diff "
      << (out.modSub ? "mod-sub (mod " + to_string(cfg.modulus) + ")"
                     : string("xor"))
      << "\n";
  for (auto &n : cfg.notes)
    o << "[note] " << n << "\n";
}

// =====================================================================
// Trace preparation: truncate after the definitions, make the driver's
// inputs symbolic, and remember every declared symbol for per-copy renaming.
// =====================================================================

struct PreparedTrace {
  string text;     // declarations + asserts, no commands
  // compile_trace(): text holds only the outputs' cone of influence, output
  // byte k of region R is the symbol __ob_R_k_<sfx>; fullText is the
  // original (for traces_identical()).
  bool compiled = false;
  string fullText;
  // Per output region, a structural hash of every compiled output byte
  // (symbol names with _correct/_faulty stripped): equal hashes in the
  // correct and the faulty trace = the same function of the inputs.
  map<string, vector<uint64_t>> outHash;
  string finalMem; // Final_Memory symbol (pre-renaming)
  map<string, string> inArray; // input region -> symbolic array name
  // scalar output anchor -> (final SSA bit-vector symbol, width): llvmbmc
  // keeps a scalar global such as __mbc_ret_anchor_<fn> in registers
  // (bv_<N>_<anchor>_<suffix>), not in Global_M.
  map<string, pair<string, unsigned>> scalarFinal;
  std::unordered_set<string> symbols;
  // scalar input param -> (bv_<N>_nondet symbol, width)
  map<string, pair<string, unsigned>> nondetScalar;
  // Bit-vector symbols with no defining equation (e.g. the value of an
  // `undef` fault): (name, width). One faulty binary has one such
  // behaviour, so each is shared by every trace copy as part of p.
  vector<pair<string, unsigned>> freeSymbols;
  vector<string> log;
};

inline string head_token(const string &sx) {
  size_t i = 1;
  while (i < sx.size() && isspace((unsigned char)sx[i]))
    i++;
  size_t j = i;
  while (j < sx.size() && !isspace((unsigned char)sx[j]) && sx[j] != '(' &&
         sx[j] != ')')
    j++;
  return sx.substr(i, j - i);
}

inline string second_token(const string &sx) {
  string h = head_token(sx);
  size_t i = sx.find(h) + h.size();
  while (i < sx.size() && isspace((unsigned char)sx[i]))
    i++;
  size_t j = i;
  while (j < sx.size() && !isspace((unsigned char)sx[j]) && sx[j] != '(' &&
         sx[j] != ')')
    j++;
  return sx.substr(i, j - i);
}

// Rewrites the zero-fill lambda(s) of input regions inside one assert.
inline bool rewrite_input_lambdas(string &a, const FuncConfig &cfg,
                                  bool faulty, set<string> &initialized,
                                  PreparedTrace &P) {
  static const string open = "(lambda ((";
  static const string zero = "(_ bv0 8)";
  static const std::regex k64(R"(\(_ bv(\d+) 64\))");
  bool changed = false;
  size_t p = 0;
  while ((p = a.find(open, p)) != string::npos) {
    size_t lamEnd = match_paren(a, p);
    size_t q = p + open.size();
    size_t qe = q;
    while (qe < a.size() && !isspace((unsigned char)a[qe]) && a[qe] != ')')
      qe++;
    string cell = a.substr(q, qe - q);
    size_t ite = a.find("(ite ", qe);
    p++;
    if (lamEnd == string::npos || ite == string::npos || ite > lamEnd)
      continue;
    size_t c0 = ite + 5;
    while (c0 < a.size() && isspace((unsigned char)a[c0]))
      c0++;
    if (a[c0] != '(')
      continue;
    size_t c1 = match_paren(a, c0);
    if (c1 == string::npos)
      continue;
    size_t t0 = c1 + 1;
    while (t0 < a.size() && isspace((unsigned char)a[t0]))
      t0++;
    if (a.compare(t0, zero.size(), zero) != 0)
      continue;

    string cond = a.substr(c0, c1 - c0 + 1);
    set<uint64_t> ks;
    for (auto it = std::sregex_iterator(cond.begin(), cond.end(), k64);
         it != std::sregex_iterator(); ++it)
      ks.insert(std::stoull((*it)[1].str()));

    for (auto &in : cfg.inputs) {
      if (in.scalar)
        continue;
      uint64_t endEx = in.start + in.regionLen;
      bool match = in.start == 0 ? (ks == set<uint64_t>{endEx})
                                 : (ks == set<uint64_t>{in.start, endEx});
      if (!match || initialized.count(in.region))
        continue;
      string arr = "__in_" + in.region + (faulty ? "_faulty" : "_correct");
      string repl = "(ite (bvult " + cell + " (_ bv" +
                    to_string(in.start + in.active) + " 64)) (select " + arr +
                    " " + cell + ") (_ bv0 8))";
      a.replace(t0, zero.size(), repl);
      initialized.insert(in.region);
      P.inArray[in.region] = arr;
      P.log.push_back("input '" + in.param + "' (" + in.region +
                      "): zero-fill replaced by symbolic " + arr + " over [" +
                      to_string(in.start) + ".." +
                      to_string(in.start + in.active - 1) + "]");
      changed = true;
      break;
    }
  }
  return changed;
}

inline PreparedTrace prepare_trace(const string &raw, const TraceLayout &L,
                                   const FuncConfig &cfg, bool faulty) {
  PreparedTrace P;
  P.finalMem = L.finalMem;

  // ---- split into top-level s-expressions, stop at the first command ----
  vector<string> decls, asserts;
  size_t i = 0;
  while (i < raw.size()) {
    char c = raw[i];
    if (isspace((unsigned char)c)) {
      i++;
      continue;
    }
    if (c == ';') {
      while (i < raw.size() && raw[i] != '\n')
        i++;
      continue;
    }
    if (c != '(') {
      i++;
      continue;
    }
    size_t e = match_paren(raw, i);
    if (e == string::npos)
      throw runtime_error("Unbalanced parentheses in trace");
    string sx = raw.substr(i, e - i + 1);
    i = e + 1;
    string head = head_token(sx);
    if (head == "assert") {
      if (second_token(sx) == "and" && sx.find('(', 1) == string::npos)
        continue; // `(assert and)` -- empty conjunction emitted by llvmbmc
      asserts.push_back(sx);
    } else if (head == "declare-fun" || head == "declare-const") {
      P.symbols.insert(second_token(sx));
      decls.push_back(sx);
    } else if (head == "set-info" || head == "set-option" ||
               head == "set-logic" || head == "define-sort") {
      decls.push_back(sx);
    } else {
      break; // (check-sat) / (push) ...: property checks follow
    }
  }

  // Final SSA version of every scalar output anchor held as a bit-vector.
  for (auto &o : cfg.outputs) {
    std::regex re("^bv_(\\d+)_" + o.region + (faulty ? "_faulty" : "_correct") +
                  "$");
    long best = -1;
    for (auto &d : decls) {
      string name = second_token(d);
      std::smatch m;
      if (!std::regex_match(name, m, re))
        continue;
      long n = std::stol(m[1].str());
      std::smatch w;
      static const std::regex bvw(R"(\(_ BitVec (\d+)\)\)\s*$)");
      if (n > best && std::regex_search(d, w, bvw)) {
        best = n;
        P.scalarFinal[o.region] = {name, (unsigned)std::stoul(w[1].str())};
      }
    }
    if (best >= 0)
      P.log.push_back("output '" + o.param + "' read from scalar SSA symbol " +
                      P.scalarFinal[o.region].first);
    else if (!L.find(o.region))
      throw runtime_error("output '" + o.param + "': '" + o.region +
                          "' is neither a memory region nor a bit-vector "
                          "symbol of the " +
                          (faulty ? "faulty" : "correct") + " trace");
  }

  const string memSortTxt = "(Array (_ BitVec 64) (_ BitVec 8))";
  if (!L.initialMem.empty()) {
    for (auto &d : decls)
      if (second_token(d) == L.initialMem && d.find(memSortTxt) == string::npos)
        throw runtime_error("Memory '" + L.initialMem + "' is not " +
                            memSortTxt +
                            " -- regenerate the traces with ./run_faults.sh "
                            "(llvmbmc --memory-granularity 8)");
  }

  // ---- rewrite the driver prelude ----
  static const std::regex scalarInit(
      R"(^\(assert\s*\(=\s*bv_\S+\s+\(_ bv\d+ \d+\)\)\)$)");
  static const std::regex constStore(
      R"(^\(assert\s*\(=\s*(\S+)\s+\(store\s+(\S+)\s+\(_ bv(\d+) 64\)\s+\(_ bv\d+ 8\)\)\)\)$)");
  set<string> initialized;
  bool prelude = true;
  size_t droppedStores = 0;
  for (auto &a : asserts) {
    if (!prelude)
      continue;
    if (second_token(a) == "true" && a.find('(', 1) == string::npos)
      continue; // `(assert true)`
    if (a.size() < 200 && std::regex_match(a, scalarInit))
      continue; // initial value of a scalar global (e.g. the return anchor)
    if (a.find("(lambda ((") != string::npos) {
      rewrite_input_lambdas(a, cfg, faulty, initialized, P);
      continue;
    }
    std::smatch m;
    if (a.size() < 400 && std::regex_match(a, m, constStore)) {
      uint64_t addr = std::stoull(m[3].str());
      bool intoActive = false;
      // Only regions made symbolic above: elsewhere the driver's stores are
      // the only definition of those bytes.
      for (auto &in : cfg.inputs)
        intoActive |= !in.scalar && initialized.count(in.region) &&
                      addr >= in.start && addr < in.start + in.active;
      if (intoActive) {
        a = "(assert (= " + m[1].str() + " " + m[2].str() + "))";
        droppedStores++;
      }
      continue;
    }
    prelude = false;
  }
  // Symbolic scalar arguments. fault-types/bmc_variant.h reads every
  // non-fixed scalar via __VERIFIER_nondet_iN (-> bv_<K>_nondet) and stores
  // it back to its anchor, which leaves the link
  //   (= bv_<M>___mbc_arg_<fn>_<param>_<sfx> bv_<K>_nondet)
  // in the trace. A parameter without that link in a trace that has links
  // is unused there and needs no binding. Traces from before the write-back:
  // nondets in argument order, if all present. No nondet at all: the scalars
  // were folded to constants.
  {
    static const std::regex ndDecl(
        R"(^\(declare-fun\s+(bv_(\d+)_nondet)\s+\(\)\s+\(_ BitVec (\d+)\)\)$)");
    map<string, unsigned> ndWidth;
    vector<pair<long, string>> ndOrder;
    for (auto &d : decls) {
      std::smatch m;
      if (std::regex_match(d, m, ndDecl)) {
        ndWidth[m[1].str()] = (unsigned)std::stoul(m[3].str());
        ndOrder.push_back({std::stol(m[2].str()), m[1].str()});
      }
    }
    std::sort(ndOrder.begin(), ndOrder.end());
    vector<const InputBuf *> scalars;
    for (auto &in : cfg.inputs)
      if (in.scalar)
        scalars.push_back(&in);

    const string sfx = faulty ? "_faulty" : "_correct";
    bool anyLink = false;
    for (auto *in : scalars) {
      std::regex link(R"(\(=\s+bv_\d+___mbc_arg_)" + cfg.fn + "_" + in->param +
                      sfx + R"(\s+(bv_\d+_nondet)\s*\))");
      for (auto &a : asserts) {
        std::smatch m;
        if (a.size() < 300 && std::regex_search(a, m, link)) {
          P.nondetScalar[in->param] = {m[1].str(), ndWidth[m[1].str()]};
          anyLink = true;
          break;
        }
      }
    }
    if (!anyLink && ndOrder.size() == scalars.size())
      for (size_t k = 0; k < scalars.size(); k++)
        P.nondetScalar[scalars[k]->param] = {ndOrder[k].second,
                                             ndWidth[ndOrder[k].second]};

    bool regenerated = anyLink || !ndOrder.empty();
    if (!anyLink && regenerated && ndOrder.size() != scalars.size())
      throw runtime_error(
          "trace has " + to_string(ndOrder.size()) +
          " bv_<N>_nondet symbol(s) but " + to_string(scalars.size()) +
          " non-fixed scalar argument(s), and no anchor links to map them -- "
          "regenerate the traces with the current fault-types generators");
    for (auto *in : scalars) {
      auto it = P.nondetScalar.find(in->param);
      if (it != P.nondetScalar.end()) {
        if (it->second.second != in->bits)
          throw runtime_error("nondet symbol " + it->second.first + " is " +
                              to_string(it->second.second) +
                              "-bit but scalar '" + in->param + "' is " +
                              to_string(in->bits) + "-bit");
        P.log.push_back("scalar '" + in->param +
                        "' is symbolic: " + it->second.first);
      } else if (regenerated) {
        P.log.push_back("scalar '" + in->param +
                        "' does not influence this trace (unused)");
      } else if (in->secret && !faulty) {
        throw runtime_error(
            "secret '" + in->param +
            "' is a scalar argument folded to a constant in this trace (no "
            "bv_<N>_nondet symbol). Regenerate the traces with the current "
            "fault-types generators (./run_faults.sh " + cfg.fn + ")");
      } else {
        P.log.push_back("scalar '" + in->param +
                        "' is not in fixed-scalars (the simulation randomizes "
                        "it) but is folded to a constant or unused in this "
                        "trace");
      }
    }
  }

  // Free bit-vector symbols: declared, never the left side of an equation.
  {
    static const std::regex bvDecl(
        R"(^\(declare-fun\s+(\S+)\s+\(\)\s+\(_ BitVec (\d+)\)\)$)");
    string all;
    for (auto &a : asserts)
      all += a;
    for (auto &d : decls) {
      std::smatch m;
      if (!std::regex_match(d, m, bvDecl))
        continue;
      string name = m[1].str();
      bool isOut = false;
      for (auto &kv : P.scalarFinal)
        isOut |= kv.second.first == name;
      for (auto &kv : P.nondetScalar)
        isOut |= kv.second.first == name;
      if (isOut || all.find("(= " + name + " ") != string::npos ||
          all.find("(= " + name + "\n") != string::npos ||
          all.find(name) == string::npos)
        continue;
      P.freeSymbols.push_back({name, (unsigned)std::stoul(m[2].str())});
      P.log.push_back("free symbol " + name + " (" + m[2].str() +
                      "-bit, no defining equation, e.g. an undef fault "
                      "value): shared by all copies as part of p");
    }
  }
  if (droppedStores)
    P.log.push_back("dropped " + to_string(droppedStores) +
                    " constant driver store(s) into active input bytes");
  for (auto &in : cfg.inputs) {
    if (in.scalar || in.active == 0 || initialized.count(in.region))
      continue;
    if (in.fixedInit && !in.secret) {
      // A scalar_ptr's init_value is a constant anyway: keep the driver's.
      P.log.push_back("scalar_ptr '" + in.param + "' (" + in.region +
                      "): no zero-fill found, keeping the driver's value");
      continue;
    }
    throw runtime_error(
          "Could not find the driver's zero-fill (dilithium_memset lambda) for "
          "input region '" +
          in.region + "' in the " + (faulty ? "faulty" : "correct") +
          " trace, so it cannot be made symbolic -- regenerate the traces "
          "with ./run_faults.sh (llvmbmc --rewrite-mem-loops)");
  }

  std::ostringstream o;
  for (auto &d : decls)
    o << d << "\n";
  for (auto &kv : P.inArray) {
    o << "(declare-fun " << kv.second << " () " << memSortTxt << ")\n";
    P.symbols.insert(kv.second);
  }
  for (auto &a : asserts)
    o << a << "\n";
  P.text = o.str();
  return P;
}

// =====================================================================
// Trace compilation: done once per trace, so that the solver never sees the
// memory SSA chain.
//
// llvmbmc's trace is a list of definitions `(= sym expr)` -- one per memory
// version (c_<k>_Global_M = store(... c_<k-1> ...)), one per register, plus
// thousands of spec_<N> booleans (its own UB/overflow properties) that no
// output depends on. With the tactic solver every check() re-preprocesses
// all of it, for both traces of every copy. Here every definition is
// substituted into the output bytes instead, resolving each load
// select(mem, <constant address>) straight through the store chain (and
// through the zero-fill lambdas), with constant folding on the way. Only the
// cone of influence of the outputs survives; the result is re-emitted as
// SMT-LIB text
//   (= __ob_<region>_<byte>_<sfx> <expr over the inputs>)
// so the rest of the pipeline (renaming per copy, input binding) is
// unchanged.
// =====================================================================

// Name of the byte symbol standing for select(<array>, addr) in a compiled
// trace (array = an input array __in_* or the initial memory).
inline string cell_name(const string &array, uint64_t addr) {
  return "__cell_" + to_string(addr) + "_" + array;
}

class TraceCompiler {
public:
  TraceCompiler(z3::context &c) : c_(c) {}

  // Definitions and other (constraint) assertions of the parsed trace.
  void load(const z3::expr_vector &asserts) {
    for (unsigned i = 0; i < asserts.size(); i++) {
      z3::expr a = asserts[i];
      if (a.is_app() && a.decl().decl_kind() == Z3_OP_EQ &&
          is_symbol(a.arg(0)) && !defs_.count(a.arg(0).id())) {
        defs_.emplace(a.arg(0).id(), a.arg(1));
        continue;
      }
      if (a.is_true())
        continue;
      constraints_.push_back(a);
    }
  }

  z3::expr rebuild(const z3::expr &e) {
    auto m = memo_.find(e.id());
    if (m != memo_.end())
      return m->second;
    z3::expr r = e;
    if (is_symbol(e)) {
      auto d = defs_.find(e.id());
      if (d != defs_.end())
        r = rebuild(d->second);
    } else if (e.is_quantifier()) {
      z3::expr body = rebuild(e.body());
      Z3_ast b = body;
      r = z3::expr(c_, Z3_update_term(c_, e, 1, &b));
    } else if (e.is_app() && e.num_args() > 0) {
      Z3_decl_kind k = e.decl().decl_kind();
      if (k == Z3_OP_SELECT && e.num_args() == 2) {
        z3::expr addr = rebuild(e.arg(1));
        if (addr.is_numeral())
          r = select(e.arg(0), addr.get_numeral_uint64());
        else
          r = z3::select(rebuild(e.arg(0)), addr);
      } else if (k == Z3_OP_ITE) {
        z3::expr cnd = rebuild(e.arg(0));
        if (cnd.is_true())
          r = rebuild(e.arg(1));
        else if (cnd.is_false())
          r = rebuild(e.arg(2));
        else
          r = z3::ite(cnd, rebuild(e.arg(1)), rebuild(e.arg(2)));
      } else {
        std::vector<Z3_ast> args;
        bool changed = false, allValues = true;
        vector<z3::expr> keep;
        for (unsigned i = 0; i < e.num_args(); i++) {
          z3::expr a = rebuild(e.arg(i));
          changed |= a.id() != e.arg(i).id();
          allValues &= a.is_numeral() || a.is_true() || a.is_false();
          keep.push_back(a);
          args.push_back(a);
        }
        if (changed)
          r = z3::expr(c_, Z3_update_term(c_, e, (unsigned)args.size(),
                                          args.data()));
        // Constant folding (e.g. the zero-fill lambda's range check once
        // its cell is a known address).
        if (allValues && !r.is_array())
          r = r.simplify();
      }
    }
    memo_.emplace(e.id(), r);
    return r;
  }

  // select(mem, addr) for an UNREBUILT array expression and a constant
  // address, resolved through stores / lambdas / ite of the memory SSA.
  z3::expr select(const z3::expr &memIn, uint64_t addr) {
    auto key = std::make_pair(memIn.id(), addr);
    auto m = selMemo_.find(key);
    if (m != selMemo_.end())
      return m->second;
    z3::expr mem = memIn;
    z3::expr r = c_.bv_val(0, 8);
    while (true) {
      if (is_symbol(mem)) {
        auto d = defs_.find(mem.id());
        if (d == defs_.end()) {
          // Initial memory / __in_* array: one plain byte symbol per cell,
          // so the compiled formula stays pure QF_BV (no array theory).
          r = c_.bv_const(cell_name(mem.decl().name().str(), addr).c_str(), 8);
          break;
        }
        // The version's own stores, indexed once.
        const VersionIndex &vi = index(mem.id(), d->second);
        auto hit = vi.byAddr.find(addr);
        if (hit != vi.byAddr.end()) {
          r = rebuild(hit->second);
          break;
        }
        mem = vi.base;
        continue;
      }
      if (mem.is_app() && mem.decl().decl_kind() == Z3_OP_STORE) {
        z3::expr a = rebuild(mem.arg(1));
        if (!a.is_numeral()) {
          r = z3::select(rebuild(mem), c_.bv_val(addr, 64));
          break;
        }
        if (a.get_numeral_uint64() == addr) {
          r = rebuild(mem.arg(2));
          break;
        }
        mem = mem.arg(0);
        continue;
      }
      if (mem.is_lambda()) {
        z3::expr_vector to(c_);
        to.push_back(c_.bv_val(addr, 64));
        r = rebuild(mem.body().substitute(to));
        break;
      }
      if (mem.is_app() && mem.decl().decl_kind() == Z3_OP_ITE) {
        z3::expr cnd = rebuild(mem.arg(0));
        if (cnd.is_true()) {
          mem = mem.arg(1);
          continue;
        }
        if (cnd.is_false()) {
          mem = mem.arg(2);
          continue;
        }
        r = z3::ite(cnd, select(mem.arg(1), addr), select(mem.arg(2), addr));
        break;
      }
      r = z3::select(rebuild(mem), c_.bv_val(addr, 64));
      break;
    }
    selMemo_.emplace(key, r);
    return r;
  }

  const vector<z3::expr> &constraints() const { return constraints_; }

  // Structural hash of a (rebuilt) expression, independent of the trace's
  // _correct/_faulty suffix.
  uint64_t shash(const z3::expr &e) {
    auto m = hashMemo_.find(e.id());
    if (m != hashMemo_.end())
      return m->second;
    uint64_t h;
    if (e.is_numeral()) {
      h = mix(std::hash<string>{}(e.get_decimal_string(0)),
              e.is_bv() ? e.get_sort().bv_size() : 0);
    } else if (e.is_app()) {
      z3::func_decl d = e.decl();
      if (d.decl_kind() == Z3_OP_UNINTERPRETED) {
        string n = d.name().str();
        for (const char *sfx : {"_correct", "_faulty"})
          if (ends_with(n, sfx))
            n.resize(n.size() - strlen(sfx));
        h = mix(std::hash<string>{}(n), e.num_args());
      } else {
        auto dh = declHash_.find(d.id());
        if (dh == declHash_.end())
          dh = declHash_
                   .emplace(d.id(), std::hash<string>{}(Z3_func_decl_to_string(
                                        c_, d)))
                   .first;
        h = dh->second;
      }
      for (unsigned i = 0; i < e.num_args(); i++)
        h = mix(h, shash(e.arg(i)));
    } else {
      h = std::hash<string>{}(e.to_string()); // quantifiers / vars: rare
    }
    hashMemo_.emplace(e.id(), h);
    return h;
  }

private:
  struct VersionIndex {
    std::unordered_map<uint64_t, z3::expr> byAddr; // latest store wins
    z3::expr base;
    VersionIndex(z3::context &c) : base(c) {}
  };

  z3::context &c_;
  std::unordered_map<unsigned, z3::expr> defs_;
  std::unordered_map<unsigned, z3::expr> memo_;
  std::map<pair<unsigned, uint64_t>, z3::expr> selMemo_;
  std::unordered_map<unsigned, VersionIndex> index_;
  vector<z3::expr> constraints_;
  std::unordered_map<unsigned, uint64_t> hashMemo_, declHash_;

  static uint64_t mix(uint64_t h, uint64_t v) {
    h ^= v + 0x9e3779b97f4a7c15ULL + (h << 6) + (h >> 2);
    return h * 0xff51afd7ed558ccdULL;
  }

  static bool is_symbol(const z3::expr &e) {
    return e.is_app() && e.num_args() == 0 &&
           e.decl().decl_kind() == Z3_OP_UNINTERPRETED;
  }

  const VersionIndex &index(unsigned id, const z3::expr &def) {
    auto it = index_.find(id);
    if (it != index_.end())
      return it->second;
    VersionIndex vi(c_);
    z3::expr node = def;
    while (node.is_app() && node.decl().decl_kind() == Z3_OP_STORE) {
      z3::expr a = rebuild(node.arg(1));
      if (!a.is_numeral())
        break;
      vi.byAddr.emplace(a.get_numeral_uint64(), node.arg(2));
      node = node.arg(0);
    }
    vi.base = node;
    return index_.emplace(id, std::move(vi)).first->second;
  }
};

// Name of the compiled output byte `pos` of `o` (before per-copy renaming).
inline string out_byte_name(const OutputBuf &o, uint64_t pos, bool faulty) {
  return "__ob_" + o.region + "_" + to_string(pos) +
         (faulty ? "_faulty" : "_correct");
}

// Runs f on a thread with a large stack: the substitution recurses along
// the data dependencies of the whole trace.
inline void with_big_stack(const std::function<void()> &f) {
  pthread_attr_t attr;
  pthread_attr_init(&attr);
  pthread_attr_setstacksize(&attr, (size_t)1 << 30);
  struct Arg {
    const std::function<void()> *f;
    std::exception_ptr err;
  } arg{&f, nullptr};
  pthread_t th;
  auto run = [](void *p) -> void * {
    Arg *a = (Arg *)p;
    try {
      (*a->f)();
    } catch (...) {
      a->err = std::current_exception();
    }
    return nullptr;
  };
  if (pthread_create(&th, &attr, run, &arg) != 0) {
    pthread_attr_destroy(&attr);
    f(); // fall back to the caller's stack
    return;
  }
  pthread_join(th, nullptr);
  pthread_attr_destroy(&attr);
  if (arg.err)
    std::rethrow_exception(arg.err);
}

// Replaces P.text by the compiled cone of influence of every output byte.
// On failure P is left as it is (the solver then works on the full trace).
inline void compile_trace(PreparedTrace &P, const FuncConfig &cfg,
                          bool faulty) {
  auto t0 = std::chrono::steady_clock::now();
  string text;
  std::unordered_set<string> symbols;
  map<string, vector<uint64_t>> hashes;
  size_t nOut = 0;
  try {
    with_big_stack([&] {
      z3::context c;
      z3::expr_vector asserts = c.parse_string(P.text.c_str());
      TraceCompiler tc(c);
      tc.load(asserts);
      z3::expr_vector all(c);
      for (auto &k : tc.constraints()) {
        z3::expr r = tc.rebuild(k);
        if (!r.is_true())
          all.push_back(r);
      }
      for (auto &o : cfg.outputs) {
        auto sc = P.scalarFinal.find(o.region);
        for (uint64_t pos = 0; pos < o.length; pos++) {
          z3::expr v = c.bv_val(0, 8);
          if (sc != P.scalarFinal.end()) {
            if (8 * (pos + 1) <= sc->second.second) {
              z3::expr s = tc.rebuild(
                  c.bv_const(sc->second.first.c_str(), sc->second.second));
              v = sc->second.second == 8
                      ? s
                      : s.extract((unsigned)(8 * pos + 7), (unsigned)(8 * pos));
            }
          } else {
            z3::expr fm = c.constant(
                P.finalMem.c_str(),
                c.array_sort(c.bv_sort(64), c.bv_sort(8)));
            v = tc.select(fm, o.start + pos);
          }
          string nm = out_byte_name(o, pos, faulty);
          hashes[o.region].push_back(tc.shash(v));
          all.push_back(c.bv_const(nm.c_str(), 8) == v);
          nOut++;
        }
      }
      // One conjunction, so shared subterms are let-bound once.
      z3::solver s(c);
      s.add(z3::mk_and(all));
      text = s.to_smt2();
      size_t cs = text.rfind("(check-sat)");
      if (cs != string::npos)
        text.erase(cs);
      static const std::regex decl(R"(\(declare-fun\s+(\|[^|]*\||[^\s()]+))");
      for (auto it = std::sregex_iterator(text.begin(), text.end(), decl);
           it != std::sregex_iterator(); ++it)
        symbols.insert((*it)[1].str());
    });
  } catch (const z3::exception &e) {
    P.log.push_back(string("trace compilation failed (z3: ") + e.msg() +
                    ") -- solving on the full trace");
    return;
  } catch (const std::exception &e) {
    P.log.push_back(string("trace compilation failed (") + e.what() +
                    ") -- solving on the full trace");
    return;
  }
  for (auto &kv : P.inArray)
    symbols.insert(kv.second);
  double secs =
      std::chrono::duration<double>(std::chrono::steady_clock::now() - t0)
          .count();
  std::ostringstream m;
  m << "compiled: " << P.text.size() / 1024 << " KB trace -> "
    << text.size() / 1024 << " KB over the inputs (" << nOut
    << " output byte(s), " << std::fixed << std::setprecision(1) << secs
    << " s)";
  P.log.push_back(m.str());
  if (const char *dir = std::getenv("DILITHIUM_SMT_DUMP")) {
    // Debugging aid: the compiled formula of each trace.
    string f = string(dir) + "/" + (faulty ? "faulty" : "correct") + "_" +
               to_string(std::hash<string>{}(P.fullText.empty() ? P.text
                                                                 : P.fullText) %
                         100000) +
               ".smt2";
    std::ofstream(f) << text;
  }
  P.fullText.swap(P.text);
  P.text.swap(text);
  P.symbols.swap(symbols);
  P.outHash.swap(hashes);
  P.compiled = true;
}

// Renames every declared symbol to <symbol>__<tag>, so several copies of the
// same trace can live in one solver.
inline string rename_copy(const PreparedTrace &P, const string &tag) {
  const string &s = P.text;
  string out;
  out.reserve(s.size() + s.size() / 8);
  size_t i = 0;
  auto delim = [](char c) {
    return c == '(' || c == ')' || isspace((unsigned char)c);
  };
  while (i < s.size()) {
    if (delim(s[i])) {
      out += s[i++];
      continue;
    }
    size_t j = i;
    while (j < s.size() && !delim(s[j]))
      j++;
    string tok = s.substr(i, j - i);
    out += tok;
    if (P.symbols.count(tok))
      out += "__" + tag;
    i = j;
  }
  return out;
}

// Same formula once _correct/_faulty is normalized away -> the fault is not
// encoded in the trace at all.
inline bool traces_identical(const PreparedTrace &c, const PreparedTrace &f) {
  // Linear: in-place replace() would be quadratic on multi-MB traces.
  auto norm = [](const string &s, const string &suf) {
    string out;
    out.reserve(s.size());
    size_t p = 0;
    while (true) {
      size_t q = s.find(suf, p);
      if (q == string::npos) {
        out.append(s, p, string::npos);
        break;
      }
      out.append(s, p, q - p);
      out += "_X";
      p = q + suf.size();
    }
    return out;
  };
  return norm(c.compiled ? c.fullText : c.text, "_correct") ==
         norm(f.compiled ? f.fullText : f.text, "_faulty");
}

// =====================================================================
// One solver holding one or more (correct, faulty) trace copies.
// =====================================================================

// Time limits for one faulty trace: every solver call is capped at
// timeoutMs, and once the per-fault wall-clock budget is spent no further
// calls are made -- they return UNKNOWN, reported as such.
struct Budget {
  unsigned timeoutMs = 30000;
  bool limited = false;
  std::chrono::steady_clock::time_point deadline;
  std::atomic<unsigned> timeouts{0}; // checks that hit timeoutMs
  std::atomic<unsigned> skipped{0};  // checks not run: budget exhausted

  Budget(unsigned timeoutMs_, unsigned faultTimeoutS) : timeoutMs(timeoutMs_) {
    limited = faultTimeoutS > 0;
    deadline = std::chrono::steady_clock::now() +
               std::chrono::seconds(faultTimeoutS);
  }
  bool exhausted() const {
    return limited && std::chrono::steady_clock::now() >= deadline;
  }
  string summary() const {
    std::ostringstream o;
    if (timeouts)
      o << "[!] " << timeouts << " solver check(s) hit the per-check timeout ("
        << timeoutMs << " ms) -- raise --timeout\n";
    if (skipped)
      o << "[!] per-fault budget exhausted: " << skipped
        << " check(s) not run -- raise --fault-timeout\n";
    return o.str();
  }
};

// Concrete values of the shared public variables (p_* and u_*) of one model,
// used to pin p in a later instance.
using Pin = map<string, uint64_t>;

class Instance {
public:
  z3::context ctx;
  z3::solver slv;

  // Every trace address is a constant, so simplify + solve-eqs turn the
  // memory SSA chain (stores, zero-fill lambdas) into plain bit-vector
  // terms over the inputs before solving; far faster than giving the
  // array formula to the default solver.
  // try_for bounds the whole tactic pipeline: the solver's own "timeout"
  // parameter is not honoured by every tactic.
  static z3::solver make_solver(z3::context &c, unsigned timeoutMs) {
    const char *mode = std::getenv("DILITHIUM_SMT_SOLVER");
    if (mode && string(mode) == "incremental")
      return z3::solver(c);
    z3::tactic pre = z3::tactic(c, "simplify") &
                     z3::tactic(c, "propagate-values") &
                     z3::tactic(c, "solve-eqs") & z3::tactic(c, "simplify");
    z3::tactic core = z3::cond(z3::probe(c, "is-qfbv"), z3::tactic(c, "qfbv"),
                               z3::tactic(c, "smt"));
    return z3::try_for(pre & core, timeoutMs).mk_solver();
  }

  Instance(const FuncConfig &cfg, Budget &budget, const Pin *pin = nullptr)
      : slv(make_solver(ctx, budget.timeoutMs)),
        memSort_(ctx.array_sort(ctx.bv_sort(64), ctx.bv_sort(8))),
        cfg_(cfg), budget_(budget), pin_(pin) {
    z3::params p(ctx);
    p.set("timeout", budget.timeoutMs);
    slv.set(p);
  }

  bool budget_exhausted() const { return budget_.exhausted(); }

  // slv.check() under the time limits; a timeout or a skipped check is
  // UNKNOWN.
  z3::check_result check() {
    if (budget_.exhausted()) {
      budget_.skipped++;
      return z3::unknown;
    }
    z3::check_result r;
    try {
      r = slv.check();
    } catch (const z3::exception &) {
      r = z3::unknown; // tactic failure, e.g. try_for timeout
    }
    if (r == z3::unknown)
      budget_.timeouts++;
    return r;
  }

  void add_trace(const PreparedTrace &P, const string &tag) {
    string t = rename_copy(P, tag);
    z3::expr_vector v = ctx.parse_string(t.c_str());
    for (unsigned i = 0; i < v.size(); i++)
      slv.add(v[i]);
    for (auto &fs_ : P.freeSymbols) {
      string uname = "u_" + fs_.first;
      z3::expr shared = ctx.bv_const(uname.c_str(), fs_.second);
      if (!shared_.count(uname)) {
        shared_.emplace(uname, shared);
        if (pin_ && pin_->count(uname))
          slv.add(shared == ctx.bv_val(pin_->at(uname), fs_.second));
      }
      slv.add(ctx.bv_const((fs_.first + "__" + tag).c_str(), fs_.second) ==
              shared);
    }
  }

  // The public background of a model: active values of every non-eph input
  // (shared p variables only), as "<param>=[..]" lists.
  string describe_p(const z3::model &m, size_t perInput = 16) {
    std::ostringstream o;
    for (auto &in : cfg_.inputs) {
      if (in.eph)
        continue;
      vector<Slot> sl = in.slots();
      o << " " << in.param << "=[";
      for (size_t k = 0; k < sl.size() && k < perInput; k++) {
        auto it = shared_.find("p_" + in.key() + "_" + to_string(sl[k].off));
        o << (k ? ", " : "");
        if (it == shared_.end())
          o << "s"; // the swept secret coefficient
        else
          o << signed_val(eval_u(m, it->second), 8 * sl[k].bytes,
                          sl[k].bytes > 1);
      }
      if (sl.size() > perInput)
        o << ", ... +" << sl.size() - perInput;
      o << "]";
    }
    return o.str();
  }

  // Values of the shared public variables in model m (to pin p later).
  Pin snapshot_p(const z3::model &m) {
    Pin pin;
    for (auto &kv : shared_)
      pin[kv.first] = eval_u(m, kv.second);
    return pin;
  }

  // Binds every active input of copy `tag`. The swept secret word is the
  // constant secret value; ephemeral buffers use variables prefixed by
  // ephKey (one set per copy in the ineffective eph query), everything else
  // the shared public variables p_<key>_<offset>. A scalar_ptr is its
  // init_value.
  void bind_inputs(const PreparedTrace &P, const string &tag, long sval,
                   const string &ephKey = "") {
    for (auto &in : cfg_.inputs) {
      if (in.active == 0)
        continue;
      if (!in.scalar && !P.inArray.count(in.region))
        continue; // non-secret scalar_ptr kept at the driver's value
      string prefix = (in.eph && !ephKey.empty()) ? ephKey + "_" : "p_";
      vector<z3::expr> bytes, weighted;
      bool secretInBuf = false;
      for (const Slot &s : in.slots()) {
        bool isSecret = in.secret && s.off == cfg_.secretByteOff();
        z3::expr v = ctx.bv_val(0, 8 * s.bytes);
        if (isSecret) {
          v = ctx.bv_val(cfg_.secretBits(sval), 8 * s.bytes);
          secretInBuf = true;
        } else if (in.fixedInit) {
          uint64_t w = 0;
          for (unsigned j = 0; j < s.bytes; j++)
            if (s.off + j < 8)
              w |= ((in.initValue >> (8 * (s.off + j))) & 0xFF) << (8 * j);
          v = ctx.bv_val(w, 8 * s.bytes);
        } else {
          v = input_var(prefix + in.key() + "_" + to_string(s.off), in, s);
          if (s.bytes == COEFF_BYTES)
            weighted.push_back(v);
        }
        for (unsigned j = 0; j < s.bytes; j++)
          bytes.push_back(s.bytes == 1 ? v : v.extract(8 * j + 7, 8 * j));
      }
      if (!in.fixedInit)
        weight_constraint(prefix + in.key(), in, weighted, secretInBuf);
      if (in.scalar) {
        auto nd = P.nondetScalar.find(in.param);
        if (nd == P.nondetScalar.end())
          continue; // folded to a constant in this trace
        z3::expr v = ctx.bv_const((nd->second.first + "__" + tag).c_str(),
                                  nd->second.second);
        // Little-endian bytes, as the harness writes them.
        for (uint64_t i = 0; i < bytes.size(); i++)
          slv.add(v.extract((unsigned)(8 * i + 7), (unsigned)(8 * i)) ==
                  bytes[i]);
        continue;
      }
      if (P.compiled) {
        // Byte symbols of the compiled trace; a byte no output depends on
        // has none.
        for (uint64_t i = 0; i < bytes.size(); i++) {
          string cell = cell_name(P.inArray.at(in.region), in.start + i);
          if (P.symbols.count(cell))
            slv.add(ctx.bv_const((cell + "__" + tag).c_str(), 8) == bytes[i]);
        }
        continue;
      }
      z3::expr arr = mem(P.inArray.at(in.region) + "__" + tag);
      for (uint64_t i = 0; i < bytes.size(); i++)
        slv.add(z3::select(arr, ctx.bv_val((uint64_t)(in.start + i), 64)) ==
                bytes[i]);
    }
  }

  z3::expr out_byte(const PreparedTrace &P, const string &tag,
                    const OutputBuf &o, uint64_t pos) {
    if (P.compiled) {
      // The faulty copy's names carry _faulty, the correct one's _correct.
      bool faulty = P.symbols.count(out_byte_name(o, pos, true)) > 0;
      return ctx.bv_const((out_byte_name(o, pos, faulty) + "__" + tag).c_str(),
                          8);
    }
    auto sc = P.scalarFinal.find(o.region);
    if (sc != P.scalarFinal.end()) {
      if (8 * (pos + 1) > sc->second.second)
        return ctx.bv_val(0, 8); // narrower register than the witness says
      z3::expr v = ctx.bv_const((sc->second.first + "__" + tag).c_str(),
                                sc->second.second);
      return sc->second.second == 8
                 ? v
                 : v.extract((unsigned)(8 * pos + 7), (unsigned)(8 * pos));
    }
    return z3::select(mem(P.finalMem + "__" + tag),
                      ctx.bv_val((uint64_t)(o.start + pos), 64));
  }

  // Output word `w` (little-endian, o.wordSize bytes).
  z3::expr out_word(const PreparedTrace &P, const string &tag,
                    const OutputBuf &o, uint64_t w) {
    z3::expr v = out_byte(P, tag, o, w * o.wordSize);
    for (unsigned j = 1; j < o.wordSize; j++)
      v = z3::concat(out_byte(P, tag, o, w * o.wordSize + j), v);
    return v;
  }

  // Width of a correction delta for o.
  static unsigned delta_bits(const OutputBuf &o) {
    return o.modSub ? 34 : 8 * o.wordSize;
  }

  // Delta(s, p) at output word w, as compute_delta() in
  // ineffective_dilithium.py: words decoded unsigned (1 byte) or signed (2/4),
  // then xor or (y1 - y2) mod modulus.
  z3::expr delta(const PreparedTrace &C, const string &ct,
                 const PreparedTrace &F, const string &ft, const OutputBuf &o,
                 uint64_t w) {
    z3::expr a = out_word(C, ct, o, w), b = out_word(F, ft, o, w);
    if (!o.modSub)
      return a ^ b;
    unsigned ext = 34 - 8 * o.wordSize;
    z3::expr ea = o.wordSize == 1 ? z3::zext(a, ext) : z3::sext(a, ext);
    z3::expr eb = o.wordSize == 1 ? z3::zext(b, ext) : z3::sext(b, ext);
    return z3::smod(ea - eb, ctx.bv_val((uint64_t)cfg_.modulus, 34));
  }

  static uint64_t eval_u(const z3::model &m, const z3::expr &e) {
    return m.eval(e, true).get_numeral_uint64();
  }
  // Two's-complement reading of an n-bit value when isSigned.
  static long long signed_val(uint64_t v, unsigned bits, bool isSigned) {
    if (!isSigned || bits >= 64 || !(v >> (bits - 1) & 1))
      return (long long)v;
    return (long long)v - (long long)(1ULL << bits);
  }

private:
  z3::sort memSort_;
  const FuncConfig &cfg_;
  Budget &budget_;
  const Pin *pin_;
  map<string, z3::expr> vars_;   // every input variable of this instance
  map<string, z3::expr> shared_; // the public p_*/u_* ones
  set<string> weighted_;         // buffers whose weight is constrained

  z3::expr mem(const string &name) {
    return ctx.constant(name.c_str(), memSort_);
  }

  // A fresh input variable, constrained to the domain the simulation's
  // sample_for_distribution() draws this slot from.
  z3::expr input_var(const string &name, const InputBuf &in, const Slot &s) {
    auto it = vars_.find(name);
    if (it != vars_.end())
      return it->second;
    unsigned bits = 8 * s.bytes;
    z3::expr v = ctx.bv_const(name.c_str(), bits);
    if (s.bytes == COEFF_BYTES && in.dist.coeffShaped()) {
      slv.add(z3::sge(v, ctx.bv_val((int)in.dist.lo, 32)) &&
              z3::sle(v, ctx.bv_val((int)in.dist.hi, 32)));
    } else if (s.bytes == 1 && in.dist.kind == Dist::Unknown &&
               cfg_.bgFieldMod < 256) {
      slv.add(z3::ult(v, ctx.bv_val((unsigned)cfg_.bgFieldMod, 8)));
    }
    if (starts_with(name, "p_")) {
      shared_.emplace(name, v);
      if (pin_) {
        auto p = pin_->find(name);
        if (p != pin_->end())
          slv.add(v == ctx.bv_val(p->second, bits));
      }
    }
    vars_.emplace(name, v);
    return v;
  }

  // The global weight of a challenge (_sample_challenge: exactly
  // min(TAU, n) nonzero coefficients) or hint (_sample_hint: at most
  // min(OMEGA, n) ones) buffer, over its free coefficients. The swept secret
  // coefficient overrides one sampled value, so with it in the buffer the
  // others carry the budget or one less.
  void weight_constraint(const string &bufKey, const InputBuf &in,
                         const vector<z3::expr> &coeffs, bool secretInBuf) {
    if (in.dist.kind != Dist::Challenge && in.dist.kind != Dist::Hint)
      return;
    if (coeffs.empty() || !weighted_.insert(bufKey).second)
      return;
    long budget = std::min<long>(in.dist.weight, (long)in.coeffs());
    z3::expr cnt = ctx.bv_val(0, 16);
    for (auto &c : coeffs)
      cnt = cnt + z3::ite(c != ctx.bv_val(0, 32), ctx.bv_val(1, 16),
                          ctx.bv_val(0, 16));
    z3::expr hi = ctx.bv_val((unsigned)budget, 16);
    if (in.dist.kind == Dist::Hint)
      slv.add(z3::ule(cnt, hi));
    else if (secretInBuf)
      slv.add(z3::ule(cnt, hi) &&
              z3::uge(cnt, ctx.bv_val((unsigned)std::max(0L, budget - 1), 16)));
    else
      slv.add(cnt == hi);
  }
};

inline const char *res_str(z3::check_result r) {
  return r == z3::sat ? "SAT" : r == z3::unsat ? "UNSAT" : "UNKNOWN";
}

// =====================================================================
// Command line + per-function driver shared by both queries
// =====================================================================

struct Options {
  string fn;
  string testDir = "../../tests_dilithium";
  string dilithiumJson = "../../../../test_qemu/dilithium.json";
  ConfigOverrides ov;
  string faultFilter;
  long long positions = -1;
  unsigned jobs = 16;
  unsigned timeoutMs = 30000;   // per solver check
  // Per faulty trace, 0 = unlimited. A hard stop: once spent, no further
  // solver instance is built and every open position is reported UNKNOWN.
  unsigned faultTimeoutS = 1800;
  bool verbose = false;
};

inline string usage(const string &prog) {
  return "Usage: " + prog +
         " <func_name> [--secret-buf NAME]\n"
         "       [--secret-pos POS (byte; a coefficient-shaped secret\n"
         "                          overrides the whole int32 containing it)]\n"
         "       [--field-mod N (max swept secret values, default 256)]\n"
         "       [--out-buf NAME|all] [--out-word-size 1|2|4]\n"
         "       [--diff-mode xor|mod-sub] [--modulus N (default 8380417)]\n"
         "       [--dilithium-mode 2|3|5 (default: from the name, else 2)]\n"
         "       [--fault SUBSTR] [--positions N] [--jobs N]\n"
         "       [--timeout MS (per check, default 30000)]\n"
         "       [--fault-timeout S (per faulty trace, default 1800, 0 = none)]\n"
         "       [--test-dir DIR] [--dilithium-json PATH] [--verbose]\n"
         "  secret-buf / eph_secret / fixed-scalars come from dilithium.json,\n"
         "  layout from <test-dir>/<fn>/qemu_witness.json and "
         "active_lengths.json\n";
}

inline Options parse_options(int argc, char **argv) {
  if (argc < 2 || string(argv[1]).rfind("-", 0) == 0)
    throw runtime_error(usage(argv[0]));
  Options o;
  o.fn = argv[1];
  for (int i = 2; i < argc; i++) {
    string a = argv[i];
    auto val = [&]() -> string {
      if (i + 1 >= argc)
        throw runtime_error("missing value for " + a);
      return argv[++i];
    };
    if (a == "--secret-buf")
      o.ov.secretBuf = val();
    else if (a == "--secret-pos")
      o.ov.secretPos = std::stoull(val());
    else if (a == "--field-mod")
      o.ov.fieldMod = std::stol(val());
    else if (a == "--out-buf")
      o.ov.outBuf = val();
    else if (a == "--out-word-size")
      o.ov.outWordSize = (unsigned)std::stoul(val());
    else if (a == "--diff-mode")
      o.ov.diffMode = val();
    else if (a == "--modulus")
      o.ov.modulus = std::stol(val());
    else if (a == "--dilithium-mode")
      o.ov.dilithiumMode = std::stoi(val());
    else if (a == "--fault")
      o.faultFilter = val();
    else if (a == "--positions")
      o.positions = std::stoll(val());
    else if (a == "--jobs")
      o.jobs = (unsigned)std::stoul(val());
    else if (a == "--timeout")
      o.timeoutMs = (unsigned)std::stoul(val());
    else if (a == "--fault-timeout")
      o.faultTimeoutS = (unsigned)std::stoul(val());
    else if (a == "--test-dir")
      o.testDir = val();
    else if (a == "--dilithium-json")
      o.dilithiumJson = val();
    else if (a == "--verbose")
      o.verbose = true;
    else
      throw runtime_error("unrecognized argument: " + a + "\n" +
                          usage(argv[0]));
  }
  if (o.ov.fieldMod < 2)
    throw runtime_error("--field-mod must be >= 2");
  if (o.ov.outWordSize && o.ov.outWordSize != 1 && o.ov.outWordSize != 2 &&
      o.ov.outWordSize != 4)
    throw runtime_error("--out-word-size must be 1, 2 or 4");
  if (!o.ov.diffMode.empty() && o.ov.diffMode != "xor" &&
      o.ov.diffMode != "mod-sub")
    throw runtime_error("--diff-mode must be xor or mod-sub");
  if (o.ov.modulus < 2 || o.ov.modulus >= (1L << 32))
    throw runtime_error("--modulus must be in [2, 2^32)");
  if (o.ov.dilithiumMode && o.ov.dilithiumMode != 2 &&
      o.ov.dilithiumMode != 3 && o.ov.dilithiumMode != 5)
    throw runtime_error("--dilithium-mode must be 2, 3 or 5");
  if (o.jobs == 0)
    o.jobs = 1;
  return o;
}

struct FaultJob {
  string path; // faulty .smt2
  string stem; // e.g. loopOrFuncSkip/<fn>_fnSkip_<callee>_line7
  PreparedTrace trace;
};

struct FunctionSetup {
  Options opts;
  string fnDir;
  FuncConfig cfg;
  TraceLayout layout; // of the correct trace
  PreparedTrace correct;
  vector<string> faultyPaths;
  const vector<OutputBuf> &outputs() const { return cfg.outputs; }
};

inline FunctionSetup load_function(const Options &opts) {
  FunctionSetup S;
  S.opts = opts;
  S.fnDir = (fs::path(opts.testDir) / opts.fn).string();
  string correctPath = (fs::path(S.fnDir) / (opts.fn + ".smt2")).string();
  string witnessPath = (fs::path(S.fnDir) / "qemu_witness.json").string();
  string activePath = (fs::path(S.fnDir) / "active_lengths.json").string();

  std::cout << "[i] function:       " << opts.fn << "\n"
            << "[i] correct trace:  " << correctPath << "\n"
            << "[i] dilithium.json: " << opts.dilithiumJson << "\n"
            << "[i] witness:        " << witnessPath << "\n"
            << "[i] active lengths: " << activePath << "\n";

  string raw = read_file(correctPath);
  TraceLayout L = parse_trace_layout(raw);
  S.layout = L;
  S.cfg = resolve_config(opts.fn, opts.dilithiumJson, witnessPath, activePath, L,
                         opts.ov);
  print_config(S.cfg, std::cout);

  S.correct = prepare_trace(raw, L, S.cfg, false);
  compile_trace(S.correct, S.cfg, false);
  for (auto &l : S.correct.log)
    std::cout << "[trace] " << l << "\n";

  // Faulty traces: every .smt2 under the fault-category directories
  // (recursively), skipping whole-program gated builds -- the same set
  // run_combined_unicorn.sh discovers as faulty ELFs.
  static const vector<string> cats = {"loopOrFuncSkip", "binOpFault",
                                      "loadStoreSkip"};
  for (auto &c : cats) {
    fs::path d = fs::path(S.fnDir) / c;
    if (!fs::is_directory(d))
      continue;
    for (auto &e : fs::recursive_directory_iterator(d)) {
      string p = e.path().string();
      if (!e.is_regular_file() || e.path().extension() != ".smt2" ||
          p.find("full_dilithium_gated") != string::npos)
        continue;
      if (!opts.faultFilter.empty() &&
          p.find(opts.faultFilter) == string::npos)
        continue;
      S.faultyPaths.push_back(p);
    }
  }
  std::sort(S.faultyPaths.begin(), S.faultyPaths.end());
  if (S.faultyPaths.empty())
    throw runtime_error("no faulty .smt2 traces found under " + S.fnDir +
                        "/{loopOrFuncSkip,binOpFault,loadStoreSkip}");
  std::cout << "[i] faulty traces:  " << S.faultyPaths.size() << "\n";
  for (auto &p : S.faultyPaths)
    std::cout << "      - " << fs::relative(p, S.fnDir).string() << "\n";
  return S;
}

inline FaultJob load_fault(const FunctionSetup &S, const string &path) {
  FaultJob J;
  J.path = path;
  string rel = fs::relative(path, S.fnDir).string();
  J.stem = rel.substr(0, rel.size() - 5); // drop .smt2
  string raw = read_file(path);
  TraceLayout Lf = parse_trace_layout(raw);
  check_layouts_match(S.layout, Lf);
  J.trace = prepare_trace(raw, Lf, S.cfg, true);
  compile_trace(J.trace, S.cfg, true);
  return J;
}

// True if output word w of o is provably unaffected by the fault: every
// byte compiles to the same expression over the inputs in both traces
// (so it is ineffective for every s and p, with Delta = 0).
inline bool word_unaffected(const FunctionSetup &S, const FaultJob &J,
                            const OutputBuf &o, uint64_t w) {
  if (!S.correct.compiled || !J.trace.compiled)
    return false;
  auto c = S.correct.outHash.find(o.region);
  auto f = J.trace.outHash.find(o.region);
  if (c == S.correct.outHash.end() || f == J.trace.outHash.end())
    return false;
  for (uint64_t b = w * o.wordSize; b < (w + 1) * o.wordSize; b++)
    if (b >= c->second.size() || b >= f->second.size() ||
        c->second[b] != f->second[b])
      return false;
  return true;
}

// Number of output words analysed -- as early_stop_sweep_unicorn.py: the
// output buffer's whole length in words, unless capped by --positions.
inline uint64_t num_positions(const FunctionSetup &S, const OutputBuf &o) {
  uint64_t n = o.words();
  if (S.opts.positions >= 0)
    n = std::min<uint64_t>(n, (uint64_t)S.opts.positions);
  return n;
}

// <fnDir>/<fault stem>[_<out>]/<name> -- next to the simulation's
// test_result.txt for the same fault.
inline string result_path(const FunctionSetup &S, const FaultJob &J,
                          const OutputBuf &o, const string &name) {
  string dir = J.stem;
  if (S.cfg.outputs.size() > 1)
    dir += "_" + o.param;
  fs::path d = fs::path(S.fnDir) / dir;
  fs::create_directories(d);
  return (d / name).string();
}

} // namespace dilithium_smt

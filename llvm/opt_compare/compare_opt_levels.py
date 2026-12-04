#!/usr/bin/env python3
"""
compare_opt_levels.py

Compare the LLVM-IR fault study across optimisation levels (O0 / Os / O3) of
the Dilithium-LLVM framework, on the taint-analysis results (taintResults*/).

Only functions that are AVAILABLE at all three levels are compared -- i.e. the
intersection of the per-function fault-output directories

    tests_dilithium/        (O0 baseline)
    tests_dilithium_Os/
    tests_dilithium_O3/

This automatically drops (a) the ~70 O0-only leaf functions that O3/Os inlined
into their callers and so are no longer distinct targets, and (b) the big
whole-program blobs (main, signature_internal, keypair, ...) that were trimmed
from O3/Os to fit on disk. For each surviving function and level we read the
taint JSON (taintResults<suffix>/<func>.json), which lists every
secret-tainted IR instruction keyed by index, with its {type, callee}.

Metrics per (function, level):
  - total      : number of secret-tainted IR instructions
  - faultable  : tainted instructions run_faults.sh actually sweeps
                 (type in {CallInst, BinOp, StoreInst, LoadInst})
  - per-type   : count of tainted instructions of each IR type

Outputs (next to this script):
  - opt_compare.csv  : tidy table, one row per (function, level)
  - opt_compare.png  : (A) tainted instructions per function x level,
                       (B) aggregate tainted-instruction type mix per level
"""

import json
import os

import matplotlib

matplotlib.use("Agg")
import matplotlib.colors as mcolors
import matplotlib.patches as mpatches
import matplotlib.pyplot as plt
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
LLVM_ROOT = os.path.dirname(HERE)  # Dilithium-LLVM/llvm

# (level label, tests_dilithium dir suffix, taintResults dir suffix)
LEVELS = [
    ("O0", "", ""),
    ("Os", "_Os", "_Os"),
    ("O3", "_O3", "_O3"),
]

# Validated categorical palette (dataviz skill, first three slots -- pass
# all-pairs CVD in both modes). Fixed order: O0, Os, O3.
LEVEL_COLOR = {"O0": "#257de0", "Os": "#f47230", "O3": "#00b894"}

TEXT_PRIMARY = "#191919"
TEXT_SECONDARY = "#666666"
GRID = "#e6e6e6"

# IR types run_faults.sh turns into fault trials.
FAULTABLE = {"CallInst", "BinOp", "StoreInst", "LoadInst"}

# Column/plot order for instruction types (most-faulted first).
TYPE_ORDER = [
    "BinOp", "CallInst", "LoadInst", "StoreInst", "GetElementPtrInst",
    "CastInst", "CmpInst", "PHINode", "BranchInst", "ReturnInst", "Other",
]

PREFIX = "pqcrystals_dilithium2_ref_"


def short(fn):
    """Trim the long reference prefix for plot labels."""
    return fn[len(PREFIX):] if fn.startswith(PREFIX) else fn


def fault_dirs(suffix):
    d = os.path.join(LLVM_ROOT, f"tests_dilithium{suffix}")
    if not os.path.isdir(d):
        return set()
    return {n for n in os.listdir(d) if os.path.isdir(os.path.join(d, n))}


def taint_path(func, suffix):
    return os.path.join(LLVM_ROOT, f"taintResults{suffix}", f"{func}.json")


def load_type_counts(func, suffix):
    """Return {type: count} for a function's tainted instructions, plus total."""
    path = taint_path(func, suffix)
    with open(path) as f:
        entries = json.load(f)
    counts = {}
    for _idx, rec in entries.items():
        t = rec.get("type", "Other")
        counts[t] = counts.get(t, 0) + 1
    return counts, len(entries)


# Fault-output subdirectories inside tests_dilithium<suffix>/<func>/, with the
# short labels used on the plot. Each .ll in these is one injected fault; the
# top-level <func>.ll (the un-faulted module) is NOT a fault and is not counted.
#   binOpFault     : BinaryOperator faults -- 4 models/site (undef,zero,opA,opB)
#   loadStoreSkip  : Load/Store skipped    -- 1/site
#   loopOrFuncSkip : call (fnSkip) or loop skipped -- 1/site
FAULT_SUBDIRS = ["binOpFault", "loadStoreSkip", "loopOrFuncSkip"]
FAULT_LABEL = {
    "binOpFault": "binOp\n(undef/zero/opA/opB)",
    "loadStoreSkip": "load/store\nskip",
    "loopOrFuncSkip": "function call\nskip",
}

import re as _re
_LINE_RE = _re.compile(r"_line(\d+)")


def count_faults(func, tsuf):
    """Count faulted .ll files for one function at one level, by subdir, plus
    the number of distinct faulted instructions (fault sites)."""
    base = os.path.join(LLVM_ROOT, f"tests_dilithium{tsuf}", func)
    out = {}
    sites = set()
    for sub in FAULT_SUBDIRS:
        d = os.path.join(base, sub)
        n = 0
        if os.path.isdir(d):
            for name in os.listdir(d):
                if name.endswith(".ll"):
                    n += 1
                    m = _LINE_RE.search(name)
                    if m:
                        sites.add((sub, m.group(1)))
        out[sub] = n
    out["total"] = sum(out[s] for s in FAULT_SUBDIRS)
    out["sites"] = len(sites)
    return out


# Presence of a baseline (O0) function at a given level. Two states only:
# a function that is a taint target counts as "swept" regardless of whether
# its fault output happens to be on disk (missing output is a space issue,
# not a semantic difference). "absent" means it is no longer a distinct
# taint target at all -- it was inlined into a caller.
ABSENT, SWEPT = 0, 1
STATE_NAME = {SWEPT: "swept", ABSENT: "absent (inlined away)"}
STATE_COLOR = {ABSENT: "#e0e0e0", SWEPT: "#008a17"}


def presence_state(func, qsuf):
    """swept (is a taint target at this level) vs absent (inlined away)."""
    return SWEPT if os.path.exists(taint_path(func, qsuf)) else ABSENT


def build_presence():
    """For every O0 taint target, its state at O0/Os/O3. Writes
    function_presence.csv and opt_presence.png."""
    universe = sorted(
        n[:-5] for n in os.listdir(os.path.join(LLVM_ROOT, "taintResults"))
        if n.endswith(".json")
    )
    mat = {}
    for fn in universe:
        mat[fn] = {lbl: presence_state(fn, qsuf)
                   for lbl, tsuf, qsuf in LEVELS}

    # ---- CSV ----
    import csv
    csv_path = os.path.join(HERE, "function_presence.csv")
    with open(csv_path, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["function"] + [lbl for lbl, _, _ in LEVELS]
                   + ["dropped_at"])
        for fn in universe:
            states = [mat[fn][lbl] for lbl, _, _ in LEVELS]
            dropped = [lbl for lbl, _, _ in LEVELS
                       if mat[fn][lbl] != SWEPT and lbl != "O0"]
            w.writerow([fn] + [STATE_NAME[s] for s in states]
                       + [",".join(dropped) if dropped else ""])
    print(f"[i] wrote {csv_path}")

    # ---- presence matrix plot ----
    labels_lvl = [lbl for lbl, _, _ in LEVELS]
    # Sort: fully-present first, then progressively dropped; name as tiebreak.
    order = sorted(
        universe,
        key=lambda fn: (-mat[fn]["O3"], -mat[fn]["Os"], -mat[fn]["O0"], fn),
    )
    Z = np.array([[mat[fn][lbl] for lbl in labels_lvl] for fn in order])
    N = len(order)

    cmap = mcolors.ListedColormap([STATE_COLOR[ABSENT], STATE_COLOR[SWEPT]])
    norm = mcolors.BoundaryNorm([-0.5, 0.5, 1.5], cmap.N)

    fig, ax = plt.subplots(figsize=(7.5, max(6, 0.16 * N)))
    ax.pcolormesh(np.arange(len(labels_lvl) + 1), np.arange(N + 1), Z,
                  cmap=cmap, norm=norm, edgecolors="white", linewidth=1.5)
    ax.set_xticks(np.arange(len(labels_lvl)) + 0.5)
    ax.set_xticklabels(labels_lvl, fontsize=10, color=TEXT_PRIMARY)
    ax.xaxis.tick_top()
    ax.set_yticks(np.arange(N) + 0.5)
    ax.set_yticklabels([short(fn) for fn in order], fontsize=6.3,
                       color=TEXT_PRIMARY)
    ax.invert_yaxis()
    ax.set_xlim(0, len(labels_lvl))
    ax.set_ylim(0, N)
    for s in ax.spines.values():
        s.set_visible(False)
    ax.tick_params(length=0)

    # counts per level for the title
    def cnt(lbl, st):
        return sum(1 for fn in universe if mat[fn][lbl] == st)
    sub = (f"O0 {cnt('O0', SWEPT)} swept   |   "
           f"Os {cnt('Os', SWEPT)} swept, {cnt('Os', ABSENT)} inlined away   |   "
           f"O3 {cnt('O3', SWEPT)} swept, {cnt('O3', ABSENT)} inlined away")
    ax.set_title(
        f"Function presence vs O0 baseline ({N} O0 taint targets)\n{sub}",
        fontsize=10, color=TEXT_PRIMARY, loc="left", pad=16)

    handles = [mpatches.Patch(color=STATE_COLOR[s], label=STATE_NAME[s])
               for s in (SWEPT, ABSENT)]
    ax.legend(handles=handles, fontsize=8, frameon=False, ncol=2,
              loc="upper left", bbox_to_anchor=(0, -0.01 / (0.16 * N)))

    fig.tight_layout()
    png_path = os.path.join(HERE, "opt_presence.png")
    fig.savefig(png_path, dpi=150, facecolor="white", bbox_inches="tight")
    print(f"[i] wrote {png_path}")


def main():
    # Available functions = intersection of the fault-output dirs at all levels.
    common = None
    for _label, tsuf, _ in LEVELS:
        fd = fault_dirs(tsuf)
        common = fd if common is None else (common & fd)
    usable = sorted(common)
    if not usable:
        raise SystemExit("No functions with fault output at all three levels.")
    print(f"[i] {len(usable)} functions with faults at all three levels")

    # ---- gather fault counts ----
    rows = []                                   # tidy CSV rows
    totals = {}                                 # (func, level) -> total faults
    cat_agg = {lbl: {s: 0 for s in FAULT_SUBDIRS} for lbl, _, _ in LEVELS}
    for fn in usable:
        for label, tsuf, _qsuf in LEVELS:
            fc = count_faults(fn, tsuf)
            totals[(fn, label)] = fc["total"]
            for s in FAULT_SUBDIRS:
                cat_agg[label][s] += fc[s]
            rows.append({
                "function": fn,
                "level": label,
                "total_faults": fc["total"],
                "fault_sites": fc["sites"],
                "binOpFault": fc["binOpFault"],
                "loadStoreSkip": fc["loadStoreSkip"],
                "loopOrFuncSkip": fc["loopOrFuncSkip"],
            })

    # ---- CSV ----
    import csv
    csv_path = os.path.join(HERE, "opt_compare.csv")
    fields = ["function", "level", "total_faults", "fault_sites",
              "binOpFault", "loadStoreSkip", "loopOrFuncSkip"]
    with open(csv_path, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        for r in rows:
            w.writerow(r)
    print(f"[i] wrote {csv_path}")

    # ---- plot ----
    # Sort functions by their largest count across levels (most faults on top).
    order = sorted(usable,
                   key=lambda fn: max(totals[(fn, l)] for l, _, _ in LEVELS),
                   reverse=True)
    labels = [short(fn) for fn in order]
    y = np.arange(len(order))
    n_lvl = len(LEVELS)
    bar_h = 0.8 / n_lvl

    fig, (axA, axB) = plt.subplots(
        1, 2, figsize=(15, max(6, 0.42 * len(order))),
        gridspec_kw={"width_ratios": [2.3, 1]},
    )

    # Panel A: faults per function x level (grouped hbar).
    for i, (label, _t, _q) in enumerate(LEVELS):
        vals = [totals[(fn, label)] for fn in order]
        vmax = max(vals) or 1
        offs = (i - (n_lvl - 1) / 2) * bar_h
        bars = axA.barh(y - offs, vals, height=bar_h * 0.92,
                        color=LEVEL_COLOR[label], label=label, zorder=3, edgecolor="black")
        # Relief rule: direct value labels (orange/aqua < 3:1 on white).
        for b, v in zip(bars, vals):
            if v > 0:
                axA.text(b.get_width() + vmax * 0.01,
                         b.get_y() + b.get_height() / 2, str(v),
                         va="center", ha="left", fontsize=7,
                         color=TEXT_SECONDARY)
    axA.set_yticks(y)
    axA.set_yticklabels(labels, fontsize=8, color=TEXT_PRIMARY)
    axA.invert_yaxis()
    axA.set_xlabel("injected faults (faulted .ll files)", fontsize=9,
                   color=TEXT_SECONDARY)
    axA.set_title("A  Faults per function, by optimisation level",
                  fontsize=10, color=TEXT_PRIMARY, loc="left", pad=10)
    axA.legend(title="opt level", fontsize=8, title_fontsize=8,
               frameon=False, loc="lower right")
    axA.xaxis.grid(True, color=GRID, zorder=0)
    axA.set_axisbelow(True)
    for s in ("top", "right", "left"):
        axA.spines[s].set_visible(False)
    axA.tick_params(length=0)

    # Panel B: aggregate faults by category per level (grouped bars).
    cats = FAULT_SUBDIRS
    x = np.arange(len(cats))
    bw = 0.8 / n_lvl
    for i, (label, _t, _q) in enumerate(LEVELS):
        vals = [cat_agg[label][c] for c in cats]
        offs = (i - (n_lvl - 1) / 2) * bw
        bars = axB.bar(x + offs, vals, width=bw * 0.92,
                       color=LEVEL_COLOR[label], label=label, zorder=3, edgecolor="black", linewidth=1.4)
        for b, v in zip(bars, vals):
            if v > 0:
                axB.text(b.get_x() + b.get_width() / 2, v, str(v),
                         va="bottom", ha="center", fontsize=7,
                         color=TEXT_SECONDARY)
    axB.set_xticks(x)
    axB.set_xticklabels([FAULT_LABEL[c] for c in cats], fontsize=8,
                        color=TEXT_PRIMARY)
    axB.set_ylabel(f"faults (sum over {len(order)} funcs)", fontsize=9,
                   color=TEXT_SECONDARY)
    axB.set_title("B  Faults by model, summed", fontsize=10,
                  color=TEXT_PRIMARY, loc="left", pad=10)
    axB.legend(title="opt level", fontsize=8, title_fontsize=8, frameon=False)
    axB.yaxis.grid(True, color=GRID, zorder=0)
    axB.set_axisbelow(True)
    for s in ("top", "right"):
        axB.spines[s].set_visible(False)
    axB.tick_params(length=0)

    fig.suptitle(
        "Dilithium-LLVM IR fault study: injected faults across optimisation "
        f"levels ({len(order)} functions available at O0, Os and O3)",
        fontsize=11.5, color=TEXT_PRIMARY, x=0.01, ha="left",
    )
    fig.tight_layout(rect=[0, 0, 1, 0.97])
    png_path = os.path.join(HERE, "opt_compare.png")
    fig.savefig(png_path, dpi=150, facecolor="white")
    print(f"[i] wrote {png_path}")

    # Presence vs O0 baseline: which functions dropped out at Os / O3.
    build_presence()


if __name__ == "__main__":
    main()

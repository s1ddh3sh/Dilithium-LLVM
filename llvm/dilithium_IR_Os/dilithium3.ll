; ModuleID = 'dilithium_composite'
source_filename = "dilithium_composite"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "thumbv7em-unknown-none-eabihf"

@.str = private unnamed_addr constant [14 x i8] c"test_dilitium\00", align 1, !dbg !0
@_impure_ptr = external dso_local local_unnamed_addr global ptr, align 4
@.str.1 = private unnamed_addr constant [21 x i8] c"Verification failed\0A\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [30 x i8] c"Signed message lengths wrong\0A\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [23 x i8] c"Message lengths wrong\0A\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [22 x i8] c"Messages don't match\0A\00", align 1, !dbg !22
@.str.5 = private unnamed_addr constant [28 x i8] c"Trivial forgeries possible\0A\00", align 1, !dbg !27
@.str.6 = private unnamed_addr constant [28 x i8] c"CRYPTO_PUBLICKEYBYTES = %d\0A\00", align 1, !dbg !32
@.str.7 = private unnamed_addr constant [28 x i8] c"CRYPTO_SECRETKEYBYTES = %d\0A\00", align 1, !dbg !34
@.str.8 = private unnamed_addr constant [19 x i8] c"CRYPTO_BYTES = %d\0A\00", align 1, !dbg !36
@randombytes.fd = internal unnamed_addr global i32 -1, align 4, !dbg !41
@.str.9 = private unnamed_addr constant [13 x i8] c"/dev/urandom\00", align 1, !dbg !59
@zetas = internal unnamed_addr constant [256 x i32] [i32 0, i32 25847, i32 -2608894, i32 -518909, i32 237124, i32 -777960, i32 -876248, i32 466468, i32 1826347, i32 2353451, i32 -359251, i32 -2091905, i32 3119733, i32 -2884855, i32 3111497, i32 2680103, i32 2725464, i32 1024112, i32 -1079900, i32 3585928, i32 -549488, i32 -1119584, i32 2619752, i32 -2108549, i32 -2118186, i32 -3859737, i32 -1399561, i32 -3277672, i32 1757237, i32 -19422, i32 4010497, i32 280005, i32 2706023, i32 95776, i32 3077325, i32 3530437, i32 -1661693, i32 -3592148, i32 -2537516, i32 3915439, i32 -3861115, i32 -3043716, i32 3574422, i32 -2867647, i32 3539968, i32 -300467, i32 2348700, i32 -539299, i32 -1699267, i32 -1643818, i32 3505694, i32 -3821735, i32 3507263, i32 -2140649, i32 -1600420, i32 3699596, i32 811944, i32 531354, i32 954230, i32 3881043, i32 3900724, i32 -2556880, i32 2071892, i32 -2797779, i32 -3930395, i32 -1528703, i32 -3677745, i32 -3041255, i32 -1452451, i32 3475950, i32 2176455, i32 -1585221, i32 -1257611, i32 1939314, i32 -4083598, i32 -1000202, i32 -3190144, i32 -3157330, i32 -3632928, i32 126922, i32 3412210, i32 -983419, i32 2147896, i32 2715295, i32 -2967645, i32 -3693493, i32 -411027, i32 -2477047, i32 -671102, i32 -1228525, i32 -22981, i32 -1308169, i32 -381987, i32 1349076, i32 1852771, i32 -1430430, i32 -3343383, i32 264944, i32 508951, i32 3097992, i32 44288, i32 -1100098, i32 904516, i32 3958618, i32 -3724342, i32 -8578, i32 1653064, i32 -3249728, i32 2389356, i32 -210977, i32 759969, i32 -1316856, i32 189548, i32 -3553272, i32 3159746, i32 -1851402, i32 -2409325, i32 -177440, i32 1315589, i32 1341330, i32 1285669, i32 -1584928, i32 -812732, i32 -1439742, i32 -3019102, i32 -3881060, i32 -3628969, i32 3839961, i32 2091667, i32 3407706, i32 2316500, i32 3817976, i32 -3342478, i32 2244091, i32 -2446433, i32 -3562462, i32 266997, i32 2434439, i32 -1235728, i32 3513181, i32 -3520352, i32 -3759364, i32 -1197226, i32 -3193378, i32 900702, i32 1859098, i32 909542, i32 819034, i32 495491, i32 -1613174, i32 -43260, i32 -522500, i32 -655327, i32 -3122442, i32 2031748, i32 3207046, i32 -3556995, i32 -525098, i32 -768622, i32 -3595838, i32 342297, i32 286988, i32 -2437823, i32 4108315, i32 3437287, i32 -3342277, i32 1735879, i32 203044, i32 2842341, i32 2691481, i32 -2590150, i32 1265009, i32 4055324, i32 1247620, i32 2486353, i32 1595974, i32 -3767016, i32 1250494, i32 2635921, i32 -3548272, i32 -2994039, i32 1869119, i32 1903435, i32 -1050970, i32 -1333058, i32 1237275, i32 -3318210, i32 -1430225, i32 -451100, i32 1312455, i32 3306115, i32 -1962642, i32 -1279661, i32 1917081, i32 -2546312, i32 -1374803, i32 1500165, i32 777191, i32 2235880, i32 3406031, i32 -542412, i32 -2831860, i32 -1671176, i32 -1846953, i32 -2584293, i32 -3724270, i32 594136, i32 -3776993, i32 -2013608, i32 2432395, i32 2454455, i32 -164721, i32 1957272, i32 3369112, i32 185531, i32 -1207385, i32 -3183426, i32 162844, i32 1616392, i32 3014001, i32 810149, i32 1652634, i32 -3694233, i32 -1799107, i32 -3038916, i32 3523897, i32 3866901, i32 269760, i32 2213111, i32 -975884, i32 1717735, i32 472078, i32 -426683, i32 1723600, i32 -1803090, i32 1910376, i32 -1667432, i32 -1104333, i32 -260646, i32 -3833893, i32 -2939036, i32 -2235985, i32 -420899, i32 -2286327, i32 183443, i32 -976891, i32 1612842, i32 -3545687, i32 -554416, i32 3919660, i32 -48306, i32 -1362209, i32 3937738, i32 1400424, i32 -846154, i32 1976782], align 4, !dbg !66
@pqcrystals_dilithium_fips202_ref_KeccakF_RoundConstants = dso_local local_unnamed_addr constant [24 x i64] [i64 1, i64 32898, i64 -9223372036854742902, i64 -9223372034707259392, i64 32907, i64 2147483649, i64 -9223372034707259263, i64 -9223372036854743031, i64 138, i64 136, i64 2147516425, i64 2147483658, i64 2147516555, i64 -9223372036854775669, i64 -9223372036854742903, i64 -9223372036854743037, i64 -9223372036854743038, i64 -9223372036854775680, i64 32778, i64 -9223372034707292150, i64 -9223372034707259263, i64 -9223372036854742912, i64 2147483649, i64 -9223372034707259384], align 8, !dbg !81

; Function Attrs: nounwind
define dso_local range(i32 -1, 1) i32 @main() local_unnamed_addr #0 !dbg !117 {
entry:
  %j = alloca i32, align 4
  %mlen = alloca i32, align 4
  %smlen = alloca i32, align 4
  %b = alloca i8, align 1
  %ctx = alloca [14 x i8], align 1
  %m = alloca [3368 x i8], align 1
  %m2 = alloca [3368 x i8], align 1
  %sm = alloca [3368 x i8], align 1
  %pk = alloca [1952 x i8], align 1
  %sk = alloca [4032 x i8], align 1
    #dbg_declare(ptr %ctx, !120, !DIExpression(), !122)
  call void @dilithium_memset(ptr %ctx, i8 0, i32 14), !dbg !122
    #dbg_declare(ptr %m, !123, !DIExpression(), !127)
    #dbg_declare(ptr %m2, !128, !DIExpression(), !129)
    #dbg_declare(ptr %sm, !130, !DIExpression(), !131)
    #dbg_declare(ptr %pk, !132, !DIExpression(), !136)
    #dbg_declare(ptr %sk, !137, !DIExpression(), !141)
  %call = call i32 (ptr, i32, ptr, ...) @snprintf(ptr noundef nonnull %ctx, i32 noundef 14, ptr noundef nonnull @.str) #9, !dbg !142
    #dbg_value(i32 0, !143, !DIExpression(), !144)
  br label %for.body, !dbg !145

for.cond:                                         ; preds = %do.end
  %inc53 = add nuw nsw i32 %i.05, 1, !dbg !147
    #dbg_value(i32 %inc53, !143, !DIExpression(), !144)
    #dbg_value(i32 %inc53, !143, !DIExpression(), !144)
  %exitcond7.not = icmp eq i32 %inc53, 10000, !dbg !149
  br i1 %exitcond7.not, label %for.end54, label %for.body, !dbg !145, !llvm.loop !150

for.body:                                         ; preds = %entry, %for.cond
  %i.05 = phi i32 [ 0, %entry ], [ %inc53, %for.cond ]
    #dbg_value(i32 %i.05, !143, !DIExpression(), !144)
  call void @randombytes(ptr noundef nonnull %m, i32 noundef 59) #10, !dbg !153
  %call4 = call i32 @pqcrystals_dilithium3_ref_keypair(ptr noundef nonnull %pk, ptr noundef nonnull %sk) #10, !dbg !155
    #dbg_value(ptr %smlen, !156, !DIExpression(DW_OP_deref), !144)
  %call9 = call i32 @pqcrystals_dilithium3_ref(ptr noundef nonnull %sm, ptr noundef nonnull %smlen, ptr noundef nonnull %m, i32 noundef 59, ptr noundef nonnull %ctx, i32 noundef 14, ptr noundef nonnull %sk) #10, !dbg !157
  %0 = load i32, ptr %smlen, align 4, !dbg !158
    #dbg_value(i32 %0, !156, !DIExpression(), !144)
    #dbg_value(ptr %mlen, !159, !DIExpression(DW_OP_deref), !144)
  %call14 = call i32 @pqcrystals_dilithium3_ref_open(ptr noundef nonnull %m2, ptr noundef nonnull %mlen, ptr noundef nonnull %sm, i32 noundef %0, ptr noundef nonnull %ctx, i32 noundef 14, ptr noundef nonnull %pk) #10, !dbg !160
    #dbg_value(i32 %call14, !161, !DIExpression(), !144)
  %tobool.not = icmp eq i32 %call14, 0, !dbg !162
  br i1 %tobool.not, label %if.end, label %if.then, !dbg !162

if.then:                                          ; preds = %for.body
  %1 = load ptr, ptr @_impure_ptr, align 4, !dbg !164
  %_stderr = getelementptr inbounds nuw i8, ptr %1, i32 12, !dbg !164
  %2 = load ptr, ptr %_stderr, align 4, !dbg !164
  %call15 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %2, ptr noundef nonnull @.str.1) #9, !dbg !166
  br label %return, !dbg !167

if.end:                                           ; preds = %for.body
    #dbg_value(i32 %0, !156, !DIExpression(), !144)
  %cmp16.not = icmp eq i32 %0, 3368, !dbg !168
  br i1 %cmp16.not, label %if.end20, label %if.then17, !dbg !168

if.then17:                                        ; preds = %if.end
  %3 = load ptr, ptr @_impure_ptr, align 4, !dbg !170
  %_stderr18 = getelementptr inbounds nuw i8, ptr %3, i32 12, !dbg !170
  %4 = load ptr, ptr %_stderr18, align 4, !dbg !170
  %call19 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.2) #9, !dbg !172
  br label %return, !dbg !173

if.end20:                                         ; preds = %if.end
  %5 = load i32, ptr %mlen, align 4, !dbg !174
    #dbg_value(i32 %5, !159, !DIExpression(), !144)
  %cmp21.not = icmp eq i32 %5, 59, !dbg !176
  br i1 %cmp21.not, label %for.body28, label %if.then22, !dbg !176

if.then22:                                        ; preds = %if.end20
  %6 = load ptr, ptr @_impure_ptr, align 4, !dbg !177
  %_stderr23 = getelementptr inbounds nuw i8, ptr %6, i32 12, !dbg !177
  %7 = load ptr, ptr %_stderr23, align 4, !dbg !177
  %call24 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.3) #9, !dbg !179
  br label %return, !dbg !180

for.body28:                                       ; preds = %if.end20, %for.inc
  %storemerge4 = phi i32 [ %inc, %for.inc ], [ 0, %if.end20 ]
    #dbg_value(i32 %storemerge4, !181, !DIExpression(), !144)
  %arrayidx = getelementptr inbounds nuw [3368 x i8], ptr %m2, i32 0, i32 %storemerge4, !dbg !182
  %8 = load i8, ptr %arrayidx, align 1, !dbg !182
  %arrayidx29 = getelementptr inbounds nuw [3368 x i8], ptr %m, i32 0, i32 %storemerge4, !dbg !187
  %9 = load i8, ptr %arrayidx29, align 1, !dbg !187
  %cmp31.not = icmp eq i8 %8, %9, !dbg !188
  br i1 %cmp31.not, label %for.inc, label %if.then33, !dbg !188

if.then33:                                        ; preds = %for.body28
  store i32 %storemerge4, ptr %j, align 4, !dbg !189
  %10 = load ptr, ptr @_impure_ptr, align 4, !dbg !190
  %_stderr34 = getelementptr inbounds nuw i8, ptr %10, i32 12, !dbg !190
  %11 = load ptr, ptr %_stderr34, align 4, !dbg !190
  %call35 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef nonnull @.str.4) #9, !dbg !192
  br label %return, !dbg !193

for.inc:                                          ; preds = %for.body28
  %inc = add nuw nsw i32 %storemerge4, 1, !dbg !194
    #dbg_value(i32 %inc, !181, !DIExpression(), !144)
  %exitcond.not = icmp eq i32 %inc, 59, !dbg !195
  br i1 %exitcond.not, label %for.end, label %for.body28, !dbg !196, !llvm.loop !197

for.end:                                          ; preds = %for.inc
  store i32 59, ptr %j, align 4, !dbg !189
    #dbg_value(ptr %j, !181, !DIExpression(DW_OP_deref), !144)
  call void @randombytes(ptr noundef nonnull %j, i32 noundef 4) #10, !dbg !199
  br label %do.body, !dbg !200

do.body:                                          ; preds = %do.body, %for.end
    #dbg_value(ptr %b, !201, !DIExpression(DW_OP_deref), !144)
  call void @randombytes(ptr noundef nonnull %b, i32 noundef 1) #10, !dbg !202
  %12 = load i8, ptr %b, align 1, !dbg !204
    #dbg_value(i8 %12, !201, !DIExpression(), !144)
  %tobool37.not = icmp eq i8 %12, 0, !dbg !205
  br i1 %tobool37.not, label %do.body, label %do.end, !dbg !206, !llvm.loop !207

do.end:                                           ; preds = %do.body
  %13 = load i32, ptr %j, align 4, !dbg !209
    #dbg_value(i32 %13, !181, !DIExpression(), !144)
  %rem = urem i32 %13, 3368, !dbg !210
  %arrayidx39 = getelementptr inbounds nuw [3368 x i8], ptr %sm, i32 0, i32 %rem, !dbg !211
  %14 = load i8, ptr %arrayidx39, align 1, !dbg !212
  %add = add i8 %14, %12, !dbg !212
  store i8 %add, ptr %arrayidx39, align 1, !dbg !212
    #dbg_value(i32 %0, !156, !DIExpression(), !144)
    #dbg_value(ptr %mlen, !159, !DIExpression(DW_OP_deref), !144)
  %call46 = call i32 @pqcrystals_dilithium3_ref_open(ptr noundef nonnull %m2, ptr noundef nonnull %mlen, ptr noundef nonnull %sm, i32 noundef 3368, ptr noundef nonnull %ctx, i32 noundef 14, ptr noundef nonnull %pk) #10, !dbg !213
    #dbg_value(i32 %call46, !161, !DIExpression(), !144)
  %tobool47.not = icmp eq i32 %call46, 0, !dbg !214
    #dbg_value(i32 %i.05, !143, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !144)
  br i1 %tobool47.not, label %if.then48, label %for.cond, !dbg !216

if.then48:                                        ; preds = %do.end
  %15 = load ptr, ptr @_impure_ptr, align 4, !dbg !217
  %_stderr49 = getelementptr inbounds nuw i8, ptr %15, i32 12, !dbg !217
  %16 = load ptr, ptr %_stderr49, align 4, !dbg !217
  %call50 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.5) #9, !dbg !219
  br label %return, !dbg !220

for.end54:                                        ; preds = %for.cond
  %call55 = call i32 (ptr, ...) @printf(ptr noundef nonnull @.str.6, i32 noundef 1952) #9, !dbg !221
  %call56 = call i32 (ptr, ...) @printf(ptr noundef nonnull @.str.7, i32 noundef 4032) #9, !dbg !222
  %call57 = call i32 (ptr, ...) @printf(ptr noundef nonnull @.str.8, i32 noundef 3309) #9, !dbg !223
  br label %return, !dbg !224

return:                                           ; preds = %for.end54, %if.then48, %if.then33, %if.then22, %if.then17, %if.then
  %retval.0 = phi i32 [ -1, %if.then ], [ -1, %if.then17 ], [ -1, %if.then22 ], [ -1, %if.then33 ], [ -1, %if.then48 ], [ 0, %for.end54 ], !dbg !144
  ret i32 %retval.0, !dbg !225
}

declare dso_local i32 @snprintf(ptr noundef, i32 noundef, ptr noundef, ...) local_unnamed_addr #1

declare dso_local i32 @fprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #1

declare dso_local i32 @printf(ptr noundef, ...) local_unnamed_addr #1

; Function Attrs: nounwind
define dso_local void @randombytes(ptr noundef %out, i32 noundef %outlen) local_unnamed_addr #0 !dbg !43 {
entry:
    #dbg_value(ptr %out, !226, !DIExpression(), !227)
    #dbg_value(i32 %outlen, !228, !DIExpression(), !227)
  %0 = load i32, ptr @randombytes.fd, align 4, !dbg !229
  %cmp10 = icmp eq i32 %0, -1, !dbg !230
  br i1 %cmp10, label %while.body, label %while.cond7.preheader, !dbg !231

while.cond7.preheader:                            ; preds = %while.body, %while.cond.backedge, %entry
  %cmp8.not11 = icmp eq i32 %outlen, 0
  br i1 %cmp8.not11, label %while.end21, label %while.cond7.outer.split, !dbg !232

while.body:                                       ; preds = %entry, %while.cond.backedge
  %call = tail call i32 (ptr, i32, ...) @open(ptr noundef nonnull @.str.9, i32 noundef 0) #9, !dbg !233
  store i32 %call, ptr @randombytes.fd, align 4, !dbg !235
  %cmp1 = icmp eq i32 %call, -1, !dbg !236
  br i1 %cmp1, label %land.lhs.true, label %while.cond7.preheader, !dbg !238

land.lhs.true:                                    ; preds = %while.body
  %call2 = tail call ptr @__errno() #9, !dbg !239
  %1 = load i32, ptr %call2, align 4, !dbg !239
  %cmp3 = icmp ne i32 %1, 4, !dbg !240
  %.pr = load i32, ptr @randombytes.fd, align 4
  %cmp4 = icmp eq i32 %.pr, -1
  %or.cond = select i1 %cmp3, i1 %cmp4, i1 false, !dbg !238
  br i1 %or.cond, label %if.then5, label %while.cond.backedge, !dbg !238

if.then5:                                         ; preds = %land.lhs.true
  tail call void @abort() #9, !dbg !241
  %.pre = load i32, ptr @randombytes.fd, align 4, !dbg !229
  br label %while.cond.backedge, !dbg !241

while.cond.backedge:                              ; preds = %if.then5, %land.lhs.true
  %2 = phi i32 [ %.pre, %if.then5 ], [ %.pr, %land.lhs.true ], !dbg !229
  %cmp = icmp eq i32 %2, -1, !dbg !230
  br i1 %cmp, label %while.body, label %while.cond7.preheader, !dbg !231, !llvm.loop !243

while.cond7:                                      ; preds = %while.cond7.outer.split, %land.lhs.true12
    #dbg_value(ptr %out.addr.0.ph13, !226, !DIExpression(), !227)
    #dbg_value(i32 %outlen.addr.0.ph12, !228, !DIExpression(), !227)
  %3 = load i32, ptr @randombytes.fd, align 4, !dbg !245
  %call10 = tail call i32 @read(i32 noundef %3, ptr noundef %out.addr.0.ph13, i32 noundef %outlen.addr.0.ph12) #9, !dbg !247
    #dbg_value(i32 %call10, !248, !DIExpression(), !227)
  %cmp11 = icmp eq i32 %call10, -1, !dbg !253
  br i1 %cmp11, label %land.lhs.true12, label %if.end20, !dbg !255

land.lhs.true12:                                  ; preds = %while.cond7
  %call13 = tail call ptr @__errno() #9, !dbg !256
  %4 = load i32, ptr %call13, align 4, !dbg !256
  %cmp14 = icmp eq i32 %4, 4, !dbg !257
  br i1 %cmp14, label %while.cond7, label %if.then18, !dbg !255, !llvm.loop !258

if.then18:                                        ; preds = %land.lhs.true12
  tail call void @abort() #9, !dbg !260
  br label %if.end20, !dbg !260

if.end20:                                         ; preds = %while.cond7, %if.then18
  %add.ptr = getelementptr inbounds i8, ptr %out.addr.0.ph13, i32 %call10, !dbg !262
    #dbg_value(ptr %add.ptr, !226, !DIExpression(), !227)
  %sub = sub i32 %outlen.addr.0.ph12, %call10, !dbg !263
    #dbg_value(i32 %sub, !228, !DIExpression(), !227)
  %cmp8.not = icmp eq i32 %sub, 0
  br i1 %cmp8.not, label %while.end21, label %while.cond7.outer.split, !dbg !232, !llvm.loop !258

while.cond7.outer.split:                          ; preds = %while.cond7.preheader, %if.end20
  %out.addr.0.ph13 = phi ptr [ %add.ptr, %if.end20 ], [ %out, %while.cond7.preheader ]
  %outlen.addr.0.ph12 = phi i32 [ %sub, %if.end20 ], [ %outlen, %while.cond7.preheader ]
  br label %while.cond7, !dbg !232

while.end21:                                      ; preds = %if.end20, %while.cond7.preheader
  ret void, !dbg !264
}

declare dso_local i32 @open(ptr noundef, i32 noundef, ...) local_unnamed_addr #1

declare dso_local ptr @__errno() local_unnamed_addr #1

declare dso_local void @abort() local_unnamed_addr #1

declare dso_local i32 @read(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nounwind
define dso_local noundef i32 @pqcrystals_dilithium3_ref_keypair(ptr nocapture noundef initializes((0, 32)) %pk, ptr nocapture noundef writeonly initializes((0, 64)) %sk) local_unnamed_addr #0 !dbg !265 {
entry:
  %seedbuf = alloca [128 x i8], align 1
  %tr = alloca [64 x i8], align 1
  %mat = alloca [6 x [5 x [256 x i32]]], align 4
  %s1 = alloca [5 x [256 x i32]], align 4
  %s1hat = alloca [5 x [256 x i32]], align 4
  %s2 = alloca [6 x [256 x i32]], align 4
  %t1 = alloca [6 x [256 x i32]], align 4
  %t0 = alloca [6 x [256 x i32]], align 4
    #dbg_value(ptr %pk, !269, !DIExpression(), !270)
    #dbg_value(ptr %sk, !271, !DIExpression(), !270)
    #dbg_declare(ptr %seedbuf, !272, !DIExpression(), !276)
    #dbg_declare(ptr %tr, !277, !DIExpression(), !281)
    #dbg_declare(ptr %mat, !282, !DIExpression(), !294)
    #dbg_declare(ptr %s1, !295, !DIExpression(), !296)
    #dbg_declare(ptr %s1hat, !297, !DIExpression(), !298)
    #dbg_declare(ptr %s2, !299, !DIExpression(), !302)
    #dbg_declare(ptr %t1, !303, !DIExpression(), !304)
    #dbg_declare(ptr %t0, !305, !DIExpression(), !306)
  call void @randombytes(ptr noundef nonnull %seedbuf, i32 noundef 32) #10, !dbg !307
  %arrayidx = getelementptr inbounds nuw i8, ptr %seedbuf, i32 32, !dbg !308
  store i8 6, ptr %arrayidx, align 1, !dbg !309
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 33, !dbg !310
  store i8 5, ptr %arrayidx1, align 1, !dbg !311
  call void @pqcrystals_dilithium_fips202_ref_shake256(ptr noundef nonnull %seedbuf, i32 noundef 128, ptr noundef nonnull %seedbuf, i32 noundef 34) #10, !dbg !312
    #dbg_value(ptr %seedbuf, !313, !DIExpression(), !270)
    #dbg_value(ptr %arrayidx, !316, !DIExpression(), !270)
  %add.ptr5 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 96, !dbg !317
    #dbg_value(ptr %add.ptr5, !318, !DIExpression(), !270)
  call void @pqcrystals_dilithium3_ref_polyvec_matrix_expand(ptr noundef nonnull %mat, ptr noundef nonnull %seedbuf) #10, !dbg !319
  call void @pqcrystals_dilithium3_ref_polyvecl_uniform_eta(ptr noundef nonnull %s1, ptr noundef nonnull %arrayidx, i16 noundef zeroext 0) #10, !dbg !320
  call void @pqcrystals_dilithium3_ref_polyveck_uniform_eta(ptr noundef nonnull %s2, ptr noundef nonnull %arrayidx, i16 noundef zeroext 5) #10, !dbg !321
  %call = call ptr @memcpy(ptr noundef nonnull %s1hat, ptr noundef nonnull %s1, i32 noundef 5120) #9, !dbg !322
  call void @pqcrystals_dilithium3_ref_polyvecl_ntt(ptr noundef nonnull %s1hat) #10, !dbg !323
  call void @pqcrystals_dilithium3_ref_polyvec_matrix_pointwise_montgomery(ptr noundef nonnull %t1, ptr noundef nonnull %mat, ptr noundef nonnull %s1hat) #10, !dbg !324
  call void @pqcrystals_dilithium3_ref_polyveck_reduce(ptr noundef nonnull %t1) #10, !dbg !325
  call void @pqcrystals_dilithium3_ref_polyveck_invntt_tomont(ptr noundef nonnull %t1) #10, !dbg !326
  call void @pqcrystals_dilithium3_ref_polyveck_add(ptr noundef nonnull %t1, ptr noundef nonnull %t1, ptr noundef nonnull %s2) #10, !dbg !327
  call void @pqcrystals_dilithium3_ref_polyveck_caddq(ptr noundef nonnull %t1) #10, !dbg !328
  call void @pqcrystals_dilithium3_ref_polyveck_power2round(ptr noundef nonnull %t1, ptr noundef nonnull %t0, ptr noundef nonnull %t1) #10, !dbg !329
  call void @pqcrystals_dilithium3_ref_pack_pk(ptr noundef %pk, ptr noundef nonnull %seedbuf, ptr noundef nonnull %t1) #10, !dbg !330
  call void @pqcrystals_dilithium_fips202_ref_shake256(ptr noundef nonnull %tr, i32 noundef 64, ptr noundef %pk, i32 noundef 1952) #10, !dbg !331
  call void @pqcrystals_dilithium3_ref_pack_sk(ptr noundef %sk, ptr noundef nonnull %seedbuf, ptr noundef nonnull %tr, ptr noundef nonnull %add.ptr5, ptr noundef nonnull %t0, ptr noundef nonnull %s1, ptr noundef nonnull %s2) #10, !dbg !332
  ret i32 0, !dbg !333
}

declare dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nounwind
define dso_local noundef i32 @pqcrystals_dilithium3_ref_signature_internal(ptr nocapture noundef %sig, ptr nocapture noundef writeonly %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %pre, i32 noundef %prelen, ptr nocapture noundef readonly %rnd, ptr nocapture noundef readonly %sk) local_unnamed_addr #0 !dbg !334 {
entry:
  %seedbuf = alloca [256 x i8], align 1
  %mat = alloca [6 x [5 x [256 x i32]]], align 4
  %s1 = alloca [5 x [256 x i32]], align 4
  %y = alloca [5 x [256 x i32]], align 4
  %z = alloca [5 x [256 x i32]], align 4
  %t0 = alloca [6 x [256 x i32]], align 4
  %s2 = alloca [6 x [256 x i32]], align 4
  %w1 = alloca [6 x [256 x i32]], align 4
  %w0 = alloca [6 x [256 x i32]], align 4
  %h = alloca [6 x [256 x i32]], align 4
  %cp = alloca [256 x i32], align 4
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %sig, !338, !DIExpression(), !339)
    #dbg_value(ptr %siglen, !340, !DIExpression(), !339)
    #dbg_value(ptr %m, !341, !DIExpression(), !339)
    #dbg_value(i32 %mlen, !342, !DIExpression(), !339)
    #dbg_value(ptr %pre, !343, !DIExpression(), !339)
    #dbg_value(i32 %prelen, !344, !DIExpression(), !339)
    #dbg_value(ptr %rnd, !345, !DIExpression(), !339)
    #dbg_value(ptr %sk, !346, !DIExpression(), !339)
    #dbg_declare(ptr %seedbuf, !347, !DIExpression(), !349)
    #dbg_value(i16 0, !350, !DIExpression(), !339)
    #dbg_declare(ptr %mat, !354, !DIExpression(), !355)
    #dbg_declare(ptr %s1, !356, !DIExpression(), !357)
    #dbg_declare(ptr %y, !358, !DIExpression(), !359)
    #dbg_declare(ptr %z, !360, !DIExpression(), !361)
    #dbg_declare(ptr %t0, !362, !DIExpression(), !363)
    #dbg_declare(ptr %s2, !364, !DIExpression(), !365)
    #dbg_declare(ptr %w1, !366, !DIExpression(), !367)
    #dbg_declare(ptr %w0, !368, !DIExpression(), !369)
    #dbg_declare(ptr %h, !370, !DIExpression(), !371)
    #dbg_declare(ptr %cp, !372, !DIExpression(), !373)
    #dbg_declare(ptr %state, !374, !DIExpression(), !380)
    #dbg_value(ptr %seedbuf, !381, !DIExpression(), !339)
  %add.ptr = getelementptr inbounds nuw i8, ptr %seedbuf, i32 32, !dbg !382
    #dbg_value(ptr %add.ptr, !383, !DIExpression(), !339)
  %add.ptr1 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 96, !dbg !384
    #dbg_value(ptr %add.ptr1, !385, !DIExpression(), !339)
  %add.ptr2 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 128, !dbg !386
    #dbg_value(ptr %add.ptr2, !387, !DIExpression(), !339)
  %add.ptr3 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 192, !dbg !388
    #dbg_value(ptr %add.ptr3, !389, !DIExpression(), !339)
  call void @pqcrystals_dilithium3_ref_unpack_sk(ptr noundef nonnull %seedbuf, ptr noundef nonnull %add.ptr, ptr noundef nonnull %add.ptr1, ptr noundef nonnull %t0, ptr noundef nonnull %s1, ptr noundef nonnull %s2, ptr noundef %sk) #10, !dbg !390
    #dbg_value(ptr %state, !391, !DIExpression(), !396)
    #dbg_value(ptr %state, !398, !DIExpression(), !403)
    #dbg_value(i32 0, !405, !DIExpression(), !403)
    #dbg_value(i32 0, !405, !DIExpression(), !403)
  store i64 0, ptr %state, align 8, !dbg !406
    #dbg_value(i32 1, !405, !DIExpression(), !403)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !409
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !406
    #dbg_value(i32 2, !405, !DIExpression(), !403)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !409
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !406
    #dbg_value(i32 3, !405, !DIExpression(), !403)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !409
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !406
    #dbg_value(i32 4, !405, !DIExpression(), !403)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !409
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !406
    #dbg_value(i32 5, !405, !DIExpression(), !403)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !409
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !406
    #dbg_value(i32 6, !405, !DIExpression(), !403)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !409
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !406
    #dbg_value(i32 7, !405, !DIExpression(), !403)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !409
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !406
    #dbg_value(i32 8, !405, !DIExpression(), !403)
  %arrayidx.8.i = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !409
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !406
    #dbg_value(i32 9, !405, !DIExpression(), !403)
  %arrayidx.9.i = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !409
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !406
    #dbg_value(i32 10, !405, !DIExpression(), !403)
  %arrayidx.10.i = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !409
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !406
    #dbg_value(i32 11, !405, !DIExpression(), !403)
  %arrayidx.11.i = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !409
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !406
    #dbg_value(i32 12, !405, !DIExpression(), !403)
  %arrayidx.12.i = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !409
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !406
    #dbg_value(i32 13, !405, !DIExpression(), !403)
  %arrayidx.13.i = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !409
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !406
    #dbg_value(i32 14, !405, !DIExpression(), !403)
  %arrayidx.14.i = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !409
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !406
    #dbg_value(i32 15, !405, !DIExpression(), !403)
  %arrayidx.15.i = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !409
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !406
    #dbg_value(i32 16, !405, !DIExpression(), !403)
  %arrayidx.16.i = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !409
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !406
    #dbg_value(i32 17, !405, !DIExpression(), !403)
  %arrayidx.17.i = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !409
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !406
    #dbg_value(i32 18, !405, !DIExpression(), !403)
  %arrayidx.18.i = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !409
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !406
    #dbg_value(i32 19, !405, !DIExpression(), !403)
  %arrayidx.19.i = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !409
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !406
    #dbg_value(i32 20, !405, !DIExpression(), !403)
  %arrayidx.20.i = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !409
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !406
    #dbg_value(i32 21, !405, !DIExpression(), !403)
  %arrayidx.21.i = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !409
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !406
    #dbg_value(i32 22, !405, !DIExpression(), !403)
  %arrayidx.22.i = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !409
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !406
    #dbg_value(i32 23, !405, !DIExpression(), !403)
  %arrayidx.23.i = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !409
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !406
    #dbg_value(i32 24, !405, !DIExpression(), !403)
  %arrayidx.24.i = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !409
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !406
    #dbg_value(i32 25, !405, !DIExpression(), !403)
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !410
  store i64 0, ptr %arrayidx.i, align 8, !dbg !411
    #dbg_value(ptr %state, !412, !DIExpression(), !416)
    #dbg_value(ptr %add.ptr, !418, !DIExpression(), !416)
    #dbg_value(i32 64, !419, !DIExpression(), !416)
  %call.i = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %add.ptr, i32 noundef 64) #10, !dbg !420
    #dbg_value(i32 %call.i, !421, !DIExpression(), !416)
  %conv1.i = zext i32 %call.i to i64, !dbg !422
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !423
    #dbg_value(ptr %state, !412, !DIExpression(), !424)
    #dbg_value(ptr %pre, !418, !DIExpression(), !424)
    #dbg_value(i32 %prelen, !419, !DIExpression(), !424)
  %call.i19 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i, i32 noundef 136, ptr noundef readonly %pre, i32 noundef %prelen) #10, !dbg !426
    #dbg_value(i32 %call.i19, !421, !DIExpression(), !424)
  %conv1.i20 = zext i32 %call.i19 to i64, !dbg !427
  store i64 %conv1.i20, ptr %arrayidx.i, align 8, !dbg !428
    #dbg_value(ptr %state, !412, !DIExpression(), !429)
    #dbg_value(ptr %m, !418, !DIExpression(), !429)
    #dbg_value(i32 %mlen, !419, !DIExpression(), !429)
  %call.i23 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i19, i32 noundef 136, ptr noundef readonly %m, i32 noundef %mlen) #10, !dbg !431
    #dbg_value(i32 %call.i23, !421, !DIExpression(), !429)
  %conv1.i24 = zext i32 %call.i23 to i64, !dbg !432
  store i64 %conv1.i24, ptr %arrayidx.i, align 8, !dbg !433
    #dbg_value(ptr %state, !434, !DIExpression(), !436)
    #dbg_value(ptr %state, !438, !DIExpression(), !442)
    #dbg_value(i32 %call.i23, !444, !DIExpression(), !442)
    #dbg_value(i32 136, !445, !DIExpression(), !442)
    #dbg_value(i8 31, !446, !DIExpression(), !442)
  %rem.i.i = shl i32 %call.i23, 3, !dbg !447
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !447
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !448
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !448
  %div3.i.i = lshr i32 %call.i23, 3, !dbg !449
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !450
  %0 = load i64, ptr %arrayidx.i.i, align 8, !dbg !451
  %xor.i.i = xor i64 %shl.i.i, %0, !dbg !451
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !451
  %1 = load i64, ptr %arrayidx.16.i, align 8, !dbg !452
  %xor3.i.i = xor i64 %1, -9223372036854775808, !dbg !452
  store i64 %xor3.i.i, ptr %arrayidx.16.i, align 8, !dbg !452
  store i64 136, ptr %arrayidx.i, align 8, !dbg !453
    #dbg_value(ptr %add.ptr2, !454, !DIExpression(), !458)
    #dbg_value(i32 64, !460, !DIExpression(), !458)
    #dbg_value(ptr %state, !461, !DIExpression(), !458)
  %call.i29 = call fastcc i32 @keccak_squeeze(ptr noundef nonnull %add.ptr2, i32 noundef 64, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !462
    #dbg_value(i32 %call.i29, !463, !DIExpression(), !458)
    #dbg_value(ptr %state, !391, !DIExpression(), !464)
    #dbg_value(ptr %state, !398, !DIExpression(), !466)
    #dbg_value(i32 0, !405, !DIExpression(), !466)
    #dbg_value(i32 0, !405, !DIExpression(), !466)
  store i64 0, ptr %state, align 8, !dbg !468
    #dbg_value(i32 1, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !468
    #dbg_value(i32 2, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !468
    #dbg_value(i32 3, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !468
    #dbg_value(i32 4, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !468
    #dbg_value(i32 5, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !468
    #dbg_value(i32 6, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !468
    #dbg_value(i32 7, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !468
    #dbg_value(i32 8, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !468
    #dbg_value(i32 9, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !468
    #dbg_value(i32 10, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !468
    #dbg_value(i32 11, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !468
    #dbg_value(i32 12, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !468
    #dbg_value(i32 13, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !468
    #dbg_value(i32 14, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !468
    #dbg_value(i32 15, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !468
    #dbg_value(i32 16, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !468
    #dbg_value(i32 17, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !468
    #dbg_value(i32 18, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !468
    #dbg_value(i32 19, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !468
    #dbg_value(i32 20, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !468
    #dbg_value(i32 21, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !468
    #dbg_value(i32 22, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !468
    #dbg_value(i32 23, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !468
    #dbg_value(i32 24, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !468
    #dbg_value(i32 25, !405, !DIExpression(), !466)
  store i64 0, ptr %arrayidx.i, align 8, !dbg !469
    #dbg_value(ptr %state, !412, !DIExpression(), !470)
    #dbg_value(ptr %add.ptr1, !418, !DIExpression(), !470)
    #dbg_value(i32 32, !419, !DIExpression(), !470)
  %call.i34 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %add.ptr1, i32 noundef 32) #10, !dbg !472
    #dbg_value(i32 %call.i34, !421, !DIExpression(), !470)
  %conv1.i35 = zext i32 %call.i34 to i64, !dbg !473
  store i64 %conv1.i35, ptr %arrayidx.i, align 8, !dbg !474
    #dbg_value(ptr %state, !412, !DIExpression(), !475)
    #dbg_value(ptr %rnd, !418, !DIExpression(), !475)
    #dbg_value(i32 32, !419, !DIExpression(), !475)
  %call.i38 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i34, i32 noundef 136, ptr noundef readonly %rnd, i32 noundef 32) #10, !dbg !477
    #dbg_value(i32 %call.i38, !421, !DIExpression(), !475)
  %conv1.i39 = zext i32 %call.i38 to i64, !dbg !478
  store i64 %conv1.i39, ptr %arrayidx.i, align 8, !dbg !479
    #dbg_value(ptr %state, !412, !DIExpression(), !480)
    #dbg_value(ptr %add.ptr2, !418, !DIExpression(), !480)
    #dbg_value(i32 64, !419, !DIExpression(), !480)
  %call.i42 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i38, i32 noundef 136, ptr noundef nonnull readonly %add.ptr2, i32 noundef 64) #10, !dbg !482
    #dbg_value(i32 %call.i42, !421, !DIExpression(), !480)
  %conv1.i43 = zext i32 %call.i42 to i64, !dbg !483
  store i64 %conv1.i43, ptr %arrayidx.i, align 8, !dbg !484
    #dbg_value(ptr %state, !434, !DIExpression(), !485)
    #dbg_value(ptr %state, !438, !DIExpression(), !487)
    #dbg_value(i32 %call.i42, !444, !DIExpression(), !487)
    #dbg_value(i32 136, !445, !DIExpression(), !487)
    #dbg_value(i8 31, !446, !DIExpression(), !487)
  %rem.i.i46 = shl i32 %call.i42, 3, !dbg !489
  %mul.i.i47 = and i32 %rem.i.i46, 56, !dbg !489
  %sh_prom.i.i48 = zext nneg i32 %mul.i.i47 to i64, !dbg !490
  %shl.i.i49 = shl nuw nsw i64 31, %sh_prom.i.i48, !dbg !490
  %div3.i.i50 = lshr i32 %call.i42, 3, !dbg !491
  %arrayidx.i.i51 = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i50, !dbg !492
  %2 = load i64, ptr %arrayidx.i.i51, align 8, !dbg !493
  %xor.i.i52 = xor i64 %shl.i.i49, %2, !dbg !493
  store i64 %xor.i.i52, ptr %arrayidx.i.i51, align 8, !dbg !493
  %3 = load i64, ptr %arrayidx.16.i, align 8, !dbg !494
  %xor3.i.i54 = xor i64 %3, -9223372036854775808, !dbg !494
  store i64 %xor3.i.i54, ptr %arrayidx.16.i, align 8, !dbg !494
  store i64 136, ptr %arrayidx.i, align 8, !dbg !495
    #dbg_value(ptr %add.ptr3, !454, !DIExpression(), !496)
    #dbg_value(i32 64, !460, !DIExpression(), !496)
    #dbg_value(ptr %state, !461, !DIExpression(), !496)
  %call.i57 = call fastcc i32 @keccak_squeeze(ptr noundef nonnull %add.ptr3, i32 noundef 64, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !498
    #dbg_value(i32 %call.i57, !463, !DIExpression(), !496)
  %conv1.i58 = zext i32 %call.i57 to i64, !dbg !499
  store i64 %conv1.i58, ptr %arrayidx.i, align 8, !dbg !500
  call void @pqcrystals_dilithium3_ref_polyvec_matrix_expand(ptr noundef nonnull %mat, ptr noundef nonnull %seedbuf) #10, !dbg !501
  call void @pqcrystals_dilithium3_ref_polyvecl_ntt(ptr noundef nonnull %s1) #10, !dbg !502
  call void @pqcrystals_dilithium3_ref_polyveck_ntt(ptr noundef nonnull %s2) #10, !dbg !503
  call void @pqcrystals_dilithium3_ref_polyveck_ntt(ptr noundef nonnull %t0) #10, !dbg !504
  br label %rej, !dbg !504

rej:                                              ; preds = %rej.backedge, %entry
  %nonce.0 = phi i16 [ 0, %entry ], [ %inc, %rej.backedge ], !dbg !339
    #dbg_value(i16 %nonce.0, !350, !DIExpression(), !339)
    #dbg_label(!505, !506)
  %inc = add i16 %nonce.0, 1, !dbg !507
    #dbg_value(i16 %inc, !350, !DIExpression(), !339)
  call void @pqcrystals_dilithium3_ref_polyvecl_uniform_gamma1(ptr noundef nonnull %y, ptr noundef nonnull %add.ptr3, i16 noundef zeroext %nonce.0) #10, !dbg !508
  %call = call ptr @memcpy(ptr noundef nonnull %z, ptr noundef nonnull %y, i32 noundef 5120) #9, !dbg !509
  call void @pqcrystals_dilithium3_ref_polyvecl_ntt(ptr noundef nonnull %z) #10, !dbg !510
  call void @pqcrystals_dilithium3_ref_polyvec_matrix_pointwise_montgomery(ptr noundef nonnull %w1, ptr noundef nonnull %mat, ptr noundef nonnull %z) #10, !dbg !511
  call void @pqcrystals_dilithium3_ref_polyveck_reduce(ptr noundef nonnull %w1) #10, !dbg !512
  call void @pqcrystals_dilithium3_ref_polyveck_invntt_tomont(ptr noundef nonnull %w1) #10, !dbg !513
  call void @pqcrystals_dilithium3_ref_polyveck_caddq(ptr noundef nonnull %w1) #10, !dbg !514
  call void @pqcrystals_dilithium3_ref_polyveck_decompose(ptr noundef nonnull %w1, ptr noundef nonnull %w0, ptr noundef nonnull %w1) #10, !dbg !515
  call void @pqcrystals_dilithium3_ref_polyveck_pack_w1(ptr noundef %sig, ptr noundef nonnull %w1) #10, !dbg !516
    #dbg_value(ptr %state, !391, !DIExpression(), !517)
    #dbg_value(ptr %state, !398, !DIExpression(), !519)
    #dbg_value(i32 0, !405, !DIExpression(), !519)
    #dbg_value(i32 0, !405, !DIExpression(), !519)
  store i64 0, ptr %state, align 8, !dbg !521
    #dbg_value(i32 1, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !521
    #dbg_value(i32 2, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !521
    #dbg_value(i32 3, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !521
    #dbg_value(i32 4, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !521
    #dbg_value(i32 5, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !521
    #dbg_value(i32 6, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !521
    #dbg_value(i32 7, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !521
    #dbg_value(i32 8, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !521
    #dbg_value(i32 9, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !521
    #dbg_value(i32 10, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !521
    #dbg_value(i32 11, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !521
    #dbg_value(i32 12, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !521
    #dbg_value(i32 13, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !521
    #dbg_value(i32 14, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !521
    #dbg_value(i32 15, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !521
    #dbg_value(i32 16, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !521
    #dbg_value(i32 17, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !521
    #dbg_value(i32 18, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !521
    #dbg_value(i32 19, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !521
    #dbg_value(i32 20, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !521
    #dbg_value(i32 21, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !521
    #dbg_value(i32 22, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !521
    #dbg_value(i32 23, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !521
    #dbg_value(i32 24, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !521
    #dbg_value(i32 25, !405, !DIExpression(), !519)
  store i64 0, ptr %arrayidx.i, align 8, !dbg !522
    #dbg_value(ptr %state, !412, !DIExpression(), !523)
    #dbg_value(ptr %add.ptr2, !418, !DIExpression(), !523)
    #dbg_value(i32 64, !419, !DIExpression(), !523)
  %call.i62 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %add.ptr2, i32 noundef 64) #10, !dbg !525
    #dbg_value(i32 %call.i62, !421, !DIExpression(), !523)
  %conv1.i63 = zext i32 %call.i62 to i64, !dbg !526
  store i64 %conv1.i63, ptr %arrayidx.i, align 8, !dbg !527
    #dbg_value(ptr %state, !412, !DIExpression(), !528)
    #dbg_value(ptr %sig, !418, !DIExpression(), !528)
    #dbg_value(i32 768, !419, !DIExpression(), !528)
  %call.i66 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i62, i32 noundef 136, ptr noundef readonly %sig, i32 noundef 768) #10, !dbg !530
    #dbg_value(i32 %call.i66, !421, !DIExpression(), !528)
  %conv1.i67 = zext i32 %call.i66 to i64, !dbg !531
  store i64 %conv1.i67, ptr %arrayidx.i, align 8, !dbg !532
    #dbg_value(ptr %state, !434, !DIExpression(), !533)
    #dbg_value(ptr %state, !438, !DIExpression(), !535)
    #dbg_value(i32 %call.i66, !444, !DIExpression(), !535)
    #dbg_value(i32 136, !445, !DIExpression(), !535)
    #dbg_value(i8 31, !446, !DIExpression(), !535)
  %rem.i.i70 = shl i32 %call.i66, 3, !dbg !537
  %mul.i.i71 = and i32 %rem.i.i70, 56, !dbg !537
  %sh_prom.i.i72 = zext nneg i32 %mul.i.i71 to i64, !dbg !538
  %shl.i.i73 = shl nuw nsw i64 31, %sh_prom.i.i72, !dbg !538
  %div3.i.i74 = lshr i32 %call.i66, 3, !dbg !539
  %arrayidx.i.i75 = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i74, !dbg !540
  %4 = load i64, ptr %arrayidx.i.i75, align 8, !dbg !541
  %xor.i.i76 = xor i64 %shl.i.i73, %4, !dbg !541
  store i64 %xor.i.i76, ptr %arrayidx.i.i75, align 8, !dbg !541
  %5 = load i64, ptr %arrayidx.16.i, align 8, !dbg !542
  %xor3.i.i78 = xor i64 %5, -9223372036854775808, !dbg !542
  store i64 %xor3.i.i78, ptr %arrayidx.16.i, align 8, !dbg !542
  store i64 136, ptr %arrayidx.i, align 8, !dbg !543
    #dbg_value(ptr %sig, !454, !DIExpression(), !544)
    #dbg_value(i32 48, !460, !DIExpression(), !544)
    #dbg_value(ptr %state, !461, !DIExpression(), !544)
  %call.i81 = call fastcc i32 @keccak_squeeze(ptr noundef %sig, i32 noundef 48, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !546
    #dbg_value(i32 %call.i81, !463, !DIExpression(), !544)
  %conv1.i82 = zext i32 %call.i81 to i64, !dbg !547
  store i64 %conv1.i82, ptr %arrayidx.i, align 8, !dbg !548
  call void @pqcrystals_dilithium3_ref_poly_challenge(ptr noundef nonnull %cp, ptr noundef %sig) #10, !dbg !549
    #dbg_value(ptr %cp, !550, !DIExpression(), !556)
  call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %cp) #10, !dbg !558
  call void @pqcrystals_dilithium3_ref_polyvecl_pointwise_poly_montgomery(ptr noundef nonnull %z, ptr noundef nonnull %cp, ptr noundef nonnull %s1) #10, !dbg !559
  call void @pqcrystals_dilithium3_ref_polyvecl_invntt_tomont(ptr noundef nonnull %z) #10, !dbg !560
  call void @pqcrystals_dilithium3_ref_polyvecl_add(ptr noundef nonnull %z, ptr noundef nonnull %z, ptr noundef nonnull %y) #10, !dbg !561
  call void @pqcrystals_dilithium3_ref_polyvecl_reduce(ptr noundef nonnull %z) #10, !dbg !562
  %call8 = call i32 @pqcrystals_dilithium3_ref_polyvecl_chknorm(ptr noundef nonnull %z, i32 noundef 524092) #10, !dbg !563
  %tobool.not = icmp eq i32 %call8, 0, !dbg !563
  br i1 %tobool.not, label %if.end, label %rej.backedge, !dbg !563

rej.backedge:                                     ; preds = %rej, %if.end, %if.end12, %if.end16
  br label %rej, !dbg !507

if.end:                                           ; preds = %rej
  call void @pqcrystals_dilithium3_ref_polyveck_pointwise_poly_montgomery(ptr noundef nonnull %h, ptr noundef nonnull %cp, ptr noundef nonnull %s2) #10, !dbg !565
  call void @pqcrystals_dilithium3_ref_polyveck_invntt_tomont(ptr noundef nonnull %h) #10, !dbg !566
  call void @pqcrystals_dilithium3_ref_polyveck_sub(ptr noundef nonnull %w0, ptr noundef nonnull %w0, ptr noundef nonnull %h) #10, !dbg !567
  call void @pqcrystals_dilithium3_ref_polyveck_reduce(ptr noundef nonnull %w0) #10, !dbg !568
  %call9 = call i32 @pqcrystals_dilithium3_ref_polyveck_chknorm(ptr noundef nonnull %w0, i32 noundef 261692) #10, !dbg !569
  %tobool10.not = icmp eq i32 %call9, 0, !dbg !569
  br i1 %tobool10.not, label %if.end12, label %rej.backedge, !dbg !569

if.end12:                                         ; preds = %if.end
  call void @pqcrystals_dilithium3_ref_polyveck_pointwise_poly_montgomery(ptr noundef nonnull %h, ptr noundef nonnull %cp, ptr noundef nonnull %t0) #10, !dbg !571
  call void @pqcrystals_dilithium3_ref_polyveck_invntt_tomont(ptr noundef nonnull %h) #10, !dbg !572
  call void @pqcrystals_dilithium3_ref_polyveck_reduce(ptr noundef nonnull %h) #10, !dbg !573
  %call13 = call i32 @pqcrystals_dilithium3_ref_polyveck_chknorm(ptr noundef nonnull %h, i32 noundef 261888) #10, !dbg !574
  %tobool14.not = icmp eq i32 %call13, 0, !dbg !574
  br i1 %tobool14.not, label %if.end16, label %rej.backedge, !dbg !574

if.end16:                                         ; preds = %if.end12
  call void @pqcrystals_dilithium3_ref_polyveck_add(ptr noundef nonnull %w0, ptr noundef nonnull %w0, ptr noundef nonnull %h) #10, !dbg !576
  %call17 = call i32 @pqcrystals_dilithium3_ref_polyveck_make_hint(ptr noundef nonnull %h, ptr noundef nonnull %w0, ptr noundef nonnull %w1) #10, !dbg !577
    #dbg_value(i32 %call17, !578, !DIExpression(), !339)
  %cmp = icmp ugt i32 %call17, 55, !dbg !579
  br i1 %cmp, label %rej.backedge, label %if.end19, !dbg !579

if.end19:                                         ; preds = %if.end16
  call void @pqcrystals_dilithium3_ref_pack_sig(ptr noundef %sig, ptr noundef %sig, ptr noundef nonnull %z, ptr noundef nonnull %h) #10, !dbg !581
  store i32 3309, ptr %siglen, align 4, !dbg !582
  ret i32 0, !dbg !583
}

; Function Attrs: nounwind
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium3_ref_signature(ptr nocapture noundef %sig, ptr nocapture noundef writeonly %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %sk) local_unnamed_addr #0 !dbg !584 {
entry:
  %pre = alloca [257 x i8], align 1
  %rnd = alloca [32 x i8], align 1
    #dbg_value(ptr %sig, !587, !DIExpression(), !588)
    #dbg_value(ptr %siglen, !589, !DIExpression(), !588)
    #dbg_value(ptr %m, !590, !DIExpression(), !588)
    #dbg_value(i32 %mlen, !591, !DIExpression(), !588)
    #dbg_value(ptr %ctx, !592, !DIExpression(), !588)
    #dbg_value(i32 %ctxlen, !593, !DIExpression(), !588)
    #dbg_value(ptr %sk, !594, !DIExpression(), !588)
    #dbg_declare(ptr %pre, !595, !DIExpression(), !599)
    #dbg_declare(ptr %rnd, !600, !DIExpression(), !604)
  %cmp = icmp ugt i32 %ctxlen, 255, !dbg !605
  br i1 %cmp, label %return, label %if.end, !dbg !605

if.end:                                           ; preds = %entry
  store i8 0, ptr %pre, align 1, !dbg !607
  %conv = trunc nuw i32 %ctxlen to i8, !dbg !608
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %pre, i32 1, !dbg !609
  store i8 %conv, ptr %arrayidx1, align 1, !dbg !610
    #dbg_value(i32 0, !611, !DIExpression(), !588)
  %cmp27.not = icmp eq i32 %ctxlen, 0, !dbg !612
  br i1 %cmp27.not, label %for.end, label %for.body.preheader, !dbg !615

for.body.preheader:                               ; preds = %if.end
  %min.iters.check = icmp ult i32 %ctxlen, 4, !dbg !615
  br i1 %min.iters.check, label %for.body.preheader9, label %vector.ph, !dbg !615

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %ctxlen, 252, !dbg !615
  br label %vector.body, !dbg !615

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !616
  %0 = getelementptr inbounds nuw i8, ptr %ctx, i32 %index, !dbg !617
  %wide.load = load <4 x i8>, ptr %0, align 1, !dbg !617
  %1 = or disjoint i32 %index, 2, !dbg !618
  %2 = getelementptr inbounds nuw [257 x i8], ptr %pre, i32 0, i32 %1, !dbg !619
  store <4 x i8> %wide.load, ptr %2, align 1, !dbg !620
  %index.next = add nuw i32 %index, 4, !dbg !616
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !616
  br i1 %3, label %middle.block, label %vector.body, !dbg !616, !llvm.loop !621

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %ctxlen, %n.vec, !dbg !615
  br i1 %cmp.n, label %for.end, label %for.body.preheader9, !dbg !615

for.body.preheader9:                              ; preds = %for.body.preheader, %middle.block
  %i.08.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !615

for.body:                                         ; preds = %for.body.preheader9, %for.body
  %i.08 = phi i32 [ %inc, %for.body ], [ %i.08.ph, %for.body.preheader9 ]
    #dbg_value(i32 %i.08, !611, !DIExpression(), !588)
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %ctx, i32 %i.08, !dbg !617
  %4 = load i8, ptr %arrayidx4, align 1, !dbg !617
  %add = add nuw nsw i32 %i.08, 2, !dbg !618
  %arrayidx5 = getelementptr inbounds nuw [257 x i8], ptr %pre, i32 0, i32 %add, !dbg !619
  store i8 %4, ptr %arrayidx5, align 1, !dbg !620
  %inc = add nuw nsw i32 %i.08, 1, !dbg !616
    #dbg_value(i32 %inc, !611, !DIExpression(), !588)
  %exitcond.not = icmp eq i32 %inc, %ctxlen, !dbg !612
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !615, !llvm.loop !625

for.end:                                          ; preds = %for.body, %middle.block, %if.end
  call void @randombytes(ptr noundef nonnull %rnd, i32 noundef 32) #10, !dbg !626
  %add7 = add nuw nsw i32 %ctxlen, 2, !dbg !627
  %call = call i32 @pqcrystals_dilithium3_ref_signature_internal(ptr noundef %sig, ptr noundef %siglen, ptr noundef %m, i32 noundef %mlen, ptr noundef nonnull %pre, i32 noundef %add7, ptr noundef nonnull %rnd, ptr noundef %sk) #10, !dbg !628
  br label %return, !dbg !629

return:                                           ; preds = %entry, %for.end
  %retval.0 = phi i32 [ 0, %for.end ], [ -1, %entry ], !dbg !588
  ret i32 %retval.0, !dbg !630
}

; Function Attrs: nounwind
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium3_ref(ptr nocapture noundef %sm, ptr nocapture noundef %smlen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %sk) local_unnamed_addr #0 !dbg !631 {
entry:
    #dbg_value(ptr %sm, !632, !DIExpression(), !633)
    #dbg_value(ptr %smlen, !634, !DIExpression(), !633)
    #dbg_value(ptr %m, !635, !DIExpression(), !633)
    #dbg_value(i32 %mlen, !636, !DIExpression(), !633)
    #dbg_value(ptr %ctx, !637, !DIExpression(), !633)
    #dbg_value(i32 %ctxlen, !638, !DIExpression(), !633)
    #dbg_value(ptr %sk, !639, !DIExpression(), !633)
    #dbg_value(i32 0, !640, !DIExpression(), !633)
  %sm14 = ptrtoint ptr %sm to i32, !dbg !641
  %m13 = ptrtoint ptr %m to i32, !dbg !641
  %cmp11.not = icmp eq i32 %mlen, 0, !dbg !641
  br i1 %cmp11.not, label %for.end, label %for.body.lr.ph, !dbg !644

for.body.lr.ph:                                   ; preds = %entry
  %0 = getelementptr i8, ptr %m, i32 %mlen
  %sub2 = add i32 %mlen, 3308
  %min.iters.check = icmp ult i32 %mlen, 4, !dbg !644
  br i1 %min.iters.check, label %for.body.preheader, label %vector.memcheck, !dbg !644

vector.memcheck:                                  ; preds = %for.body.lr.ph
  %1 = add i32 %m13, -3309, !dbg !644
  %2 = sub i32 %1, %sm14, !dbg !644
  %diff.check = icmp ult i32 %2, 4, !dbg !644
  br i1 %diff.check, label %for.body.preheader, label %vector.ph, !dbg !644

vector.ph:                                        ; preds = %vector.memcheck
  %n.vec = and i32 %mlen, -4, !dbg !644
  %invariant.gep = getelementptr i8, ptr %0, i32 -3, !dbg !644
  %invariant.gep16 = getelementptr i8, ptr %sm, i32 -3, !dbg !644
  br label %vector.body, !dbg !644

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !645
  %3 = xor i32 %index, -1, !dbg !646
  %gep = getelementptr i8, ptr %invariant.gep, i32 %3, !dbg !647
  %wide.load = load <4 x i8>, ptr %gep, align 1, !dbg !647
  %4 = sub i32 %sub2, %index, !dbg !648
  %gep17 = getelementptr i8, ptr %invariant.gep16, i32 %4, !dbg !649
  store <4 x i8> %wide.load, ptr %gep17, align 1, !dbg !649
  %index.next = add nuw i32 %index, 4, !dbg !645
  %5 = icmp eq i32 %index.next, %n.vec, !dbg !645
  br i1 %5, label %middle.block, label %vector.body, !dbg !645, !llvm.loop !650

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %mlen, %n.vec, !dbg !644
  br i1 %cmp.n, label %for.end, label %for.body.preheader, !dbg !644

for.body.preheader:                               ; preds = %vector.memcheck, %for.body.lr.ph, %middle.block
  %i.012.ph = phi i32 [ 0, %for.body.lr.ph ], [ 0, %vector.memcheck ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !644

for.body:                                         ; preds = %for.body.preheader, %for.body
  %i.012 = phi i32 [ %inc, %for.body ], [ %i.012.ph, %for.body.preheader ]
    #dbg_value(i32 %i.012, !640, !DIExpression(), !633)
  %6 = xor i32 %i.012, -1, !dbg !646
  %arrayidx = getelementptr i8, ptr %0, i32 %6, !dbg !647
  %7 = load i8, ptr %arrayidx, align 1, !dbg !647
  %sub3 = sub i32 %sub2, %i.012, !dbg !648
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %sm, i32 %sub3, !dbg !652
  store i8 %7, ptr %arrayidx4, align 1, !dbg !649
  %inc = add nuw i32 %i.012, 1, !dbg !645
    #dbg_value(i32 %inc, !640, !DIExpression(), !633)
  %exitcond.not = icmp eq i32 %inc, %mlen, !dbg !641
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !644, !llvm.loop !653

for.end:                                          ; preds = %for.body, %middle.block, %entry
  %add.ptr = getelementptr inbounds nuw i8, ptr %sm, i32 3309, !dbg !654
  %call = tail call i32 @pqcrystals_dilithium3_ref_signature(ptr noundef %sm, ptr noundef %smlen, ptr noundef nonnull %add.ptr, i32 noundef %mlen, ptr noundef %ctx, i32 noundef %ctxlen, ptr noundef %sk) #10, !dbg !655
    #dbg_value(i32 %call, !656, !DIExpression(), !633)
  %8 = load i32, ptr %smlen, align 4, !dbg !657
  %add5 = add i32 %8, %mlen, !dbg !657
  store i32 %add5, ptr %smlen, align 4, !dbg !657
  ret i32 %call, !dbg !658
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium3_ref_verify_internal(ptr nocapture noundef readonly %sig, i32 noundef %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %pre, i32 noundef %prelen, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !659 {
entry:
  %buf = alloca [768 x i8], align 1
  %rho = alloca [32 x i8], align 1
  %mu = alloca [64 x i8], align 1
  %c = alloca [48 x i8], align 1
  %c2 = alloca [48 x i8], align 1
  %cp = alloca [256 x i32], align 4
  %mat = alloca [6 x [5 x [256 x i32]]], align 4
  %z = alloca [5 x [256 x i32]], align 4
  %t1 = alloca [6 x [256 x i32]], align 4
  %w1 = alloca [6 x [256 x i32]], align 4
  %h = alloca [6 x [256 x i32]], align 4
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %sig, !662, !DIExpression(), !663)
    #dbg_value(i32 %siglen, !664, !DIExpression(), !663)
    #dbg_value(ptr %m, !665, !DIExpression(), !663)
    #dbg_value(i32 %mlen, !666, !DIExpression(), !663)
    #dbg_value(ptr %pre, !667, !DIExpression(), !663)
    #dbg_value(i32 %prelen, !668, !DIExpression(), !663)
    #dbg_value(ptr %pk, !669, !DIExpression(), !663)
    #dbg_declare(ptr %buf, !670, !DIExpression(), !674)
    #dbg_declare(ptr %rho, !675, !DIExpression(), !676)
    #dbg_declare(ptr %mu, !677, !DIExpression(), !678)
    #dbg_declare(ptr %c, !679, !DIExpression(), !683)
    #dbg_declare(ptr %c2, !684, !DIExpression(), !685)
    #dbg_declare(ptr %cp, !686, !DIExpression(), !687)
    #dbg_declare(ptr %mat, !688, !DIExpression(), !689)
    #dbg_declare(ptr %z, !690, !DIExpression(), !691)
    #dbg_declare(ptr %t1, !692, !DIExpression(), !693)
    #dbg_declare(ptr %w1, !694, !DIExpression(), !695)
    #dbg_declare(ptr %h, !696, !DIExpression(), !697)
    #dbg_declare(ptr %state, !698, !DIExpression(), !699)
  %cmp.not = icmp eq i32 %siglen, 3309, !dbg !700
  br i1 %cmp.not, label %if.end, label %return, !dbg !700

if.end:                                           ; preds = %entry
  call void @pqcrystals_dilithium3_ref_unpack_pk(ptr noundef nonnull %rho, ptr noundef nonnull %t1, ptr noundef %pk) #10, !dbg !702
  %call = call i32 @pqcrystals_dilithium3_ref_unpack_sig(ptr noundef nonnull %c, ptr noundef nonnull %z, ptr noundef nonnull %h, ptr noundef %sig) #10, !dbg !703
  %tobool.not = icmp eq i32 %call, 0, !dbg !703
  br i1 %tobool.not, label %if.end3, label %return, !dbg !703

if.end3:                                          ; preds = %if.end
  %call4 = call i32 @pqcrystals_dilithium3_ref_polyvecl_chknorm(ptr noundef nonnull %z, i32 noundef 524092) #10, !dbg !705
  %tobool5.not = icmp eq i32 %call4, 0, !dbg !705
  br i1 %tobool5.not, label %if.end7, label %return, !dbg !705

if.end7:                                          ; preds = %if.end3
  call void @pqcrystals_dilithium_fips202_ref_shake256(ptr noundef nonnull %mu, i32 noundef 64, ptr noundef %pk, i32 noundef 1952) #10, !dbg !707
    #dbg_value(ptr %state, !391, !DIExpression(), !708)
    #dbg_value(ptr %state, !398, !DIExpression(), !710)
    #dbg_value(i32 0, !405, !DIExpression(), !710)
  store i64 0, ptr %state, align 8, !dbg !712
    #dbg_value(i32 1, !405, !DIExpression(), !710)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !713
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !712
    #dbg_value(i32 2, !405, !DIExpression(), !710)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !713
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !712
    #dbg_value(i32 3, !405, !DIExpression(), !710)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !713
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !712
    #dbg_value(i32 4, !405, !DIExpression(), !710)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !713
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !712
    #dbg_value(i32 5, !405, !DIExpression(), !710)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !713
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !712
    #dbg_value(i32 6, !405, !DIExpression(), !710)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !713
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !712
    #dbg_value(i32 7, !405, !DIExpression(), !710)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !713
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !712
    #dbg_value(i32 8, !405, !DIExpression(), !710)
  %arrayidx.8.i = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !713
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !712
    #dbg_value(i32 9, !405, !DIExpression(), !710)
  %arrayidx.9.i = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !713
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !712
    #dbg_value(i32 10, !405, !DIExpression(), !710)
  %arrayidx.10.i = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !713
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !712
    #dbg_value(i32 11, !405, !DIExpression(), !710)
  %arrayidx.11.i = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !713
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !712
    #dbg_value(i32 12, !405, !DIExpression(), !710)
  %arrayidx.12.i = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !713
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !712
    #dbg_value(i32 13, !405, !DIExpression(), !710)
  %arrayidx.13.i = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !713
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !712
    #dbg_value(i32 14, !405, !DIExpression(), !710)
  %arrayidx.14.i = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !713
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !712
    #dbg_value(i32 15, !405, !DIExpression(), !710)
  %arrayidx.15.i = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !713
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !712
    #dbg_value(i32 16, !405, !DIExpression(), !710)
  %arrayidx.16.i = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !713
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !712
    #dbg_value(i32 17, !405, !DIExpression(), !710)
  %arrayidx.17.i = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !713
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !712
    #dbg_value(i32 18, !405, !DIExpression(), !710)
  %arrayidx.18.i = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !713
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !712
    #dbg_value(i32 19, !405, !DIExpression(), !710)
  %arrayidx.19.i = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !713
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !712
    #dbg_value(i32 20, !405, !DIExpression(), !710)
  %arrayidx.20.i = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !713
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !712
    #dbg_value(i32 21, !405, !DIExpression(), !710)
  %arrayidx.21.i = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !713
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !712
    #dbg_value(i32 22, !405, !DIExpression(), !710)
  %arrayidx.22.i = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !713
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !712
    #dbg_value(i32 23, !405, !DIExpression(), !710)
  %arrayidx.23.i = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !713
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !712
    #dbg_value(i32 24, !405, !DIExpression(), !710)
  %arrayidx.24.i = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !713
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !712
    #dbg_value(i32 25, !405, !DIExpression(), !710)
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !714
  store i64 0, ptr %arrayidx.i, align 8, !dbg !715
    #dbg_value(ptr %state, !412, !DIExpression(), !716)
    #dbg_value(ptr %mu, !418, !DIExpression(), !716)
    #dbg_value(i32 64, !419, !DIExpression(), !716)
  %call.i = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %mu, i32 noundef 64) #10, !dbg !718
    #dbg_value(i32 %call.i, !421, !DIExpression(), !716)
  %conv1.i = zext i32 %call.i to i64, !dbg !719
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !720
    #dbg_value(ptr %state, !412, !DIExpression(), !721)
    #dbg_value(ptr %pre, !418, !DIExpression(), !721)
    #dbg_value(i32 %prelen, !419, !DIExpression(), !721)
  %call.i8 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i, i32 noundef 136, ptr noundef readonly %pre, i32 noundef %prelen) #10, !dbg !723
    #dbg_value(i32 %call.i8, !421, !DIExpression(), !721)
  %conv1.i9 = zext i32 %call.i8 to i64, !dbg !724
  store i64 %conv1.i9, ptr %arrayidx.i, align 8, !dbg !725
    #dbg_value(ptr %state, !412, !DIExpression(), !726)
    #dbg_value(ptr %m, !418, !DIExpression(), !726)
    #dbg_value(i32 %mlen, !419, !DIExpression(), !726)
  %call.i12 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i8, i32 noundef 136, ptr noundef readonly %m, i32 noundef %mlen) #10, !dbg !728
    #dbg_value(i32 %call.i12, !421, !DIExpression(), !726)
  %conv1.i13 = zext i32 %call.i12 to i64, !dbg !729
  store i64 %conv1.i13, ptr %arrayidx.i, align 8, !dbg !730
    #dbg_value(ptr %state, !434, !DIExpression(), !731)
    #dbg_value(ptr %state, !438, !DIExpression(), !733)
    #dbg_value(i32 %call.i12, !444, !DIExpression(), !733)
    #dbg_value(i32 136, !445, !DIExpression(), !733)
    #dbg_value(i8 31, !446, !DIExpression(), !733)
  %rem.i.i = shl i32 %call.i12, 3, !dbg !735
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !735
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !736
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !736
  %div3.i.i = lshr i32 %call.i12, 3, !dbg !737
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !738
  %0 = load i64, ptr %arrayidx.i.i, align 8, !dbg !739
  %xor.i.i = xor i64 %shl.i.i, %0, !dbg !739
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !739
  %1 = load i64, ptr %arrayidx.16.i, align 8, !dbg !740
  %xor3.i.i = xor i64 %1, -9223372036854775808, !dbg !740
  store i64 %xor3.i.i, ptr %arrayidx.16.i, align 8, !dbg !740
  store i64 136, ptr %arrayidx.i, align 8, !dbg !741
    #dbg_value(ptr %mu, !454, !DIExpression(), !742)
    #dbg_value(i32 64, !460, !DIExpression(), !742)
    #dbg_value(ptr %state, !461, !DIExpression(), !742)
  %call.i18 = call fastcc i32 @keccak_squeeze(ptr noundef nonnull %mu, i32 noundef 64, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !744
    #dbg_value(i32 %call.i18, !463, !DIExpression(), !742)
  call void @pqcrystals_dilithium3_ref_poly_challenge(ptr noundef nonnull %cp, ptr noundef nonnull %c) #10, !dbg !745
  call void @pqcrystals_dilithium3_ref_polyvec_matrix_expand(ptr noundef nonnull %mat, ptr noundef nonnull %rho) #10, !dbg !746
  call void @pqcrystals_dilithium3_ref_polyvecl_ntt(ptr noundef nonnull %z) #10, !dbg !747
  call void @pqcrystals_dilithium3_ref_polyvec_matrix_pointwise_montgomery(ptr noundef nonnull %w1, ptr noundef nonnull %mat, ptr noundef nonnull %z) #10, !dbg !748
    #dbg_value(ptr %cp, !550, !DIExpression(), !749)
  call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %cp) #10, !dbg !751
  call void @pqcrystals_dilithium3_ref_polyveck_shiftl(ptr noundef nonnull %t1) #10, !dbg !752
  call void @pqcrystals_dilithium3_ref_polyveck_ntt(ptr noundef nonnull %t1) #10, !dbg !753
  call void @pqcrystals_dilithium3_ref_polyveck_pointwise_poly_montgomery(ptr noundef nonnull %t1, ptr noundef nonnull %cp, ptr noundef nonnull %t1) #10, !dbg !754
  call void @pqcrystals_dilithium3_ref_polyveck_sub(ptr noundef nonnull %w1, ptr noundef nonnull %w1, ptr noundef nonnull %t1) #10, !dbg !755
  call void @pqcrystals_dilithium3_ref_polyveck_reduce(ptr noundef nonnull %w1) #10, !dbg !756
  call void @pqcrystals_dilithium3_ref_polyveck_invntt_tomont(ptr noundef nonnull %w1) #10, !dbg !757
  call void @pqcrystals_dilithium3_ref_polyveck_caddq(ptr noundef nonnull %w1) #10, !dbg !758
  call void @pqcrystals_dilithium3_ref_polyveck_use_hint(ptr noundef nonnull %w1, ptr noundef nonnull %w1, ptr noundef nonnull %h) #10, !dbg !759
  call void @pqcrystals_dilithium3_ref_polyveck_pack_w1(ptr noundef nonnull %buf, ptr noundef nonnull %w1) #10, !dbg !760
    #dbg_value(ptr %state, !391, !DIExpression(), !761)
    #dbg_value(ptr %state, !398, !DIExpression(), !763)
    #dbg_value(i32 0, !405, !DIExpression(), !763)
  store i64 0, ptr %state, align 8, !dbg !765
    #dbg_value(i32 1, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !765
    #dbg_value(i32 2, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !765
    #dbg_value(i32 3, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !765
    #dbg_value(i32 4, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !765
    #dbg_value(i32 5, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !765
    #dbg_value(i32 6, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !765
    #dbg_value(i32 7, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !765
    #dbg_value(i32 8, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !765
    #dbg_value(i32 9, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !765
    #dbg_value(i32 10, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !765
    #dbg_value(i32 11, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !765
    #dbg_value(i32 12, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !765
    #dbg_value(i32 13, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !765
    #dbg_value(i32 14, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !765
    #dbg_value(i32 15, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !765
    #dbg_value(i32 16, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !765
    #dbg_value(i32 17, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !765
    #dbg_value(i32 18, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !765
    #dbg_value(i32 19, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !765
    #dbg_value(i32 20, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !765
    #dbg_value(i32 21, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !765
    #dbg_value(i32 22, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !765
    #dbg_value(i32 23, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !765
    #dbg_value(i32 24, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !765
    #dbg_value(i32 25, !405, !DIExpression(), !763)
  store i64 0, ptr %arrayidx.i, align 8, !dbg !766
    #dbg_value(ptr %state, !412, !DIExpression(), !767)
    #dbg_value(ptr %mu, !418, !DIExpression(), !767)
    #dbg_value(i32 64, !419, !DIExpression(), !767)
  %call.i23 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %mu, i32 noundef 64) #10, !dbg !769
    #dbg_value(i32 %call.i23, !421, !DIExpression(), !767)
  %conv1.i24 = zext i32 %call.i23 to i64, !dbg !770
  store i64 %conv1.i24, ptr %arrayidx.i, align 8, !dbg !771
    #dbg_value(ptr %state, !412, !DIExpression(), !772)
    #dbg_value(ptr %buf, !418, !DIExpression(), !772)
    #dbg_value(i32 768, !419, !DIExpression(), !772)
  %call.i27 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i23, i32 noundef 136, ptr noundef nonnull readonly %buf, i32 noundef 768) #10, !dbg !774
    #dbg_value(i32 %call.i27, !421, !DIExpression(), !772)
  %conv1.i28 = zext i32 %call.i27 to i64, !dbg !775
  store i64 %conv1.i28, ptr %arrayidx.i, align 8, !dbg !776
    #dbg_value(ptr %state, !434, !DIExpression(), !777)
    #dbg_value(ptr %state, !438, !DIExpression(), !779)
    #dbg_value(i32 %call.i27, !444, !DIExpression(), !779)
    #dbg_value(i32 136, !445, !DIExpression(), !779)
    #dbg_value(i8 31, !446, !DIExpression(), !779)
  %rem.i.i31 = shl i32 %call.i27, 3, !dbg !781
  %mul.i.i32 = and i32 %rem.i.i31, 56, !dbg !781
  %sh_prom.i.i33 = zext nneg i32 %mul.i.i32 to i64, !dbg !782
  %shl.i.i34 = shl nuw nsw i64 31, %sh_prom.i.i33, !dbg !782
  %div3.i.i35 = lshr i32 %call.i27, 3, !dbg !783
  %arrayidx.i.i36 = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i35, !dbg !784
  %2 = load i64, ptr %arrayidx.i.i36, align 8, !dbg !785
  %xor.i.i37 = xor i64 %shl.i.i34, %2, !dbg !785
  store i64 %xor.i.i37, ptr %arrayidx.i.i36, align 8, !dbg !785
  %3 = load i64, ptr %arrayidx.16.i, align 8, !dbg !786
  %xor3.i.i39 = xor i64 %3, -9223372036854775808, !dbg !786
  store i64 %xor3.i.i39, ptr %arrayidx.16.i, align 8, !dbg !786
  store i64 136, ptr %arrayidx.i, align 8, !dbg !787
    #dbg_value(ptr %c2, !454, !DIExpression(), !788)
    #dbg_value(i32 48, !460, !DIExpression(), !788)
    #dbg_value(ptr %state, !461, !DIExpression(), !788)
  %call.i42 = call fastcc i32 @keccak_squeeze(ptr noundef nonnull %c2, i32 noundef 48, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !790
    #dbg_value(i32 %call.i42, !463, !DIExpression(), !788)
    #dbg_value(i32 0, !791, !DIExpression(), !663)
  br label %for.body, !dbg !792

for.cond:                                         ; preds = %for.body
  %inc = add nuw nsw i32 %i.068, 1, !dbg !794
    #dbg_value(i32 %inc, !791, !DIExpression(), !663)
  %exitcond.not = icmp eq i32 %inc, 48, !dbg !796
  br i1 %exitcond.not, label %return, label %for.body, !dbg !792, !llvm.loop !797

for.body:                                         ; preds = %if.end7, %for.cond
  %i.068 = phi i32 [ 0, %if.end7 ], [ %inc, %for.cond ]
    #dbg_value(i32 %i.068, !791, !DIExpression(), !663)
  %arrayidx = getelementptr inbounds nuw [48 x i8], ptr %c, i32 0, i32 %i.068, !dbg !799
  %4 = load i8, ptr %arrayidx, align 1, !dbg !799
  %arrayidx20 = getelementptr inbounds nuw [48 x i8], ptr %c2, i32 0, i32 %i.068, !dbg !801
  %5 = load i8, ptr %arrayidx20, align 1, !dbg !801
  %cmp22.not = icmp eq i8 %4, %5, !dbg !802
    #dbg_value(i32 %i.068, !791, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !663)
  br i1 %cmp22.not, label %for.cond, label %return, !dbg !802

return:                                           ; preds = %for.cond, %for.body, %if.end3, %if.end, %entry
  %retval.0 = phi i32 [ -1, %entry ], [ -1, %if.end ], [ -1, %if.end3 ], [ 0, %for.cond ], [ -1, %for.body ], !dbg !663
  ret i32 %retval.0, !dbg !803
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium3_ref_verify(ptr nocapture noundef readonly %sig, i32 noundef %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !804 {
entry:
  %pre = alloca [257 x i8], align 1
    #dbg_value(ptr %sig, !805, !DIExpression(), !806)
    #dbg_value(i32 %siglen, !807, !DIExpression(), !806)
    #dbg_value(ptr %m, !808, !DIExpression(), !806)
    #dbg_value(i32 %mlen, !809, !DIExpression(), !806)
    #dbg_value(ptr %ctx, !810, !DIExpression(), !806)
    #dbg_value(i32 %ctxlen, !811, !DIExpression(), !806)
    #dbg_value(ptr %pk, !812, !DIExpression(), !806)
    #dbg_declare(ptr %pre, !813, !DIExpression(), !814)
  %cmp = icmp ugt i32 %ctxlen, 255, !dbg !815
  br i1 %cmp, label %return, label %if.end, !dbg !815

if.end:                                           ; preds = %entry
  store i8 0, ptr %pre, align 1, !dbg !817
  %conv = trunc nuw i32 %ctxlen to i8, !dbg !818
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %pre, i32 1, !dbg !819
  store i8 %conv, ptr %arrayidx1, align 1, !dbg !820
    #dbg_value(i32 0, !821, !DIExpression(), !806)
  %cmp27.not = icmp eq i32 %ctxlen, 0, !dbg !822
  br i1 %cmp27.not, label %for.end, label %for.body.preheader, !dbg !825

for.body.preheader:                               ; preds = %if.end
  %min.iters.check = icmp ult i32 %ctxlen, 4, !dbg !825
  br i1 %min.iters.check, label %for.body.preheader9, label %vector.ph, !dbg !825

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %ctxlen, 252, !dbg !825
  br label %vector.body, !dbg !825

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !826
  %0 = getelementptr inbounds nuw i8, ptr %ctx, i32 %index, !dbg !827
  %wide.load = load <4 x i8>, ptr %0, align 1, !dbg !827
  %1 = or disjoint i32 %index, 2, !dbg !828
  %2 = getelementptr inbounds nuw [257 x i8], ptr %pre, i32 0, i32 %1, !dbg !829
  store <4 x i8> %wide.load, ptr %2, align 1, !dbg !830
  %index.next = add nuw i32 %index, 4, !dbg !826
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !826
  br i1 %3, label %middle.block, label %vector.body, !dbg !826, !llvm.loop !831

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %ctxlen, %n.vec, !dbg !825
  br i1 %cmp.n, label %for.end, label %for.body.preheader9, !dbg !825

for.body.preheader9:                              ; preds = %for.body.preheader, %middle.block
  %i.08.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !825

for.body:                                         ; preds = %for.body.preheader9, %for.body
  %i.08 = phi i32 [ %inc, %for.body ], [ %i.08.ph, %for.body.preheader9 ]
    #dbg_value(i32 %i.08, !821, !DIExpression(), !806)
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %ctx, i32 %i.08, !dbg !827
  %4 = load i8, ptr %arrayidx4, align 1, !dbg !827
  %add = add nuw nsw i32 %i.08, 2, !dbg !828
  %arrayidx5 = getelementptr inbounds nuw [257 x i8], ptr %pre, i32 0, i32 %add, !dbg !829
  store i8 %4, ptr %arrayidx5, align 1, !dbg !830
  %inc = add nuw nsw i32 %i.08, 1, !dbg !826
    #dbg_value(i32 %inc, !821, !DIExpression(), !806)
  %exitcond.not = icmp eq i32 %inc, %ctxlen, !dbg !822
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !825, !llvm.loop !833

for.end:                                          ; preds = %for.body, %middle.block, %if.end
  %add6 = add nuw nsw i32 %ctxlen, 2, !dbg !834
  %call = call i32 @pqcrystals_dilithium3_ref_verify_internal(ptr noundef %sig, i32 noundef %siglen, ptr noundef %m, i32 noundef %mlen, ptr noundef nonnull %pre, i32 noundef %add6, ptr noundef %pk) #10, !dbg !835
  br label %return, !dbg !836

return:                                           ; preds = %entry, %for.end
  %retval.0 = phi i32 [ %call, %for.end ], [ -1, %entry ], !dbg !806
  ret i32 %retval.0, !dbg !837
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium3_ref_open(ptr nocapture noundef writeonly %m, ptr nocapture noundef initializes((0, 4)) %mlen, ptr nocapture noundef readonly %sm, i32 noundef %smlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !838 {
entry:
    #dbg_value(ptr %m, !839, !DIExpression(), !840)
    #dbg_value(ptr %mlen, !841, !DIExpression(), !840)
    #dbg_value(ptr %sm, !842, !DIExpression(), !840)
    #dbg_value(i32 %smlen, !843, !DIExpression(), !840)
    #dbg_value(ptr %ctx, !844, !DIExpression(), !840)
    #dbg_value(i32 %ctxlen, !845, !DIExpression(), !840)
    #dbg_value(ptr %pk, !846, !DIExpression(), !840)
  %cmp = icmp ult i32 %smlen, 3309, !dbg !847
  br i1 %cmp, label %badsig, label %if.end, !dbg !847

if.end:                                           ; preds = %entry
  %sub = add i32 %smlen, -3309, !dbg !849
  store i32 %sub, ptr %mlen, align 4, !dbg !850
  %add.ptr = getelementptr i8, ptr %sm, i32 3309, !dbg !851
  %call = tail call i32 @pqcrystals_dilithium3_ref_verify(ptr noundef %sm, i32 noundef 3309, ptr noundef nonnull %add.ptr, i32 noundef %sub, ptr noundef %ctx, i32 noundef %ctxlen, ptr noundef %pk) #10, !dbg !853
  %tobool.not = icmp eq i32 %call, 0, !dbg !853
  br i1 %tobool.not, label %for.cond.preheader, label %badsig.thread, !dbg !853

badsig.thread:                                    ; preds = %if.end
    #dbg_label(!854, !855)
  store i32 0, ptr %mlen, align 4, !dbg !856
    #dbg_value(i32 0, !857, !DIExpression(), !840)
  br label %for.body6.preheader, !dbg !858

for.cond.preheader:                               ; preds = %if.end
    #dbg_value(i32 0, !857, !DIExpression(), !840)
  %cmp216.not = icmp eq i32 %sub, 0, !dbg !860
  br i1 %cmp216.not, label %return, label %for.body, !dbg !864

for.body:                                         ; preds = %for.cond.preheader, %for.body
  %i.017 = phi i32 [ %inc, %for.body ], [ 0, %for.cond.preheader ]
    #dbg_value(i32 %i.017, !857, !DIExpression(), !840)
  %gep = getelementptr i8, ptr %add.ptr, i32 %i.017, !dbg !865
  %0 = load i8, ptr %gep, align 1, !dbg !865
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %m, i32 %i.017, !dbg !866
  store i8 %0, ptr %arrayidx3, align 1, !dbg !867
  %inc = add nuw i32 %i.017, 1, !dbg !868
    #dbg_value(i32 %inc, !857, !DIExpression(), !840)
  %1 = load i32, ptr %mlen, align 4, !dbg !869
  %cmp2 = icmp ult i32 %inc, %1, !dbg !860
  br i1 %cmp2, label %for.body, label %return, !dbg !864, !llvm.loop !870

badsig:                                           ; preds = %entry
    #dbg_label(!854, !855)
  store i32 0, ptr %mlen, align 4, !dbg !856
    #dbg_value(i32 0, !857, !DIExpression(), !840)
  %cmp518.not = icmp eq i32 %smlen, 0, !dbg !872
  br i1 %cmp518.not, label %return, label %for.body6.preheader, !dbg !858

for.body6.preheader:                              ; preds = %badsig.thread, %badsig
  %min.iters.check = icmp ult i32 %smlen, 4, !dbg !858
  br i1 %min.iters.check, label %for.body6.preheader24, label %vector.ph, !dbg !858

vector.ph:                                        ; preds = %for.body6.preheader
  %n.vec = and i32 %smlen, -4, !dbg !858
  br label %vector.body, !dbg !858

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !874
  %2 = getelementptr inbounds nuw i8, ptr %m, i32 %index, !dbg !875
  store <4 x i8> zeroinitializer, ptr %2, align 1, !dbg !876
  %index.next = add nuw i32 %index, 4, !dbg !874
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !874
  br i1 %3, label %middle.block, label %vector.body, !dbg !874, !llvm.loop !877

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %smlen, %n.vec, !dbg !858
  br i1 %cmp.n, label %return, label %for.body6.preheader24, !dbg !858

for.body6.preheader24:                            ; preds = %for.body6.preheader, %middle.block
  %i.119.ph = phi i32 [ 0, %for.body6.preheader ], [ %n.vec, %middle.block ]
  br label %for.body6, !dbg !858

for.body6:                                        ; preds = %for.body6.preheader24, %for.body6
  %i.119 = phi i32 [ %inc9, %for.body6 ], [ %i.119.ph, %for.body6.preheader24 ]
    #dbg_value(i32 %i.119, !857, !DIExpression(), !840)
  %arrayidx7 = getelementptr inbounds nuw i8, ptr %m, i32 %i.119, !dbg !875
  store i8 0, ptr %arrayidx7, align 1, !dbg !876
  %inc9 = add nuw i32 %i.119, 1, !dbg !874
    #dbg_value(i32 %inc9, !857, !DIExpression(), !840)
  %exitcond.not = icmp eq i32 %inc9, %smlen, !dbg !872
  br i1 %exitcond.not, label %return, label %for.body6, !dbg !858, !llvm.loop !879

return:                                           ; preds = %for.body, %for.body6, %middle.block, %for.cond.preheader, %badsig
  %retval.0 = phi i32 [ -1, %badsig ], [ 0, %for.cond.preheader ], [ -1, %middle.block ], [ -1, %for.body6 ], [ 0, %for.body ], !dbg !840
  ret i32 %retval.0, !dbg !880
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyvec_matrix_expand(ptr nocapture noundef writeonly %mat, ptr nocapture noundef readonly %rho) local_unnamed_addr #2 !dbg !881 {
entry:
    #dbg_value(ptr %mat, !886, !DIExpression(), !887)
    #dbg_value(ptr %rho, !888, !DIExpression(), !887)
    #dbg_value(i32 0, !889, !DIExpression(), !887)
  br label %for.cond1.preheader, !dbg !890

for.cond1.preheader:                              ; preds = %entry, %for.cond1.preheader
  %i.08 = phi i32 [ 0, %entry ], [ %inc6, %for.cond1.preheader ]
    #dbg_value(i32 %i.08, !889, !DIExpression(), !887)
  %shl = shl nuw nsw i32 %i.08, 8
    #dbg_value(i32 0, !892, !DIExpression(), !887)
    #dbg_value(i32 0, !892, !DIExpression(), !887)
  %arrayidx4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %mat, i32 %i.08, i32 0, !dbg !893
  %conv = trunc nuw nsw i32 %shl to i16, !dbg !897
  tail call void @pqcrystals_dilithium3_ref_poly_uniform(ptr noundef %arrayidx4, ptr noundef %rho, i16 noundef zeroext %conv) #10, !dbg !898
    #dbg_value(i32 1, !892, !DIExpression(), !887)
  %arrayidx4.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %mat, i32 %i.08, i32 1, !dbg !893
  %0 = trunc i32 %shl to i16, !dbg !897
  %conv.1 = or disjoint i16 %0, 1, !dbg !897
  tail call void @pqcrystals_dilithium3_ref_poly_uniform(ptr noundef nonnull %arrayidx4.1, ptr noundef %rho, i16 noundef zeroext %conv.1) #10, !dbg !898
    #dbg_value(i32 2, !892, !DIExpression(), !887)
  %arrayidx4.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %mat, i32 %i.08, i32 2, !dbg !893
  %1 = trunc i32 %shl to i16, !dbg !897
  %conv.2 = or disjoint i16 %1, 2, !dbg !897
  tail call void @pqcrystals_dilithium3_ref_poly_uniform(ptr noundef nonnull %arrayidx4.2, ptr noundef %rho, i16 noundef zeroext %conv.2) #10, !dbg !898
    #dbg_value(i32 3, !892, !DIExpression(), !887)
  %arrayidx4.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %mat, i32 %i.08, i32 3, !dbg !893
  %2 = trunc i32 %shl to i16, !dbg !897
  %conv.3 = or disjoint i16 %2, 3, !dbg !897
  tail call void @pqcrystals_dilithium3_ref_poly_uniform(ptr noundef nonnull %arrayidx4.3, ptr noundef %rho, i16 noundef zeroext %conv.3) #10, !dbg !898
    #dbg_value(i32 4, !892, !DIExpression(), !887)
  %arrayidx4.4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %mat, i32 %i.08, i32 4, !dbg !893
  %3 = trunc i32 %shl to i16, !dbg !897
  %conv.4 = or disjoint i16 %3, 4, !dbg !897
  tail call void @pqcrystals_dilithium3_ref_poly_uniform(ptr noundef nonnull %arrayidx4.4, ptr noundef %rho, i16 noundef zeroext %conv.4) #10, !dbg !898
    #dbg_value(i32 5, !892, !DIExpression(), !887)
  %inc6 = add nuw nsw i32 %i.08, 1, !dbg !899
    #dbg_value(i32 %inc6, !889, !DIExpression(), !887)
  %exitcond.not = icmp eq i32 %inc6, 6, !dbg !900
  br i1 %exitcond.not, label %for.end7, label %for.cond1.preheader, !dbg !890, !llvm.loop !901

for.end7:                                         ; preds = %for.cond1.preheader
  ret void, !dbg !903
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyvec_matrix_pointwise_montgomery(ptr nocapture noundef %t, ptr nocapture noundef readonly %mat, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !904 {
entry:
    #dbg_value(ptr %t, !910, !DIExpression(), !911)
    #dbg_value(ptr %mat, !912, !DIExpression(), !911)
    #dbg_value(ptr %v, !913, !DIExpression(), !911)
    #dbg_value(i32 0, !914, !DIExpression(), !911)
    #dbg_value(i32 0, !914, !DIExpression(), !911)
  tail call void @pqcrystals_dilithium3_ref_polyvecl_pointwise_acc_montgomery(ptr noundef %t, ptr noundef %mat, ptr noundef %v) #10, !dbg !915
    #dbg_value(i32 1, !914, !DIExpression(), !911)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %t, i32 1024, !dbg !918
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %mat, i32 5120, !dbg !919
  tail call void @pqcrystals_dilithium3_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.1, ptr noundef nonnull %arrayidx1.1, ptr noundef %v) #10, !dbg !915
    #dbg_value(i32 2, !914, !DIExpression(), !911)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %t, i32 2048, !dbg !918
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %mat, i32 10240, !dbg !919
  tail call void @pqcrystals_dilithium3_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.2, ptr noundef nonnull %arrayidx1.2, ptr noundef %v) #10, !dbg !915
    #dbg_value(i32 3, !914, !DIExpression(), !911)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %t, i32 3072, !dbg !918
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %mat, i32 15360, !dbg !919
  tail call void @pqcrystals_dilithium3_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.3, ptr noundef nonnull %arrayidx1.3, ptr noundef %v) #10, !dbg !915
    #dbg_value(i32 4, !914, !DIExpression(), !911)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %t, i32 4096, !dbg !918
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %mat, i32 20480, !dbg !919
  tail call void @pqcrystals_dilithium3_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.4, ptr noundef nonnull %arrayidx1.4, ptr noundef %v) #10, !dbg !915
    #dbg_value(i32 5, !914, !DIExpression(), !911)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %t, i32 5120, !dbg !918
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %mat, i32 25600, !dbg !919
  tail call void @pqcrystals_dilithium3_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.5, ptr noundef nonnull %arrayidx1.5, ptr noundef %v) #10, !dbg !915
    #dbg_value(i32 6, !914, !DIExpression(), !911)
  ret void, !dbg !920
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyvecl_pointwise_acc_montgomery(ptr nocapture noundef %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !921 {
entry:
  %t = alloca [256 x i32], align 4
    #dbg_value(ptr %w, !924, !DIExpression(), !925)
    #dbg_value(ptr %u, !926, !DIExpression(), !925)
    #dbg_value(ptr %v, !927, !DIExpression(), !925)
    #dbg_declare(ptr %t, !928, !DIExpression(), !929)
    #dbg_value(ptr %w, !930, !DIExpression(), !936)
    #dbg_value(ptr %u, !938, !DIExpression(), !936)
    #dbg_value(ptr %v, !939, !DIExpression(), !936)
    #dbg_value(i32 0, !940, !DIExpression(), !936)
  br label %for.body.i, !dbg !941

for.body.i:                                       ; preds = %for.body.i, %entry
  %i.05.i = phi i32 [ 0, %entry ], [ %inc.i, %for.body.i ]
    #dbg_value(i32 %i.05.i, !940, !DIExpression(), !936)
  %arrayidx.i = getelementptr inbounds nuw [256 x i32], ptr %u, i32 0, i32 %i.05.i, !dbg !943
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !943
  %conv.i = sext i32 %0 to i64, !dbg !945
  %arrayidx1.i = getelementptr inbounds nuw [256 x i32], ptr %v, i32 0, i32 %i.05.i, !dbg !946
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !946
  %conv2.i = sext i32 %1 to i64, !dbg !946
  %mul.i = mul nsw i64 %conv2.i, %conv.i, !dbg !947
    #dbg_value(i64 %mul.i, !948, !DIExpression(), !953)
  %2 = trunc i64 %mul.i to i32, !dbg !955
  %conv2.i.i = mul i32 %2, 58728449, !dbg !955
    #dbg_value(i32 %conv2.i.i, !956, !DIExpression(), !953)
  %conv3.i.i = sext i32 %conv2.i.i to i64, !dbg !957
  %mul4.neg.i.i = mul nsw i64 %conv3.i.i, -8380417, !dbg !958
  %sub.i.i = add nsw i64 %mul4.neg.i.i, %mul.i, !dbg !959
  %shr.i.i = lshr i64 %sub.i.i, 32, !dbg !960
  %conv5.i.i = trunc nuw i64 %shr.i.i to i32, !dbg !961
    #dbg_value(i32 %conv5.i.i, !956, !DIExpression(), !953)
  %arrayidx3.i = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i, !dbg !962
  store i32 %conv5.i.i, ptr %arrayidx3.i, align 4, !dbg !963
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !964
    #dbg_value(i32 %inc.i, !940, !DIExpression(), !936)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !965
  br i1 %exitcond.not.i, label %for.body.i8, label %for.body.i, !dbg !941, !llvm.loop !966

for.body.i8:                                      ; preds = %for.body.i, %for.body.i8
  %i.05.i9 = phi i32 [ %inc.i22, %for.body.i8 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i9, !940, !DIExpression(), !968)
  %arrayidx.i10 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i9, !dbg !973
  %3 = load i32, ptr %arrayidx.i10, align 4, !dbg !973
  %conv.i11 = sext i32 %3 to i64, !dbg !974
  %arrayidx1.i12 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i9, !dbg !975
  %4 = load i32, ptr %arrayidx1.i12, align 4, !dbg !975
  %conv2.i13 = sext i32 %4 to i64, !dbg !975
  %mul.i14 = mul nsw i64 %conv2.i13, %conv.i11, !dbg !976
    #dbg_value(i64 %mul.i14, !948, !DIExpression(), !977)
  %5 = trunc i64 %mul.i14 to i32, !dbg !979
  %conv2.i.i15 = mul i32 %5, 58728449, !dbg !979
    #dbg_value(i32 %conv2.i.i15, !956, !DIExpression(), !977)
  %conv3.i.i16 = sext i32 %conv2.i.i15 to i64, !dbg !980
  %mul4.neg.i.i17 = mul nsw i64 %conv3.i.i16, -8380417, !dbg !981
  %sub.i.i18 = add nsw i64 %mul4.neg.i.i17, %mul.i14, !dbg !982
  %shr.i.i19 = lshr i64 %sub.i.i18, 32, !dbg !983
  %conv5.i.i20 = trunc nuw i64 %shr.i.i19 to i32, !dbg !984
    #dbg_value(i32 %conv5.i.i20, !956, !DIExpression(), !977)
  %arrayidx3.i21 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i9, !dbg !985
  store i32 %conv5.i.i20, ptr %arrayidx3.i21, align 4, !dbg !986
  %inc.i22 = add nuw nsw i32 %i.05.i9, 1, !dbg !987
    #dbg_value(i32 %inc.i22, !940, !DIExpression(), !968)
  %exitcond.not.i23 = icmp eq i32 %inc.i22, 256, !dbg !988
  br i1 %exitcond.not.i23, label %for.body.i25, label %for.body.i8, !dbg !989, !llvm.loop !990

for.body.i25:                                     ; preds = %for.body.i8, %for.body.i25
  %i.05.i26 = phi i32 [ %inc.i29, %for.body.i25 ], [ 0, %for.body.i8 ]
    #dbg_value(i32 %i.05.i26, !992, !DIExpression(), !994)
  %arrayidx.i27 = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i26, !dbg !996
  %6 = load i32, ptr %arrayidx.i27, align 4, !dbg !996
  %arrayidx1.i28 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i26, !dbg !999
  %7 = load i32, ptr %arrayidx1.i28, align 4, !dbg !999
  %add.i = add nsw i32 %7, %6, !dbg !1000
  store i32 %add.i, ptr %arrayidx.i27, align 4, !dbg !1001
  %inc.i29 = add nuw nsw i32 %i.05.i26, 1, !dbg !1002
    #dbg_value(i32 %inc.i29, !992, !DIExpression(), !994)
  %exitcond.not.i30 = icmp eq i32 %inc.i29, 256, !dbg !1003
  br i1 %exitcond.not.i30, label %for.body.i8.1, label %for.body.i25, !dbg !1004, !llvm.loop !1005

for.body.i8.1:                                    ; preds = %for.body.i25, %for.body.i8.1
  %i.05.i9.1 = phi i32 [ %inc.i22.1, %for.body.i8.1 ], [ 0, %for.body.i25 ]
    #dbg_value(i32 %i.05.i9.1, !940, !DIExpression(), !968)
  %arrayidx.i10.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i9.1, !dbg !973
  %8 = load i32, ptr %arrayidx.i10.1, align 4, !dbg !973
  %conv.i11.1 = sext i32 %8 to i64, !dbg !974
  %arrayidx1.i12.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i9.1, !dbg !975
  %9 = load i32, ptr %arrayidx1.i12.1, align 4, !dbg !975
  %conv2.i13.1 = sext i32 %9 to i64, !dbg !975
  %mul.i14.1 = mul nsw i64 %conv2.i13.1, %conv.i11.1, !dbg !976
    #dbg_value(i64 %mul.i14.1, !948, !DIExpression(), !977)
  %10 = trunc i64 %mul.i14.1 to i32, !dbg !979
  %conv2.i.i15.1 = mul i32 %10, 58728449, !dbg !979
    #dbg_value(i32 %conv2.i.i15.1, !956, !DIExpression(), !977)
  %conv3.i.i16.1 = sext i32 %conv2.i.i15.1 to i64, !dbg !980
  %mul4.neg.i.i17.1 = mul nsw i64 %conv3.i.i16.1, -8380417, !dbg !981
  %sub.i.i18.1 = add nsw i64 %mul4.neg.i.i17.1, %mul.i14.1, !dbg !982
  %shr.i.i19.1 = lshr i64 %sub.i.i18.1, 32, !dbg !983
  %conv5.i.i20.1 = trunc nuw i64 %shr.i.i19.1 to i32, !dbg !984
    #dbg_value(i32 %conv5.i.i20.1, !956, !DIExpression(), !977)
  %arrayidx3.i21.1 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i9.1, !dbg !985
  store i32 %conv5.i.i20.1, ptr %arrayidx3.i21.1, align 4, !dbg !986
  %inc.i22.1 = add nuw nsw i32 %i.05.i9.1, 1, !dbg !987
    #dbg_value(i32 %inc.i22.1, !940, !DIExpression(), !968)
  %exitcond.not.i23.1 = icmp eq i32 %inc.i22.1, 256, !dbg !988
  br i1 %exitcond.not.i23.1, label %for.body.i25.1, label %for.body.i8.1, !dbg !989, !llvm.loop !990

for.body.i25.1:                                   ; preds = %for.body.i8.1, %for.body.i25.1
  %i.05.i26.1 = phi i32 [ %inc.i29.1, %for.body.i25.1 ], [ 0, %for.body.i8.1 ]
    #dbg_value(i32 %i.05.i26.1, !992, !DIExpression(), !994)
  %arrayidx.i27.1 = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i26.1, !dbg !996
  %11 = load i32, ptr %arrayidx.i27.1, align 4, !dbg !996
  %arrayidx1.i28.1 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i26.1, !dbg !999
  %12 = load i32, ptr %arrayidx1.i28.1, align 4, !dbg !999
  %add.i.1 = add nsw i32 %12, %11, !dbg !1000
  store i32 %add.i.1, ptr %arrayidx.i27.1, align 4, !dbg !1001
  %inc.i29.1 = add nuw nsw i32 %i.05.i26.1, 1, !dbg !1002
    #dbg_value(i32 %inc.i29.1, !992, !DIExpression(), !994)
  %exitcond.not.i30.1 = icmp eq i32 %inc.i29.1, 256, !dbg !1003
  br i1 %exitcond.not.i30.1, label %for.body.i8.2, label %for.body.i25.1, !dbg !1004, !llvm.loop !1005

for.body.i8.2:                                    ; preds = %for.body.i25.1, %for.body.i8.2
  %i.05.i9.2 = phi i32 [ %inc.i22.2, %for.body.i8.2 ], [ 0, %for.body.i25.1 ]
    #dbg_value(i32 %i.05.i9.2, !940, !DIExpression(), !968)
  %arrayidx.i10.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i9.2, !dbg !973
  %13 = load i32, ptr %arrayidx.i10.2, align 4, !dbg !973
  %conv.i11.2 = sext i32 %13 to i64, !dbg !974
  %arrayidx1.i12.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i9.2, !dbg !975
  %14 = load i32, ptr %arrayidx1.i12.2, align 4, !dbg !975
  %conv2.i13.2 = sext i32 %14 to i64, !dbg !975
  %mul.i14.2 = mul nsw i64 %conv2.i13.2, %conv.i11.2, !dbg !976
    #dbg_value(i64 %mul.i14.2, !948, !DIExpression(), !977)
  %15 = trunc i64 %mul.i14.2 to i32, !dbg !979
  %conv2.i.i15.2 = mul i32 %15, 58728449, !dbg !979
    #dbg_value(i32 %conv2.i.i15.2, !956, !DIExpression(), !977)
  %conv3.i.i16.2 = sext i32 %conv2.i.i15.2 to i64, !dbg !980
  %mul4.neg.i.i17.2 = mul nsw i64 %conv3.i.i16.2, -8380417, !dbg !981
  %sub.i.i18.2 = add nsw i64 %mul4.neg.i.i17.2, %mul.i14.2, !dbg !982
  %shr.i.i19.2 = lshr i64 %sub.i.i18.2, 32, !dbg !983
  %conv5.i.i20.2 = trunc nuw i64 %shr.i.i19.2 to i32, !dbg !984
    #dbg_value(i32 %conv5.i.i20.2, !956, !DIExpression(), !977)
  %arrayidx3.i21.2 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i9.2, !dbg !985
  store i32 %conv5.i.i20.2, ptr %arrayidx3.i21.2, align 4, !dbg !986
  %inc.i22.2 = add nuw nsw i32 %i.05.i9.2, 1, !dbg !987
    #dbg_value(i32 %inc.i22.2, !940, !DIExpression(), !968)
  %exitcond.not.i23.2 = icmp eq i32 %inc.i22.2, 256, !dbg !988
  br i1 %exitcond.not.i23.2, label %for.body.i25.2, label %for.body.i8.2, !dbg !989, !llvm.loop !990

for.body.i25.2:                                   ; preds = %for.body.i8.2, %for.body.i25.2
  %i.05.i26.2 = phi i32 [ %inc.i29.2, %for.body.i25.2 ], [ 0, %for.body.i8.2 ]
    #dbg_value(i32 %i.05.i26.2, !992, !DIExpression(), !994)
  %arrayidx.i27.2 = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i26.2, !dbg !996
  %16 = load i32, ptr %arrayidx.i27.2, align 4, !dbg !996
  %arrayidx1.i28.2 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i26.2, !dbg !999
  %17 = load i32, ptr %arrayidx1.i28.2, align 4, !dbg !999
  %add.i.2 = add nsw i32 %17, %16, !dbg !1000
  store i32 %add.i.2, ptr %arrayidx.i27.2, align 4, !dbg !1001
  %inc.i29.2 = add nuw nsw i32 %i.05.i26.2, 1, !dbg !1002
    #dbg_value(i32 %inc.i29.2, !992, !DIExpression(), !994)
  %exitcond.not.i30.2 = icmp eq i32 %inc.i29.2, 256, !dbg !1003
  br i1 %exitcond.not.i30.2, label %for.body.i8.3, label %for.body.i25.2, !dbg !1004, !llvm.loop !1005

for.body.i8.3:                                    ; preds = %for.body.i25.2, %for.body.i8.3
  %i.05.i9.3 = phi i32 [ %inc.i22.3, %for.body.i8.3 ], [ 0, %for.body.i25.2 ]
    #dbg_value(i32 %i.05.i9.3, !940, !DIExpression(), !968)
  %arrayidx.i10.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %u, i32 0, i32 4, i32 %i.05.i9.3, !dbg !973
  %18 = load i32, ptr %arrayidx.i10.3, align 4, !dbg !973
  %conv.i11.3 = sext i32 %18 to i64, !dbg !974
  %arrayidx1.i12.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i9.3, !dbg !975
  %19 = load i32, ptr %arrayidx1.i12.3, align 4, !dbg !975
  %conv2.i13.3 = sext i32 %19 to i64, !dbg !975
  %mul.i14.3 = mul nsw i64 %conv2.i13.3, %conv.i11.3, !dbg !976
    #dbg_value(i64 %mul.i14.3, !948, !DIExpression(), !977)
  %20 = trunc i64 %mul.i14.3 to i32, !dbg !979
  %conv2.i.i15.3 = mul i32 %20, 58728449, !dbg !979
    #dbg_value(i32 %conv2.i.i15.3, !956, !DIExpression(), !977)
  %conv3.i.i16.3 = sext i32 %conv2.i.i15.3 to i64, !dbg !980
  %mul4.neg.i.i17.3 = mul nsw i64 %conv3.i.i16.3, -8380417, !dbg !981
  %sub.i.i18.3 = add nsw i64 %mul4.neg.i.i17.3, %mul.i14.3, !dbg !982
  %shr.i.i19.3 = lshr i64 %sub.i.i18.3, 32, !dbg !983
  %conv5.i.i20.3 = trunc nuw i64 %shr.i.i19.3 to i32, !dbg !984
    #dbg_value(i32 %conv5.i.i20.3, !956, !DIExpression(), !977)
  %arrayidx3.i21.3 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i9.3, !dbg !985
  store i32 %conv5.i.i20.3, ptr %arrayidx3.i21.3, align 4, !dbg !986
  %inc.i22.3 = add nuw nsw i32 %i.05.i9.3, 1, !dbg !987
    #dbg_value(i32 %inc.i22.3, !940, !DIExpression(), !968)
  %exitcond.not.i23.3 = icmp eq i32 %inc.i22.3, 256, !dbg !988
  br i1 %exitcond.not.i23.3, label %for.body.i25.3, label %for.body.i8.3, !dbg !989, !llvm.loop !990

for.body.i25.3:                                   ; preds = %for.body.i8.3, %for.body.i25.3
  %i.05.i26.3 = phi i32 [ %inc.i29.3, %for.body.i25.3 ], [ 0, %for.body.i8.3 ]
    #dbg_value(i32 %i.05.i26.3, !992, !DIExpression(), !994)
  %arrayidx.i27.3 = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i26.3, !dbg !996
  %21 = load i32, ptr %arrayidx.i27.3, align 4, !dbg !996
  %arrayidx1.i28.3 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i26.3, !dbg !999
  %22 = load i32, ptr %arrayidx1.i28.3, align 4, !dbg !999
  %add.i.3 = add nsw i32 %22, %21, !dbg !1000
  store i32 %add.i.3, ptr %arrayidx.i27.3, align 4, !dbg !1001
  %inc.i29.3 = add nuw nsw i32 %i.05.i26.3, 1, !dbg !1002
    #dbg_value(i32 %inc.i29.3, !992, !DIExpression(), !994)
  %exitcond.not.i30.3 = icmp eq i32 %inc.i29.3, 256, !dbg !1003
  br i1 %exitcond.not.i30.3, label %pqcrystals_dilithium3_ref_poly_add.exit.3, label %for.body.i25.3, !dbg !1004, !llvm.loop !1005

pqcrystals_dilithium3_ref_poly_add.exit.3:        ; preds = %for.body.i25.3
    #dbg_value(i32 5, !1007, !DIExpression(), !925)
  ret void, !dbg !1008
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyvecl_uniform_eta(ptr nocapture noundef writeonly %v, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1009 {
entry:
    #dbg_value(ptr %v, !1012, !DIExpression(), !1013)
    #dbg_value(ptr %seed, !1014, !DIExpression(), !1013)
    #dbg_value(i16 %nonce, !1015, !DIExpression(), !1013)
    #dbg_value(i32 0, !1016, !DIExpression(), !1013)
    #dbg_value(i32 0, !1016, !DIExpression(), !1013)
    #dbg_value(i16 %nonce, !1015, !DIExpression(), !1013)
  %inc = add i16 %nonce, 1, !dbg !1017
    #dbg_value(i16 %inc, !1015, !DIExpression(), !1013)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef %v, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1020
    #dbg_value(i32 1, !1016, !DIExpression(), !1013)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1021
  %inc.1 = add i16 %nonce, 2, !dbg !1017
    #dbg_value(i16 %inc.1, !1015, !DIExpression(), !1013)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.1, ptr noundef %seed, i16 noundef zeroext %inc) #10, !dbg !1020
    #dbg_value(i32 2, !1016, !DIExpression(), !1013)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1021
  %inc.2 = add i16 %nonce, 3, !dbg !1017
    #dbg_value(i16 %inc.2, !1015, !DIExpression(), !1013)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.2, ptr noundef %seed, i16 noundef zeroext %inc.1) #10, !dbg !1020
    #dbg_value(i32 3, !1016, !DIExpression(), !1013)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1021
  %inc.3 = add i16 %nonce, 4, !dbg !1017
    #dbg_value(i16 %inc.3, !1015, !DIExpression(), !1013)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.3, ptr noundef %seed, i16 noundef zeroext %inc.2) #10, !dbg !1020
    #dbg_value(i32 4, !1016, !DIExpression(), !1013)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1021
    #dbg_value(i16 %nonce, !1015, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !1013)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.4, ptr noundef %seed, i16 noundef zeroext %inc.3) #10, !dbg !1020
    #dbg_value(i32 5, !1016, !DIExpression(), !1013)
  ret void, !dbg !1022
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyvecl_uniform_gamma1(ptr nocapture noundef writeonly %v, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1023 {
entry:
    #dbg_value(ptr %v, !1024, !DIExpression(), !1025)
    #dbg_value(ptr %seed, !1026, !DIExpression(), !1025)
    #dbg_value(i16 %nonce, !1027, !DIExpression(), !1025)
    #dbg_value(i32 0, !1028, !DIExpression(), !1025)
  %conv = zext i16 %nonce to i32
  %mul = mul nuw nsw i32 %conv, 5
    #dbg_value(i32 0, !1028, !DIExpression(), !1025)
    #dbg_value(i32 0, !1028, !DIExpression(), !1025)
  %conv1 = trunc i32 %mul to i16, !dbg !1029
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_gamma1(ptr noundef %v, ptr noundef %seed, i16 noundef zeroext %conv1) #10, !dbg !1032
    #dbg_value(i32 1, !1028, !DIExpression(), !1025)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1033
  %0 = trunc i32 %mul to i16, !dbg !1029
  %conv1.1 = add i16 %0, 1, !dbg !1029
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.1, ptr noundef %seed, i16 noundef zeroext %conv1.1) #10, !dbg !1032
    #dbg_value(i32 2, !1028, !DIExpression(), !1025)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1033
  %1 = trunc i32 %mul to i16, !dbg !1029
  %conv1.2 = add i16 %1, 2, !dbg !1029
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.2, ptr noundef %seed, i16 noundef zeroext %conv1.2) #10, !dbg !1032
    #dbg_value(i32 3, !1028, !DIExpression(), !1025)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1033
  %2 = trunc i32 %mul to i16, !dbg !1029
  %conv1.3 = add i16 %2, 3, !dbg !1029
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.3, ptr noundef %seed, i16 noundef zeroext %conv1.3) #10, !dbg !1032
    #dbg_value(i32 4, !1028, !DIExpression(), !1025)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1033
  %3 = trunc i32 %mul to i16, !dbg !1029
  %conv1.4 = add i16 %3, 4, !dbg !1029
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.4, ptr noundef %seed, i16 noundef zeroext %conv1.4) #10, !dbg !1032
    #dbg_value(i32 5, !1028, !DIExpression(), !1025)
  ret void, !dbg !1034
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyvecl_reduce(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1035 {
entry:
    #dbg_value(ptr %v, !1038, !DIExpression(), !1039)
    #dbg_value(i32 0, !1040, !DIExpression(), !1039)
    #dbg_value(i32 0, !1040, !DIExpression(), !1039)
  br label %for.body.i, !dbg !1041

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1047, !DIExpression(), !1048)
  %arrayidx.i = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1049
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1049
    #dbg_value(i32 %0, !1051, !DIExpression(), !1055)
  %add.i.i = add nsw i32 %0, 4194304, !dbg !1057
  %shr.i.i = ashr i32 %add.i.i, 23, !dbg !1058
    #dbg_value(i32 %shr.i.i, !1059, !DIExpression(), !1055)
  %mul.neg.i.i = mul nsw i32 %shr.i.i, -8380417, !dbg !1060
  %sub.i.i = add i32 %mul.neg.i.i, %0, !dbg !1061
    #dbg_value(i32 %sub.i.i, !1059, !DIExpression(), !1055)
  store i32 %sub.i.i, ptr %arrayidx.i, align 4, !dbg !1062
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1063
    #dbg_value(i32 %inc.i, !1047, !DIExpression(), !1048)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1064
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1041, !llvm.loop !1065

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1047, !DIExpression(), !1048)
  %arrayidx.i.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1049
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1049
    #dbg_value(i32 %1, !1051, !DIExpression(), !1055)
  %add.i.i.1 = add nsw i32 %1, 4194304, !dbg !1057
  %shr.i.i.1 = ashr i32 %add.i.i.1, 23, !dbg !1058
    #dbg_value(i32 %shr.i.i.1, !1059, !DIExpression(), !1055)
  %mul.neg.i.i.1 = mul nsw i32 %shr.i.i.1, -8380417, !dbg !1060
  %sub.i.i.1 = add i32 %mul.neg.i.i.1, %1, !dbg !1061
    #dbg_value(i32 %sub.i.i.1, !1059, !DIExpression(), !1055)
  store i32 %sub.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1062
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1063
    #dbg_value(i32 %inc.i.1, !1047, !DIExpression(), !1048)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1064
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1041, !llvm.loop !1065

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1047, !DIExpression(), !1048)
  %arrayidx.i.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1049
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1049
    #dbg_value(i32 %2, !1051, !DIExpression(), !1055)
  %add.i.i.2 = add nsw i32 %2, 4194304, !dbg !1057
  %shr.i.i.2 = ashr i32 %add.i.i.2, 23, !dbg !1058
    #dbg_value(i32 %shr.i.i.2, !1059, !DIExpression(), !1055)
  %mul.neg.i.i.2 = mul nsw i32 %shr.i.i.2, -8380417, !dbg !1060
  %sub.i.i.2 = add i32 %mul.neg.i.i.2, %2, !dbg !1061
    #dbg_value(i32 %sub.i.i.2, !1059, !DIExpression(), !1055)
  store i32 %sub.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1062
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1063
    #dbg_value(i32 %inc.i.2, !1047, !DIExpression(), !1048)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1064
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1041, !llvm.loop !1065

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1047, !DIExpression(), !1048)
  %arrayidx.i.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1049
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1049
    #dbg_value(i32 %3, !1051, !DIExpression(), !1055)
  %add.i.i.3 = add nsw i32 %3, 4194304, !dbg !1057
  %shr.i.i.3 = ashr i32 %add.i.i.3, 23, !dbg !1058
    #dbg_value(i32 %shr.i.i.3, !1059, !DIExpression(), !1055)
  %mul.neg.i.i.3 = mul nsw i32 %shr.i.i.3, -8380417, !dbg !1060
  %sub.i.i.3 = add i32 %mul.neg.i.i.3, %3, !dbg !1061
    #dbg_value(i32 %sub.i.i.3, !1059, !DIExpression(), !1055)
  store i32 %sub.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1062
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1063
    #dbg_value(i32 %inc.i.3, !1047, !DIExpression(), !1048)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1064
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1041, !llvm.loop !1065

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1047, !DIExpression(), !1048)
  %arrayidx.i.4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1049
  %4 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1049
    #dbg_value(i32 %4, !1051, !DIExpression(), !1055)
  %add.i.i.4 = add nsw i32 %4, 4194304, !dbg !1057
  %shr.i.i.4 = ashr i32 %add.i.i.4, 23, !dbg !1058
    #dbg_value(i32 %shr.i.i.4, !1059, !DIExpression(), !1055)
  %mul.neg.i.i.4 = mul nsw i32 %shr.i.i.4, -8380417, !dbg !1060
  %sub.i.i.4 = add i32 %mul.neg.i.i.4, %4, !dbg !1061
    #dbg_value(i32 %sub.i.i.4, !1059, !DIExpression(), !1055)
  store i32 %sub.i.i.4, ptr %arrayidx.i.4, align 4, !dbg !1062
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1063
    #dbg_value(i32 %inc.i.4, !1047, !DIExpression(), !1048)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1064
  br i1 %exitcond.not.i.4, label %pqcrystals_dilithium3_ref_poly_reduce.exit.4, label %for.body.i.4, !dbg !1041, !llvm.loop !1065

pqcrystals_dilithium3_ref_poly_reduce.exit.4:     ; preds = %for.body.i.4
    #dbg_value(i32 5, !1040, !DIExpression(), !1039)
  ret void, !dbg !1067
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyvecl_add(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1068 {
entry:
    #dbg_value(ptr %w, !1071, !DIExpression(), !1072)
    #dbg_value(ptr %u, !1073, !DIExpression(), !1072)
    #dbg_value(ptr %v, !1074, !DIExpression(), !1072)
    #dbg_value(i32 0, !1075, !DIExpression(), !1072)
    #dbg_value(i32 0, !1075, !DIExpression(), !1072)
  br label %for.body.i, !dbg !1076

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !992, !DIExpression(), !1080)
  %arrayidx.i = getelementptr inbounds nuw [5 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1081
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1081
  %arrayidx1.i = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1082
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1082
  %add.i = add nsw i32 %1, %0, !dbg !1083
  %arrayidx2.i = getelementptr inbounds nuw [5 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1084
  store i32 %add.i, ptr %arrayidx2.i, align 4, !dbg !1085
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1086
    #dbg_value(i32 %inc.i, !992, !DIExpression(), !1080)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1087
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1076, !llvm.loop !1088

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !992, !DIExpression(), !1080)
  %arrayidx.i.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1081
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1081
  %arrayidx1.i.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1082
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1082
  %add.i.1 = add nsw i32 %3, %2, !dbg !1083
  %arrayidx2.i.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1084
  store i32 %add.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1085
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1086
    #dbg_value(i32 %inc.i.1, !992, !DIExpression(), !1080)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1087
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1076, !llvm.loop !1088

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !992, !DIExpression(), !1080)
  %arrayidx.i.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1081
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1081
  %arrayidx1.i.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1082
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1082
  %add.i.2 = add nsw i32 %5, %4, !dbg !1083
  %arrayidx2.i.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1084
  store i32 %add.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1085
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1086
    #dbg_value(i32 %inc.i.2, !992, !DIExpression(), !1080)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1087
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1076, !llvm.loop !1088

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !992, !DIExpression(), !1080)
  %arrayidx.i.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1081
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1081
  %arrayidx1.i.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1082
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1082
  %add.i.3 = add nsw i32 %7, %6, !dbg !1083
  %arrayidx2.i.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1084
  store i32 %add.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1085
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1086
    #dbg_value(i32 %inc.i.3, !992, !DIExpression(), !1080)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1087
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1076, !llvm.loop !1088

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !992, !DIExpression(), !1080)
  %arrayidx.i.4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %u, i32 0, i32 4, i32 %i.05.i.4, !dbg !1081
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1081
  %arrayidx1.i.4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1082
  %9 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1082
  %add.i.4 = add nsw i32 %9, %8, !dbg !1083
  %arrayidx2.i.4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %w, i32 0, i32 4, i32 %i.05.i.4, !dbg !1084
  store i32 %add.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1085
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1086
    #dbg_value(i32 %inc.i.4, !992, !DIExpression(), !1080)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1087
  br i1 %exitcond.not.i.4, label %pqcrystals_dilithium3_ref_poly_add.exit.4, label %for.body.i.4, !dbg !1076, !llvm.loop !1088

pqcrystals_dilithium3_ref_poly_add.exit.4:        ; preds = %for.body.i.4
    #dbg_value(i32 5, !1075, !DIExpression(), !1072)
  ret void, !dbg !1090
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyvecl_ntt(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1091 {
entry:
    #dbg_value(ptr %v, !1092, !DIExpression(), !1093)
    #dbg_value(i32 0, !1094, !DIExpression(), !1093)
    #dbg_value(i32 0, !1094, !DIExpression(), !1093)
    #dbg_value(ptr %v, !550, !DIExpression(), !1095)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef %v) #10, !dbg !1099
    #dbg_value(i32 1, !1094, !DIExpression(), !1093)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1100
    #dbg_value(ptr %arrayidx.1, !550, !DIExpression(), !1095)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %arrayidx.1) #10, !dbg !1099
    #dbg_value(i32 2, !1094, !DIExpression(), !1093)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1100
    #dbg_value(ptr %arrayidx.2, !550, !DIExpression(), !1095)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %arrayidx.2) #10, !dbg !1099
    #dbg_value(i32 3, !1094, !DIExpression(), !1093)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1100
    #dbg_value(ptr %arrayidx.3, !550, !DIExpression(), !1095)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %arrayidx.3) #10, !dbg !1099
    #dbg_value(i32 4, !1094, !DIExpression(), !1093)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1100
    #dbg_value(ptr %arrayidx.4, !550, !DIExpression(), !1095)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %arrayidx.4) #10, !dbg !1099
    #dbg_value(i32 5, !1094, !DIExpression(), !1093)
  ret void, !dbg !1101
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyvecl_invntt_tomont(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1102 {
entry:
    #dbg_value(ptr %v, !1103, !DIExpression(), !1104)
    #dbg_value(i32 0, !1105, !DIExpression(), !1104)
    #dbg_value(i32 0, !1105, !DIExpression(), !1104)
    #dbg_value(ptr %v, !1106, !DIExpression(), !1108)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef %v) #10, !dbg !1112
    #dbg_value(i32 1, !1105, !DIExpression(), !1104)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1113
    #dbg_value(ptr %arrayidx.1, !1106, !DIExpression(), !1108)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef nonnull %arrayidx.1) #10, !dbg !1112
    #dbg_value(i32 2, !1105, !DIExpression(), !1104)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1113
    #dbg_value(ptr %arrayidx.2, !1106, !DIExpression(), !1108)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef nonnull %arrayidx.2) #10, !dbg !1112
    #dbg_value(i32 3, !1105, !DIExpression(), !1104)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1113
    #dbg_value(ptr %arrayidx.3, !1106, !DIExpression(), !1108)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef nonnull %arrayidx.3) #10, !dbg !1112
    #dbg_value(i32 4, !1105, !DIExpression(), !1104)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1113
    #dbg_value(ptr %arrayidx.4, !1106, !DIExpression(), !1108)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef nonnull %arrayidx.4) #10, !dbg !1112
    #dbg_value(i32 5, !1105, !DIExpression(), !1104)
  ret void, !dbg !1114
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyvecl_pointwise_poly_montgomery(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1115 {
entry:
    #dbg_value(ptr %r, !1118, !DIExpression(), !1119)
    #dbg_value(ptr %a, !1120, !DIExpression(), !1119)
    #dbg_value(ptr %v, !1121, !DIExpression(), !1119)
    #dbg_value(i32 0, !1122, !DIExpression(), !1119)
    #dbg_value(i32 0, !1122, !DIExpression(), !1119)
  br label %for.body.i, !dbg !1123

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !940, !DIExpression(), !1127)
  %arrayidx.i = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i, !dbg !1128
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1128
  %conv.i = sext i32 %0 to i64, !dbg !1129
  %arrayidx1.i = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1130
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1130
  %conv2.i = sext i32 %1 to i64, !dbg !1130
  %mul.i = mul nsw i64 %conv2.i, %conv.i, !dbg !1131
    #dbg_value(i64 %mul.i, !948, !DIExpression(), !1132)
  %2 = trunc i64 %mul.i to i32, !dbg !1134
  %conv2.i.i = mul i32 %2, 58728449, !dbg !1134
    #dbg_value(i32 %conv2.i.i, !956, !DIExpression(), !1132)
  %conv3.i.i = sext i32 %conv2.i.i to i64, !dbg !1135
  %mul4.neg.i.i = mul nsw i64 %conv3.i.i, -8380417, !dbg !1136
  %sub.i.i = add nsw i64 %mul4.neg.i.i, %mul.i, !dbg !1137
  %shr.i.i = lshr i64 %sub.i.i, 32, !dbg !1138
  %conv5.i.i = trunc nuw i64 %shr.i.i to i32, !dbg !1139
    #dbg_value(i32 %conv5.i.i, !956, !DIExpression(), !1132)
  %arrayidx3.i = getelementptr inbounds nuw [5 x [256 x i32]], ptr %r, i32 0, i32 0, i32 %i.05.i, !dbg !1140
  store i32 %conv5.i.i, ptr %arrayidx3.i, align 4, !dbg !1141
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1142
    #dbg_value(i32 %inc.i, !940, !DIExpression(), !1127)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1143
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1123, !llvm.loop !1144

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !940, !DIExpression(), !1127)
  %arrayidx.i.1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.1, !dbg !1128
  %3 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1128
  %conv.i.1 = sext i32 %3 to i64, !dbg !1129
  %arrayidx1.i.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1130
  %4 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1130
  %conv2.i.1 = sext i32 %4 to i64, !dbg !1130
  %mul.i.1 = mul nsw i64 %conv2.i.1, %conv.i.1, !dbg !1131
    #dbg_value(i64 %mul.i.1, !948, !DIExpression(), !1132)
  %5 = trunc i64 %mul.i.1 to i32, !dbg !1134
  %conv2.i.i.1 = mul i32 %5, 58728449, !dbg !1134
    #dbg_value(i32 %conv2.i.i.1, !956, !DIExpression(), !1132)
  %conv3.i.i.1 = sext i32 %conv2.i.i.1 to i64, !dbg !1135
  %mul4.neg.i.i.1 = mul nsw i64 %conv3.i.i.1, -8380417, !dbg !1136
  %sub.i.i.1 = add nsw i64 %mul4.neg.i.i.1, %mul.i.1, !dbg !1137
  %shr.i.i.1 = lshr i64 %sub.i.i.1, 32, !dbg !1138
  %conv5.i.i.1 = trunc nuw i64 %shr.i.i.1 to i32, !dbg !1139
    #dbg_value(i32 %conv5.i.i.1, !956, !DIExpression(), !1132)
  %arrayidx3.i.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %r, i32 0, i32 1, i32 %i.05.i.1, !dbg !1140
  store i32 %conv5.i.i.1, ptr %arrayidx3.i.1, align 4, !dbg !1141
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1142
    #dbg_value(i32 %inc.i.1, !940, !DIExpression(), !1127)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1143
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1123, !llvm.loop !1144

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !940, !DIExpression(), !1127)
  %arrayidx.i.2 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.2, !dbg !1128
  %6 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1128
  %conv.i.2 = sext i32 %6 to i64, !dbg !1129
  %arrayidx1.i.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1130
  %7 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1130
  %conv2.i.2 = sext i32 %7 to i64, !dbg !1130
  %mul.i.2 = mul nsw i64 %conv2.i.2, %conv.i.2, !dbg !1131
    #dbg_value(i64 %mul.i.2, !948, !DIExpression(), !1132)
  %8 = trunc i64 %mul.i.2 to i32, !dbg !1134
  %conv2.i.i.2 = mul i32 %8, 58728449, !dbg !1134
    #dbg_value(i32 %conv2.i.i.2, !956, !DIExpression(), !1132)
  %conv3.i.i.2 = sext i32 %conv2.i.i.2 to i64, !dbg !1135
  %mul4.neg.i.i.2 = mul nsw i64 %conv3.i.i.2, -8380417, !dbg !1136
  %sub.i.i.2 = add nsw i64 %mul4.neg.i.i.2, %mul.i.2, !dbg !1137
  %shr.i.i.2 = lshr i64 %sub.i.i.2, 32, !dbg !1138
  %conv5.i.i.2 = trunc nuw i64 %shr.i.i.2 to i32, !dbg !1139
    #dbg_value(i32 %conv5.i.i.2, !956, !DIExpression(), !1132)
  %arrayidx3.i.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %r, i32 0, i32 2, i32 %i.05.i.2, !dbg !1140
  store i32 %conv5.i.i.2, ptr %arrayidx3.i.2, align 4, !dbg !1141
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1142
    #dbg_value(i32 %inc.i.2, !940, !DIExpression(), !1127)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1143
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1123, !llvm.loop !1144

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !940, !DIExpression(), !1127)
  %arrayidx.i.3 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.3, !dbg !1128
  %9 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1128
  %conv.i.3 = sext i32 %9 to i64, !dbg !1129
  %arrayidx1.i.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1130
  %10 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1130
  %conv2.i.3 = sext i32 %10 to i64, !dbg !1130
  %mul.i.3 = mul nsw i64 %conv2.i.3, %conv.i.3, !dbg !1131
    #dbg_value(i64 %mul.i.3, !948, !DIExpression(), !1132)
  %11 = trunc i64 %mul.i.3 to i32, !dbg !1134
  %conv2.i.i.3 = mul i32 %11, 58728449, !dbg !1134
    #dbg_value(i32 %conv2.i.i.3, !956, !DIExpression(), !1132)
  %conv3.i.i.3 = sext i32 %conv2.i.i.3 to i64, !dbg !1135
  %mul4.neg.i.i.3 = mul nsw i64 %conv3.i.i.3, -8380417, !dbg !1136
  %sub.i.i.3 = add nsw i64 %mul4.neg.i.i.3, %mul.i.3, !dbg !1137
  %shr.i.i.3 = lshr i64 %sub.i.i.3, 32, !dbg !1138
  %conv5.i.i.3 = trunc nuw i64 %shr.i.i.3 to i32, !dbg !1139
    #dbg_value(i32 %conv5.i.i.3, !956, !DIExpression(), !1132)
  %arrayidx3.i.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %r, i32 0, i32 3, i32 %i.05.i.3, !dbg !1140
  store i32 %conv5.i.i.3, ptr %arrayidx3.i.3, align 4, !dbg !1141
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1142
    #dbg_value(i32 %inc.i.3, !940, !DIExpression(), !1127)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1143
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1123, !llvm.loop !1144

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !940, !DIExpression(), !1127)
  %arrayidx.i.4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.4, !dbg !1128
  %12 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1128
  %conv.i.4 = sext i32 %12 to i64, !dbg !1129
  %arrayidx1.i.4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1130
  %13 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1130
  %conv2.i.4 = sext i32 %13 to i64, !dbg !1130
  %mul.i.4 = mul nsw i64 %conv2.i.4, %conv.i.4, !dbg !1131
    #dbg_value(i64 %mul.i.4, !948, !DIExpression(), !1132)
  %14 = trunc i64 %mul.i.4 to i32, !dbg !1134
  %conv2.i.i.4 = mul i32 %14, 58728449, !dbg !1134
    #dbg_value(i32 %conv2.i.i.4, !956, !DIExpression(), !1132)
  %conv3.i.i.4 = sext i32 %conv2.i.i.4 to i64, !dbg !1135
  %mul4.neg.i.i.4 = mul nsw i64 %conv3.i.i.4, -8380417, !dbg !1136
  %sub.i.i.4 = add nsw i64 %mul4.neg.i.i.4, %mul.i.4, !dbg !1137
  %shr.i.i.4 = lshr i64 %sub.i.i.4, 32, !dbg !1138
  %conv5.i.i.4 = trunc nuw i64 %shr.i.i.4 to i32, !dbg !1139
    #dbg_value(i32 %conv5.i.i.4, !956, !DIExpression(), !1132)
  %arrayidx3.i.4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %r, i32 0, i32 4, i32 %i.05.i.4, !dbg !1140
  store i32 %conv5.i.i.4, ptr %arrayidx3.i.4, align 4, !dbg !1141
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1142
    #dbg_value(i32 %inc.i.4, !940, !DIExpression(), !1127)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1143
  br i1 %exitcond.not.i.4, label %pqcrystals_dilithium3_ref_poly_pointwise_montgomery.exit.4, label %for.body.i.4, !dbg !1123, !llvm.loop !1144

pqcrystals_dilithium3_ref_poly_pointwise_montgomery.exit.4: ; preds = %for.body.i.4
    #dbg_value(i32 5, !1122, !DIExpression(), !1119)
  ret void, !dbg !1146
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium3_ref_polyvecl_chknorm(ptr nocapture noundef readonly %v, i32 noundef %bound) local_unnamed_addr #3 !dbg !1147 {
entry:
    #dbg_value(ptr %v, !1150, !DIExpression(), !1151)
    #dbg_value(i32 %bound, !1152, !DIExpression(), !1151)
    #dbg_value(i32 0, !1153, !DIExpression(), !1151)
  %cmp.i = icmp sgt i32 %bound, 1047552
  br i1 %cmp.i, label %return, label %for.body.i, !dbg !1154

for.cond.i:                                       ; preds = %for.body.i
  %inc.i = add nuw nsw i32 %i.09.i, 1, !dbg !1163
    #dbg_value(i32 %inc.i, !1166, !DIExpression(), !1167)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1168
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1169, !llvm.loop !1170

for.body.i:                                       ; preds = %entry, %for.cond.i
  %i.09.i = phi i32 [ %inc.i, %for.cond.i ], [ 0, %entry ]
    #dbg_value(i32 %i.09.i, !1166, !DIExpression(), !1167)
  %arrayidx.i = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.09.i, !dbg !1172
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1172
    #dbg_value(i32 %0, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1167)
  %1 = tail call i32 @llvm.smin.i32(i32 %0, i32 0), !dbg !1175
  %and.i = shl i32 %1, 1, !dbg !1175
  %sub.i = sub nsw i32 %0, %and.i, !dbg !1176
    #dbg_value(i32 %sub.i, !1174, !DIExpression(), !1167)
  %cmp4.not.i = icmp slt i32 %sub.i, %bound, !dbg !1177
    #dbg_value(i32 %i.09.i, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1167)
  br i1 %cmp4.not.i, label %for.cond.i, label %return, !dbg !1177

for.body.i.1:                                     ; preds = %for.cond.i, %for.cond.i.1
  %i.09.i.1 = phi i32 [ %inc.i.1, %for.cond.i.1 ], [ 0, %for.cond.i ]
    #dbg_value(i32 %i.09.i.1, !1166, !DIExpression(), !1167)
  %arrayidx.i.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.09.i.1, !dbg !1172
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1172
    #dbg_value(i32 %2, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1167)
  %3 = tail call i32 @llvm.smin.i32(i32 %2, i32 0), !dbg !1175
  %and.i.1 = shl i32 %3, 1, !dbg !1175
  %sub.i.1 = sub nsw i32 %2, %and.i.1, !dbg !1176
    #dbg_value(i32 %sub.i.1, !1174, !DIExpression(), !1167)
  %cmp4.not.i.1 = icmp slt i32 %sub.i.1, %bound, !dbg !1177
    #dbg_value(i32 %i.09.i.1, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1167)
  br i1 %cmp4.not.i.1, label %for.cond.i.1, label %return, !dbg !1177

for.cond.i.1:                                     ; preds = %for.body.i.1
  %inc.i.1 = add nuw nsw i32 %i.09.i.1, 1, !dbg !1163
    #dbg_value(i32 %inc.i.1, !1166, !DIExpression(), !1167)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1168
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1169, !llvm.loop !1170

for.body.i.2:                                     ; preds = %for.cond.i.1, %for.cond.i.2
  %i.09.i.2 = phi i32 [ %inc.i.2, %for.cond.i.2 ], [ 0, %for.cond.i.1 ]
    #dbg_value(i32 %i.09.i.2, !1166, !DIExpression(), !1167)
  %arrayidx.i.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.09.i.2, !dbg !1172
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1172
    #dbg_value(i32 %4, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1167)
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 0), !dbg !1175
  %and.i.2 = shl i32 %5, 1, !dbg !1175
  %sub.i.2 = sub nsw i32 %4, %and.i.2, !dbg !1176
    #dbg_value(i32 %sub.i.2, !1174, !DIExpression(), !1167)
  %cmp4.not.i.2 = icmp slt i32 %sub.i.2, %bound, !dbg !1177
    #dbg_value(i32 %i.09.i.2, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1167)
  br i1 %cmp4.not.i.2, label %for.cond.i.2, label %return, !dbg !1177

for.cond.i.2:                                     ; preds = %for.body.i.2
  %inc.i.2 = add nuw nsw i32 %i.09.i.2, 1, !dbg !1163
    #dbg_value(i32 %inc.i.2, !1166, !DIExpression(), !1167)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1168
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1169, !llvm.loop !1170

for.body.i.3:                                     ; preds = %for.cond.i.2, %for.cond.i.3
  %i.09.i.3 = phi i32 [ %inc.i.3, %for.cond.i.3 ], [ 0, %for.cond.i.2 ]
    #dbg_value(i32 %i.09.i.3, !1166, !DIExpression(), !1167)
  %arrayidx.i.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.09.i.3, !dbg !1172
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1172
    #dbg_value(i32 %6, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1167)
  %7 = tail call i32 @llvm.smin.i32(i32 %6, i32 0), !dbg !1175
  %and.i.3 = shl i32 %7, 1, !dbg !1175
  %sub.i.3 = sub nsw i32 %6, %and.i.3, !dbg !1176
    #dbg_value(i32 %sub.i.3, !1174, !DIExpression(), !1167)
  %cmp4.not.i.3 = icmp slt i32 %sub.i.3, %bound, !dbg !1177
    #dbg_value(i32 %i.09.i.3, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1167)
  br i1 %cmp4.not.i.3, label %for.cond.i.3, label %return, !dbg !1177

for.cond.i.3:                                     ; preds = %for.body.i.3
  %inc.i.3 = add nuw nsw i32 %i.09.i.3, 1, !dbg !1163
    #dbg_value(i32 %inc.i.3, !1166, !DIExpression(), !1167)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1168
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1169, !llvm.loop !1170

for.body.i.4:                                     ; preds = %for.cond.i.3, %for.cond.i.4
  %i.09.i.4 = phi i32 [ %inc.i.4, %for.cond.i.4 ], [ 0, %for.cond.i.3 ]
    #dbg_value(i32 %i.09.i.4, !1166, !DIExpression(), !1167)
  %arrayidx.i.4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.09.i.4, !dbg !1172
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1172
    #dbg_value(i32 %8, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1167)
  %9 = tail call i32 @llvm.smin.i32(i32 %8, i32 0), !dbg !1175
  %and.i.4 = shl i32 %9, 1, !dbg !1175
  %sub.i.4 = sub nsw i32 %8, %and.i.4, !dbg !1176
    #dbg_value(i32 %sub.i.4, !1174, !DIExpression(), !1167)
  %cmp4.not.i.4 = icmp slt i32 %sub.i.4, %bound, !dbg !1177
    #dbg_value(i32 %i.09.i.4, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1167)
  br i1 %cmp4.not.i.4, label %for.cond.i.4, label %return, !dbg !1177

for.cond.i.4:                                     ; preds = %for.body.i.4
  %inc.i.4 = add nuw nsw i32 %i.09.i.4, 1, !dbg !1163
    #dbg_value(i32 %inc.i.4, !1166, !DIExpression(), !1167)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1168
  br i1 %exitcond.not.i.4, label %return, label %for.body.i.4, !dbg !1169, !llvm.loop !1170

return:                                           ; preds = %for.body.i, %for.body.i.1, %for.body.i.2, %for.body.i.3, %for.body.i.4, %for.cond.i.4, %entry
  %retval.0 = phi i32 [ 1, %entry ], [ 1, %for.body.i.4 ], [ 0, %for.cond.i.4 ], [ 1, %for.body.i.3 ], [ 1, %for.body.i.2 ], [ 1, %for.body.i.1 ], [ 1, %for.body.i ], !dbg !1151
  ret i32 %retval.0, !dbg !1179
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_uniform_eta(ptr nocapture noundef writeonly %v, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1180 {
entry:
    #dbg_value(ptr %v, !1183, !DIExpression(), !1184)
    #dbg_value(ptr %seed, !1185, !DIExpression(), !1184)
    #dbg_value(i16 %nonce, !1186, !DIExpression(), !1184)
    #dbg_value(i32 0, !1187, !DIExpression(), !1184)
    #dbg_value(i32 0, !1187, !DIExpression(), !1184)
    #dbg_value(i16 %nonce, !1186, !DIExpression(), !1184)
  %inc = add i16 %nonce, 1, !dbg !1188
    #dbg_value(i16 %inc, !1186, !DIExpression(), !1184)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef %v, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1191
    #dbg_value(i32 1, !1187, !DIExpression(), !1184)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1192
  %inc.1 = add i16 %nonce, 2, !dbg !1188
    #dbg_value(i16 %inc.1, !1186, !DIExpression(), !1184)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.1, ptr noundef %seed, i16 noundef zeroext %inc) #10, !dbg !1191
    #dbg_value(i32 2, !1187, !DIExpression(), !1184)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1192
  %inc.2 = add i16 %nonce, 3, !dbg !1188
    #dbg_value(i16 %inc.2, !1186, !DIExpression(), !1184)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.2, ptr noundef %seed, i16 noundef zeroext %inc.1) #10, !dbg !1191
    #dbg_value(i32 3, !1187, !DIExpression(), !1184)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1192
  %inc.3 = add i16 %nonce, 4, !dbg !1188
    #dbg_value(i16 %inc.3, !1186, !DIExpression(), !1184)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.3, ptr noundef %seed, i16 noundef zeroext %inc.2) #10, !dbg !1191
    #dbg_value(i32 4, !1187, !DIExpression(), !1184)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1192
  %inc.4 = add i16 %nonce, 5, !dbg !1188
    #dbg_value(i16 %inc.4, !1186, !DIExpression(), !1184)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.4, ptr noundef %seed, i16 noundef zeroext %inc.3) #10, !dbg !1191
    #dbg_value(i32 5, !1187, !DIExpression(), !1184)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1192
    #dbg_value(i16 %nonce, !1186, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !1184)
  tail call void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.5, ptr noundef %seed, i16 noundef zeroext %inc.4) #10, !dbg !1191
    #dbg_value(i32 6, !1187, !DIExpression(), !1184)
  ret void, !dbg !1193
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_reduce(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1194 {
entry:
    #dbg_value(ptr %v, !1197, !DIExpression(), !1198)
    #dbg_value(i32 0, !1199, !DIExpression(), !1198)
    #dbg_value(i32 0, !1199, !DIExpression(), !1198)
  br label %for.body.i, !dbg !1200

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1047, !DIExpression(), !1204)
  %arrayidx.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1205
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1205
    #dbg_value(i32 %0, !1051, !DIExpression(), !1206)
  %add.i.i = add nsw i32 %0, 4194304, !dbg !1208
  %shr.i.i = ashr i32 %add.i.i, 23, !dbg !1209
    #dbg_value(i32 %shr.i.i, !1059, !DIExpression(), !1206)
  %mul.neg.i.i = mul nsw i32 %shr.i.i, -8380417, !dbg !1210
  %sub.i.i = add i32 %mul.neg.i.i, %0, !dbg !1211
    #dbg_value(i32 %sub.i.i, !1059, !DIExpression(), !1206)
  store i32 %sub.i.i, ptr %arrayidx.i, align 4, !dbg !1212
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1213
    #dbg_value(i32 %inc.i, !1047, !DIExpression(), !1204)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1214
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1200, !llvm.loop !1215

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1047, !DIExpression(), !1204)
  %arrayidx.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1205
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1205
    #dbg_value(i32 %1, !1051, !DIExpression(), !1206)
  %add.i.i.1 = add nsw i32 %1, 4194304, !dbg !1208
  %shr.i.i.1 = ashr i32 %add.i.i.1, 23, !dbg !1209
    #dbg_value(i32 %shr.i.i.1, !1059, !DIExpression(), !1206)
  %mul.neg.i.i.1 = mul nsw i32 %shr.i.i.1, -8380417, !dbg !1210
  %sub.i.i.1 = add i32 %mul.neg.i.i.1, %1, !dbg !1211
    #dbg_value(i32 %sub.i.i.1, !1059, !DIExpression(), !1206)
  store i32 %sub.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1212
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1213
    #dbg_value(i32 %inc.i.1, !1047, !DIExpression(), !1204)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1214
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1200, !llvm.loop !1215

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1047, !DIExpression(), !1204)
  %arrayidx.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1205
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1205
    #dbg_value(i32 %2, !1051, !DIExpression(), !1206)
  %add.i.i.2 = add nsw i32 %2, 4194304, !dbg !1208
  %shr.i.i.2 = ashr i32 %add.i.i.2, 23, !dbg !1209
    #dbg_value(i32 %shr.i.i.2, !1059, !DIExpression(), !1206)
  %mul.neg.i.i.2 = mul nsw i32 %shr.i.i.2, -8380417, !dbg !1210
  %sub.i.i.2 = add i32 %mul.neg.i.i.2, %2, !dbg !1211
    #dbg_value(i32 %sub.i.i.2, !1059, !DIExpression(), !1206)
  store i32 %sub.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1212
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1213
    #dbg_value(i32 %inc.i.2, !1047, !DIExpression(), !1204)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1214
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1200, !llvm.loop !1215

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1047, !DIExpression(), !1204)
  %arrayidx.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1205
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1205
    #dbg_value(i32 %3, !1051, !DIExpression(), !1206)
  %add.i.i.3 = add nsw i32 %3, 4194304, !dbg !1208
  %shr.i.i.3 = ashr i32 %add.i.i.3, 23, !dbg !1209
    #dbg_value(i32 %shr.i.i.3, !1059, !DIExpression(), !1206)
  %mul.neg.i.i.3 = mul nsw i32 %shr.i.i.3, -8380417, !dbg !1210
  %sub.i.i.3 = add i32 %mul.neg.i.i.3, %3, !dbg !1211
    #dbg_value(i32 %sub.i.i.3, !1059, !DIExpression(), !1206)
  store i32 %sub.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1212
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1213
    #dbg_value(i32 %inc.i.3, !1047, !DIExpression(), !1204)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1214
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1200, !llvm.loop !1215

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1047, !DIExpression(), !1204)
  %arrayidx.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1205
  %4 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1205
    #dbg_value(i32 %4, !1051, !DIExpression(), !1206)
  %add.i.i.4 = add nsw i32 %4, 4194304, !dbg !1208
  %shr.i.i.4 = ashr i32 %add.i.i.4, 23, !dbg !1209
    #dbg_value(i32 %shr.i.i.4, !1059, !DIExpression(), !1206)
  %mul.neg.i.i.4 = mul nsw i32 %shr.i.i.4, -8380417, !dbg !1210
  %sub.i.i.4 = add i32 %mul.neg.i.i.4, %4, !dbg !1211
    #dbg_value(i32 %sub.i.i.4, !1059, !DIExpression(), !1206)
  store i32 %sub.i.i.4, ptr %arrayidx.i.4, align 4, !dbg !1212
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1213
    #dbg_value(i32 %inc.i.4, !1047, !DIExpression(), !1204)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1214
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1200, !llvm.loop !1215

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1047, !DIExpression(), !1204)
  %arrayidx.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1205
  %5 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1205
    #dbg_value(i32 %5, !1051, !DIExpression(), !1206)
  %add.i.i.5 = add nsw i32 %5, 4194304, !dbg !1208
  %shr.i.i.5 = ashr i32 %add.i.i.5, 23, !dbg !1209
    #dbg_value(i32 %shr.i.i.5, !1059, !DIExpression(), !1206)
  %mul.neg.i.i.5 = mul nsw i32 %shr.i.i.5, -8380417, !dbg !1210
  %sub.i.i.5 = add i32 %mul.neg.i.i.5, %5, !dbg !1211
    #dbg_value(i32 %sub.i.i.5, !1059, !DIExpression(), !1206)
  store i32 %sub.i.i.5, ptr %arrayidx.i.5, align 4, !dbg !1212
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1213
    #dbg_value(i32 %inc.i.5, !1047, !DIExpression(), !1204)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1214
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium3_ref_poly_reduce.exit.5, label %for.body.i.5, !dbg !1200, !llvm.loop !1215

pqcrystals_dilithium3_ref_poly_reduce.exit.5:     ; preds = %for.body.i.5
    #dbg_value(i32 6, !1199, !DIExpression(), !1198)
  ret void, !dbg !1217
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_caddq(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1218 {
entry:
    #dbg_value(ptr %v, !1219, !DIExpression(), !1220)
    #dbg_value(i32 0, !1221, !DIExpression(), !1220)
    #dbg_value(i32 0, !1221, !DIExpression(), !1220)
  br label %for.body.i, !dbg !1222

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1228, !DIExpression(), !1229)
  %arrayidx.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1230
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1230
    #dbg_value(i32 %0, !1232, !DIExpression(), !1234)
  %isneg.i.i = icmp slt i32 %0, 0, !dbg !1236
  %and.i.i = select i1 %isneg.i.i, i32 8380417, i32 0, !dbg !1236
  %add.i.i = add nsw i32 %and.i.i, %0, !dbg !1237
    #dbg_value(i32 %add.i.i, !1232, !DIExpression(), !1234)
  store i32 %add.i.i, ptr %arrayidx.i, align 4, !dbg !1238
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1239
    #dbg_value(i32 %inc.i, !1228, !DIExpression(), !1229)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1240
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1222, !llvm.loop !1241

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1228, !DIExpression(), !1229)
  %arrayidx.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1230
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1230
    #dbg_value(i32 %1, !1232, !DIExpression(), !1234)
  %isneg.i.i.1 = icmp slt i32 %1, 0, !dbg !1236
  %and.i.i.1 = select i1 %isneg.i.i.1, i32 8380417, i32 0, !dbg !1236
  %add.i.i.1 = add nsw i32 %and.i.i.1, %1, !dbg !1237
    #dbg_value(i32 %add.i.i.1, !1232, !DIExpression(), !1234)
  store i32 %add.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1238
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1239
    #dbg_value(i32 %inc.i.1, !1228, !DIExpression(), !1229)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1240
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1222, !llvm.loop !1241

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1228, !DIExpression(), !1229)
  %arrayidx.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1230
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1230
    #dbg_value(i32 %2, !1232, !DIExpression(), !1234)
  %isneg.i.i.2 = icmp slt i32 %2, 0, !dbg !1236
  %and.i.i.2 = select i1 %isneg.i.i.2, i32 8380417, i32 0, !dbg !1236
  %add.i.i.2 = add nsw i32 %and.i.i.2, %2, !dbg !1237
    #dbg_value(i32 %add.i.i.2, !1232, !DIExpression(), !1234)
  store i32 %add.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1238
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1239
    #dbg_value(i32 %inc.i.2, !1228, !DIExpression(), !1229)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1240
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1222, !llvm.loop !1241

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1228, !DIExpression(), !1229)
  %arrayidx.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1230
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1230
    #dbg_value(i32 %3, !1232, !DIExpression(), !1234)
  %isneg.i.i.3 = icmp slt i32 %3, 0, !dbg !1236
  %and.i.i.3 = select i1 %isneg.i.i.3, i32 8380417, i32 0, !dbg !1236
  %add.i.i.3 = add nsw i32 %and.i.i.3, %3, !dbg !1237
    #dbg_value(i32 %add.i.i.3, !1232, !DIExpression(), !1234)
  store i32 %add.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1238
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1239
    #dbg_value(i32 %inc.i.3, !1228, !DIExpression(), !1229)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1240
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1222, !llvm.loop !1241

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1228, !DIExpression(), !1229)
  %arrayidx.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1230
  %4 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1230
    #dbg_value(i32 %4, !1232, !DIExpression(), !1234)
  %isneg.i.i.4 = icmp slt i32 %4, 0, !dbg !1236
  %and.i.i.4 = select i1 %isneg.i.i.4, i32 8380417, i32 0, !dbg !1236
  %add.i.i.4 = add nsw i32 %and.i.i.4, %4, !dbg !1237
    #dbg_value(i32 %add.i.i.4, !1232, !DIExpression(), !1234)
  store i32 %add.i.i.4, ptr %arrayidx.i.4, align 4, !dbg !1238
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1239
    #dbg_value(i32 %inc.i.4, !1228, !DIExpression(), !1229)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1240
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1222, !llvm.loop !1241

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1228, !DIExpression(), !1229)
  %arrayidx.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1230
  %5 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1230
    #dbg_value(i32 %5, !1232, !DIExpression(), !1234)
  %isneg.i.i.5 = icmp slt i32 %5, 0, !dbg !1236
  %and.i.i.5 = select i1 %isneg.i.i.5, i32 8380417, i32 0, !dbg !1236
  %add.i.i.5 = add nsw i32 %and.i.i.5, %5, !dbg !1237
    #dbg_value(i32 %add.i.i.5, !1232, !DIExpression(), !1234)
  store i32 %add.i.i.5, ptr %arrayidx.i.5, align 4, !dbg !1238
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1239
    #dbg_value(i32 %inc.i.5, !1228, !DIExpression(), !1229)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1240
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium3_ref_poly_caddq.exit.5, label %for.body.i.5, !dbg !1222, !llvm.loop !1241

pqcrystals_dilithium3_ref_poly_caddq.exit.5:      ; preds = %for.body.i.5
    #dbg_value(i32 6, !1221, !DIExpression(), !1220)
  ret void, !dbg !1243
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_add(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1244 {
entry:
    #dbg_value(ptr %w, !1249, !DIExpression(), !1250)
    #dbg_value(ptr %u, !1251, !DIExpression(), !1250)
    #dbg_value(ptr %v, !1252, !DIExpression(), !1250)
    #dbg_value(i32 0, !1253, !DIExpression(), !1250)
    #dbg_value(i32 0, !1253, !DIExpression(), !1250)
  br label %for.body.i, !dbg !1254

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !992, !DIExpression(), !1258)
  %arrayidx.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1259
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1259
  %arrayidx1.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1260
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1260
  %add.i = add nsw i32 %1, %0, !dbg !1261
  %arrayidx2.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1262
  store i32 %add.i, ptr %arrayidx2.i, align 4, !dbg !1263
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1264
    #dbg_value(i32 %inc.i, !992, !DIExpression(), !1258)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1265
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1254, !llvm.loop !1266

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !992, !DIExpression(), !1258)
  %arrayidx.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1259
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1259
  %arrayidx1.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1260
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1260
  %add.i.1 = add nsw i32 %3, %2, !dbg !1261
  %arrayidx2.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1262
  store i32 %add.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1263
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1264
    #dbg_value(i32 %inc.i.1, !992, !DIExpression(), !1258)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1265
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1254, !llvm.loop !1266

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !992, !DIExpression(), !1258)
  %arrayidx.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1259
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1259
  %arrayidx1.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1260
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1260
  %add.i.2 = add nsw i32 %5, %4, !dbg !1261
  %arrayidx2.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1262
  store i32 %add.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1263
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1264
    #dbg_value(i32 %inc.i.2, !992, !DIExpression(), !1258)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1265
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1254, !llvm.loop !1266

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !992, !DIExpression(), !1258)
  %arrayidx.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1259
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1259
  %arrayidx1.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1260
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1260
  %add.i.3 = add nsw i32 %7, %6, !dbg !1261
  %arrayidx2.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1262
  store i32 %add.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1263
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1264
    #dbg_value(i32 %inc.i.3, !992, !DIExpression(), !1258)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1265
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1254, !llvm.loop !1266

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !992, !DIExpression(), !1258)
  %arrayidx.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 4, i32 %i.05.i.4, !dbg !1259
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1259
  %arrayidx1.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1260
  %9 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1260
  %add.i.4 = add nsw i32 %9, %8, !dbg !1261
  %arrayidx2.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 4, i32 %i.05.i.4, !dbg !1262
  store i32 %add.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1263
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1264
    #dbg_value(i32 %inc.i.4, !992, !DIExpression(), !1258)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1265
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1254, !llvm.loop !1266

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !992, !DIExpression(), !1258)
  %arrayidx.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 5, i32 %i.05.i.5, !dbg !1259
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1259
  %arrayidx1.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1260
  %11 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1260
  %add.i.5 = add nsw i32 %11, %10, !dbg !1261
  %arrayidx2.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 5, i32 %i.05.i.5, !dbg !1262
  store i32 %add.i.5, ptr %arrayidx2.i.5, align 4, !dbg !1263
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1264
    #dbg_value(i32 %inc.i.5, !992, !DIExpression(), !1258)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1265
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium3_ref_poly_add.exit.5, label %for.body.i.5, !dbg !1254, !llvm.loop !1266

pqcrystals_dilithium3_ref_poly_add.exit.5:        ; preds = %for.body.i.5
    #dbg_value(i32 6, !1253, !DIExpression(), !1250)
  ret void, !dbg !1268
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_sub(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1269 {
entry:
    #dbg_value(ptr %w, !1270, !DIExpression(), !1271)
    #dbg_value(ptr %u, !1272, !DIExpression(), !1271)
    #dbg_value(ptr %v, !1273, !DIExpression(), !1271)
    #dbg_value(i32 0, !1274, !DIExpression(), !1271)
    #dbg_value(i32 0, !1274, !DIExpression(), !1271)
  br label %for.body.i, !dbg !1275

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1281, !DIExpression(), !1282)
  %arrayidx.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1283
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1283
  %arrayidx1.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1285
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1285
  %sub.i = sub nsw i32 %0, %1, !dbg !1286
  %arrayidx2.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1287
  store i32 %sub.i, ptr %arrayidx2.i, align 4, !dbg !1288
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1289
    #dbg_value(i32 %inc.i, !1281, !DIExpression(), !1282)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1290
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1275, !llvm.loop !1291

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1281, !DIExpression(), !1282)
  %arrayidx.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1283
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1283
  %arrayidx1.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1285
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1285
  %sub.i.1 = sub nsw i32 %2, %3, !dbg !1286
  %arrayidx2.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1287
  store i32 %sub.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1288
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1289
    #dbg_value(i32 %inc.i.1, !1281, !DIExpression(), !1282)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1290
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1275, !llvm.loop !1291

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1281, !DIExpression(), !1282)
  %arrayidx.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1283
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1283
  %arrayidx1.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1285
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1285
  %sub.i.2 = sub nsw i32 %4, %5, !dbg !1286
  %arrayidx2.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1287
  store i32 %sub.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1288
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1289
    #dbg_value(i32 %inc.i.2, !1281, !DIExpression(), !1282)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1290
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1275, !llvm.loop !1291

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1281, !DIExpression(), !1282)
  %arrayidx.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1283
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1283
  %arrayidx1.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1285
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1285
  %sub.i.3 = sub nsw i32 %6, %7, !dbg !1286
  %arrayidx2.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1287
  store i32 %sub.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1288
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1289
    #dbg_value(i32 %inc.i.3, !1281, !DIExpression(), !1282)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1290
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1275, !llvm.loop !1291

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1281, !DIExpression(), !1282)
  %arrayidx.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 4, i32 %i.05.i.4, !dbg !1283
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1283
  %arrayidx1.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1285
  %9 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1285
  %sub.i.4 = sub nsw i32 %8, %9, !dbg !1286
  %arrayidx2.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 4, i32 %i.05.i.4, !dbg !1287
  store i32 %sub.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1288
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1289
    #dbg_value(i32 %inc.i.4, !1281, !DIExpression(), !1282)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1290
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1275, !llvm.loop !1291

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1281, !DIExpression(), !1282)
  %arrayidx.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 5, i32 %i.05.i.5, !dbg !1283
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1283
  %arrayidx1.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1285
  %11 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1285
  %sub.i.5 = sub nsw i32 %10, %11, !dbg !1286
  %arrayidx2.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 5, i32 %i.05.i.5, !dbg !1287
  store i32 %sub.i.5, ptr %arrayidx2.i.5, align 4, !dbg !1288
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1289
    #dbg_value(i32 %inc.i.5, !1281, !DIExpression(), !1282)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1290
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium3_ref_poly_sub.exit.5, label %for.body.i.5, !dbg !1275, !llvm.loop !1291

pqcrystals_dilithium3_ref_poly_sub.exit.5:        ; preds = %for.body.i.5
    #dbg_value(i32 6, !1274, !DIExpression(), !1271)
  ret void, !dbg !1293
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_shiftl(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1294 {
entry:
    #dbg_value(ptr %v, !1295, !DIExpression(), !1296)
    #dbg_value(i32 0, !1297, !DIExpression(), !1296)
    #dbg_value(i32 0, !1297, !DIExpression(), !1296)
  br label %for.body.i, !dbg !1298

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.03.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.03.i, !1304, !DIExpression(), !1305)
  %arrayidx.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.03.i, !dbg !1306
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1308
  %shl.i = shl i32 %0, 13, !dbg !1308
  store i32 %shl.i, ptr %arrayidx.i, align 4, !dbg !1308
  %inc.i = add nuw nsw i32 %i.03.i, 1, !dbg !1309
    #dbg_value(i32 %inc.i, !1304, !DIExpression(), !1305)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1310
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1298, !llvm.loop !1311

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.03.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.03.i.1, !1304, !DIExpression(), !1305)
  %arrayidx.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.03.i.1, !dbg !1306
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1308
  %shl.i.1 = shl i32 %1, 13, !dbg !1308
  store i32 %shl.i.1, ptr %arrayidx.i.1, align 4, !dbg !1308
  %inc.i.1 = add nuw nsw i32 %i.03.i.1, 1, !dbg !1309
    #dbg_value(i32 %inc.i.1, !1304, !DIExpression(), !1305)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1310
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1298, !llvm.loop !1311

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.03.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.03.i.2, !1304, !DIExpression(), !1305)
  %arrayidx.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.03.i.2, !dbg !1306
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1308
  %shl.i.2 = shl i32 %2, 13, !dbg !1308
  store i32 %shl.i.2, ptr %arrayidx.i.2, align 4, !dbg !1308
  %inc.i.2 = add nuw nsw i32 %i.03.i.2, 1, !dbg !1309
    #dbg_value(i32 %inc.i.2, !1304, !DIExpression(), !1305)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1310
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1298, !llvm.loop !1311

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.03.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.03.i.3, !1304, !DIExpression(), !1305)
  %arrayidx.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.03.i.3, !dbg !1306
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1308
  %shl.i.3 = shl i32 %3, 13, !dbg !1308
  store i32 %shl.i.3, ptr %arrayidx.i.3, align 4, !dbg !1308
  %inc.i.3 = add nuw nsw i32 %i.03.i.3, 1, !dbg !1309
    #dbg_value(i32 %inc.i.3, !1304, !DIExpression(), !1305)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1310
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1298, !llvm.loop !1311

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.03.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.03.i.4, !1304, !DIExpression(), !1305)
  %arrayidx.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.03.i.4, !dbg !1306
  %4 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1308
  %shl.i.4 = shl i32 %4, 13, !dbg !1308
  store i32 %shl.i.4, ptr %arrayidx.i.4, align 4, !dbg !1308
  %inc.i.4 = add nuw nsw i32 %i.03.i.4, 1, !dbg !1309
    #dbg_value(i32 %inc.i.4, !1304, !DIExpression(), !1305)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1310
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1298, !llvm.loop !1311

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.03.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.03.i.5, !1304, !DIExpression(), !1305)
  %arrayidx.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.03.i.5, !dbg !1306
  %5 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1308
  %shl.i.5 = shl i32 %5, 13, !dbg !1308
  store i32 %shl.i.5, ptr %arrayidx.i.5, align 4, !dbg !1308
  %inc.i.5 = add nuw nsw i32 %i.03.i.5, 1, !dbg !1309
    #dbg_value(i32 %inc.i.5, !1304, !DIExpression(), !1305)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1310
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium3_ref_poly_shiftl.exit.5, label %for.body.i.5, !dbg !1298, !llvm.loop !1311

pqcrystals_dilithium3_ref_poly_shiftl.exit.5:     ; preds = %for.body.i.5
    #dbg_value(i32 6, !1297, !DIExpression(), !1296)
  ret void, !dbg !1313
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_ntt(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1314 {
entry:
    #dbg_value(ptr %v, !1315, !DIExpression(), !1316)
    #dbg_value(i32 0, !1317, !DIExpression(), !1316)
    #dbg_value(i32 0, !1317, !DIExpression(), !1316)
    #dbg_value(ptr %v, !550, !DIExpression(), !1318)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef %v) #10, !dbg !1322
    #dbg_value(i32 1, !1317, !DIExpression(), !1316)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1323
    #dbg_value(ptr %arrayidx.1, !550, !DIExpression(), !1318)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %arrayidx.1) #10, !dbg !1322
    #dbg_value(i32 2, !1317, !DIExpression(), !1316)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1323
    #dbg_value(ptr %arrayidx.2, !550, !DIExpression(), !1318)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %arrayidx.2) #10, !dbg !1322
    #dbg_value(i32 3, !1317, !DIExpression(), !1316)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1323
    #dbg_value(ptr %arrayidx.3, !550, !DIExpression(), !1318)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %arrayidx.3) #10, !dbg !1322
    #dbg_value(i32 4, !1317, !DIExpression(), !1316)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1323
    #dbg_value(ptr %arrayidx.4, !550, !DIExpression(), !1318)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %arrayidx.4) #10, !dbg !1322
    #dbg_value(i32 5, !1317, !DIExpression(), !1316)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1323
    #dbg_value(ptr %arrayidx.5, !550, !DIExpression(), !1318)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef nonnull %arrayidx.5) #10, !dbg !1322
    #dbg_value(i32 6, !1317, !DIExpression(), !1316)
  ret void, !dbg !1324
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_invntt_tomont(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1325 {
entry:
    #dbg_value(ptr %v, !1326, !DIExpression(), !1327)
    #dbg_value(i32 0, !1328, !DIExpression(), !1327)
    #dbg_value(i32 0, !1328, !DIExpression(), !1327)
    #dbg_value(ptr %v, !1106, !DIExpression(), !1329)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef %v) #10, !dbg !1333
    #dbg_value(i32 1, !1328, !DIExpression(), !1327)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1334
    #dbg_value(ptr %arrayidx.1, !1106, !DIExpression(), !1329)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef nonnull %arrayidx.1) #10, !dbg !1333
    #dbg_value(i32 2, !1328, !DIExpression(), !1327)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1334
    #dbg_value(ptr %arrayidx.2, !1106, !DIExpression(), !1329)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef nonnull %arrayidx.2) #10, !dbg !1333
    #dbg_value(i32 3, !1328, !DIExpression(), !1327)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1334
    #dbg_value(ptr %arrayidx.3, !1106, !DIExpression(), !1329)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef nonnull %arrayidx.3) #10, !dbg !1333
    #dbg_value(i32 4, !1328, !DIExpression(), !1327)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1334
    #dbg_value(ptr %arrayidx.4, !1106, !DIExpression(), !1329)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef nonnull %arrayidx.4) #10, !dbg !1333
    #dbg_value(i32 5, !1328, !DIExpression(), !1327)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1334
    #dbg_value(ptr %arrayidx.5, !1106, !DIExpression(), !1329)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef nonnull %arrayidx.5) #10, !dbg !1333
    #dbg_value(i32 6, !1328, !DIExpression(), !1327)
  ret void, !dbg !1335
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_pointwise_poly_montgomery(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1336 {
entry:
    #dbg_value(ptr %r, !1339, !DIExpression(), !1340)
    #dbg_value(ptr %a, !1341, !DIExpression(), !1340)
    #dbg_value(ptr %v, !1342, !DIExpression(), !1340)
    #dbg_value(i32 0, !1343, !DIExpression(), !1340)
    #dbg_value(i32 0, !1343, !DIExpression(), !1340)
  br label %for.body.i, !dbg !1344

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !940, !DIExpression(), !1348)
  %arrayidx.i = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i, !dbg !1349
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1349
  %conv.i = sext i32 %0 to i64, !dbg !1350
  %arrayidx1.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1351
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1351
  %conv2.i = sext i32 %1 to i64, !dbg !1351
  %mul.i = mul nsw i64 %conv2.i, %conv.i, !dbg !1352
    #dbg_value(i64 %mul.i, !948, !DIExpression(), !1353)
  %2 = trunc i64 %mul.i to i32, !dbg !1355
  %conv2.i.i = mul i32 %2, 58728449, !dbg !1355
    #dbg_value(i32 %conv2.i.i, !956, !DIExpression(), !1353)
  %conv3.i.i = sext i32 %conv2.i.i to i64, !dbg !1356
  %mul4.neg.i.i = mul nsw i64 %conv3.i.i, -8380417, !dbg !1357
  %sub.i.i = add nsw i64 %mul4.neg.i.i, %mul.i, !dbg !1358
  %shr.i.i = lshr i64 %sub.i.i, 32, !dbg !1359
  %conv5.i.i = trunc nuw i64 %shr.i.i to i32, !dbg !1360
    #dbg_value(i32 %conv5.i.i, !956, !DIExpression(), !1353)
  %arrayidx3.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %r, i32 0, i32 0, i32 %i.05.i, !dbg !1361
  store i32 %conv5.i.i, ptr %arrayidx3.i, align 4, !dbg !1362
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1363
    #dbg_value(i32 %inc.i, !940, !DIExpression(), !1348)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1364
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1344, !llvm.loop !1365

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !940, !DIExpression(), !1348)
  %arrayidx.i.1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.1, !dbg !1349
  %3 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1349
  %conv.i.1 = sext i32 %3 to i64, !dbg !1350
  %arrayidx1.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1351
  %4 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1351
  %conv2.i.1 = sext i32 %4 to i64, !dbg !1351
  %mul.i.1 = mul nsw i64 %conv2.i.1, %conv.i.1, !dbg !1352
    #dbg_value(i64 %mul.i.1, !948, !DIExpression(), !1353)
  %5 = trunc i64 %mul.i.1 to i32, !dbg !1355
  %conv2.i.i.1 = mul i32 %5, 58728449, !dbg !1355
    #dbg_value(i32 %conv2.i.i.1, !956, !DIExpression(), !1353)
  %conv3.i.i.1 = sext i32 %conv2.i.i.1 to i64, !dbg !1356
  %mul4.neg.i.i.1 = mul nsw i64 %conv3.i.i.1, -8380417, !dbg !1357
  %sub.i.i.1 = add nsw i64 %mul4.neg.i.i.1, %mul.i.1, !dbg !1358
  %shr.i.i.1 = lshr i64 %sub.i.i.1, 32, !dbg !1359
  %conv5.i.i.1 = trunc nuw i64 %shr.i.i.1 to i32, !dbg !1360
    #dbg_value(i32 %conv5.i.i.1, !956, !DIExpression(), !1353)
  %arrayidx3.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %r, i32 0, i32 1, i32 %i.05.i.1, !dbg !1361
  store i32 %conv5.i.i.1, ptr %arrayidx3.i.1, align 4, !dbg !1362
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1363
    #dbg_value(i32 %inc.i.1, !940, !DIExpression(), !1348)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1364
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1344, !llvm.loop !1365

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !940, !DIExpression(), !1348)
  %arrayidx.i.2 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.2, !dbg !1349
  %6 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1349
  %conv.i.2 = sext i32 %6 to i64, !dbg !1350
  %arrayidx1.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1351
  %7 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1351
  %conv2.i.2 = sext i32 %7 to i64, !dbg !1351
  %mul.i.2 = mul nsw i64 %conv2.i.2, %conv.i.2, !dbg !1352
    #dbg_value(i64 %mul.i.2, !948, !DIExpression(), !1353)
  %8 = trunc i64 %mul.i.2 to i32, !dbg !1355
  %conv2.i.i.2 = mul i32 %8, 58728449, !dbg !1355
    #dbg_value(i32 %conv2.i.i.2, !956, !DIExpression(), !1353)
  %conv3.i.i.2 = sext i32 %conv2.i.i.2 to i64, !dbg !1356
  %mul4.neg.i.i.2 = mul nsw i64 %conv3.i.i.2, -8380417, !dbg !1357
  %sub.i.i.2 = add nsw i64 %mul4.neg.i.i.2, %mul.i.2, !dbg !1358
  %shr.i.i.2 = lshr i64 %sub.i.i.2, 32, !dbg !1359
  %conv5.i.i.2 = trunc nuw i64 %shr.i.i.2 to i32, !dbg !1360
    #dbg_value(i32 %conv5.i.i.2, !956, !DIExpression(), !1353)
  %arrayidx3.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %r, i32 0, i32 2, i32 %i.05.i.2, !dbg !1361
  store i32 %conv5.i.i.2, ptr %arrayidx3.i.2, align 4, !dbg !1362
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1363
    #dbg_value(i32 %inc.i.2, !940, !DIExpression(), !1348)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1364
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1344, !llvm.loop !1365

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !940, !DIExpression(), !1348)
  %arrayidx.i.3 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.3, !dbg !1349
  %9 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1349
  %conv.i.3 = sext i32 %9 to i64, !dbg !1350
  %arrayidx1.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1351
  %10 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1351
  %conv2.i.3 = sext i32 %10 to i64, !dbg !1351
  %mul.i.3 = mul nsw i64 %conv2.i.3, %conv.i.3, !dbg !1352
    #dbg_value(i64 %mul.i.3, !948, !DIExpression(), !1353)
  %11 = trunc i64 %mul.i.3 to i32, !dbg !1355
  %conv2.i.i.3 = mul i32 %11, 58728449, !dbg !1355
    #dbg_value(i32 %conv2.i.i.3, !956, !DIExpression(), !1353)
  %conv3.i.i.3 = sext i32 %conv2.i.i.3 to i64, !dbg !1356
  %mul4.neg.i.i.3 = mul nsw i64 %conv3.i.i.3, -8380417, !dbg !1357
  %sub.i.i.3 = add nsw i64 %mul4.neg.i.i.3, %mul.i.3, !dbg !1358
  %shr.i.i.3 = lshr i64 %sub.i.i.3, 32, !dbg !1359
  %conv5.i.i.3 = trunc nuw i64 %shr.i.i.3 to i32, !dbg !1360
    #dbg_value(i32 %conv5.i.i.3, !956, !DIExpression(), !1353)
  %arrayidx3.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %r, i32 0, i32 3, i32 %i.05.i.3, !dbg !1361
  store i32 %conv5.i.i.3, ptr %arrayidx3.i.3, align 4, !dbg !1362
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1363
    #dbg_value(i32 %inc.i.3, !940, !DIExpression(), !1348)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1364
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1344, !llvm.loop !1365

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !940, !DIExpression(), !1348)
  %arrayidx.i.4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.4, !dbg !1349
  %12 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1349
  %conv.i.4 = sext i32 %12 to i64, !dbg !1350
  %arrayidx1.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1351
  %13 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1351
  %conv2.i.4 = sext i32 %13 to i64, !dbg !1351
  %mul.i.4 = mul nsw i64 %conv2.i.4, %conv.i.4, !dbg !1352
    #dbg_value(i64 %mul.i.4, !948, !DIExpression(), !1353)
  %14 = trunc i64 %mul.i.4 to i32, !dbg !1355
  %conv2.i.i.4 = mul i32 %14, 58728449, !dbg !1355
    #dbg_value(i32 %conv2.i.i.4, !956, !DIExpression(), !1353)
  %conv3.i.i.4 = sext i32 %conv2.i.i.4 to i64, !dbg !1356
  %mul4.neg.i.i.4 = mul nsw i64 %conv3.i.i.4, -8380417, !dbg !1357
  %sub.i.i.4 = add nsw i64 %mul4.neg.i.i.4, %mul.i.4, !dbg !1358
  %shr.i.i.4 = lshr i64 %sub.i.i.4, 32, !dbg !1359
  %conv5.i.i.4 = trunc nuw i64 %shr.i.i.4 to i32, !dbg !1360
    #dbg_value(i32 %conv5.i.i.4, !956, !DIExpression(), !1353)
  %arrayidx3.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %r, i32 0, i32 4, i32 %i.05.i.4, !dbg !1361
  store i32 %conv5.i.i.4, ptr %arrayidx3.i.4, align 4, !dbg !1362
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1363
    #dbg_value(i32 %inc.i.4, !940, !DIExpression(), !1348)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1364
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1344, !llvm.loop !1365

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !940, !DIExpression(), !1348)
  %arrayidx.i.5 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.5, !dbg !1349
  %15 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1349
  %conv.i.5 = sext i32 %15 to i64, !dbg !1350
  %arrayidx1.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1351
  %16 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1351
  %conv2.i.5 = sext i32 %16 to i64, !dbg !1351
  %mul.i.5 = mul nsw i64 %conv2.i.5, %conv.i.5, !dbg !1352
    #dbg_value(i64 %mul.i.5, !948, !DIExpression(), !1353)
  %17 = trunc i64 %mul.i.5 to i32, !dbg !1355
  %conv2.i.i.5 = mul i32 %17, 58728449, !dbg !1355
    #dbg_value(i32 %conv2.i.i.5, !956, !DIExpression(), !1353)
  %conv3.i.i.5 = sext i32 %conv2.i.i.5 to i64, !dbg !1356
  %mul4.neg.i.i.5 = mul nsw i64 %conv3.i.i.5, -8380417, !dbg !1357
  %sub.i.i.5 = add nsw i64 %mul4.neg.i.i.5, %mul.i.5, !dbg !1358
  %shr.i.i.5 = lshr i64 %sub.i.i.5, 32, !dbg !1359
  %conv5.i.i.5 = trunc nuw i64 %shr.i.i.5 to i32, !dbg !1360
    #dbg_value(i32 %conv5.i.i.5, !956, !DIExpression(), !1353)
  %arrayidx3.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %r, i32 0, i32 5, i32 %i.05.i.5, !dbg !1361
  store i32 %conv5.i.i.5, ptr %arrayidx3.i.5, align 4, !dbg !1362
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1363
    #dbg_value(i32 %inc.i.5, !940, !DIExpression(), !1348)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1364
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium3_ref_poly_pointwise_montgomery.exit.5, label %for.body.i.5, !dbg !1344, !llvm.loop !1365

pqcrystals_dilithium3_ref_poly_pointwise_montgomery.exit.5: ; preds = %for.body.i.5
    #dbg_value(i32 6, !1343, !DIExpression(), !1340)
  ret void, !dbg !1367
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium3_ref_polyveck_chknorm(ptr nocapture noundef readonly %v, i32 noundef %bound) local_unnamed_addr #3 !dbg !1368 {
entry:
    #dbg_value(ptr %v, !1371, !DIExpression(), !1372)
    #dbg_value(i32 %bound, !1373, !DIExpression(), !1372)
    #dbg_value(i32 0, !1374, !DIExpression(), !1372)
  %cmp.i = icmp sgt i32 %bound, 1047552
  br i1 %cmp.i, label %return, label %for.body.i, !dbg !1375

for.cond.i:                                       ; preds = %for.body.i
  %inc.i = add nuw nsw i32 %i.09.i, 1, !dbg !1380
    #dbg_value(i32 %inc.i, !1166, !DIExpression(), !1381)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1382
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1383, !llvm.loop !1384

for.body.i:                                       ; preds = %entry, %for.cond.i
  %i.09.i = phi i32 [ %inc.i, %for.cond.i ], [ 0, %entry ]
    #dbg_value(i32 %i.09.i, !1166, !DIExpression(), !1381)
  %arrayidx.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.09.i, !dbg !1386
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1386
    #dbg_value(i32 %0, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1381)
  %1 = tail call i32 @llvm.smin.i32(i32 %0, i32 0), !dbg !1387
  %and.i = shl i32 %1, 1, !dbg !1387
  %sub.i = sub nsw i32 %0, %and.i, !dbg !1388
    #dbg_value(i32 %sub.i, !1174, !DIExpression(), !1381)
  %cmp4.not.i = icmp slt i32 %sub.i, %bound, !dbg !1389
    #dbg_value(i32 %i.09.i, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1381)
  br i1 %cmp4.not.i, label %for.cond.i, label %return, !dbg !1389

for.body.i.1:                                     ; preds = %for.cond.i, %for.cond.i.1
  %i.09.i.1 = phi i32 [ %inc.i.1, %for.cond.i.1 ], [ 0, %for.cond.i ]
    #dbg_value(i32 %i.09.i.1, !1166, !DIExpression(), !1381)
  %arrayidx.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.09.i.1, !dbg !1386
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1386
    #dbg_value(i32 %2, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1381)
  %3 = tail call i32 @llvm.smin.i32(i32 %2, i32 0), !dbg !1387
  %and.i.1 = shl i32 %3, 1, !dbg !1387
  %sub.i.1 = sub nsw i32 %2, %and.i.1, !dbg !1388
    #dbg_value(i32 %sub.i.1, !1174, !DIExpression(), !1381)
  %cmp4.not.i.1 = icmp slt i32 %sub.i.1, %bound, !dbg !1389
    #dbg_value(i32 %i.09.i.1, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1381)
  br i1 %cmp4.not.i.1, label %for.cond.i.1, label %return, !dbg !1389

for.cond.i.1:                                     ; preds = %for.body.i.1
  %inc.i.1 = add nuw nsw i32 %i.09.i.1, 1, !dbg !1380
    #dbg_value(i32 %inc.i.1, !1166, !DIExpression(), !1381)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1382
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1383, !llvm.loop !1384

for.body.i.2:                                     ; preds = %for.cond.i.1, %for.cond.i.2
  %i.09.i.2 = phi i32 [ %inc.i.2, %for.cond.i.2 ], [ 0, %for.cond.i.1 ]
    #dbg_value(i32 %i.09.i.2, !1166, !DIExpression(), !1381)
  %arrayidx.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.09.i.2, !dbg !1386
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1386
    #dbg_value(i32 %4, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1381)
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 0), !dbg !1387
  %and.i.2 = shl i32 %5, 1, !dbg !1387
  %sub.i.2 = sub nsw i32 %4, %and.i.2, !dbg !1388
    #dbg_value(i32 %sub.i.2, !1174, !DIExpression(), !1381)
  %cmp4.not.i.2 = icmp slt i32 %sub.i.2, %bound, !dbg !1389
    #dbg_value(i32 %i.09.i.2, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1381)
  br i1 %cmp4.not.i.2, label %for.cond.i.2, label %return, !dbg !1389

for.cond.i.2:                                     ; preds = %for.body.i.2
  %inc.i.2 = add nuw nsw i32 %i.09.i.2, 1, !dbg !1380
    #dbg_value(i32 %inc.i.2, !1166, !DIExpression(), !1381)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1382
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1383, !llvm.loop !1384

for.body.i.3:                                     ; preds = %for.cond.i.2, %for.cond.i.3
  %i.09.i.3 = phi i32 [ %inc.i.3, %for.cond.i.3 ], [ 0, %for.cond.i.2 ]
    #dbg_value(i32 %i.09.i.3, !1166, !DIExpression(), !1381)
  %arrayidx.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.09.i.3, !dbg !1386
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1386
    #dbg_value(i32 %6, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1381)
  %7 = tail call i32 @llvm.smin.i32(i32 %6, i32 0), !dbg !1387
  %and.i.3 = shl i32 %7, 1, !dbg !1387
  %sub.i.3 = sub nsw i32 %6, %and.i.3, !dbg !1388
    #dbg_value(i32 %sub.i.3, !1174, !DIExpression(), !1381)
  %cmp4.not.i.3 = icmp slt i32 %sub.i.3, %bound, !dbg !1389
    #dbg_value(i32 %i.09.i.3, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1381)
  br i1 %cmp4.not.i.3, label %for.cond.i.3, label %return, !dbg !1389

for.cond.i.3:                                     ; preds = %for.body.i.3
  %inc.i.3 = add nuw nsw i32 %i.09.i.3, 1, !dbg !1380
    #dbg_value(i32 %inc.i.3, !1166, !DIExpression(), !1381)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1382
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1383, !llvm.loop !1384

for.body.i.4:                                     ; preds = %for.cond.i.3, %for.cond.i.4
  %i.09.i.4 = phi i32 [ %inc.i.4, %for.cond.i.4 ], [ 0, %for.cond.i.3 ]
    #dbg_value(i32 %i.09.i.4, !1166, !DIExpression(), !1381)
  %arrayidx.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.09.i.4, !dbg !1386
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1386
    #dbg_value(i32 %8, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1381)
  %9 = tail call i32 @llvm.smin.i32(i32 %8, i32 0), !dbg !1387
  %and.i.4 = shl i32 %9, 1, !dbg !1387
  %sub.i.4 = sub nsw i32 %8, %and.i.4, !dbg !1388
    #dbg_value(i32 %sub.i.4, !1174, !DIExpression(), !1381)
  %cmp4.not.i.4 = icmp slt i32 %sub.i.4, %bound, !dbg !1389
    #dbg_value(i32 %i.09.i.4, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1381)
  br i1 %cmp4.not.i.4, label %for.cond.i.4, label %return, !dbg !1389

for.cond.i.4:                                     ; preds = %for.body.i.4
  %inc.i.4 = add nuw nsw i32 %i.09.i.4, 1, !dbg !1380
    #dbg_value(i32 %inc.i.4, !1166, !DIExpression(), !1381)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1382
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1383, !llvm.loop !1384

for.body.i.5:                                     ; preds = %for.cond.i.4, %for.cond.i.5
  %i.09.i.5 = phi i32 [ %inc.i.5, %for.cond.i.5 ], [ 0, %for.cond.i.4 ]
    #dbg_value(i32 %i.09.i.5, !1166, !DIExpression(), !1381)
  %arrayidx.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.09.i.5, !dbg !1386
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1386
    #dbg_value(i32 %10, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1381)
  %11 = tail call i32 @llvm.smin.i32(i32 %10, i32 0), !dbg !1387
  %and.i.5 = shl i32 %11, 1, !dbg !1387
  %sub.i.5 = sub nsw i32 %10, %and.i.5, !dbg !1388
    #dbg_value(i32 %sub.i.5, !1174, !DIExpression(), !1381)
  %cmp4.not.i.5 = icmp slt i32 %sub.i.5, %bound, !dbg !1389
    #dbg_value(i32 %i.09.i.5, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1381)
  br i1 %cmp4.not.i.5, label %for.cond.i.5, label %return, !dbg !1389

for.cond.i.5:                                     ; preds = %for.body.i.5
  %inc.i.5 = add nuw nsw i32 %i.09.i.5, 1, !dbg !1380
    #dbg_value(i32 %inc.i.5, !1166, !DIExpression(), !1381)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1382
  br i1 %exitcond.not.i.5, label %return, label %for.body.i.5, !dbg !1383, !llvm.loop !1384

return:                                           ; preds = %for.body.i, %for.body.i.1, %for.body.i.2, %for.body.i.3, %for.body.i.4, %for.body.i.5, %for.cond.i.5, %entry
  %retval.0 = phi i32 [ 1, %entry ], [ 1, %for.body.i.5 ], [ 0, %for.cond.i.5 ], [ 1, %for.body.i.4 ], [ 1, %for.body.i.3 ], [ 1, %for.body.i.2 ], [ 1, %for.body.i.1 ], [ 1, %for.body.i ], !dbg !1372
  ret i32 %retval.0, !dbg !1390
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_power2round(ptr nocapture noundef writeonly %v1, ptr nocapture noundef writeonly %v0, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1391 {
entry:
    #dbg_value(ptr %v1, !1394, !DIExpression(), !1395)
    #dbg_value(ptr %v0, !1396, !DIExpression(), !1395)
    #dbg_value(ptr %v, !1397, !DIExpression(), !1395)
    #dbg_value(i32 0, !1398, !DIExpression(), !1395)
    #dbg_value(i32 0, !1398, !DIExpression(), !1395)
  br label %for.body.i, !dbg !1399

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1407, !DIExpression(), !1408)
  %arrayidx.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 0, i32 %i.05.i, !dbg !1409
  %arrayidx1.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1411
  %0 = load i32, ptr %arrayidx1.i, align 4, !dbg !1411
    #dbg_value(ptr %arrayidx.i, !1412, !DIExpression(), !1418)
    #dbg_value(i32 %0, !1420, !DIExpression(), !1418)
  %sub.i.i = add nsw i32 %0, 4095, !dbg !1421
  %shr.i.i = ashr i32 %sub.i.i, 13, !dbg !1422
    #dbg_value(i32 %shr.i.i, !1423, !DIExpression(), !1418)
  %shl.i.i = and i32 %sub.i.i, -8192, !dbg !1424
  %sub1.i.i = sub nsw i32 %0, %shl.i.i, !dbg !1425
  store i32 %sub1.i.i, ptr %arrayidx.i, align 4, !dbg !1426
  %arrayidx2.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 0, i32 %i.05.i, !dbg !1427
  store i32 %shr.i.i, ptr %arrayidx2.i, align 4, !dbg !1428
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1429
    #dbg_value(i32 %inc.i, !1407, !DIExpression(), !1408)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1430
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1399, !llvm.loop !1431

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1407, !DIExpression(), !1408)
  %arrayidx.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 1, i32 %i.05.i.1, !dbg !1409
  %arrayidx1.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1411
  %1 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1411
    #dbg_value(ptr %arrayidx.i.1, !1412, !DIExpression(), !1418)
    #dbg_value(i32 %1, !1420, !DIExpression(), !1418)
  %sub.i.i.1 = add nsw i32 %1, 4095, !dbg !1421
  %shr.i.i.1 = ashr i32 %sub.i.i.1, 13, !dbg !1422
    #dbg_value(i32 %shr.i.i.1, !1423, !DIExpression(), !1418)
  %shl.i.i.1 = and i32 %sub.i.i.1, -8192, !dbg !1424
  %sub1.i.i.1 = sub nsw i32 %1, %shl.i.i.1, !dbg !1425
  store i32 %sub1.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1426
  %arrayidx2.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 1, i32 %i.05.i.1, !dbg !1427
  store i32 %shr.i.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1428
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1429
    #dbg_value(i32 %inc.i.1, !1407, !DIExpression(), !1408)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1430
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1399, !llvm.loop !1431

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1407, !DIExpression(), !1408)
  %arrayidx.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 2, i32 %i.05.i.2, !dbg !1409
  %arrayidx1.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1411
  %2 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1411
    #dbg_value(ptr %arrayidx.i.2, !1412, !DIExpression(), !1418)
    #dbg_value(i32 %2, !1420, !DIExpression(), !1418)
  %sub.i.i.2 = add nsw i32 %2, 4095, !dbg !1421
  %shr.i.i.2 = ashr i32 %sub.i.i.2, 13, !dbg !1422
    #dbg_value(i32 %shr.i.i.2, !1423, !DIExpression(), !1418)
  %shl.i.i.2 = and i32 %sub.i.i.2, -8192, !dbg !1424
  %sub1.i.i.2 = sub nsw i32 %2, %shl.i.i.2, !dbg !1425
  store i32 %sub1.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1426
  %arrayidx2.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 2, i32 %i.05.i.2, !dbg !1427
  store i32 %shr.i.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1428
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1429
    #dbg_value(i32 %inc.i.2, !1407, !DIExpression(), !1408)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1430
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1399, !llvm.loop !1431

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1407, !DIExpression(), !1408)
  %arrayidx.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 3, i32 %i.05.i.3, !dbg !1409
  %arrayidx1.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1411
  %3 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1411
    #dbg_value(ptr %arrayidx.i.3, !1412, !DIExpression(), !1418)
    #dbg_value(i32 %3, !1420, !DIExpression(), !1418)
  %sub.i.i.3 = add nsw i32 %3, 4095, !dbg !1421
  %shr.i.i.3 = ashr i32 %sub.i.i.3, 13, !dbg !1422
    #dbg_value(i32 %shr.i.i.3, !1423, !DIExpression(), !1418)
  %shl.i.i.3 = and i32 %sub.i.i.3, -8192, !dbg !1424
  %sub1.i.i.3 = sub nsw i32 %3, %shl.i.i.3, !dbg !1425
  store i32 %sub1.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1426
  %arrayidx2.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 3, i32 %i.05.i.3, !dbg !1427
  store i32 %shr.i.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1428
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1429
    #dbg_value(i32 %inc.i.3, !1407, !DIExpression(), !1408)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1430
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1399, !llvm.loop !1431

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1407, !DIExpression(), !1408)
  %arrayidx.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 4, i32 %i.05.i.4, !dbg !1409
  %arrayidx1.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1411
  %4 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1411
    #dbg_value(ptr %arrayidx.i.4, !1412, !DIExpression(), !1418)
    #dbg_value(i32 %4, !1420, !DIExpression(), !1418)
  %sub.i.i.4 = add nsw i32 %4, 4095, !dbg !1421
  %shr.i.i.4 = ashr i32 %sub.i.i.4, 13, !dbg !1422
    #dbg_value(i32 %shr.i.i.4, !1423, !DIExpression(), !1418)
  %shl.i.i.4 = and i32 %sub.i.i.4, -8192, !dbg !1424
  %sub1.i.i.4 = sub nsw i32 %4, %shl.i.i.4, !dbg !1425
  store i32 %sub1.i.i.4, ptr %arrayidx.i.4, align 4, !dbg !1426
  %arrayidx2.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 4, i32 %i.05.i.4, !dbg !1427
  store i32 %shr.i.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1428
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1429
    #dbg_value(i32 %inc.i.4, !1407, !DIExpression(), !1408)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1430
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1399, !llvm.loop !1431

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1407, !DIExpression(), !1408)
  %arrayidx.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 5, i32 %i.05.i.5, !dbg !1409
  %arrayidx1.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1411
  %5 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1411
    #dbg_value(ptr %arrayidx.i.5, !1412, !DIExpression(), !1418)
    #dbg_value(i32 %5, !1420, !DIExpression(), !1418)
  %sub.i.i.5 = add nsw i32 %5, 4095, !dbg !1421
  %shr.i.i.5 = ashr i32 %sub.i.i.5, 13, !dbg !1422
    #dbg_value(i32 %shr.i.i.5, !1423, !DIExpression(), !1418)
  %shl.i.i.5 = and i32 %sub.i.i.5, -8192, !dbg !1424
  %sub1.i.i.5 = sub nsw i32 %5, %shl.i.i.5, !dbg !1425
  store i32 %sub1.i.i.5, ptr %arrayidx.i.5, align 4, !dbg !1426
  %arrayidx2.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 5, i32 %i.05.i.5, !dbg !1427
  store i32 %shr.i.i.5, ptr %arrayidx2.i.5, align 4, !dbg !1428
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1429
    #dbg_value(i32 %inc.i.5, !1407, !DIExpression(), !1408)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1430
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium3_ref_poly_power2round.exit.5, label %for.body.i.5, !dbg !1399, !llvm.loop !1431

pqcrystals_dilithium3_ref_poly_power2round.exit.5: ; preds = %for.body.i.5
    #dbg_value(i32 6, !1398, !DIExpression(), !1395)
  ret void, !dbg !1433
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_decompose(ptr nocapture noundef writeonly %v1, ptr nocapture noundef writeonly %v0, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1434 {
entry:
    #dbg_value(ptr %v1, !1435, !DIExpression(), !1436)
    #dbg_value(ptr %v0, !1437, !DIExpression(), !1436)
    #dbg_value(ptr %v, !1438, !DIExpression(), !1436)
    #dbg_value(i32 0, !1439, !DIExpression(), !1436)
    #dbg_value(i32 0, !1439, !DIExpression(), !1436)
  tail call void @pqcrystals_dilithium3_ref_poly_decompose(ptr noundef %v1, ptr noundef %v0, ptr noundef %v) #10, !dbg !1440
    #dbg_value(i32 1, !1439, !DIExpression(), !1436)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v1, i32 1024, !dbg !1443
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %v0, i32 1024, !dbg !1444
  %arrayidx2.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1445
  tail call void @pqcrystals_dilithium3_ref_poly_decompose(ptr noundef nonnull %arrayidx.1, ptr noundef nonnull %arrayidx1.1, ptr noundef nonnull %arrayidx2.1) #10, !dbg !1440
    #dbg_value(i32 2, !1439, !DIExpression(), !1436)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v1, i32 2048, !dbg !1443
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %v0, i32 2048, !dbg !1444
  %arrayidx2.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1445
  tail call void @pqcrystals_dilithium3_ref_poly_decompose(ptr noundef nonnull %arrayidx.2, ptr noundef nonnull %arrayidx1.2, ptr noundef nonnull %arrayidx2.2) #10, !dbg !1440
    #dbg_value(i32 3, !1439, !DIExpression(), !1436)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v1, i32 3072, !dbg !1443
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %v0, i32 3072, !dbg !1444
  %arrayidx2.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1445
  tail call void @pqcrystals_dilithium3_ref_poly_decompose(ptr noundef nonnull %arrayidx.3, ptr noundef nonnull %arrayidx1.3, ptr noundef nonnull %arrayidx2.3) #10, !dbg !1440
    #dbg_value(i32 4, !1439, !DIExpression(), !1436)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v1, i32 4096, !dbg !1443
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %v0, i32 4096, !dbg !1444
  %arrayidx2.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1445
  tail call void @pqcrystals_dilithium3_ref_poly_decompose(ptr noundef nonnull %arrayidx.4, ptr noundef nonnull %arrayidx1.4, ptr noundef nonnull %arrayidx2.4) #10, !dbg !1440
    #dbg_value(i32 5, !1439, !DIExpression(), !1436)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v1, i32 5120, !dbg !1443
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %v0, i32 5120, !dbg !1444
  %arrayidx2.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1445
  tail call void @pqcrystals_dilithium3_ref_poly_decompose(ptr noundef nonnull %arrayidx.5, ptr noundef nonnull %arrayidx1.5, ptr noundef nonnull %arrayidx2.5) #10, !dbg !1440
    #dbg_value(i32 6, !1439, !DIExpression(), !1436)
  ret void, !dbg !1446
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local i32 @pqcrystals_dilithium3_ref_polyveck_make_hint(ptr nocapture noundef writeonly %h, ptr nocapture noundef readonly %v0, ptr nocapture noundef readonly %v1) local_unnamed_addr #2 !dbg !1447 {
entry:
    #dbg_value(ptr %h, !1450, !DIExpression(), !1451)
    #dbg_value(ptr %v0, !1452, !DIExpression(), !1451)
    #dbg_value(ptr %v1, !1453, !DIExpression(), !1451)
    #dbg_value(i32 0, !1454, !DIExpression(), !1451)
    #dbg_value(i32 0, !1455, !DIExpression(), !1451)
    #dbg_value(i32 0, !1454, !DIExpression(), !1451)
    #dbg_value(i32 0, !1455, !DIExpression(), !1451)
  br label %for.body.i, !dbg !1456

for.body.i:                                       ; preds = %entry, %for.body.i
  %s.09.i = phi i32 [ %add.i, %for.body.i ], [ 0, %entry ]
  %i.08.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %s.09.i, !1464, !DIExpression(), !1465)
    #dbg_value(i32 %i.08.i, !1466, !DIExpression(), !1465)
  %arrayidx.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 0, i32 %i.08.i, !dbg !1467
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1467
  %arrayidx1.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 0, i32 %i.08.i, !dbg !1470
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1470
    #dbg_value(i32 %0, !1471, !DIExpression(), !1475)
    #dbg_value(i32 %1, !1477, !DIExpression(), !1475)
  %2 = add i32 %0, -261889, !dbg !1478
  %or.cond.i.i = icmp ult i32 %2, -523777, !dbg !1478
  %cmp3.i.i = icmp eq i32 %0, -261888, !dbg !1478
  %cmp4.i.i = icmp ne i32 %1, 0, !dbg !1478
  %or.cond1.i.i = and i1 %cmp3.i.i, %cmp4.i.i, !dbg !1478
  %narrow.i.i = or i1 %or.cond.i.i, %or.cond1.i.i, !dbg !1478
  %retval.0.i.i = zext i1 %narrow.i.i to i32, !dbg !1478
  %arrayidx2.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 0, i32 %i.08.i, !dbg !1480
  store i32 %retval.0.i.i, ptr %arrayidx2.i, align 4, !dbg !1481
  %add.i = add i32 %s.09.i, %retval.0.i.i, !dbg !1482
    #dbg_value(i32 %add.i, !1464, !DIExpression(), !1465)
  %inc.i = add nuw nsw i32 %i.08.i, 1, !dbg !1483
    #dbg_value(i32 %inc.i, !1466, !DIExpression(), !1465)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1484
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1456, !llvm.loop !1485

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %s.09.i.1 = phi i32 [ %add.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
  %i.08.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %s.09.i.1, !1464, !DIExpression(), !1465)
    #dbg_value(i32 %i.08.i.1, !1466, !DIExpression(), !1465)
  %arrayidx.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 1, i32 %i.08.i.1, !dbg !1467
  %3 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1467
  %arrayidx1.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 1, i32 %i.08.i.1, !dbg !1470
  %4 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1470
    #dbg_value(i32 %3, !1471, !DIExpression(), !1475)
    #dbg_value(i32 %4, !1477, !DIExpression(), !1475)
  %5 = add i32 %3, -261889, !dbg !1478
  %or.cond.i.i.1 = icmp ult i32 %5, -523777, !dbg !1478
  %cmp3.i.i.1 = icmp eq i32 %3, -261888, !dbg !1478
  %cmp4.i.i.1 = icmp ne i32 %4, 0, !dbg !1478
  %or.cond1.i.i.1 = and i1 %cmp3.i.i.1, %cmp4.i.i.1, !dbg !1478
  %narrow.i.i.1 = or i1 %or.cond.i.i.1, %or.cond1.i.i.1, !dbg !1478
  %retval.0.i.i.1 = zext i1 %narrow.i.i.1 to i32, !dbg !1478
  %arrayidx2.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 1, i32 %i.08.i.1, !dbg !1480
  store i32 %retval.0.i.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1481
  %add.i.1 = add i32 %s.09.i.1, %retval.0.i.i.1, !dbg !1482
    #dbg_value(i32 %add.i.1, !1464, !DIExpression(), !1465)
  %inc.i.1 = add nuw nsw i32 %i.08.i.1, 1, !dbg !1483
    #dbg_value(i32 %inc.i.1, !1466, !DIExpression(), !1465)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1484
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1456, !llvm.loop !1485

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %s.09.i.2 = phi i32 [ %add.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
  %i.08.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %s.09.i.2, !1464, !DIExpression(), !1465)
    #dbg_value(i32 %i.08.i.2, !1466, !DIExpression(), !1465)
  %arrayidx.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 2, i32 %i.08.i.2, !dbg !1467
  %6 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1467
  %arrayidx1.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 2, i32 %i.08.i.2, !dbg !1470
  %7 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1470
    #dbg_value(i32 %6, !1471, !DIExpression(), !1475)
    #dbg_value(i32 %7, !1477, !DIExpression(), !1475)
  %8 = add i32 %6, -261889, !dbg !1478
  %or.cond.i.i.2 = icmp ult i32 %8, -523777, !dbg !1478
  %cmp3.i.i.2 = icmp eq i32 %6, -261888, !dbg !1478
  %cmp4.i.i.2 = icmp ne i32 %7, 0, !dbg !1478
  %or.cond1.i.i.2 = and i1 %cmp3.i.i.2, %cmp4.i.i.2, !dbg !1478
  %narrow.i.i.2 = or i1 %or.cond.i.i.2, %or.cond1.i.i.2, !dbg !1478
  %retval.0.i.i.2 = zext i1 %narrow.i.i.2 to i32, !dbg !1478
  %arrayidx2.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 2, i32 %i.08.i.2, !dbg !1480
  store i32 %retval.0.i.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1481
  %add.i.2 = add i32 %s.09.i.2, %retval.0.i.i.2, !dbg !1482
    #dbg_value(i32 %add.i.2, !1464, !DIExpression(), !1465)
  %inc.i.2 = add nuw nsw i32 %i.08.i.2, 1, !dbg !1483
    #dbg_value(i32 %inc.i.2, !1466, !DIExpression(), !1465)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1484
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1456, !llvm.loop !1485

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %s.09.i.3 = phi i32 [ %add.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
  %i.08.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %s.09.i.3, !1464, !DIExpression(), !1465)
    #dbg_value(i32 %i.08.i.3, !1466, !DIExpression(), !1465)
  %arrayidx.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 3, i32 %i.08.i.3, !dbg !1467
  %9 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1467
  %arrayidx1.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 3, i32 %i.08.i.3, !dbg !1470
  %10 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1470
    #dbg_value(i32 %9, !1471, !DIExpression(), !1475)
    #dbg_value(i32 %10, !1477, !DIExpression(), !1475)
  %11 = add i32 %9, -261889, !dbg !1478
  %or.cond.i.i.3 = icmp ult i32 %11, -523777, !dbg !1478
  %cmp3.i.i.3 = icmp eq i32 %9, -261888, !dbg !1478
  %cmp4.i.i.3 = icmp ne i32 %10, 0, !dbg !1478
  %or.cond1.i.i.3 = and i1 %cmp3.i.i.3, %cmp4.i.i.3, !dbg !1478
  %narrow.i.i.3 = or i1 %or.cond.i.i.3, %or.cond1.i.i.3, !dbg !1478
  %retval.0.i.i.3 = zext i1 %narrow.i.i.3 to i32, !dbg !1478
  %arrayidx2.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 3, i32 %i.08.i.3, !dbg !1480
  store i32 %retval.0.i.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1481
  %add.i.3 = add i32 %s.09.i.3, %retval.0.i.i.3, !dbg !1482
    #dbg_value(i32 %add.i.3, !1464, !DIExpression(), !1465)
  %inc.i.3 = add nuw nsw i32 %i.08.i.3, 1, !dbg !1483
    #dbg_value(i32 %inc.i.3, !1466, !DIExpression(), !1465)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1484
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1456, !llvm.loop !1485

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %s.09.i.4 = phi i32 [ %add.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
  %i.08.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %s.09.i.4, !1464, !DIExpression(), !1465)
    #dbg_value(i32 %i.08.i.4, !1466, !DIExpression(), !1465)
  %arrayidx.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 4, i32 %i.08.i.4, !dbg !1467
  %12 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1467
  %arrayidx1.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 4, i32 %i.08.i.4, !dbg !1470
  %13 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1470
    #dbg_value(i32 %12, !1471, !DIExpression(), !1475)
    #dbg_value(i32 %13, !1477, !DIExpression(), !1475)
  %14 = add i32 %12, -261889, !dbg !1478
  %or.cond.i.i.4 = icmp ult i32 %14, -523777, !dbg !1478
  %cmp3.i.i.4 = icmp eq i32 %12, -261888, !dbg !1478
  %cmp4.i.i.4 = icmp ne i32 %13, 0, !dbg !1478
  %or.cond1.i.i.4 = and i1 %cmp3.i.i.4, %cmp4.i.i.4, !dbg !1478
  %narrow.i.i.4 = or i1 %or.cond.i.i.4, %or.cond1.i.i.4, !dbg !1478
  %retval.0.i.i.4 = zext i1 %narrow.i.i.4 to i32, !dbg !1478
  %arrayidx2.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 4, i32 %i.08.i.4, !dbg !1480
  store i32 %retval.0.i.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1481
  %add.i.4 = add i32 %s.09.i.4, %retval.0.i.i.4, !dbg !1482
    #dbg_value(i32 %add.i.4, !1464, !DIExpression(), !1465)
  %inc.i.4 = add nuw nsw i32 %i.08.i.4, 1, !dbg !1483
    #dbg_value(i32 %inc.i.4, !1466, !DIExpression(), !1465)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1484
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1456, !llvm.loop !1485

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %s.09.i.5 = phi i32 [ %add.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
  %i.08.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %s.09.i.5, !1464, !DIExpression(), !1465)
    #dbg_value(i32 %i.08.i.5, !1466, !DIExpression(), !1465)
  %arrayidx.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v0, i32 0, i32 5, i32 %i.08.i.5, !dbg !1467
  %15 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1467
  %arrayidx1.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %v1, i32 0, i32 5, i32 %i.08.i.5, !dbg !1470
  %16 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1470
    #dbg_value(i32 %15, !1471, !DIExpression(), !1475)
    #dbg_value(i32 %16, !1477, !DIExpression(), !1475)
  %17 = add i32 %15, -261889, !dbg !1478
  %or.cond.i.i.5 = icmp ult i32 %17, -523777, !dbg !1478
  %cmp3.i.i.5 = icmp eq i32 %15, -261888, !dbg !1478
  %cmp4.i.i.5 = icmp ne i32 %16, 0, !dbg !1478
  %or.cond1.i.i.5 = and i1 %cmp3.i.i.5, %cmp4.i.i.5, !dbg !1478
  %narrow.i.i.5 = or i1 %or.cond.i.i.5, %or.cond1.i.i.5, !dbg !1478
  %retval.0.i.i.5 = zext i1 %narrow.i.i.5 to i32, !dbg !1478
  %arrayidx2.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 5, i32 %i.08.i.5, !dbg !1480
  store i32 %retval.0.i.i.5, ptr %arrayidx2.i.5, align 4, !dbg !1481
  %add.i.5 = add i32 %s.09.i.5, %retval.0.i.i.5, !dbg !1482
    #dbg_value(i32 %add.i.5, !1464, !DIExpression(), !1465)
  %inc.i.5 = add nuw nsw i32 %i.08.i.5, 1, !dbg !1483
    #dbg_value(i32 %inc.i.5, !1466, !DIExpression(), !1465)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1484
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium3_ref_poly_make_hint.exit.5, label %for.body.i.5, !dbg !1456, !llvm.loop !1485

pqcrystals_dilithium3_ref_poly_make_hint.exit.5:  ; preds = %for.body.i.5
  %add.1 = add i32 %add.i.1, %add.i, !dbg !1487
  %add.2 = add i32 %add.i.2, %add.1, !dbg !1487
  %add.3 = add i32 %add.i.3, %add.2, !dbg !1487
  %add.4 = add i32 %add.i.4, %add.3, !dbg !1487
  %add.5 = add i32 %add.i.5, %add.4, !dbg !1487
    #dbg_value(i32 %add.5, !1454, !DIExpression(), !1451)
    #dbg_value(i32 6, !1455, !DIExpression(), !1451)
  ret i32 %add.5, !dbg !1488
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_use_hint(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %h) local_unnamed_addr #2 !dbg !1489 {
entry:
    #dbg_value(ptr %w, !1490, !DIExpression(), !1491)
    #dbg_value(ptr %u, !1492, !DIExpression(), !1491)
    #dbg_value(ptr %h, !1493, !DIExpression(), !1491)
    #dbg_value(i32 0, !1494, !DIExpression(), !1491)
    #dbg_value(i32 0, !1494, !DIExpression(), !1491)
  br label %for.body.i, !dbg !1495

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1501, !DIExpression(), !1502)
  %arrayidx.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1503
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1503
  %arrayidx1.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 0, i32 %i.05.i, !dbg !1505
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1505
  %call.i = tail call i32 @pqcrystals_dilithium3_ref_use_hint(i32 noundef %0, i32 noundef %1) #10, !dbg !1506
  %arrayidx2.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1507
  store i32 %call.i, ptr %arrayidx2.i, align 4, !dbg !1508
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1509
    #dbg_value(i32 %inc.i, !1501, !DIExpression(), !1502)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1510
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1495, !llvm.loop !1511

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1501, !DIExpression(), !1502)
  %arrayidx.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1503
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1503
  %arrayidx1.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 1, i32 %i.05.i.1, !dbg !1505
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1505
  %call.i.1 = tail call i32 @pqcrystals_dilithium3_ref_use_hint(i32 noundef %2, i32 noundef %3) #10, !dbg !1506
  %arrayidx2.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1507
  store i32 %call.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1508
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1509
    #dbg_value(i32 %inc.i.1, !1501, !DIExpression(), !1502)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1510
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1495, !llvm.loop !1511

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1501, !DIExpression(), !1502)
  %arrayidx.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1503
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1503
  %arrayidx1.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 2, i32 %i.05.i.2, !dbg !1505
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1505
  %call.i.2 = tail call i32 @pqcrystals_dilithium3_ref_use_hint(i32 noundef %4, i32 noundef %5) #10, !dbg !1506
  %arrayidx2.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1507
  store i32 %call.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1508
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1509
    #dbg_value(i32 %inc.i.2, !1501, !DIExpression(), !1502)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1510
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1495, !llvm.loop !1511

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1501, !DIExpression(), !1502)
  %arrayidx.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1503
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1503
  %arrayidx1.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 3, i32 %i.05.i.3, !dbg !1505
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1505
  %call.i.3 = tail call i32 @pqcrystals_dilithium3_ref_use_hint(i32 noundef %6, i32 noundef %7) #10, !dbg !1506
  %arrayidx2.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1507
  store i32 %call.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1508
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1509
    #dbg_value(i32 %inc.i.3, !1501, !DIExpression(), !1502)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1510
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1495, !llvm.loop !1511

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1501, !DIExpression(), !1502)
  %arrayidx.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 4, i32 %i.05.i.4, !dbg !1503
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1503
  %arrayidx1.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 4, i32 %i.05.i.4, !dbg !1505
  %9 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1505
  %call.i.4 = tail call i32 @pqcrystals_dilithium3_ref_use_hint(i32 noundef %8, i32 noundef %9) #10, !dbg !1506
  %arrayidx2.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 4, i32 %i.05.i.4, !dbg !1507
  store i32 %call.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1508
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1509
    #dbg_value(i32 %inc.i.4, !1501, !DIExpression(), !1502)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1510
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1495, !llvm.loop !1511

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1501, !DIExpression(), !1502)
  %arrayidx.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %u, i32 0, i32 5, i32 %i.05.i.5, !dbg !1503
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1503
  %arrayidx1.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 5, i32 %i.05.i.5, !dbg !1505
  %11 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1505
  %call.i.5 = tail call i32 @pqcrystals_dilithium3_ref_use_hint(i32 noundef %10, i32 noundef %11) #10, !dbg !1506
  %arrayidx2.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w, i32 0, i32 5, i32 %i.05.i.5, !dbg !1507
  store i32 %call.i.5, ptr %arrayidx2.i.5, align 4, !dbg !1508
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1509
    #dbg_value(i32 %inc.i.5, !1501, !DIExpression(), !1502)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1510
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium3_ref_poly_use_hint.exit.5, label %for.body.i.5, !dbg !1495, !llvm.loop !1511

pqcrystals_dilithium3_ref_poly_use_hint.exit.5:   ; preds = %for.body.i.5
    #dbg_value(i32 6, !1494, !DIExpression(), !1491)
  ret void, !dbg !1513
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyveck_pack_w1(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %w1) local_unnamed_addr #2 !dbg !1514 {
entry:
    #dbg_value(ptr %r, !1517, !DIExpression(), !1518)
    #dbg_value(ptr %w1, !1519, !DIExpression(), !1518)
    #dbg_value(i32 0, !1520, !DIExpression(), !1518)
    #dbg_value(i32 0, !1520, !DIExpression(), !1518)
    #dbg_value(ptr %r, !1521, !DIExpression(), !1525)
    #dbg_value(!DIArgList(ptr %w1, i32 0), !1529, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1525)
    #dbg_value(i32 0, !1530, !DIExpression(), !1525)
  br label %for.body.i, !dbg !1531

for.body.i:                                       ; preds = %for.body.i, %entry
  %i.06.i = phi i32 [ 0, %entry ], [ %inc.i, %for.body.i ]
    #dbg_value(i32 %i.06.i, !1530, !DIExpression(), !1525)
  %mul.i = shl nuw nsw i32 %i.06.i, 1, !dbg !1533
  %arrayidx.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 0, i32 %mul.i, !dbg !1535
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1535
  %add2.i = or disjoint i32 %mul.i, 1, !dbg !1536
  %arrayidx3.i = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 0, i32 %add2.i, !dbg !1537
  %1 = load i32, ptr %arrayidx3.i, align 4, !dbg !1537
  %shl.i = shl i32 %1, 4, !dbg !1538
  %or.i = or i32 %shl.i, %0, !dbg !1539
  %conv.i = trunc i32 %or.i to i8, !dbg !1535
  %arrayidx4.i = getelementptr inbounds nuw i8, ptr %r, i32 %i.06.i, !dbg !1540
  store i8 %conv.i, ptr %arrayidx4.i, align 1, !dbg !1541
  %inc.i = add nuw nsw i32 %i.06.i, 1, !dbg !1542
    #dbg_value(i32 %inc.i, !1530, !DIExpression(), !1525)
  %exitcond.not.i = icmp eq i32 %inc.i, 128, !dbg !1543
  br i1 %exitcond.not.i, label %pqcrystals_dilithium3_ref_polyw1_pack.exit, label %for.body.i, !dbg !1531, !llvm.loop !1544

pqcrystals_dilithium3_ref_polyw1_pack.exit:       ; preds = %for.body.i
    #dbg_value(i32 1, !1520, !DIExpression(), !1518)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %r, i32 128, !dbg !1546
    #dbg_value(ptr %arrayidx.1, !1521, !DIExpression(), !1525)
    #dbg_value(!DIArgList(ptr %w1, i32 1), !1529, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1525)
    #dbg_value(i32 0, !1530, !DIExpression(), !1525)
  br label %for.body.i.1, !dbg !1531

for.body.i.1:                                     ; preds = %for.body.i.1, %pqcrystals_dilithium3_ref_polyw1_pack.exit
  %i.06.i.1 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyw1_pack.exit ], [ %inc.i.1, %for.body.i.1 ]
    #dbg_value(i32 %i.06.i.1, !1530, !DIExpression(), !1525)
  %mul.i.1 = shl nuw nsw i32 %i.06.i.1, 1, !dbg !1533
  %arrayidx.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 1, i32 %mul.i.1, !dbg !1535
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1535
  %add2.i.1 = or disjoint i32 %mul.i.1, 1, !dbg !1536
  %arrayidx3.i.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 1, i32 %add2.i.1, !dbg !1537
  %3 = load i32, ptr %arrayidx3.i.1, align 4, !dbg !1537
  %shl.i.1 = shl i32 %3, 4, !dbg !1538
  %or.i.1 = or i32 %shl.i.1, %2, !dbg !1539
  %conv.i.1 = trunc i32 %or.i.1 to i8, !dbg !1535
  %arrayidx4.i.1 = getelementptr inbounds nuw i8, ptr %arrayidx.1, i32 %i.06.i.1, !dbg !1540
  store i8 %conv.i.1, ptr %arrayidx4.i.1, align 1, !dbg !1541
  %inc.i.1 = add nuw nsw i32 %i.06.i.1, 1, !dbg !1542
    #dbg_value(i32 %inc.i.1, !1530, !DIExpression(), !1525)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 128, !dbg !1543
  br i1 %exitcond.not.i.1, label %pqcrystals_dilithium3_ref_polyw1_pack.exit.1, label %for.body.i.1, !dbg !1531, !llvm.loop !1544

pqcrystals_dilithium3_ref_polyw1_pack.exit.1:     ; preds = %for.body.i.1
    #dbg_value(i32 2, !1520, !DIExpression(), !1518)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %r, i32 256, !dbg !1546
    #dbg_value(ptr %arrayidx.2, !1521, !DIExpression(), !1525)
    #dbg_value(!DIArgList(ptr %w1, i32 2), !1529, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1525)
    #dbg_value(i32 0, !1530, !DIExpression(), !1525)
  br label %for.body.i.2, !dbg !1531

for.body.i.2:                                     ; preds = %for.body.i.2, %pqcrystals_dilithium3_ref_polyw1_pack.exit.1
  %i.06.i.2 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyw1_pack.exit.1 ], [ %inc.i.2, %for.body.i.2 ]
    #dbg_value(i32 %i.06.i.2, !1530, !DIExpression(), !1525)
  %mul.i.2 = shl nuw nsw i32 %i.06.i.2, 1, !dbg !1533
  %arrayidx.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 2, i32 %mul.i.2, !dbg !1535
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1535
  %add2.i.2 = or disjoint i32 %mul.i.2, 1, !dbg !1536
  %arrayidx3.i.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 2, i32 %add2.i.2, !dbg !1537
  %5 = load i32, ptr %arrayidx3.i.2, align 4, !dbg !1537
  %shl.i.2 = shl i32 %5, 4, !dbg !1538
  %or.i.2 = or i32 %shl.i.2, %4, !dbg !1539
  %conv.i.2 = trunc i32 %or.i.2 to i8, !dbg !1535
  %arrayidx4.i.2 = getelementptr inbounds nuw i8, ptr %arrayidx.2, i32 %i.06.i.2, !dbg !1540
  store i8 %conv.i.2, ptr %arrayidx4.i.2, align 1, !dbg !1541
  %inc.i.2 = add nuw nsw i32 %i.06.i.2, 1, !dbg !1542
    #dbg_value(i32 %inc.i.2, !1530, !DIExpression(), !1525)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 128, !dbg !1543
  br i1 %exitcond.not.i.2, label %pqcrystals_dilithium3_ref_polyw1_pack.exit.2, label %for.body.i.2, !dbg !1531, !llvm.loop !1544

pqcrystals_dilithium3_ref_polyw1_pack.exit.2:     ; preds = %for.body.i.2
    #dbg_value(i32 3, !1520, !DIExpression(), !1518)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %r, i32 384, !dbg !1546
    #dbg_value(ptr %arrayidx.3, !1521, !DIExpression(), !1525)
    #dbg_value(!DIArgList(ptr %w1, i32 3), !1529, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1525)
    #dbg_value(i32 0, !1530, !DIExpression(), !1525)
  br label %for.body.i.3, !dbg !1531

for.body.i.3:                                     ; preds = %for.body.i.3, %pqcrystals_dilithium3_ref_polyw1_pack.exit.2
  %i.06.i.3 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyw1_pack.exit.2 ], [ %inc.i.3, %for.body.i.3 ]
    #dbg_value(i32 %i.06.i.3, !1530, !DIExpression(), !1525)
  %mul.i.3 = shl nuw nsw i32 %i.06.i.3, 1, !dbg !1533
  %arrayidx.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 3, i32 %mul.i.3, !dbg !1535
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1535
  %add2.i.3 = or disjoint i32 %mul.i.3, 1, !dbg !1536
  %arrayidx3.i.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 3, i32 %add2.i.3, !dbg !1537
  %7 = load i32, ptr %arrayidx3.i.3, align 4, !dbg !1537
  %shl.i.3 = shl i32 %7, 4, !dbg !1538
  %or.i.3 = or i32 %shl.i.3, %6, !dbg !1539
  %conv.i.3 = trunc i32 %or.i.3 to i8, !dbg !1535
  %arrayidx4.i.3 = getelementptr inbounds nuw i8, ptr %arrayidx.3, i32 %i.06.i.3, !dbg !1540
  store i8 %conv.i.3, ptr %arrayidx4.i.3, align 1, !dbg !1541
  %inc.i.3 = add nuw nsw i32 %i.06.i.3, 1, !dbg !1542
    #dbg_value(i32 %inc.i.3, !1530, !DIExpression(), !1525)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 128, !dbg !1543
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium3_ref_polyw1_pack.exit.3, label %for.body.i.3, !dbg !1531, !llvm.loop !1544

pqcrystals_dilithium3_ref_polyw1_pack.exit.3:     ; preds = %for.body.i.3
    #dbg_value(i32 4, !1520, !DIExpression(), !1518)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %r, i32 512, !dbg !1546
    #dbg_value(ptr %arrayidx.4, !1521, !DIExpression(), !1525)
    #dbg_value(!DIArgList(ptr %w1, i32 4), !1529, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1525)
    #dbg_value(i32 0, !1530, !DIExpression(), !1525)
  br label %for.body.i.4, !dbg !1531

for.body.i.4:                                     ; preds = %for.body.i.4, %pqcrystals_dilithium3_ref_polyw1_pack.exit.3
  %i.06.i.4 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyw1_pack.exit.3 ], [ %inc.i.4, %for.body.i.4 ]
    #dbg_value(i32 %i.06.i.4, !1530, !DIExpression(), !1525)
  %mul.i.4 = shl nuw nsw i32 %i.06.i.4, 1, !dbg !1533
  %arrayidx.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 4, i32 %mul.i.4, !dbg !1535
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1535
  %add2.i.4 = or disjoint i32 %mul.i.4, 1, !dbg !1536
  %arrayidx3.i.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 4, i32 %add2.i.4, !dbg !1537
  %9 = load i32, ptr %arrayidx3.i.4, align 4, !dbg !1537
  %shl.i.4 = shl i32 %9, 4, !dbg !1538
  %or.i.4 = or i32 %shl.i.4, %8, !dbg !1539
  %conv.i.4 = trunc i32 %or.i.4 to i8, !dbg !1535
  %arrayidx4.i.4 = getelementptr inbounds nuw i8, ptr %arrayidx.4, i32 %i.06.i.4, !dbg !1540
  store i8 %conv.i.4, ptr %arrayidx4.i.4, align 1, !dbg !1541
  %inc.i.4 = add nuw nsw i32 %i.06.i.4, 1, !dbg !1542
    #dbg_value(i32 %inc.i.4, !1530, !DIExpression(), !1525)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 128, !dbg !1543
  br i1 %exitcond.not.i.4, label %pqcrystals_dilithium3_ref_polyw1_pack.exit.4, label %for.body.i.4, !dbg !1531, !llvm.loop !1544

pqcrystals_dilithium3_ref_polyw1_pack.exit.4:     ; preds = %for.body.i.4
    #dbg_value(i32 5, !1520, !DIExpression(), !1518)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %r, i32 640, !dbg !1546
    #dbg_value(ptr %arrayidx.5, !1521, !DIExpression(), !1525)
    #dbg_value(!DIArgList(ptr %w1, i32 5), !1529, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1525)
    #dbg_value(i32 0, !1530, !DIExpression(), !1525)
  br label %for.body.i.5, !dbg !1531

for.body.i.5:                                     ; preds = %for.body.i.5, %pqcrystals_dilithium3_ref_polyw1_pack.exit.4
  %i.06.i.5 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyw1_pack.exit.4 ], [ %inc.i.5, %for.body.i.5 ]
    #dbg_value(i32 %i.06.i.5, !1530, !DIExpression(), !1525)
  %mul.i.5 = shl nuw nsw i32 %i.06.i.5, 1, !dbg !1533
  %arrayidx.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 5, i32 %mul.i.5, !dbg !1535
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1535
  %add2.i.5 = or disjoint i32 %mul.i.5, 1, !dbg !1536
  %arrayidx3.i.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %w1, i32 0, i32 5, i32 %add2.i.5, !dbg !1537
  %11 = load i32, ptr %arrayidx3.i.5, align 4, !dbg !1537
  %shl.i.5 = shl i32 %11, 4, !dbg !1538
  %or.i.5 = or i32 %shl.i.5, %10, !dbg !1539
  %conv.i.5 = trunc i32 %or.i.5 to i8, !dbg !1535
  %arrayidx4.i.5 = getelementptr inbounds nuw i8, ptr %arrayidx.5, i32 %i.06.i.5, !dbg !1540
  store i8 %conv.i.5, ptr %arrayidx4.i.5, align 1, !dbg !1541
  %inc.i.5 = add nuw nsw i32 %i.06.i.5, 1, !dbg !1542
    #dbg_value(i32 %inc.i.5, !1530, !DIExpression(), !1525)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 128, !dbg !1543
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium3_ref_polyw1_pack.exit.5, label %for.body.i.5, !dbg !1531, !llvm.loop !1544

pqcrystals_dilithium3_ref_polyw1_pack.exit.5:     ; preds = %for.body.i.5
    #dbg_value(i32 6, !1520, !DIExpression(), !1518)
  ret void, !dbg !1547
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_reduce(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1043 {
entry:
    #dbg_value(ptr %a, !1548, !DIExpression(), !1549)
    #dbg_value(i32 0, !1047, !DIExpression(), !1549)
  br label %for.body, !dbg !1550

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1047, !DIExpression(), !1549)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1551
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1551
    #dbg_value(i32 %0, !1051, !DIExpression(), !1552)
  %add.i = add nsw i32 %0, 4194304, !dbg !1554
  %shr.i = ashr i32 %add.i, 23, !dbg !1555
    #dbg_value(i32 %shr.i, !1059, !DIExpression(), !1552)
  %mul.neg.i = mul nsw i32 %shr.i, -8380417, !dbg !1556
  %sub.i = add i32 %mul.neg.i, %0, !dbg !1557
    #dbg_value(i32 %sub.i, !1059, !DIExpression(), !1552)
  store i32 %sub.i, ptr %arrayidx, align 4, !dbg !1558
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1559
    #dbg_value(i32 %inc, !1047, !DIExpression(), !1549)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1560
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1550, !llvm.loop !1561

for.end:                                          ; preds = %for.body
  ret void, !dbg !1563
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_caddq(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1224 {
entry:
    #dbg_value(ptr %a, !1564, !DIExpression(), !1565)
    #dbg_value(i32 0, !1228, !DIExpression(), !1565)
  br label %for.body, !dbg !1566

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1228, !DIExpression(), !1565)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1567
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1567
    #dbg_value(i32 %0, !1232, !DIExpression(), !1568)
  %isneg.i = icmp slt i32 %0, 0, !dbg !1570
  %and.i = select i1 %isneg.i, i32 8380417, i32 0, !dbg !1570
  %add.i = add nsw i32 %and.i, %0, !dbg !1571
    #dbg_value(i32 %add.i, !1232, !DIExpression(), !1568)
  store i32 %add.i, ptr %arrayidx, align 4, !dbg !1572
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1573
    #dbg_value(i32 %inc, !1228, !DIExpression(), !1565)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1574
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1566, !llvm.loop !1575

for.end:                                          ; preds = %for.body
  ret void, !dbg !1577
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_add(ptr nocapture noundef writeonly %c, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %b) local_unnamed_addr #2 !dbg !993 {
entry:
    #dbg_value(ptr %c, !1578, !DIExpression(), !1579)
    #dbg_value(ptr %a, !1580, !DIExpression(), !1579)
    #dbg_value(ptr %b, !1581, !DIExpression(), !1579)
    #dbg_value(i32 0, !992, !DIExpression(), !1579)
  br label %for.body, !dbg !1582

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !992, !DIExpression(), !1579)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1583
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1583
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1584
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1584
  %add = add nsw i32 %1, %0, !dbg !1585
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.05, !dbg !1586
  store i32 %add, ptr %arrayidx2, align 4, !dbg !1587
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1588
    #dbg_value(i32 %inc, !992, !DIExpression(), !1579)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1589
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1582, !llvm.loop !1590

for.end:                                          ; preds = %for.body
  ret void, !dbg !1592
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_sub(ptr nocapture noundef writeonly %c, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %b) local_unnamed_addr #2 !dbg !1277 {
entry:
    #dbg_value(ptr %c, !1593, !DIExpression(), !1594)
    #dbg_value(ptr %a, !1595, !DIExpression(), !1594)
    #dbg_value(ptr %b, !1596, !DIExpression(), !1594)
    #dbg_value(i32 0, !1281, !DIExpression(), !1594)
  br label %for.body, !dbg !1597

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1281, !DIExpression(), !1594)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1598
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1598
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1599
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1599
  %sub = sub nsw i32 %0, %1, !dbg !1600
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.05, !dbg !1601
  store i32 %sub, ptr %arrayidx2, align 4, !dbg !1602
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1603
    #dbg_value(i32 %inc, !1281, !DIExpression(), !1594)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1604
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1597, !llvm.loop !1605

for.end:                                          ; preds = %for.body
  ret void, !dbg !1607
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_shiftl(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1300 {
entry:
    #dbg_value(ptr %a, !1608, !DIExpression(), !1609)
    #dbg_value(i32 0, !1304, !DIExpression(), !1609)
  br label %for.body, !dbg !1610

for.body:                                         ; preds = %entry, %for.body
  %i.03 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.03, !1304, !DIExpression(), !1609)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.03, !dbg !1611
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1612
  %shl = shl i32 %0, 13, !dbg !1612
  store i32 %shl, ptr %arrayidx, align 4, !dbg !1612
  %inc = add nuw nsw i32 %i.03, 1, !dbg !1613
    #dbg_value(i32 %inc, !1304, !DIExpression(), !1609)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1614
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1610, !llvm.loop !1615

for.end:                                          ; preds = %for.body
  ret void, !dbg !1617
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_ntt(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !551 {
entry:
    #dbg_value(ptr %a, !550, !DIExpression(), !1618)
  tail call void @pqcrystals_dilithium3_ref_ntt(ptr noundef %a) #10, !dbg !1619
  ret void, !dbg !1620
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_invntt_tomont(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1107 {
entry:
    #dbg_value(ptr %a, !1106, !DIExpression(), !1621)
  tail call void @pqcrystals_dilithium3_ref_invntt_tomont(ptr noundef %a) #10, !dbg !1622
  ret void, !dbg !1623
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_pointwise_montgomery(ptr nocapture noundef writeonly %c, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %b) local_unnamed_addr #2 !dbg !931 {
entry:
    #dbg_value(ptr %c, !930, !DIExpression(), !1624)
    #dbg_value(ptr %a, !938, !DIExpression(), !1624)
    #dbg_value(ptr %b, !939, !DIExpression(), !1624)
    #dbg_value(i32 0, !940, !DIExpression(), !1624)
  br label %for.body, !dbg !1625

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !940, !DIExpression(), !1624)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1626
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1626
  %conv = sext i32 %0 to i64, !dbg !1627
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1628
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1628
  %conv2 = sext i32 %1 to i64, !dbg !1628
  %mul = mul nsw i64 %conv2, %conv, !dbg !1629
    #dbg_value(i64 %mul, !948, !DIExpression(), !1630)
  %2 = trunc i64 %mul to i32, !dbg !1632
  %conv2.i = mul i32 %2, 58728449, !dbg !1632
    #dbg_value(i32 %conv2.i, !956, !DIExpression(), !1630)
  %conv3.i = sext i32 %conv2.i to i64, !dbg !1633
  %mul4.neg.i = mul nsw i64 %conv3.i, -8380417, !dbg !1634
  %sub.i = add nsw i64 %mul4.neg.i, %mul, !dbg !1635
  %shr.i = lshr i64 %sub.i, 32, !dbg !1636
  %conv5.i = trunc nuw i64 %shr.i to i32, !dbg !1637
    #dbg_value(i32 %conv5.i, !956, !DIExpression(), !1630)
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.05, !dbg !1638
  store i32 %conv5.i, ptr %arrayidx3, align 4, !dbg !1639
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1640
    #dbg_value(i32 %inc, !940, !DIExpression(), !1624)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1641
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1625, !llvm.loop !1642

for.end:                                          ; preds = %for.body
  ret void, !dbg !1644
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_power2round(ptr nocapture noundef writeonly %a1, ptr nocapture noundef writeonly %a0, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1401 {
entry:
    #dbg_value(ptr %a1, !1645, !DIExpression(), !1646)
    #dbg_value(ptr %a0, !1647, !DIExpression(), !1646)
    #dbg_value(ptr %a, !1648, !DIExpression(), !1646)
    #dbg_value(i32 0, !1407, !DIExpression(), !1646)
  br label %for.body, !dbg !1649

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1407, !DIExpression(), !1646)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a0, i32 0, i32 %i.05, !dbg !1650
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1651
  %0 = load i32, ptr %arrayidx1, align 4, !dbg !1651
    #dbg_value(ptr %arrayidx, !1412, !DIExpression(), !1652)
    #dbg_value(i32 %0, !1420, !DIExpression(), !1652)
  %sub.i = add nsw i32 %0, 4095, !dbg !1654
  %shr.i = ashr i32 %sub.i, 13, !dbg !1655
    #dbg_value(i32 %shr.i, !1423, !DIExpression(), !1652)
  %shl.i = and i32 %sub.i, -8192, !dbg !1656
  %sub1.i = sub nsw i32 %0, %shl.i, !dbg !1657
  store i32 %sub1.i, ptr %arrayidx, align 4, !dbg !1658
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %a1, i32 0, i32 %i.05, !dbg !1659
  store i32 %shr.i, ptr %arrayidx2, align 4, !dbg !1660
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1661
    #dbg_value(i32 %inc, !1407, !DIExpression(), !1646)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1662
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1649, !llvm.loop !1663

for.end:                                          ; preds = %for.body
  ret void, !dbg !1665
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_decompose(ptr nocapture noundef writeonly %a1, ptr nocapture noundef writeonly %a0, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1666 {
entry:
    #dbg_value(ptr %a1, !1667, !DIExpression(), !1668)
    #dbg_value(ptr %a0, !1669, !DIExpression(), !1668)
    #dbg_value(ptr %a, !1670, !DIExpression(), !1668)
    #dbg_value(i32 0, !1671, !DIExpression(), !1668)
  br label %for.body, !dbg !1672

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1671, !DIExpression(), !1668)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a0, i32 0, i32 %i.05, !dbg !1674
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1676
  %0 = load i32, ptr %arrayidx1, align 4, !dbg !1676
    #dbg_value(ptr %arrayidx, !1677, !DIExpression(), !1679)
    #dbg_value(i32 %0, !1681, !DIExpression(), !1679)
  %add.i = add nsw i32 %0, 127, !dbg !1682
  %shr.i = ashr i32 %add.i, 7, !dbg !1683
    #dbg_value(i32 %shr.i, !1684, !DIExpression(), !1679)
  %mul.i = mul nsw i32 %shr.i, 1025, !dbg !1685
  %add1.i = add nsw i32 %mul.i, 2097152, !dbg !1686
  %shr2.i = lshr i32 %add1.i, 22, !dbg !1687
    #dbg_value(i32 %add1.i, !1684, !DIExpression(DW_OP_constu, 22, DW_OP_shra, DW_OP_stack_value), !1679)
  %and.i = and i32 %shr2.i, 15, !dbg !1688
    #dbg_value(i32 %and.i, !1684, !DIExpression(), !1679)
  %mul4.neg.i = mul nsw i32 %and.i, -523776, !dbg !1689
  %sub.i = add i32 %mul4.neg.i, %0, !dbg !1690
  %1 = icmp sgt i32 %sub.i, 4190208, !dbg !1691
  %and7.neg.i = select i1 %1, i32 -8380417, i32 0, !dbg !1692
  %sub8.i = add i32 %and7.neg.i, %sub.i, !dbg !1693
  store i32 %sub8.i, ptr %arrayidx, align 4, !dbg !1693
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %a1, i32 0, i32 %i.05, !dbg !1694
  store i32 %and.i, ptr %arrayidx2, align 4, !dbg !1695
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1696
    #dbg_value(i32 %inc, !1671, !DIExpression(), !1668)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1697
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1672, !llvm.loop !1698

for.end:                                          ; preds = %for.body
  ret void, !dbg !1700
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local i32 @pqcrystals_dilithium3_ref_poly_make_hint(ptr nocapture noundef writeonly %h, ptr nocapture noundef readonly %a0, ptr nocapture noundef readonly %a1) local_unnamed_addr #2 !dbg !1458 {
entry:
    #dbg_value(ptr %h, !1701, !DIExpression(), !1702)
    #dbg_value(ptr %a0, !1703, !DIExpression(), !1702)
    #dbg_value(ptr %a1, !1704, !DIExpression(), !1702)
    #dbg_value(i32 0, !1464, !DIExpression(), !1702)
    #dbg_value(i32 0, !1466, !DIExpression(), !1702)
  br label %for.body, !dbg !1705

for.body:                                         ; preds = %entry, %for.body
  %s.09 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.08 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %s.09, !1464, !DIExpression(), !1702)
    #dbg_value(i32 %i.08, !1466, !DIExpression(), !1702)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a0, i32 0, i32 %i.08, !dbg !1706
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1706
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %a1, i32 0, i32 %i.08, !dbg !1707
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1707
    #dbg_value(i32 %0, !1471, !DIExpression(), !1708)
    #dbg_value(i32 %1, !1477, !DIExpression(), !1708)
  %2 = add i32 %0, -261889, !dbg !1710
  %or.cond.i = icmp ult i32 %2, -523777, !dbg !1710
  %cmp3.i = icmp eq i32 %0, -261888, !dbg !1710
  %cmp4.i = icmp ne i32 %1, 0, !dbg !1710
  %or.cond1.i = and i1 %cmp3.i, %cmp4.i, !dbg !1710
  %narrow.i = or i1 %or.cond.i, %or.cond1.i, !dbg !1710
  %retval.0.i = zext i1 %narrow.i to i32, !dbg !1710
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %h, i32 0, i32 %i.08, !dbg !1711
  store i32 %retval.0.i, ptr %arrayidx2, align 4, !dbg !1712
  %add = add i32 %s.09, %retval.0.i, !dbg !1713
    #dbg_value(i32 %add, !1464, !DIExpression(), !1702)
  %inc = add nuw nsw i32 %i.08, 1, !dbg !1714
    #dbg_value(i32 %inc, !1466, !DIExpression(), !1702)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1715
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1705, !llvm.loop !1716

for.end:                                          ; preds = %for.body
  ret i32 %add, !dbg !1718
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_use_hint(ptr nocapture noundef writeonly %b, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %h) local_unnamed_addr #2 !dbg !1497 {
entry:
    #dbg_value(ptr %b, !1719, !DIExpression(), !1720)
    #dbg_value(ptr %a, !1721, !DIExpression(), !1720)
    #dbg_value(ptr %h, !1722, !DIExpression(), !1720)
    #dbg_value(i32 0, !1501, !DIExpression(), !1720)
  br label %for.body, !dbg !1723

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1501, !DIExpression(), !1720)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1724
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1724
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %h, i32 0, i32 %i.05, !dbg !1725
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1725
  %call = tail call i32 @pqcrystals_dilithium3_ref_use_hint(i32 noundef %0, i32 noundef %1) #10, !dbg !1726
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1727
  store i32 %call, ptr %arrayidx2, align 4, !dbg !1728
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1729
    #dbg_value(i32 %inc, !1501, !DIExpression(), !1720)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1730
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1723, !llvm.loop !1731

for.end:                                          ; preds = %for.body
  ret void, !dbg !1733
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium3_ref_poly_chknorm(ptr nocapture noundef readonly %a, i32 noundef %B) local_unnamed_addr #3 !dbg !1156 {
entry:
    #dbg_value(ptr %a, !1734, !DIExpression(), !1735)
    #dbg_value(i32 %B, !1736, !DIExpression(), !1735)
  %cmp = icmp sgt i32 %B, 1047552, !dbg !1737
  br i1 %cmp, label %return, label %for.body, !dbg !1737

for.cond:                                         ; preds = %for.body
  %inc = add nuw nsw i32 %i.09, 1, !dbg !1738
    #dbg_value(i32 %inc, !1166, !DIExpression(), !1735)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1739
  br i1 %exitcond.not, label %return, label %for.body, !dbg !1740, !llvm.loop !1741

for.body:                                         ; preds = %entry, %for.cond
  %i.09 = phi i32 [ %inc, %for.cond ], [ 0, %entry ]
    #dbg_value(i32 %i.09, !1166, !DIExpression(), !1735)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.09, !dbg !1743
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1743
    #dbg_value(i32 %0, !1174, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1735)
  %1 = tail call i32 @llvm.smin.i32(i32 %0, i32 0), !dbg !1744
  %and = shl i32 %1, 1, !dbg !1744
  %sub = sub nsw i32 %0, %and, !dbg !1745
    #dbg_value(i32 %sub, !1174, !DIExpression(), !1735)
  %cmp4.not = icmp slt i32 %sub, %B, !dbg !1746
    #dbg_value(i32 %i.09, !1166, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1735)
  br i1 %cmp4.not, label %for.cond, label %return, !dbg !1746

return:                                           ; preds = %for.cond, %for.body, %entry
  %retval.0 = phi i32 [ 1, %entry ], [ 0, %for.cond ], [ 1, %for.body ], !dbg !1735
  ret i32 %retval.0, !dbg !1747
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_uniform(ptr nocapture noundef writeonly %a, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1748 {
entry:
  %buf = alloca [842 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %a, !1751, !DIExpression(), !1752)
    #dbg_value(ptr %seed, !1753, !DIExpression(), !1752)
    #dbg_value(i16 %nonce, !1754, !DIExpression(), !1752)
    #dbg_value(i32 840, !1755, !DIExpression(), !1752)
    #dbg_declare(ptr %buf, !1756, !DIExpression(), !1760)
    #dbg_declare(ptr %state, !1761, !DIExpression(), !1764)
  call void @pqcrystals_dilithium3_ref_dilithium_shake128_stream_init(ptr noundef nonnull %state, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1765
    #dbg_value(ptr %buf, !1766, !DIExpression(), !1768)
    #dbg_value(i32 5, !1770, !DIExpression(), !1768)
    #dbg_value(ptr %state, !1771, !DIExpression(), !1768)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 5, ptr noundef nonnull %state, i32 noundef 168) #10, !dbg !1772
  %call = call fastcc i32 @rej_uniform(ptr noundef %a, i32 noundef 256, ptr noundef %buf, i32 noundef 840) #10, !dbg !1773
    #dbg_value(i32 %call, !1774, !DIExpression(), !1752)
  %cmp16 = icmp ult i32 %call, 256, !dbg !1775
  br i1 %cmp16, label %while.body, label %while.end, !dbg !1776

while.body:                                       ; preds = %entry, %for.end
  %buflen.018 = phi i32 [ %add6, %for.end ], [ 840, %entry ]
  %ctr.017 = phi i32 [ %add12, %for.end ], [ %call, %entry ]
    #dbg_value(i32 %buflen.018, !1755, !DIExpression(), !1752)
    #dbg_value(i32 %ctr.017, !1774, !DIExpression(), !1752)
  %rem = urem i32 %buflen.018, 3, !dbg !1777
    #dbg_value(i32 %rem, !1779, !DIExpression(), !1752)
    #dbg_value(i32 0, !1780, !DIExpression(), !1752)
  %cmp314.not = icmp eq i32 %rem, 0, !dbg !1781
  br i1 %cmp314.not, label %for.end, label %for.body.lr.ph, !dbg !1784

for.body.lr.ph:                                   ; preds = %while.body
  %sub = sub nuw nsw i32 %buflen.018, %rem
  br label %for.body, !dbg !1784

for.body:                                         ; preds = %for.body.lr.ph, %for.body
  %i.015 = phi i32 [ 0, %for.body.lr.ph ], [ %inc, %for.body ]
    #dbg_value(i32 %i.015, !1780, !DIExpression(), !1752)
  %add = add nuw nsw i32 %sub, %i.015, !dbg !1785
  %arrayidx = getelementptr inbounds nuw [842 x i8], ptr %buf, i32 0, i32 %add, !dbg !1786
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1786
  %arrayidx4 = getelementptr inbounds nuw [842 x i8], ptr %buf, i32 0, i32 %i.015, !dbg !1787
  store i8 %0, ptr %arrayidx4, align 1, !dbg !1788
  %inc = add nuw nsw i32 %i.015, 1, !dbg !1789
    #dbg_value(i32 %inc, !1780, !DIExpression(), !1752)
  %cmp3 = icmp samesign ult i32 %inc, %rem, !dbg !1781
  br i1 %cmp3, label %for.body, label %for.end, !dbg !1784, !llvm.loop !1790

for.end:                                          ; preds = %for.body, %while.body
  %add.ptr = getelementptr inbounds nuw i8, ptr %buf, i32 %rem, !dbg !1792
    #dbg_value(ptr %add.ptr, !1766, !DIExpression(), !1793)
    #dbg_value(i32 1, !1770, !DIExpression(), !1793)
    #dbg_value(ptr %state, !1771, !DIExpression(), !1793)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %add.ptr, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 168) #10, !dbg !1795
  %add6 = or disjoint i32 %rem, 168, !dbg !1796
    #dbg_value(i32 %add6, !1755, !DIExpression(), !1752)
  %add.ptr8 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.017, !dbg !1797
  %sub9 = sub nuw nsw i32 256, %ctr.017, !dbg !1798
  %call11 = call fastcc i32 @rej_uniform(ptr noundef %add.ptr8, i32 noundef %sub9, ptr noundef %buf, i32 noundef %add6) #10, !dbg !1799
  %add12 = add i32 %call11, %ctr.017, !dbg !1800
    #dbg_value(i32 %add12, !1774, !DIExpression(), !1752)
  %cmp = icmp ult i32 %add12, 256, !dbg !1775
  br i1 %cmp, label %while.body, label %while.end, !dbg !1776, !llvm.loop !1801

while.end:                                        ; preds = %for.end, %entry
  ret void, !dbg !1803
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @rej_uniform(ptr nocapture noundef writeonly %a, i32 noundef range(i32 1, 257) %len, ptr nocapture noundef nonnull readonly %buf, i32 noundef range(i32 168, 841) %buflen) unnamed_addr #2 !dbg !1804 {
entry:
    #dbg_value(ptr %a, !1807, !DIExpression(), !1808)
    #dbg_value(i32 %len, !1809, !DIExpression(), !1808)
    #dbg_value(ptr %buf, !1810, !DIExpression(), !1808)
    #dbg_value(i32 %buflen, !1811, !DIExpression(), !1808)
    #dbg_value(i32 0, !1812, !DIExpression(), !1808)
    #dbg_value(i32 0, !1813, !DIExpression(), !1808)
  br label %while.body, !dbg !1814

while.body:                                       ; preds = %entry, %if.end
  %add14 = phi i32 [ 3, %entry ], [ %add, %if.end ]
  %pos.013 = phi i32 [ 0, %entry ], [ %add14, %if.end ]
  %ctr.012 = phi i32 [ 0, %entry ], [ %ctr.1, %if.end ]
    #dbg_value(i32 %pos.013, !1812, !DIExpression(), !1808)
    #dbg_value(i32 %ctr.012, !1813, !DIExpression(), !1808)
    #dbg_value(i32 %pos.013, !1812, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1808)
  %arrayidx = getelementptr inbounds nuw i8, ptr %buf, i32 %pos.013, !dbg !1815
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1815
  %conv = zext i8 %0 to i32, !dbg !1815
    #dbg_value(i32 %conv, !1817, !DIExpression(), !1808)
    #dbg_value(i32 %pos.013, !1812, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1808)
  %arrayidx3 = getelementptr i8, ptr %arrayidx, i32 1, !dbg !1818
  %1 = load i8, ptr %arrayidx3, align 1, !dbg !1818
  %conv4 = zext i8 %1 to i32, !dbg !1819
  %shl = shl nuw nsw i32 %conv4, 8, !dbg !1820
  %or = or disjoint i32 %shl, %conv, !dbg !1821
    #dbg_value(i32 %or, !1817, !DIExpression(), !1808)
    #dbg_value(i32 %add14, !1812, !DIExpression(), !1808)
  %arrayidx6 = getelementptr i8, ptr %arrayidx, i32 2, !dbg !1822
  %2 = load i8, ptr %arrayidx6, align 1, !dbg !1822
  %conv7 = zext i8 %2 to i32, !dbg !1823
  %shl8 = shl nuw nsw i32 %conv7, 16, !dbg !1824
    #dbg_value(!DIArgList(i32 %or, i32 %shl8), !1817, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1808)
  %shl8.masked = and i32 %shl8, 8323072, !dbg !1825
  %and = or disjoint i32 %or, %shl8.masked, !dbg !1825
    #dbg_value(i32 %and, !1817, !DIExpression(), !1808)
  %cmp10 = icmp samesign ult i32 %and, 8380417, !dbg !1826
  br i1 %cmp10, label %if.then, label %if.end, !dbg !1826

if.then:                                          ; preds = %while.body
  %inc12 = add nuw nsw i32 %ctr.012, 1, !dbg !1828
    #dbg_value(i32 %inc12, !1813, !DIExpression(), !1808)
  %arrayidx13 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.012, !dbg !1829
  store i32 %and, ptr %arrayidx13, align 4, !dbg !1830
  br label %if.end, !dbg !1829

if.end:                                           ; preds = %if.then, %while.body
  %ctr.1 = phi i32 [ %inc12, %if.then ], [ %ctr.012, %while.body ], !dbg !1808
    #dbg_value(i32 %add14, !1812, !DIExpression(), !1808)
    #dbg_value(i32 %ctr.1, !1813, !DIExpression(), !1808)
  %cmp = icmp ult i32 %ctr.1, %len, !dbg !1831
  %add = add nuw nsw i32 %add14, 3, !dbg !1832
  %cmp1 = icmp samesign ule i32 %add, %buflen, !dbg !1832
  %3 = and i1 %cmp, %cmp1, !dbg !1832
  br i1 %3, label %while.body, label %while.end, !dbg !1814, !llvm.loop !1833

while.end:                                        ; preds = %if.end
  ret i32 %ctr.1, !dbg !1835
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_uniform_eta(ptr nocapture noundef writeonly %a, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1836 {
entry:
  %buf = alloca [272 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %a, !1837, !DIExpression(), !1838)
    #dbg_value(ptr %seed, !1839, !DIExpression(), !1838)
    #dbg_value(i16 %nonce, !1840, !DIExpression(), !1838)
    #dbg_value(i32 272, !1841, !DIExpression(), !1838)
    #dbg_declare(ptr %buf, !1842, !DIExpression(), !1846)
    #dbg_declare(ptr %state, !1847, !DIExpression(), !1849)
  call void @pqcrystals_dilithium3_ref_dilithium_shake256_stream_init(ptr noundef nonnull %state, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1850
    #dbg_value(ptr %buf, !1851, !DIExpression(), !1853)
    #dbg_value(i32 2, !1855, !DIExpression(), !1853)
    #dbg_value(ptr %state, !1856, !DIExpression(), !1853)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 2, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !1857
  %call = call fastcc i32 @rej_eta(ptr noundef %a, i32 noundef 256, ptr noundef %buf, i32 noundef 272) #10, !dbg !1858
    #dbg_value(i32 %call, !1859, !DIExpression(), !1838)
  %cmp5 = icmp ult i32 %call, 256, !dbg !1860
  br i1 %cmp5, label %while.body, label %while.end, !dbg !1861

while.body:                                       ; preds = %entry, %while.body
  %ctr.06 = phi i32 [ %add, %while.body ], [ %call, %entry ]
    #dbg_value(i32 %ctr.06, !1859, !DIExpression(), !1838)
    #dbg_value(ptr %buf, !1851, !DIExpression(), !1862)
    #dbg_value(i32 1, !1855, !DIExpression(), !1862)
    #dbg_value(ptr %state, !1856, !DIExpression(), !1862)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !1865
  %add.ptr = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.06, !dbg !1866
  %sub = sub nuw nsw i32 256, %ctr.06, !dbg !1867
  %call6 = call fastcc i32 @rej_eta(ptr noundef %add.ptr, i32 noundef %sub, ptr noundef %buf, i32 noundef 136) #10, !dbg !1868
  %add = add i32 %call6, %ctr.06, !dbg !1869
    #dbg_value(i32 %add, !1859, !DIExpression(), !1838)
  %cmp = icmp ult i32 %add, 256, !dbg !1860
  br i1 %cmp, label %while.body, label %while.end, !dbg !1861, !llvm.loop !1870

while.end:                                        ; preds = %while.body, %entry
  ret void, !dbg !1872
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @rej_eta(ptr nocapture noundef writeonly %a, i32 noundef range(i32 1, 257) %len, ptr nocapture noundef nonnull readonly %buf, i32 noundef range(i32 136, 273) %buflen) unnamed_addr #2 !dbg !1873 {
entry:
    #dbg_value(ptr %a, !1874, !DIExpression(), !1875)
    #dbg_value(i32 %len, !1876, !DIExpression(), !1875)
    #dbg_value(ptr %buf, !1877, !DIExpression(), !1875)
    #dbg_value(i32 %buflen, !1878, !DIExpression(), !1875)
    #dbg_value(i32 0, !1879, !DIExpression(), !1875)
    #dbg_value(i32 0, !1880, !DIExpression(), !1875)
  br label %while.body, !dbg !1881

while.body:                                       ; preds = %entry, %if.end16
  %ctr.013 = phi i32 [ 0, %entry ], [ %ctr.2, %if.end16 ]
  %pos.012 = phi i32 [ 0, %entry ], [ %inc, %if.end16 ]
    #dbg_value(i32 %ctr.013, !1880, !DIExpression(), !1875)
    #dbg_value(i32 %pos.012, !1879, !DIExpression(), !1875)
  %arrayidx = getelementptr inbounds nuw i8, ptr %buf, i32 %pos.012, !dbg !1882
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1882
  %conv = zext i8 %0 to i32, !dbg !1882
  %and = and i32 %conv, 15, !dbg !1884
    #dbg_value(i32 %and, !1885, !DIExpression(), !1875)
  %inc = add nuw nsw i32 %pos.012, 1, !dbg !1886
    #dbg_value(i32 %inc, !1879, !DIExpression(), !1875)
  %shr = lshr i32 %conv, 4, !dbg !1887
    #dbg_value(i32 %shr, !1888, !DIExpression(), !1875)
  %cmp4 = icmp samesign ult i32 %and, 9, !dbg !1889
  br i1 %cmp4, label %if.then, label %if.end, !dbg !1889

if.then:                                          ; preds = %while.body
  %sub = sub nsw i32 4, %and, !dbg !1891
  %inc6 = add nuw nsw i32 %ctr.013, 1, !dbg !1892
    #dbg_value(i32 %inc6, !1880, !DIExpression(), !1875)
  %arrayidx7 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.013, !dbg !1893
  store i32 %sub, ptr %arrayidx7, align 4, !dbg !1894
  br label %if.end, !dbg !1893

if.end:                                           ; preds = %if.then, %while.body
  %ctr.1 = phi i32 [ %inc6, %if.then ], [ %ctr.013, %while.body ], !dbg !1875
    #dbg_value(i32 %ctr.1, !1880, !DIExpression(), !1875)
  %cmp8 = icmp ult i8 %0, -112, !dbg !1895
  %cmp10 = icmp ult i32 %ctr.1, %len
  %or.cond = select i1 %cmp8, i1 %cmp10, i1 false, !dbg !1897
  br i1 %or.cond, label %if.then12, label %if.end16, !dbg !1897

if.then12:                                        ; preds = %if.end
  %sub13 = sub nsw i32 4, %shr, !dbg !1898
  %inc14 = add nuw nsw i32 %ctr.1, 1, !dbg !1899
    #dbg_value(i32 %inc14, !1880, !DIExpression(), !1875)
  %arrayidx15 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.1, !dbg !1900
  store i32 %sub13, ptr %arrayidx15, align 4, !dbg !1901
  br label %if.end16, !dbg !1900

if.end16:                                         ; preds = %if.then12, %if.end
  %ctr.2 = phi i32 [ %inc14, %if.then12 ], [ %ctr.1, %if.end ], !dbg !1902
    #dbg_value(i32 %ctr.2, !1880, !DIExpression(), !1875)
    #dbg_value(i32 %inc, !1879, !DIExpression(), !1875)
  %cmp = icmp ult i32 %ctr.2, %len, !dbg !1903
  %cmp1 = icmp samesign ult i32 %inc, %buflen, !dbg !1904
  %1 = select i1 %cmp, i1 %cmp1, i1 false, !dbg !1904
  br i1 %1, label %while.body, label %while.end, !dbg !1881, !llvm.loop !1905

while.end:                                        ; preds = %if.end16
  ret i32 %ctr.2, !dbg !1907
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_uniform_gamma1(ptr nocapture noundef writeonly %a, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1908 {
entry:
  %buf = alloca [680 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %a, !1909, !DIExpression(), !1910)
    #dbg_value(ptr %seed, !1911, !DIExpression(), !1910)
    #dbg_value(i16 %nonce, !1912, !DIExpression(), !1910)
    #dbg_declare(ptr %buf, !1913, !DIExpression(), !1917)
    #dbg_declare(ptr %state, !1918, !DIExpression(), !1919)
  call void @pqcrystals_dilithium3_ref_dilithium_shake256_stream_init(ptr noundef nonnull %state, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1920
    #dbg_value(ptr %buf, !1851, !DIExpression(), !1921)
    #dbg_value(i32 5, !1855, !DIExpression(), !1921)
    #dbg_value(ptr %state, !1856, !DIExpression(), !1921)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 5, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !1923
  call void @pqcrystals_dilithium3_ref_polyz_unpack(ptr noundef %a, ptr noundef nonnull %buf) #10, !dbg !1924
  ret void, !dbg !1925
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyz_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1926 {
entry:
    #dbg_value(ptr %r, !1929, !DIExpression(), !1930)
    #dbg_value(ptr %a, !1931, !DIExpression(), !1930)
    #dbg_value(i32 0, !1932, !DIExpression(), !1930)
  br label %for.body, !dbg !1933

for.body:                                         ; preds = %entry, %for.body
  %i.034 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.034, !1932, !DIExpression(), !1930)
  %mul = mul nuw nsw i32 %i.034, 5, !dbg !1935
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !1938
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1938
  %conv = zext i8 %0 to i32, !dbg !1938
  %mul1 = shl nuw nsw i32 %i.034, 1, !dbg !1939
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul1, !dbg !1940
  store i32 %conv, ptr %arrayidx3, align 4, !dbg !1941
  %arrayidx6 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !1942
  %1 = load i8, ptr %arrayidx6, align 1, !dbg !1942
  %conv7 = zext i8 %1 to i32, !dbg !1943
  %shl = shl nuw nsw i32 %conv7, 8, !dbg !1944
  %or = or disjoint i32 %shl, %conv, !dbg !1945
  store i32 %or, ptr %arrayidx3, align 4, !dbg !1945
  %arrayidx13 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !1946
  %2 = load i8, ptr %arrayidx13, align 1, !dbg !1946
  %conv14 = zext i8 %2 to i32, !dbg !1947
  %shl15 = shl nuw nsw i32 %conv14, 16, !dbg !1948
  %shl15.masked = and i32 %shl15, 983040, !dbg !1949
  %and = or disjoint i32 %shl15.masked, %or, !dbg !1949
  store i32 %and, ptr %arrayidx3, align 4, !dbg !1949
  %3 = load i8, ptr %arrayidx13, align 1, !dbg !1950
  %4 = lshr i8 %3, 4, !dbg !1951
  %shr = zext nneg i8 %4 to i32, !dbg !1951
  %add28 = or disjoint i32 %mul1, 1, !dbg !1952
  %arrayidx29 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add28, !dbg !1953
  store i32 %shr, ptr %arrayidx29, align 4, !dbg !1954
  %arrayidx32 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 3, !dbg !1955
  %5 = load i8, ptr %arrayidx32, align 1, !dbg !1955
  %conv33 = zext i8 %5 to i32, !dbg !1956
  %shl34 = shl nuw nsw i32 %conv33, 4, !dbg !1957
  %or38 = or disjoint i32 %shl34, %shr, !dbg !1958
  store i32 %or38, ptr %arrayidx29, align 4, !dbg !1958
  %arrayidx41 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 4, !dbg !1959
  %6 = load i8, ptr %arrayidx41, align 1, !dbg !1959
  %conv42 = zext i8 %6 to i32, !dbg !1960
  %shl43 = shl nuw nsw i32 %conv42, 12, !dbg !1961
  %or47 = or disjoint i32 %shl43, %or38, !dbg !1962
  %sub = sub nsw i32 524288, %and, !dbg !1963
  store i32 %sub, ptr %arrayidx3, align 4, !dbg !1964
  %sub57 = sub nsw i32 524288, %or47, !dbg !1965
  store i32 %sub57, ptr %arrayidx29, align 4, !dbg !1966
  %inc = add nuw nsw i32 %i.034, 1, !dbg !1967
    #dbg_value(i32 %inc, !1932, !DIExpression(), !1930)
  %exitcond.not = icmp eq i32 %inc, 128, !dbg !1968
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1933, !llvm.loop !1969

for.end:                                          ; preds = %for.body
  ret void, !dbg !1971
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_poly_challenge(ptr nocapture noundef %c, ptr nocapture noundef readonly %seed) local_unnamed_addr #2 !dbg !1972 {
entry:
  %buf = alloca [136 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %c, !1973, !DIExpression(), !1974)
    #dbg_value(ptr %seed, !1975, !DIExpression(), !1974)
    #dbg_declare(ptr %buf, !1976, !DIExpression(), !1980)
    #dbg_declare(ptr %state, !1981, !DIExpression(), !1982)
    #dbg_value(ptr %state, !391, !DIExpression(), !1983)
    #dbg_value(ptr %state, !398, !DIExpression(), !1985)
    #dbg_value(i32 0, !405, !DIExpression(), !1985)
    #dbg_value(i32 0, !405, !DIExpression(), !1985)
  store i64 0, ptr %state, align 8, !dbg !1987
    #dbg_value(i32 1, !405, !DIExpression(), !1985)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !1988
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !1987
    #dbg_value(i32 2, !405, !DIExpression(), !1985)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !1988
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !1987
    #dbg_value(i32 3, !405, !DIExpression(), !1985)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !1988
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !1987
    #dbg_value(i32 4, !405, !DIExpression(), !1985)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !1988
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !1987
    #dbg_value(i32 5, !405, !DIExpression(), !1985)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !1988
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !1987
    #dbg_value(i32 6, !405, !DIExpression(), !1985)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !1988
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !1987
    #dbg_value(i32 7, !405, !DIExpression(), !1985)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !1988
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !1987
    #dbg_value(i32 8, !405, !DIExpression(), !1985)
  %arrayidx.8.i = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !1988
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !1987
    #dbg_value(i32 9, !405, !DIExpression(), !1985)
  %arrayidx.9.i = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !1988
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !1987
    #dbg_value(i32 10, !405, !DIExpression(), !1985)
  %arrayidx.10.i = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !1988
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !1987
    #dbg_value(i32 11, !405, !DIExpression(), !1985)
  %arrayidx.11.i = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !1988
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !1987
    #dbg_value(i32 12, !405, !DIExpression(), !1985)
  %arrayidx.12.i = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !1988
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !1987
    #dbg_value(i32 13, !405, !DIExpression(), !1985)
  %arrayidx.13.i = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !1988
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !1987
    #dbg_value(i32 14, !405, !DIExpression(), !1985)
  %arrayidx.14.i = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !1988
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !1987
    #dbg_value(i32 15, !405, !DIExpression(), !1985)
  %arrayidx.15.i = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !1988
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !1987
    #dbg_value(i32 16, !405, !DIExpression(), !1985)
  %arrayidx.16.i = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !1988
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !1987
    #dbg_value(i32 17, !405, !DIExpression(), !1985)
  %arrayidx.17.i = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !1988
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !1987
    #dbg_value(i32 18, !405, !DIExpression(), !1985)
  %arrayidx.18.i = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !1988
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !1987
    #dbg_value(i32 19, !405, !DIExpression(), !1985)
  %arrayidx.19.i = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !1988
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !1987
    #dbg_value(i32 20, !405, !DIExpression(), !1985)
  %arrayidx.20.i = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !1988
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !1987
    #dbg_value(i32 21, !405, !DIExpression(), !1985)
  %arrayidx.21.i = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !1988
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !1987
    #dbg_value(i32 22, !405, !DIExpression(), !1985)
  %arrayidx.22.i = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !1988
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !1987
    #dbg_value(i32 23, !405, !DIExpression(), !1985)
  %arrayidx.23.i = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !1988
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !1987
    #dbg_value(i32 24, !405, !DIExpression(), !1985)
  %arrayidx.24.i = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !1988
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !1987
    #dbg_value(i32 25, !405, !DIExpression(), !1985)
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !1989
  store i64 0, ptr %arrayidx.i, align 8, !dbg !1990
    #dbg_value(ptr %state, !412, !DIExpression(), !1991)
    #dbg_value(ptr %seed, !418, !DIExpression(), !1991)
    #dbg_value(i32 48, !419, !DIExpression(), !1991)
  %call.i = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef readonly %seed, i32 noundef 48) #10, !dbg !1993
    #dbg_value(i32 %call.i, !421, !DIExpression(), !1991)
  %conv1.i = zext i32 %call.i to i64, !dbg !1994
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !1995
    #dbg_value(ptr %state, !434, !DIExpression(), !1996)
    #dbg_value(ptr %state, !438, !DIExpression(), !1998)
    #dbg_value(i32 %call.i, !444, !DIExpression(), !1998)
    #dbg_value(i32 136, !445, !DIExpression(), !1998)
    #dbg_value(i8 31, !446, !DIExpression(), !1998)
  %rem.i.i = shl i32 %call.i, 3, !dbg !2000
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !2000
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !2001
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !2001
  %div3.i.i = lshr i32 %call.i, 3, !dbg !2002
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !2003
  %0 = load i64, ptr %arrayidx.i.i, align 8, !dbg !2004
  %xor.i.i = xor i64 %shl.i.i, %0, !dbg !2004
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !2004
  %1 = load i64, ptr %arrayidx.16.i, align 8, !dbg !2005
  %xor3.i.i = xor i64 %1, -9223372036854775808, !dbg !2005
  store i64 %xor3.i.i, ptr %arrayidx.16.i, align 8, !dbg !2005
  store i64 136, ptr %arrayidx.i, align 8, !dbg !2006
    #dbg_value(ptr %buf, !1851, !DIExpression(), !2007)
    #dbg_value(i32 1, !1855, !DIExpression(), !2007)
    #dbg_value(ptr %state, !1856, !DIExpression(), !2007)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !2009
    #dbg_value(i64 0, !2010, !DIExpression(), !1974)
    #dbg_value(i32 0, !2011, !DIExpression(), !1974)
    #dbg_value(i64 0, !2010, !DIExpression(), !1974)
    #dbg_value(i32 0, !2011, !DIExpression(), !1974)
  %2 = load i8, ptr %buf, align 1, !dbg !2012
    #dbg_value(i64 %conv, !2010, !DIExpression(), !1974)
    #dbg_value(i32 1, !2011, !DIExpression(), !1974)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %buf, i32 1, !dbg !2012
  %3 = load i8, ptr %arrayidx.1, align 1, !dbg !2012
  %conv.1 = zext i8 %3 to i64, !dbg !2015
  %shl.1 = shl nuw nsw i64 %conv.1, 8, !dbg !2016
    #dbg_value(i64 %or.1, !2010, !DIExpression(), !1974)
    #dbg_value(i32 2, !2011, !DIExpression(), !1974)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %buf, i32 2, !dbg !2012
  %4 = load i8, ptr %arrayidx.2, align 1, !dbg !2012
  %conv.2 = zext i8 %4 to i64, !dbg !2015
  %shl.2 = shl nuw nsw i64 %conv.2, 16, !dbg !2016
    #dbg_value(i64 %or.2, !2010, !DIExpression(), !1974)
    #dbg_value(i32 3, !2011, !DIExpression(), !1974)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %buf, i32 3, !dbg !2012
  %5 = load i8, ptr %arrayidx.3, align 1, !dbg !2012
  %conv.3 = zext i8 %5 to i64, !dbg !2015
  %shl.3 = shl nuw nsw i64 %conv.3, 24, !dbg !2016
    #dbg_value(i64 %or.3, !2010, !DIExpression(), !1974)
    #dbg_value(i32 4, !2011, !DIExpression(), !1974)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %buf, i32 4, !dbg !2012
  %6 = load i8, ptr %arrayidx.4, align 1, !dbg !2012
  %conv.4 = zext i8 %6 to i64, !dbg !2015
  %shl.4 = shl nuw nsw i64 %conv.4, 32, !dbg !2016
    #dbg_value(i64 %or.4, !2010, !DIExpression(), !1974)
    #dbg_value(i32 5, !2011, !DIExpression(), !1974)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %buf, i32 5, !dbg !2012
  %7 = load i8, ptr %arrayidx.5, align 1, !dbg !2012
  %conv.5 = zext i8 %7 to i64, !dbg !2015
  %shl.5 = shl nuw nsw i64 %conv.5, 40, !dbg !2016
    #dbg_value(i64 %or.5, !2010, !DIExpression(), !1974)
    #dbg_value(i32 6, !2011, !DIExpression(), !1974)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %buf, i32 6, !dbg !2012
  %8 = load i8, ptr %arrayidx.6, align 1, !dbg !2012
  %conv.6 = zext i8 %8 to i64, !dbg !2015
  %shl.6 = shl nuw nsw i64 %conv.6, 48, !dbg !2016
    #dbg_value(i64 %or.6, !2010, !DIExpression(), !1974)
    #dbg_value(i32 7, !2011, !DIExpression(), !1974)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %buf, i32 7, !dbg !2012
  %9 = load i8, ptr %arrayidx.7, align 1, !dbg !2012
  %conv.7 = zext i8 %9 to i64, !dbg !2015
  %shl.7 = shl nuw i64 %conv.7, 56, !dbg !2016
    #dbg_value(i64 %or.7, !2010, !DIExpression(), !1974)
    #dbg_value(i32 8, !2011, !DIExpression(), !1974)
    #dbg_value(i32 0, !2011, !DIExpression(), !1974)
  br label %for.body4, !dbg !2017

for.body4:                                        ; preds = %entry, %for.body4
  %i.124 = phi i32 [ 0, %entry ], [ %inc7, %for.body4 ]
    #dbg_value(i32 %i.124, !2011, !DIExpression(), !1974)
  %arrayidx5 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.124, !dbg !2019
  store i32 0, ptr %arrayidx5, align 4, !dbg !2021
  %inc7 = add nuw nsw i32 %i.124, 1, !dbg !2022
    #dbg_value(i32 %inc7, !2011, !DIExpression(), !1974)
  %exitcond.not = icmp eq i32 %inc7, 256, !dbg !2023
  br i1 %exitcond.not, label %do.body.preheader.preheader, label %for.body4, !dbg !2017, !llvm.loop !2024

do.body.preheader.preheader:                      ; preds = %for.body4
  %conv = zext i8 %2 to i64, !dbg !2015
  %or.1 = or disjoint i64 %shl.1, %conv, !dbg !2026
  %or.2 = or disjoint i64 %shl.2, %or.1, !dbg !2026
  %or.3 = or disjoint i64 %shl.3, %or.2, !dbg !2026
  %or.4 = or disjoint i64 %shl.4, %or.3, !dbg !2026
  %or.5 = or i64 %shl.5, %or.4, !dbg !2026
  %or.6 = or i64 %shl.6, %or.5, !dbg !2026
  %or.7 = or i64 %shl.7, %or.6, !dbg !2026
  br label %do.body.preheader, !dbg !2027

do.body.preheader:                                ; preds = %do.body.preheader.preheader, %do.end
  %signs.127 = phi i64 [ %shr, %do.end ], [ %or.7, %do.body.preheader.preheader ]
  %pos.026 = phi i32 [ %inc16, %do.end ], [ 8, %do.body.preheader.preheader ]
  %i.225 = phi i32 [ %inc27, %do.end ], [ 207, %do.body.preheader.preheader ]
    #dbg_value(i64 %signs.127, !2010, !DIExpression(), !1974)
    #dbg_value(i32 %pos.026, !2029, !DIExpression(), !1974)
    #dbg_value(i32 %i.225, !2011, !DIExpression(), !1974)
  br label %do.body, !dbg !2030

do.body:                                          ; preds = %do.body.preheader, %if.end
  %pos.1 = phi i32 [ %inc16, %if.end ], [ %pos.026, %do.body.preheader ], !dbg !1974
    #dbg_value(i32 %pos.1, !2029, !DIExpression(), !1974)
  %cmp13 = icmp ugt i32 %pos.1, 135, !dbg !2033
  br i1 %cmp13, label %if.then, label %if.end, !dbg !2033

if.then:                                          ; preds = %do.body
    #dbg_value(ptr %buf, !1851, !DIExpression(), !2036)
    #dbg_value(i32 1, !1855, !DIExpression(), !2036)
    #dbg_value(ptr %state, !1856, !DIExpression(), !2036)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !2039
    #dbg_value(i32 0, !2029, !DIExpression(), !1974)
  br label %if.end, !dbg !2040

if.end:                                           ; preds = %if.then, %do.body
  %pos.2 = phi i32 [ 0, %if.then ], [ %pos.1, %do.body ], !dbg !1974
    #dbg_value(i32 %pos.2, !2029, !DIExpression(), !1974)
  %inc16 = add nuw nsw i32 %pos.2, 1, !dbg !2041
    #dbg_value(i32 %inc16, !2029, !DIExpression(), !1974)
  %arrayidx17 = getelementptr inbounds nuw [136 x i8], ptr %buf, i32 0, i32 %pos.2, !dbg !2042
  %10 = load i8, ptr %arrayidx17, align 1, !dbg !2042
  %conv18 = zext i8 %10 to i32, !dbg !2042
    #dbg_value(i32 %conv18, !2043, !DIExpression(), !1974)
  %cmp19 = icmp samesign ult i32 %i.225, %conv18, !dbg !2044
  br i1 %cmp19, label %do.body, label %do.end, !dbg !2045, !llvm.loop !2046

do.end:                                           ; preds = %if.end
  %arrayidx21 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %conv18, !dbg !2048
  %11 = load i32, ptr %arrayidx21, align 4, !dbg !2048
  %arrayidx22 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.225, !dbg !2049
  store i32 %11, ptr %arrayidx22, align 4, !dbg !2050
  %signs.1.tr = trunc i64 %signs.127 to i32, !dbg !2051
  %12 = shl i32 %signs.1.tr, 1, !dbg !2051
  %13 = and i32 %12, 2, !dbg !2051
  %conv24 = sub nsw i32 1, %13, !dbg !2051
  store i32 %conv24, ptr %arrayidx21, align 4, !dbg !2052
  %shr = lshr i64 %signs.127, 1, !dbg !2053
    #dbg_value(i64 %shr, !2010, !DIExpression(), !1974)
  %inc27 = add nuw nsw i32 %i.225, 1, !dbg !2054
    #dbg_value(i32 %inc16, !2029, !DIExpression(), !1974)
    #dbg_value(i32 %inc27, !2011, !DIExpression(), !1974)
  %exitcond28.not = icmp eq i32 %inc27, 256, !dbg !2055
  br i1 %exitcond28.not, label %for.end28, label %do.body.preheader, !dbg !2027, !llvm.loop !2056

for.end28:                                        ; preds = %do.end
  ret void, !dbg !2058
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyeta_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2059 {
entry:
    #dbg_value(ptr %r, !2060, !DIExpression(), !2061)
    #dbg_value(ptr %a, !2062, !DIExpression(), !2061)
    #dbg_value(i32 0, !2063, !DIExpression(), !2061)
  br label %for.body, !dbg !2064

for.body:                                         ; preds = %entry, %for.body
  %i.06 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.06, !2063, !DIExpression(), !2061)
  %mul = shl nuw nsw i32 %i.06, 1, !dbg !2066
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2069
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2069
  %conv = sub i32 4, %0, !dbg !2070
    #dbg_value(!DIArgList(i8 4, i32 %0), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !2061)
  %add3 = or disjoint i32 %mul, 1, !dbg !2075
  %arrayidx4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add3, !dbg !2076
  %1 = load i32, ptr %arrayidx4, align 4, !dbg !2076
    #dbg_value(!DIArgList(i8 4, i32 %1), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !2061)
  %2 = shl i32 %1, 4, !dbg !2077
  %conv11 = sub i32 64, %2, !dbg !2077
  %or = or i32 %conv11, %conv, !dbg !2078
  %conv12 = trunc i32 %or to i8, !dbg !2079
  %arrayidx13 = getelementptr inbounds nuw i8, ptr %r, i32 %i.06, !dbg !2080
  store i8 %conv12, ptr %arrayidx13, align 1, !dbg !2081
  %inc = add nuw nsw i32 %i.06, 1, !dbg !2082
    #dbg_value(i32 %inc, !2063, !DIExpression(), !2061)
  %exitcond.not = icmp eq i32 %inc, 128, !dbg !2083
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2064, !llvm.loop !2084

for.end:                                          ; preds = %for.body
  ret void, !dbg !2086
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2087 {
entry:
    #dbg_value(ptr %r, !2088, !DIExpression(), !2089)
    #dbg_value(ptr %a, !2090, !DIExpression(), !2089)
    #dbg_value(i32 0, !2091, !DIExpression(), !2089)
  br label %for.body, !dbg !2092

for.body:                                         ; preds = %entry, %for.body
  %i.016 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.016, !2091, !DIExpression(), !2089)
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %i.016, !dbg !2094
  %0 = load i8, ptr %arrayidx, align 1, !dbg !2094
  %1 = and i8 %0, 15, !dbg !2097
  %and = zext nneg i8 %1 to i32, !dbg !2097
  %mul = shl nuw nsw i32 %i.016, 1, !dbg !2098
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul, !dbg !2099
  store i32 %and, ptr %arrayidx1, align 4, !dbg !2100
  %2 = load i8, ptr %arrayidx, align 1, !dbg !2101
  %3 = lshr i8 %2, 4, !dbg !2102
  %shr = zext nneg i8 %3 to i32, !dbg !2102
  %add5 = or disjoint i32 %mul, 1, !dbg !2103
  %arrayidx6 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add5, !dbg !2104
  %sub = sub nsw i32 4, %and, !dbg !2105
  store i32 %sub, ptr %arrayidx1, align 4, !dbg !2106
  %sub16 = sub nsw i32 4, %shr, !dbg !2107
  store i32 %sub16, ptr %arrayidx6, align 4, !dbg !2108
  %inc = add nuw nsw i32 %i.016, 1, !dbg !2109
    #dbg_value(i32 %inc, !2091, !DIExpression(), !2089)
  %exitcond.not = icmp eq i32 %inc, 128, !dbg !2110
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2092, !llvm.loop !2111

for.end:                                          ; preds = %for.body
  ret void, !dbg !2113
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyt1_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2114 {
entry:
    #dbg_value(ptr %r, !2115, !DIExpression(), !2116)
    #dbg_value(ptr %a, !2117, !DIExpression(), !2116)
    #dbg_value(i32 0, !2118, !DIExpression(), !2116)
  br label %for.body, !dbg !2119

for.body:                                         ; preds = %entry, %for.body
  %i.026 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.026, !2118, !DIExpression(), !2116)
  %mul = shl nuw nsw i32 %i.026, 2, !dbg !2121
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2124
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2124
  %conv = trunc i32 %0 to i8, !dbg !2125
  %mul1 = mul nuw nsw i32 %i.026, 5, !dbg !2126
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %r, i32 %mul1, !dbg !2127
  store i8 %conv, ptr %arrayidx3, align 1, !dbg !2128
  %1 = load i32, ptr %arrayidx, align 4, !dbg !2129
  %shr7 = lshr i32 %1, 8, !dbg !2130
  %add9 = or disjoint i32 %mul, 1, !dbg !2131
  %arrayidx10 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add9, !dbg !2132
  %2 = load i32, ptr %arrayidx10, align 4, !dbg !2132
  %shl = shl i32 %2, 2, !dbg !2133
  %or = or i32 %shl, %shr7, !dbg !2134
  %conv11 = trunc i32 %or to i8, !dbg !2135
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 1, !dbg !2136
  store i8 %conv11, ptr %arrayidx14, align 1, !dbg !2137
  %3 = load i32, ptr %arrayidx10, align 4, !dbg !2138
  %shr18 = lshr i32 %3, 6, !dbg !2139
  %add20 = or disjoint i32 %mul, 2, !dbg !2140
  %arrayidx21 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add20, !dbg !2141
  %4 = load i32, ptr %arrayidx21, align 4, !dbg !2141
  %shl22 = shl i32 %4, 4, !dbg !2142
  %or23 = or i32 %shl22, %shr18, !dbg !2143
  %conv24 = trunc i32 %or23 to i8, !dbg !2144
  %arrayidx27 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 2, !dbg !2145
  store i8 %conv24, ptr %arrayidx27, align 1, !dbg !2146
  %5 = load i32, ptr %arrayidx21, align 4, !dbg !2147
  %shr31 = lshr i32 %5, 4, !dbg !2148
  %add33 = or disjoint i32 %mul, 3, !dbg !2149
  %arrayidx34 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add33, !dbg !2150
  %6 = load i32, ptr %arrayidx34, align 4, !dbg !2150
  %shl35 = shl i32 %6, 6, !dbg !2151
  %or36 = or i32 %shl35, %shr31, !dbg !2152
  %conv37 = trunc i32 %or36 to i8, !dbg !2153
  %arrayidx40 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 3, !dbg !2154
  store i8 %conv37, ptr %arrayidx40, align 1, !dbg !2155
  %7 = load i32, ptr %arrayidx34, align 4, !dbg !2156
  %shr44 = lshr i32 %7, 2, !dbg !2157
  %conv45 = trunc i32 %shr44 to i8, !dbg !2158
  %arrayidx48 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 4, !dbg !2159
  store i8 %conv45, ptr %arrayidx48, align 1, !dbg !2160
  %inc = add nuw nsw i32 %i.026, 1, !dbg !2161
    #dbg_value(i32 %inc, !2118, !DIExpression(), !2116)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !2162
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2119, !llvm.loop !2163

for.end:                                          ; preds = %for.body
  ret void, !dbg !2165
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyt1_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2166 {
entry:
    #dbg_value(ptr %r, !2167, !DIExpression(), !2168)
    #dbg_value(ptr %a, !2169, !DIExpression(), !2168)
    #dbg_value(i32 0, !2170, !DIExpression(), !2168)
  br label %for.body, !dbg !2171

for.body:                                         ; preds = %entry, %for.body
  %i.024 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.024, !2170, !DIExpression(), !2168)
  %mul = mul nuw nsw i32 %i.024, 5, !dbg !2173
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !2176
  %0 = load i8, ptr %arrayidx, align 1, !dbg !2176
  %conv = zext i8 %0 to i32, !dbg !2176
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !2177
  %1 = load i8, ptr %arrayidx3, align 1, !dbg !2177
  %conv4 = zext i8 %1 to i32, !dbg !2178
  %shl = shl nuw nsw i32 %conv4, 8, !dbg !2179
  %shl.masked = and i32 %shl, 768, !dbg !2180
  %and = or disjoint i32 %shl.masked, %conv, !dbg !2180
  %mul5 = shl nuw nsw i32 %i.024, 2, !dbg !2181
  %arrayidx7 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul5, !dbg !2182
  store i32 %and, ptr %arrayidx7, align 4, !dbg !2183
  %2 = load i8, ptr %arrayidx3, align 1, !dbg !2184
  %3 = lshr i8 %2, 2, !dbg !2185
  %shr12 = zext nneg i8 %3 to i32, !dbg !2185
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !2186
  %4 = load i8, ptr %arrayidx15, align 1, !dbg !2186
  %conv16 = zext i8 %4 to i32, !dbg !2187
  %shl17 = shl nuw nsw i32 %conv16, 6, !dbg !2188
  %shl17.masked = and i32 %shl17, 960, !dbg !2189
  %and19 = or disjoint i32 %shl17.masked, %shr12, !dbg !2189
  %add21 = or disjoint i32 %mul5, 1, !dbg !2190
  %arrayidx22 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add21, !dbg !2191
  store i32 %and19, ptr %arrayidx22, align 4, !dbg !2192
  %5 = load i8, ptr %arrayidx15, align 1, !dbg !2193
  %6 = lshr i8 %5, 4, !dbg !2194
  %shr27 = zext nneg i8 %6 to i32, !dbg !2194
  %arrayidx30 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 3, !dbg !2195
  %7 = load i8, ptr %arrayidx30, align 1, !dbg !2195
  %conv31 = zext i8 %7 to i32, !dbg !2196
  %shl32 = shl nuw nsw i32 %conv31, 4, !dbg !2197
  %shl32.masked = and i32 %shl32, 1008, !dbg !2198
  %and34 = or disjoint i32 %shl32.masked, %shr27, !dbg !2198
  %add36 = or disjoint i32 %mul5, 2, !dbg !2199
  %arrayidx37 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add36, !dbg !2200
  store i32 %and34, ptr %arrayidx37, align 4, !dbg !2201
  %8 = load i8, ptr %arrayidx30, align 1, !dbg !2202
  %9 = lshr i8 %8, 6, !dbg !2203
  %shr42 = zext nneg i8 %9 to i32, !dbg !2203
  %arrayidx45 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 4, !dbg !2204
  %10 = load i8, ptr %arrayidx45, align 1, !dbg !2204
  %conv46 = zext i8 %10 to i32, !dbg !2205
  %shl47 = shl nuw nsw i32 %conv46, 2, !dbg !2206
  %or48 = or disjoint i32 %shl47, %shr42, !dbg !2207
  %add51 = or disjoint i32 %mul5, 3, !dbg !2208
  %arrayidx52 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add51, !dbg !2209
  store i32 %or48, ptr %arrayidx52, align 4, !dbg !2210
  %inc = add nuw nsw i32 %i.024, 1, !dbg !2211
    #dbg_value(i32 %inc, !2170, !DIExpression(), !2168)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !2212
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2171, !llvm.loop !2213

for.end:                                          ; preds = %for.body
  ret void, !dbg !2215
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyt0_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2216 {
entry:
    #dbg_value(ptr %r, !2217, !DIExpression(), !2218)
    #dbg_value(ptr %a, !2219, !DIExpression(), !2218)
    #dbg_value(i32 0, !2220, !DIExpression(), !2218)
  br label %for.body, !dbg !2221

for.body:                                         ; preds = %entry, %for.body
  %i.068 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.068, !2220, !DIExpression(), !2218)
  %mul = shl nuw nsw i32 %i.068, 3, !dbg !2223
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2226
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2226
  %sub = sub nsw i32 4096, %0, !dbg !2227
    #dbg_value(i32 %sub, !2228, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2218)
  %add3 = or disjoint i32 %mul, 1, !dbg !2230
  %arrayidx4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add3, !dbg !2231
  %1 = load i32, ptr %arrayidx4, align 4, !dbg !2231
  %sub5 = sub nsw i32 4096, %1, !dbg !2232
    #dbg_value(i32 %sub5, !2228, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2218)
  %add8 = or disjoint i32 %mul, 2, !dbg !2233
  %arrayidx9 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add8, !dbg !2234
  %2 = load i32, ptr %arrayidx9, align 4, !dbg !2234
  %sub10 = sub nsw i32 4096, %2, !dbg !2235
    #dbg_value(i32 %sub10, !2228, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2218)
  %add13 = or disjoint i32 %mul, 3, !dbg !2236
  %arrayidx14 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add13, !dbg !2237
  %3 = load i32, ptr %arrayidx14, align 4, !dbg !2237
  %sub15 = sub nsw i32 4096, %3, !dbg !2238
    #dbg_value(i32 %sub15, !2228, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2218)
  %add18 = or disjoint i32 %mul, 4, !dbg !2239
  %arrayidx19 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add18, !dbg !2240
  %4 = load i32, ptr %arrayidx19, align 4, !dbg !2240
  %sub20 = sub nsw i32 4096, %4, !dbg !2241
    #dbg_value(i32 %sub20, !2228, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2218)
  %add23 = or disjoint i32 %mul, 5, !dbg !2242
  %arrayidx24 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add23, !dbg !2243
  %5 = load i32, ptr %arrayidx24, align 4, !dbg !2243
  %sub25 = sub nsw i32 4096, %5, !dbg !2244
    #dbg_value(i32 %sub25, !2228, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2218)
  %add28 = or disjoint i32 %mul, 6, !dbg !2245
  %arrayidx29 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add28, !dbg !2246
  %6 = load i32, ptr %arrayidx29, align 4, !dbg !2246
  %sub30 = sub nsw i32 4096, %6, !dbg !2247
    #dbg_value(i32 %sub30, !2228, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2218)
  %add33 = or disjoint i32 %mul, 7, !dbg !2248
  %arrayidx34 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add33, !dbg !2249
  %7 = load i32, ptr %arrayidx34, align 4, !dbg !2249
  %sub35 = sub nsw i32 4096, %7, !dbg !2250
    #dbg_value(i32 %sub35, !2228, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2218)
  %conv = trunc i32 %sub to i8, !dbg !2251
  %mul38 = mul nuw nsw i32 %i.068, 13, !dbg !2252
  %arrayidx40 = getelementptr inbounds nuw i8, ptr %r, i32 %mul38, !dbg !2253
  store i8 %conv, ptr %arrayidx40, align 1, !dbg !2254
  %shr = lshr i32 %sub, 8, !dbg !2255
  %arrayidx45 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 1, !dbg !2256
  %shl = shl i32 %sub5, 5, !dbg !2257
  %or = or i32 %shl, %shr, !dbg !2258
  %conv51 = trunc i32 %or to i8, !dbg !2258
  store i8 %conv51, ptr %arrayidx45, align 1, !dbg !2258
  %shr53 = lshr i32 %sub5, 3, !dbg !2259
  %conv54 = trunc i32 %shr53 to i8, !dbg !2260
  %arrayidx57 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 2, !dbg !2261
  store i8 %conv54, ptr %arrayidx57, align 1, !dbg !2262
  %shr59 = lshr i32 %sub5, 11, !dbg !2263
  %arrayidx63 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 3, !dbg !2264
  %shl65 = shl i32 %sub10, 2, !dbg !2265
  %or70 = or i32 %shl65, %shr59, !dbg !2266
  %conv71 = trunc i32 %or70 to i8, !dbg !2266
  store i8 %conv71, ptr %arrayidx63, align 1, !dbg !2266
  %shr73 = lshr i32 %sub10, 6, !dbg !2267
  %arrayidx77 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 4, !dbg !2268
  %shl79 = shl i32 %sub15, 7, !dbg !2269
  %or84 = or i32 %shl79, %shr73, !dbg !2270
  %conv85 = trunc i32 %or84 to i8, !dbg !2270
  store i8 %conv85, ptr %arrayidx77, align 1, !dbg !2270
  %shr87 = lshr i32 %sub15, 1, !dbg !2271
  %conv88 = trunc i32 %shr87 to i8, !dbg !2272
  %arrayidx91 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 5, !dbg !2273
  store i8 %conv88, ptr %arrayidx91, align 1, !dbg !2274
  %shr93 = lshr i32 %sub15, 9, !dbg !2275
  %arrayidx97 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 6, !dbg !2276
  %shl99 = shl i32 %sub20, 4, !dbg !2277
  %or104 = or i32 %shl99, %shr93, !dbg !2278
  %conv105 = trunc i32 %or104 to i8, !dbg !2278
  store i8 %conv105, ptr %arrayidx97, align 1, !dbg !2278
  %shr107 = lshr i32 %sub20, 4, !dbg !2279
  %conv108 = trunc i32 %shr107 to i8, !dbg !2280
  %arrayidx111 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 7, !dbg !2281
  store i8 %conv108, ptr %arrayidx111, align 1, !dbg !2282
  %shr113 = lshr i32 %sub20, 12, !dbg !2283
  %arrayidx117 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 8, !dbg !2284
  %shl119 = shl i32 %sub25, 1, !dbg !2285
  %or124 = or i32 %shl119, %shr113, !dbg !2286
  %conv125 = trunc i32 %or124 to i8, !dbg !2286
  store i8 %conv125, ptr %arrayidx117, align 1, !dbg !2286
  %shr127 = lshr i32 %sub25, 7, !dbg !2287
  %arrayidx131 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 9, !dbg !2288
  %shl133 = shl i32 %sub30, 6, !dbg !2289
  %or138 = or i32 %shl133, %shr127, !dbg !2290
  %conv139 = trunc i32 %or138 to i8, !dbg !2290
  store i8 %conv139, ptr %arrayidx131, align 1, !dbg !2290
  %shr141 = lshr i32 %sub30, 2, !dbg !2291
  %conv142 = trunc i32 %shr141 to i8, !dbg !2292
  %arrayidx145 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 10, !dbg !2293
  store i8 %conv142, ptr %arrayidx145, align 1, !dbg !2294
  %shr147 = lshr i32 %sub30, 10, !dbg !2295
  %arrayidx151 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 11, !dbg !2296
  %shl153 = shl i32 %sub35, 3, !dbg !2297
  %or158 = or i32 %shl153, %shr147, !dbg !2298
  %conv159 = trunc i32 %or158 to i8, !dbg !2298
  store i8 %conv159, ptr %arrayidx151, align 1, !dbg !2298
  %shr161 = lshr i32 %sub35, 5, !dbg !2299
  %conv162 = trunc i32 %shr161 to i8, !dbg !2300
  %arrayidx165 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 12, !dbg !2301
  store i8 %conv162, ptr %arrayidx165, align 1, !dbg !2302
  %inc = add nuw nsw i32 %i.068, 1, !dbg !2303
    #dbg_value(i32 %inc, !2220, !DIExpression(), !2218)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !2304
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2221, !llvm.loop !2305

for.end:                                          ; preds = %for.body
  ret void, !dbg !2307
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyt0_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2308 {
entry:
    #dbg_value(ptr %r, !2309, !DIExpression(), !2310)
    #dbg_value(ptr %a, !2311, !DIExpression(), !2310)
    #dbg_value(i32 0, !2312, !DIExpression(), !2310)
  br label %for.body, !dbg !2313

for.body:                                         ; preds = %entry, %for.body
  %i.0128 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.0128, !2312, !DIExpression(), !2310)
  %mul = mul nuw nsw i32 %i.0128, 13, !dbg !2315
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !2318
  %0 = load i8, ptr %arrayidx, align 1, !dbg !2318
  %conv = zext i8 %0 to i32, !dbg !2318
  %mul1 = shl nuw nsw i32 %i.0128, 3, !dbg !2319
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul1, !dbg !2320
  store i32 %conv, ptr %arrayidx3, align 4, !dbg !2321
  %arrayidx6 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !2322
  %1 = load i8, ptr %arrayidx6, align 1, !dbg !2322
  %conv7 = zext i8 %1 to i32, !dbg !2323
  %shl = shl nuw nsw i32 %conv7, 8, !dbg !2324
  %shl.masked = and i32 %shl, 7936, !dbg !2325
  %and = or disjoint i32 %shl.masked, %conv, !dbg !2325
  store i32 %and, ptr %arrayidx3, align 4, !dbg !2325
  %2 = load i8, ptr %arrayidx6, align 1, !dbg !2326
  %3 = lshr i8 %2, 5, !dbg !2327
  %shr = zext nneg i8 %3 to i32, !dbg !2327
  %add19 = or disjoint i32 %mul1, 1, !dbg !2328
  %arrayidx20 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add19, !dbg !2329
  store i32 %shr, ptr %arrayidx20, align 4, !dbg !2330
  %arrayidx23 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !2331
  %4 = load i8, ptr %arrayidx23, align 1, !dbg !2331
  %conv24 = zext i8 %4 to i32, !dbg !2332
  %shl25 = shl nuw nsw i32 %conv24, 3, !dbg !2333
  %or29 = or disjoint i32 %shl25, %shr, !dbg !2334
  store i32 %or29, ptr %arrayidx20, align 4, !dbg !2334
  %arrayidx32 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 3, !dbg !2335
  %5 = load i8, ptr %arrayidx32, align 1, !dbg !2335
  %conv33 = zext i8 %5 to i32, !dbg !2336
  %shl34 = shl nuw nsw i32 %conv33, 11, !dbg !2337
  %shl34.masked = and i32 %shl34, 6144, !dbg !2338
  %and42 = or disjoint i32 %shl34.masked, %or29, !dbg !2338
  store i32 %and42, ptr %arrayidx20, align 4, !dbg !2338
  %6 = load i8, ptr %arrayidx32, align 1, !dbg !2339
  %7 = lshr i8 %6, 2, !dbg !2340
  %shr47 = zext nneg i8 %7 to i32, !dbg !2340
  %add49 = or disjoint i32 %mul1, 2, !dbg !2341
  %arrayidx50 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add49, !dbg !2342
  store i32 %shr47, ptr %arrayidx50, align 4, !dbg !2343
  %arrayidx53 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 4, !dbg !2344
  %8 = load i8, ptr %arrayidx53, align 1, !dbg !2344
  %conv54 = zext i8 %8 to i32, !dbg !2345
  %shl55 = shl nuw nsw i32 %conv54, 6, !dbg !2346
  %shl55.masked = and i32 %shl55, 8128, !dbg !2347
  %and63 = or disjoint i32 %shl55.masked, %shr47, !dbg !2347
  store i32 %and63, ptr %arrayidx50, align 4, !dbg !2347
  %9 = load i8, ptr %arrayidx53, align 1, !dbg !2348
  %10 = lshr i8 %9, 7, !dbg !2349
  %shr68 = zext nneg i8 %10 to i32, !dbg !2349
  %add70 = or disjoint i32 %mul1, 3, !dbg !2350
  %arrayidx71 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add70, !dbg !2351
  store i32 %shr68, ptr %arrayidx71, align 4, !dbg !2352
  %arrayidx74 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 5, !dbg !2353
  %11 = load i8, ptr %arrayidx74, align 1, !dbg !2353
  %conv75 = zext i8 %11 to i32, !dbg !2354
  %shl76 = shl nuw nsw i32 %conv75, 1, !dbg !2355
  %or80 = or disjoint i32 %shl76, %shr68, !dbg !2356
  store i32 %or80, ptr %arrayidx71, align 4, !dbg !2356
  %arrayidx83 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 6, !dbg !2357
  %12 = load i8, ptr %arrayidx83, align 1, !dbg !2357
  %conv84 = zext i8 %12 to i32, !dbg !2358
  %shl85 = shl nuw nsw i32 %conv84, 9, !dbg !2359
  %shl85.masked = and i32 %shl85, 7680, !dbg !2360
  %and93 = or disjoint i32 %shl85.masked, %or80, !dbg !2360
  store i32 %and93, ptr %arrayidx71, align 4, !dbg !2360
  %13 = load i8, ptr %arrayidx83, align 1, !dbg !2361
  %14 = lshr i8 %13, 4, !dbg !2362
  %shr98 = zext nneg i8 %14 to i32, !dbg !2362
  %add100 = or disjoint i32 %mul1, 4, !dbg !2363
  %arrayidx101 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add100, !dbg !2364
  store i32 %shr98, ptr %arrayidx101, align 4, !dbg !2365
  %arrayidx104 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 7, !dbg !2366
  %15 = load i8, ptr %arrayidx104, align 1, !dbg !2366
  %conv105 = zext i8 %15 to i32, !dbg !2367
  %shl106 = shl nuw nsw i32 %conv105, 4, !dbg !2368
  %or110 = or disjoint i32 %shl106, %shr98, !dbg !2369
  store i32 %or110, ptr %arrayidx101, align 4, !dbg !2369
  %arrayidx113 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 8, !dbg !2370
  %16 = load i8, ptr %arrayidx113, align 1, !dbg !2370
  %conv114 = zext i8 %16 to i32, !dbg !2371
  %shl115 = shl nuw nsw i32 %conv114, 12, !dbg !2372
  %shl115.masked = and i32 %shl115, 4096, !dbg !2373
  %and123 = or disjoint i32 %shl115.masked, %or110, !dbg !2373
  store i32 %and123, ptr %arrayidx101, align 4, !dbg !2373
  %17 = load i8, ptr %arrayidx113, align 1, !dbg !2374
  %18 = lshr i8 %17, 1, !dbg !2375
  %shr128 = zext nneg i8 %18 to i32, !dbg !2375
  %add130 = or disjoint i32 %mul1, 5, !dbg !2376
  %arrayidx131 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add130, !dbg !2377
  store i32 %shr128, ptr %arrayidx131, align 4, !dbg !2378
  %arrayidx134 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 9, !dbg !2379
  %19 = load i8, ptr %arrayidx134, align 1, !dbg !2379
  %conv135 = zext i8 %19 to i32, !dbg !2380
  %shl136 = shl nuw nsw i32 %conv135, 7, !dbg !2381
  %shl136.masked = and i32 %shl136, 8064, !dbg !2382
  %and144 = or disjoint i32 %shl136.masked, %shr128, !dbg !2382
  store i32 %and144, ptr %arrayidx131, align 4, !dbg !2382
  %20 = load i8, ptr %arrayidx134, align 1, !dbg !2383
  %21 = lshr i8 %20, 6, !dbg !2384
  %shr149 = zext nneg i8 %21 to i32, !dbg !2384
  %add151 = or disjoint i32 %mul1, 6, !dbg !2385
  %arrayidx152 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add151, !dbg !2386
  store i32 %shr149, ptr %arrayidx152, align 4, !dbg !2387
  %arrayidx155 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 10, !dbg !2388
  %22 = load i8, ptr %arrayidx155, align 1, !dbg !2388
  %conv156 = zext i8 %22 to i32, !dbg !2389
  %shl157 = shl nuw nsw i32 %conv156, 2, !dbg !2390
  %or161 = or disjoint i32 %shl157, %shr149, !dbg !2391
  store i32 %or161, ptr %arrayidx152, align 4, !dbg !2391
  %arrayidx164 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 11, !dbg !2392
  %23 = load i8, ptr %arrayidx164, align 1, !dbg !2392
  %conv165 = zext i8 %23 to i32, !dbg !2393
  %shl166 = shl nuw nsw i32 %conv165, 10, !dbg !2394
  %shl166.masked = and i32 %shl166, 7168, !dbg !2395
  %and174 = or disjoint i32 %shl166.masked, %or161, !dbg !2395
  store i32 %and174, ptr %arrayidx152, align 4, !dbg !2395
  %24 = load i8, ptr %arrayidx164, align 1, !dbg !2396
  %25 = lshr i8 %24, 3, !dbg !2397
  %shr179 = zext nneg i8 %25 to i32, !dbg !2397
  %add181 = or disjoint i32 %mul1, 7, !dbg !2398
  %arrayidx182 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add181, !dbg !2399
  store i32 %shr179, ptr %arrayidx182, align 4, !dbg !2400
  %arrayidx185 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 12, !dbg !2401
  %26 = load i8, ptr %arrayidx185, align 1, !dbg !2401
  %conv186 = zext i8 %26 to i32, !dbg !2402
  %shl187 = shl nuw nsw i32 %conv186, 5, !dbg !2403
  %or191 = or disjoint i32 %shl187, %shr179, !dbg !2404
  %sub = sub nsw i32 4096, %and, !dbg !2405
  store i32 %sub, ptr %arrayidx3, align 4, !dbg !2406
  %sub205 = sub nsw i32 4096, %and42, !dbg !2407
  store i32 %sub205, ptr %arrayidx20, align 4, !dbg !2408
  %sub212 = sub nsw i32 4096, %and63, !dbg !2409
  store i32 %sub212, ptr %arrayidx50, align 4, !dbg !2410
  %sub219 = sub nsw i32 4096, %and93, !dbg !2411
  store i32 %sub219, ptr %arrayidx71, align 4, !dbg !2412
  %sub226 = sub nsw i32 4096, %and123, !dbg !2413
  store i32 %sub226, ptr %arrayidx101, align 4, !dbg !2414
  %sub233 = sub nsw i32 4096, %and144, !dbg !2415
  store i32 %sub233, ptr %arrayidx131, align 4, !dbg !2416
  %sub240 = sub nsw i32 4096, %and174, !dbg !2417
  store i32 %sub240, ptr %arrayidx152, align 4, !dbg !2418
  %sub247 = sub nsw i32 4096, %or191, !dbg !2419
  store i32 %sub247, ptr %arrayidx182, align 4, !dbg !2420
  %inc = add nuw nsw i32 %i.0128, 1, !dbg !2421
    #dbg_value(i32 %inc, !2312, !DIExpression(), !2310)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !2422
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2313, !llvm.loop !2423

for.end:                                          ; preds = %for.body
  ret void, !dbg !2425
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyz_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2426 {
entry:
    #dbg_value(ptr %r, !2427, !DIExpression(), !2428)
    #dbg_value(ptr %a, !2429, !DIExpression(), !2428)
    #dbg_value(i32 0, !2430, !DIExpression(), !2428)
  br label %for.body, !dbg !2431

for.body:                                         ; preds = %entry, %for.body
  %i.020 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.020, !2430, !DIExpression(), !2428)
  %mul = shl nuw nsw i32 %i.020, 1, !dbg !2433
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2436
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2436
  %sub = sub nsw i32 524288, %0, !dbg !2437
    #dbg_value(i32 %sub, !2438, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2428)
  %add3 = or disjoint i32 %mul, 1, !dbg !2442
  %arrayidx4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add3, !dbg !2443
  %1 = load i32, ptr %arrayidx4, align 4, !dbg !2443
  %sub5 = sub nsw i32 524288, %1, !dbg !2444
    #dbg_value(i32 %sub5, !2438, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2428)
  %conv = trunc i32 %sub to i8, !dbg !2445
  %mul8 = mul nuw nsw i32 %i.020, 5, !dbg !2446
  %arrayidx10 = getelementptr inbounds nuw i8, ptr %r, i32 %mul8, !dbg !2447
  store i8 %conv, ptr %arrayidx10, align 1, !dbg !2448
  %shr = lshr i32 %sub, 8, !dbg !2449
  %conv12 = trunc i32 %shr to i8, !dbg !2450
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %arrayidx10, i32 1, !dbg !2451
  store i8 %conv12, ptr %arrayidx15, align 1, !dbg !2452
  %shr17 = lshr i32 %sub, 16, !dbg !2453
  %arrayidx21 = getelementptr inbounds nuw i8, ptr %arrayidx10, i32 2, !dbg !2454
  %shl = shl i32 %sub5, 4, !dbg !2455
  %or = or i32 %shl, %shr17, !dbg !2456
  %conv27 = trunc i32 %or to i8, !dbg !2456
  store i8 %conv27, ptr %arrayidx21, align 1, !dbg !2456
  %shr29 = lshr i32 %sub5, 4, !dbg !2457
  %conv30 = trunc i32 %shr29 to i8, !dbg !2458
  %arrayidx33 = getelementptr inbounds nuw i8, ptr %arrayidx10, i32 3, !dbg !2459
  store i8 %conv30, ptr %arrayidx33, align 1, !dbg !2460
  %shr35 = lshr i32 %sub5, 12, !dbg !2461
  %conv36 = trunc i32 %shr35 to i8, !dbg !2462
  %arrayidx39 = getelementptr inbounds nuw i8, ptr %arrayidx10, i32 4, !dbg !2463
  store i8 %conv36, ptr %arrayidx39, align 1, !dbg !2464
  %inc = add nuw nsw i32 %i.020, 1, !dbg !2465
    #dbg_value(i32 %inc, !2430, !DIExpression(), !2428)
  %exitcond.not = icmp eq i32 %inc, 128, !dbg !2466
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2431, !llvm.loop !2467

for.end:                                          ; preds = %for.body
  ret void, !dbg !2469
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_polyw1_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1522 {
entry:
    #dbg_value(ptr %r, !1521, !DIExpression(), !2470)
    #dbg_value(ptr %a, !1529, !DIExpression(), !2470)
    #dbg_value(i32 0, !1530, !DIExpression(), !2470)
  br label %for.body, !dbg !2471

for.body:                                         ; preds = %entry, %for.body
  %i.06 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.06, !1530, !DIExpression(), !2470)
  %mul = shl nuw nsw i32 %i.06, 1, !dbg !2472
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2473
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2473
  %add2 = or disjoint i32 %mul, 1, !dbg !2474
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add2, !dbg !2475
  %1 = load i32, ptr %arrayidx3, align 4, !dbg !2475
  %shl = shl i32 %1, 4, !dbg !2476
  %or = or i32 %shl, %0, !dbg !2477
  %conv = trunc i32 %or to i8, !dbg !2473
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %r, i32 %i.06, !dbg !2478
  store i8 %conv, ptr %arrayidx4, align 1, !dbg !2479
  %inc = add nuw nsw i32 %i.06, 1, !dbg !2480
    #dbg_value(i32 %inc, !1530, !DIExpression(), !2470)
  %exitcond.not = icmp eq i32 %inc, 128, !dbg !2481
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2471, !llvm.loop !2482

for.end:                                          ; preds = %for.body
  ret void, !dbg !2484
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_ntt(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !2485 {
entry:
    #dbg_value(ptr %a, !2488, !DIExpression(), !2489)
    #dbg_value(i32 0, !2490, !DIExpression(), !2489)
    #dbg_value(i32 128, !2491, !DIExpression(), !2489)
  br label %for.cond1.preheader, !dbg !2492

for.cond1.preheader:                              ; preds = %entry, %for.inc20
  %len.024 = phi i32 [ 128, %entry ], [ %shr, %for.inc20 ]
  %k.023 = phi i32 [ 0, %entry ], [ %inc, %for.inc20 ]
    #dbg_value(i32 %len.024, !2491, !DIExpression(), !2489)
    #dbg_value(i32 %k.023, !2490, !DIExpression(), !2489)
    #dbg_value(i32 0, !2494, !DIExpression(), !2489)
    #dbg_value(i32 %k.023, !2490, !DIExpression(), !2489)
  br label %for.body3, !dbg !2495

for.body3:                                        ; preds = %for.cond1.preheader, %for.inc17
  %start.022 = phi i32 [ 0, %for.cond1.preheader ], [ %add18, %for.inc17 ]
  %k.121 = phi i32 [ %k.023, %for.cond1.preheader ], [ %inc, %for.inc17 ]
    #dbg_value(i32 %start.022, !2494, !DIExpression(), !2489)
    #dbg_value(i32 %k.121, !2490, !DIExpression(), !2489)
  %inc = add i32 %k.121, 1, !dbg !2499
    #dbg_value(i32 %inc, !2490, !DIExpression(), !2489)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr @zetas, i32 0, i32 %inc, !dbg !2502
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2502
    #dbg_value(i32 %0, !2503, !DIExpression(), !2489)
    #dbg_value(i32 %start.022, !2504, !DIExpression(), !2489)
  %add = add nuw nsw i32 %start.022, %len.024
  %conv = sext i32 %0 to i64
    #dbg_value(i32 %start.022, !2504, !DIExpression(), !2489)
  br label %for.body6, !dbg !2505

for.body6:                                        ; preds = %for.body3, %for.body6
  %j.020 = phi i32 [ %start.022, %for.body3 ], [ %inc16, %for.body6 ]
    #dbg_value(i32 %j.020, !2504, !DIExpression(), !2489)
  %1 = getelementptr i32, ptr %a, i32 %j.020, !dbg !2507
  %arrayidx8 = getelementptr i32, ptr %1, i32 %len.024, !dbg !2507
  %2 = load i32, ptr %arrayidx8, align 4, !dbg !2507
  %conv9 = sext i32 %2 to i64, !dbg !2507
  %mul = mul nsw i64 %conv9, %conv, !dbg !2510
    #dbg_value(i64 %mul, !948, !DIExpression(), !2511)
  %3 = trunc i64 %mul to i32, !dbg !2513
  %conv2.i = mul i32 %3, 58728449, !dbg !2513
    #dbg_value(i32 %conv2.i, !956, !DIExpression(), !2511)
  %conv3.i = sext i32 %conv2.i to i64, !dbg !2514
  %mul4.neg.i = mul nsw i64 %conv3.i, -8380417, !dbg !2515
  %sub.i = add nsw i64 %mul4.neg.i, %mul, !dbg !2516
  %shr.i = lshr i64 %sub.i, 32, !dbg !2517
  %conv5.i = trunc nuw i64 %shr.i to i32, !dbg !2518
    #dbg_value(i32 %conv5.i, !956, !DIExpression(), !2511)
    #dbg_value(i32 %conv5.i, !2519, !DIExpression(), !2489)
  %4 = load i32, ptr %1, align 4, !dbg !2520
  %sub = sub nsw i32 %4, %conv5.i, !dbg !2521
  store i32 %sub, ptr %arrayidx8, align 4, !dbg !2522
  %5 = load i32, ptr %1, align 4, !dbg !2523
  %add14 = add nsw i32 %5, %conv5.i, !dbg !2524
  store i32 %add14, ptr %1, align 4, !dbg !2525
  %inc16 = add nuw nsw i32 %j.020, 1, !dbg !2526
    #dbg_value(i32 %inc16, !2504, !DIExpression(), !2489)
  %cmp5 = icmp samesign ult i32 %inc16, %add, !dbg !2527
  br i1 %cmp5, label %for.body6, label %for.inc17, !dbg !2505, !llvm.loop !2528

for.inc17:                                        ; preds = %for.body6
  %add18 = add nuw nsw i32 %inc16, %len.024, !dbg !2530
    #dbg_value(i32 %add18, !2494, !DIExpression(), !2489)
    #dbg_value(i32 %inc, !2490, !DIExpression(), !2489)
  %cmp2 = icmp samesign ult i32 %add18, 256, !dbg !2531
  br i1 %cmp2, label %for.body3, label %for.inc20, !dbg !2495, !llvm.loop !2532

for.inc20:                                        ; preds = %for.inc17
  %shr = lshr i32 %len.024, 1, !dbg !2534
    #dbg_value(i32 %shr, !2491, !DIExpression(), !2489)
    #dbg_value(i32 %inc, !2490, !DIExpression(), !2489)
  %cmp.not = icmp samesign ult i32 %len.024, 2, !dbg !2535
  br i1 %cmp.not, label %for.end21, label %for.cond1.preheader, !dbg !2492, !llvm.loop !2536

for.end21:                                        ; preds = %for.inc20
  ret void, !dbg !2538
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_invntt_tomont(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !2539 {
entry:
    #dbg_value(ptr %a, !2540, !DIExpression(), !2541)
    #dbg_value(i32 41978, !2542, !DIExpression(), !2541)
    #dbg_value(i32 256, !2543, !DIExpression(), !2541)
    #dbg_value(i32 1, !2544, !DIExpression(), !2541)
  br label %for.cond1.preheader, !dbg !2545

for.cond1.preheader:                              ; preds = %entry, %for.inc25
  %len.043 = phi i32 [ 1, %entry ], [ %shl, %for.inc25 ]
  %k.042 = phi i32 [ 256, %entry ], [ %dec, %for.inc25 ]
    #dbg_value(i32 %len.043, !2544, !DIExpression(), !2541)
    #dbg_value(i32 %k.042, !2543, !DIExpression(), !2541)
    #dbg_value(i32 0, !2547, !DIExpression(), !2541)
    #dbg_value(i32 %k.042, !2543, !DIExpression(), !2541)
  br label %for.body3, !dbg !2548

for.body3:                                        ; preds = %for.cond1.preheader, %for.inc22
  %start.041 = phi i32 [ 0, %for.cond1.preheader ], [ %add23, %for.inc22 ]
  %k.140 = phi i32 [ %k.042, %for.cond1.preheader ], [ %dec, %for.inc22 ]
    #dbg_value(i32 %start.041, !2547, !DIExpression(), !2541)
    #dbg_value(i32 %k.140, !2543, !DIExpression(), !2541)
  %dec = add i32 %k.140, -1, !dbg !2552
    #dbg_value(i32 %dec, !2543, !DIExpression(), !2541)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr @zetas, i32 0, i32 %dec, !dbg !2555
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2555
  %sub = sub nsw i32 0, %0, !dbg !2556
    #dbg_value(i32 %sub, !2557, !DIExpression(), !2541)
    #dbg_value(i32 %start.041, !2558, !DIExpression(), !2541)
  %add = add nuw nsw i32 %start.041, %len.043
  %conv = sext i32 %sub to i64
    #dbg_value(i32 %start.041, !2558, !DIExpression(), !2541)
  br label %for.body6, !dbg !2559

for.body6:                                        ; preds = %for.body3, %for.body6
  %j.039 = phi i32 [ %start.041, %for.body3 ], [ %inc, %for.body6 ]
    #dbg_value(i32 %j.039, !2558, !DIExpression(), !2541)
  %arrayidx7 = getelementptr inbounds nuw i32, ptr %a, i32 %j.039, !dbg !2561
  %1 = load i32, ptr %arrayidx7, align 4, !dbg !2561
    #dbg_value(i32 %1, !2564, !DIExpression(), !2541)
  %arrayidx9 = getelementptr inbounds nuw i32, ptr %arrayidx7, i32 %len.043, !dbg !2565
  %2 = load i32, ptr %arrayidx9, align 4, !dbg !2565
  %add10 = add nsw i32 %2, %1, !dbg !2566
  store i32 %add10, ptr %arrayidx7, align 4, !dbg !2567
  %sub14 = sub nsw i32 %1, %2, !dbg !2568
  %conv19 = sext i32 %sub14 to i64, !dbg !2569
  %mul = mul nsw i64 %conv19, %conv, !dbg !2570
    #dbg_value(i64 %mul, !948, !DIExpression(), !2571)
  %3 = trunc i64 %mul to i32, !dbg !2573
  %conv2.i = mul i32 %3, 58728449, !dbg !2573
    #dbg_value(i32 %conv2.i, !956, !DIExpression(), !2571)
  %conv3.i = sext i32 %conv2.i to i64, !dbg !2574
  %mul4.neg.i = mul nsw i64 %conv3.i, -8380417, !dbg !2575
  %sub.i = add nsw i64 %mul4.neg.i, %mul, !dbg !2576
  %shr.i = lshr i64 %sub.i, 32, !dbg !2577
  %conv5.i = trunc nuw i64 %shr.i to i32, !dbg !2578
    #dbg_value(i32 %conv5.i, !956, !DIExpression(), !2571)
  store i32 %conv5.i, ptr %arrayidx9, align 4, !dbg !2579
  %inc = add nuw nsw i32 %j.039, 1, !dbg !2580
    #dbg_value(i32 %inc, !2558, !DIExpression(), !2541)
  %cmp5 = icmp samesign ult i32 %inc, %add, !dbg !2581
  br i1 %cmp5, label %for.body6, label %for.inc22, !dbg !2559, !llvm.loop !2582

for.inc22:                                        ; preds = %for.body6
  %add23 = add nuw nsw i32 %inc, %len.043, !dbg !2584
    #dbg_value(i32 %add23, !2547, !DIExpression(), !2541)
    #dbg_value(i32 %dec, !2543, !DIExpression(), !2541)
  %cmp2 = icmp samesign ult i32 %add23, 256, !dbg !2585
  br i1 %cmp2, label %for.body3, label %for.inc25, !dbg !2548, !llvm.loop !2586

for.inc25:                                        ; preds = %for.inc22
  %shl = shl nuw nsw i32 %len.043, 1, !dbg !2588
    #dbg_value(i32 %shl, !2544, !DIExpression(), !2541)
    #dbg_value(i32 %dec, !2543, !DIExpression(), !2541)
  %cmp = icmp samesign ult i32 %len.043, 128, !dbg !2589
  br i1 %cmp, label %for.cond1.preheader, label %for.body30, !dbg !2545, !llvm.loop !2590

for.body30:                                       ; preds = %for.inc25, %for.body30
  %j.144 = phi i32 [ %inc37, %for.body30 ], [ 0, %for.inc25 ]
    #dbg_value(i32 %j.144, !2558, !DIExpression(), !2541)
  %arrayidx31 = getelementptr inbounds nuw i32, ptr %a, i32 %j.144, !dbg !2592
  %4 = load i32, ptr %arrayidx31, align 4, !dbg !2592
  %conv32 = sext i32 %4 to i64, !dbg !2592
  %mul33 = mul nsw i64 %conv32, 41978, !dbg !2596
    #dbg_value(i64 %mul33, !948, !DIExpression(), !2597)
  %5 = trunc i64 %mul33 to i32, !dbg !2599
  %conv2.i33 = mul i32 %5, 58728449, !dbg !2599
    #dbg_value(i32 %conv2.i33, !956, !DIExpression(), !2597)
  %conv3.i34 = sext i32 %conv2.i33 to i64, !dbg !2600
  %mul4.neg.i35 = mul nsw i64 %conv3.i34, -8380417, !dbg !2601
  %sub.i36 = add nsw i64 %mul4.neg.i35, %mul33, !dbg !2602
  %shr.i37 = lshr i64 %sub.i36, 32, !dbg !2603
  %conv5.i38 = trunc nuw i64 %shr.i37 to i32, !dbg !2604
    #dbg_value(i32 %conv5.i38, !956, !DIExpression(), !2597)
  store i32 %conv5.i38, ptr %arrayidx31, align 4, !dbg !2605
  %inc37 = add nuw nsw i32 %j.144, 1, !dbg !2606
    #dbg_value(i32 %inc37, !2558, !DIExpression(), !2541)
  %exitcond.not = icmp eq i32 %inc37, 256, !dbg !2607
  br i1 %exitcond.not, label %for.end38, label %for.body30, !dbg !2608, !llvm.loop !2609

for.end38:                                        ; preds = %for.body30
  ret void, !dbg !2611
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @pqcrystals_dilithium3_ref_montgomery_reduce(i64 noundef %a) local_unnamed_addr #4 !dbg !949 {
entry:
    #dbg_value(i64 %a, !948, !DIExpression(), !2612)
  %0 = trunc i64 %a to i32, !dbg !2613
  %conv2 = mul i32 %0, 58728449, !dbg !2613
    #dbg_value(i32 %conv2, !956, !DIExpression(), !2612)
  %conv3 = sext i32 %conv2 to i64, !dbg !2614
  %mul4.neg = mul nsw i64 %conv3, -8380417, !dbg !2615
  %sub = add i64 %mul4.neg, %a, !dbg !2616
  %shr = lshr i64 %sub, 32, !dbg !2617
  %conv5 = trunc nuw i64 %shr to i32, !dbg !2618
    #dbg_value(i32 %conv5, !956, !DIExpression(), !2612)
  ret i32 %conv5, !dbg !2619
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @pqcrystals_dilithium3_ref_reduce32(i32 noundef %a) local_unnamed_addr #4 !dbg !1052 {
entry:
    #dbg_value(i32 %a, !1051, !DIExpression(), !2620)
  %add = add nsw i32 %a, 4194304, !dbg !2621
  %shr = ashr i32 %add, 23, !dbg !2622
    #dbg_value(i32 %shr, !1059, !DIExpression(), !2620)
  %mul.neg = mul nsw i32 %shr, -8380417, !dbg !2623
  %sub = add i32 %mul.neg, %a, !dbg !2624
    #dbg_value(i32 %sub, !1059, !DIExpression(), !2620)
  ret i32 %sub, !dbg !2625
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 -2139103231, -2147483648) i32 @pqcrystals_dilithium3_ref_caddq(i32 noundef %a) local_unnamed_addr #4 !dbg !1233 {
entry:
    #dbg_value(i32 %a, !1232, !DIExpression(), !2626)
  %isneg = icmp slt i32 %a, 0, !dbg !2627
  %and = select i1 %isneg, i32 8380417, i32 0, !dbg !2627
  %add = add nsw i32 %and, %a, !dbg !2628
    #dbg_value(i32 %add, !1232, !DIExpression(), !2626)
  ret i32 %add, !dbg !2629
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 -2139103231, -2147483648) i32 @pqcrystals_dilithium3_ref_freeze(i32 noundef %a) local_unnamed_addr #4 !dbg !2630 {
entry:
    #dbg_value(i32 %a, !2631, !DIExpression(), !2632)
    #dbg_value(i32 %a, !1051, !DIExpression(), !2633)
  %add.i = add nsw i32 %a, 4194304, !dbg !2635
  %shr.i = ashr i32 %add.i, 23, !dbg !2636
    #dbg_value(i32 %shr.i, !1059, !DIExpression(), !2633)
  %mul.neg.i = mul nsw i32 %shr.i, -8380417, !dbg !2637
  %sub.i = add i32 %mul.neg.i, %a, !dbg !2638
    #dbg_value(i32 %sub.i, !1059, !DIExpression(), !2633)
    #dbg_value(i32 %sub.i, !2631, !DIExpression(), !2632)
    #dbg_value(i32 %sub.i, !1232, !DIExpression(), !2639)
  %isneg.i = icmp slt i32 %sub.i, 0, !dbg !2641
  %and.i = select i1 %isneg.i, i32 8380417, i32 0, !dbg !2641
  %add.i3 = add nsw i32 %and.i, %sub.i, !dbg !2642
    #dbg_value(i32 %add.i3, !1232, !DIExpression(), !2639)
    #dbg_value(i32 %add.i3, !2631, !DIExpression(), !2632)
  ret i32 %add.i3, !dbg !2643
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_init(ptr nocapture noundef writeonly initializes((0, 208)) %state) local_unnamed_addr #5 !dbg !2644 {
entry:
    #dbg_value(ptr %state, !2645, !DIExpression(), !2646)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !2647
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !2648
  store i64 0, ptr %arrayidx, align 8, !dbg !2649
  ret void, !dbg !2650
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define internal fastcc void @keccak_init(ptr nocapture noundef writeonly initializes((0, 200)) %s) unnamed_addr #5 !dbg !399 {
entry:
    #dbg_value(ptr %s, !398, !DIExpression(), !2651)
    #dbg_value(i32 0, !405, !DIExpression(), !2651)
    #dbg_value(i32 0, !405, !DIExpression(), !2651)
  store i64 0, ptr %s, align 8, !dbg !2652
    #dbg_value(i32 1, !405, !DIExpression(), !2651)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !2653
  store i64 0, ptr %arrayidx.1, align 8, !dbg !2652
    #dbg_value(i32 2, !405, !DIExpression(), !2651)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !2653
  store i64 0, ptr %arrayidx.2, align 8, !dbg !2652
    #dbg_value(i32 3, !405, !DIExpression(), !2651)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !2653
  store i64 0, ptr %arrayidx.3, align 8, !dbg !2652
    #dbg_value(i32 4, !405, !DIExpression(), !2651)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %s, i32 32, !dbg !2653
  store i64 0, ptr %arrayidx.4, align 8, !dbg !2652
    #dbg_value(i32 5, !405, !DIExpression(), !2651)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %s, i32 40, !dbg !2653
  store i64 0, ptr %arrayidx.5, align 8, !dbg !2652
    #dbg_value(i32 6, !405, !DIExpression(), !2651)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %s, i32 48, !dbg !2653
  store i64 0, ptr %arrayidx.6, align 8, !dbg !2652
    #dbg_value(i32 7, !405, !DIExpression(), !2651)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %s, i32 56, !dbg !2653
  store i64 0, ptr %arrayidx.7, align 8, !dbg !2652
    #dbg_value(i32 8, !405, !DIExpression(), !2651)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %s, i32 64, !dbg !2653
  store i64 0, ptr %arrayidx.8, align 8, !dbg !2652
    #dbg_value(i32 9, !405, !DIExpression(), !2651)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %s, i32 72, !dbg !2653
  store i64 0, ptr %arrayidx.9, align 8, !dbg !2652
    #dbg_value(i32 10, !405, !DIExpression(), !2651)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %s, i32 80, !dbg !2653
  store i64 0, ptr %arrayidx.10, align 8, !dbg !2652
    #dbg_value(i32 11, !405, !DIExpression(), !2651)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %s, i32 88, !dbg !2653
  store i64 0, ptr %arrayidx.11, align 8, !dbg !2652
    #dbg_value(i32 12, !405, !DIExpression(), !2651)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %s, i32 96, !dbg !2653
  store i64 0, ptr %arrayidx.12, align 8, !dbg !2652
    #dbg_value(i32 13, !405, !DIExpression(), !2651)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %s, i32 104, !dbg !2653
  store i64 0, ptr %arrayidx.13, align 8, !dbg !2652
    #dbg_value(i32 14, !405, !DIExpression(), !2651)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %s, i32 112, !dbg !2653
  store i64 0, ptr %arrayidx.14, align 8, !dbg !2652
    #dbg_value(i32 15, !405, !DIExpression(), !2651)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %s, i32 120, !dbg !2653
  store i64 0, ptr %arrayidx.15, align 8, !dbg !2652
    #dbg_value(i32 16, !405, !DIExpression(), !2651)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %s, i32 128, !dbg !2653
  store i64 0, ptr %arrayidx.16, align 8, !dbg !2652
    #dbg_value(i32 17, !405, !DIExpression(), !2651)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %s, i32 136, !dbg !2653
  store i64 0, ptr %arrayidx.17, align 8, !dbg !2652
    #dbg_value(i32 18, !405, !DIExpression(), !2651)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %s, i32 144, !dbg !2653
  store i64 0, ptr %arrayidx.18, align 8, !dbg !2652
    #dbg_value(i32 19, !405, !DIExpression(), !2651)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %s, i32 152, !dbg !2653
  store i64 0, ptr %arrayidx.19, align 8, !dbg !2652
    #dbg_value(i32 20, !405, !DIExpression(), !2651)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %s, i32 160, !dbg !2653
  store i64 0, ptr %arrayidx.20, align 8, !dbg !2652
    #dbg_value(i32 21, !405, !DIExpression(), !2651)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %s, i32 168, !dbg !2653
  store i64 0, ptr %arrayidx.21, align 8, !dbg !2652
    #dbg_value(i32 22, !405, !DIExpression(), !2651)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %s, i32 176, !dbg !2653
  store i64 0, ptr %arrayidx.22, align 8, !dbg !2652
    #dbg_value(i32 23, !405, !DIExpression(), !2651)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %s, i32 184, !dbg !2653
  store i64 0, ptr %arrayidx.23, align 8, !dbg !2652
    #dbg_value(i32 24, !405, !DIExpression(), !2651)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %s, i32 192, !dbg !2653
  store i64 0, ptr %arrayidx.24, align 8, !dbg !2652
    #dbg_value(i32 25, !405, !DIExpression(), !2651)
  ret void, !dbg !2654
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_absorb(ptr nocapture noundef %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !2655 {
entry:
    #dbg_value(ptr %state, !2656, !DIExpression(), !2657)
    #dbg_value(ptr %in, !2658, !DIExpression(), !2657)
    #dbg_value(i32 %inlen, !2659, !DIExpression(), !2657)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !2660
  %0 = load i64, ptr %arrayidx, align 8, !dbg !2660
  %conv = trunc i64 %0 to i32, !dbg !2661
  %call = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %conv, i32 noundef 168, ptr noundef %in, i32 noundef %inlen) #10, !dbg !2662
    #dbg_value(i32 %call, !2663, !DIExpression(), !2657)
  %conv1 = zext i32 %call to i64, !dbg !2664
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !2665
  ret void, !dbg !2666
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @keccak_absorb(ptr nocapture noundef %s, i32 noundef %pos, i32 noundef range(i32 136, 169) %r, ptr nocapture noundef readonly %in, i32 noundef %inlen) unnamed_addr #2 !dbg !2667 {
entry:
    #dbg_value(ptr %s, !2670, !DIExpression(), !2671)
    #dbg_value(i32 %pos, !2672, !DIExpression(), !2671)
    #dbg_value(i32 %r, !2673, !DIExpression(), !2671)
    #dbg_value(ptr %in, !2674, !DIExpression(), !2671)
    #dbg_value(i32 %inlen, !2675, !DIExpression(), !2671)
  %add25 = add i32 %inlen, %pos, !dbg !2676
  %cmp.not26 = icmp ult i32 %add25, %r, !dbg !2677
  br i1 %cmp.not26, label %for.cond3.preheader, label %for.cond.preheader, !dbg !2678

for.cond.preheader:                               ; preds = %entry, %for.end
  %inlen.addr.029 = phi i32 [ %sub2, %for.end ], [ %inlen, %entry ]
  %in.addr.028 = phi ptr [ %in.addr.1.lcssa, %for.end ], [ %in, %entry ]
  %pos.addr.027 = phi i32 [ 0, %for.end ], [ %pos, %entry ]
    #dbg_value(i32 %inlen.addr.029, !2675, !DIExpression(), !2671)
    #dbg_value(i32 %pos.addr.027, !2672, !DIExpression(), !2671)
    #dbg_value(i32 %pos.addr.027, !2679, !DIExpression(), !2671)
    #dbg_value(ptr %in.addr.028, !2674, !DIExpression(), !2671)
  %cmp122 = icmp ult i32 %pos.addr.027, %r, !dbg !2680
  br i1 %cmp122, label %for.body, label %for.end, !dbg !2684

for.cond3.preheader:                              ; preds = %for.end, %entry
  %pos.addr.0.lcssa = phi i32 [ %pos, %entry ], [ 0, %for.end ]
  %in.addr.0.lcssa = phi ptr [ %in, %entry ], [ %in.addr.1.lcssa, %for.end ]
  %add.lcssa = phi i32 [ %add25, %entry ], [ %sub2, %for.end ], !dbg !2676
    #dbg_value(i32 %pos.addr.0.lcssa, !2679, !DIExpression(), !2671)
    #dbg_value(ptr %in.addr.0.lcssa, !2674, !DIExpression(), !2671)
  %cmp533 = icmp ult i32 %pos.addr.0.lcssa, %add.lcssa, !dbg !2685
  br i1 %cmp533, label %for.body7, label %for.end19, !dbg !2688

for.body:                                         ; preds = %for.cond.preheader, %for.body
  %i.024 = phi i32 [ %inc, %for.body ], [ %pos.addr.027, %for.cond.preheader ]
  %in.addr.123 = phi ptr [ %incdec.ptr, %for.body ], [ %in.addr.028, %for.cond.preheader ]
    #dbg_value(i32 %i.024, !2679, !DIExpression(), !2671)
    #dbg_value(ptr %in.addr.123, !2674, !DIExpression(), !2671)
  %incdec.ptr = getelementptr inbounds nuw i8, ptr %in.addr.123, i32 1, !dbg !2689
    #dbg_value(ptr %incdec.ptr, !2674, !DIExpression(), !2671)
  %0 = load i8, ptr %in.addr.123, align 1, !dbg !2690
  %conv = zext i8 %0 to i64, !dbg !2691
  %rem = shl i32 %i.024, 3, !dbg !2692
  %mul = and i32 %rem, 56, !dbg !2692
  %sh_prom = zext nneg i32 %mul to i64, !dbg !2693
  %shl = shl nuw i64 %conv, %sh_prom, !dbg !2693
  %div21 = lshr i32 %i.024, 3, !dbg !2694
  %arrayidx = getelementptr inbounds nuw i64, ptr %s, i32 %div21, !dbg !2695
  %1 = load i64, ptr %arrayidx, align 8, !dbg !2696
  %xor = xor i64 %shl, %1, !dbg !2696
  store i64 %xor, ptr %arrayidx, align 8, !dbg !2696
  %inc = add nuw nsw i32 %i.024, 1, !dbg !2697
    #dbg_value(i32 %inc, !2679, !DIExpression(), !2671)
  %exitcond.not = icmp eq i32 %inc, %r, !dbg !2680
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2684, !llvm.loop !2698

for.end:                                          ; preds = %for.body, %for.cond.preheader
  %in.addr.1.lcssa = phi ptr [ %in.addr.028, %for.cond.preheader ], [ %incdec.ptr, %for.body ]
  %sub.neg = sub i32 %pos.addr.027, %r, !dbg !2700
  %sub2 = add i32 %sub.neg, %inlen.addr.029, !dbg !2701
    #dbg_value(i32 %sub2, !2675, !DIExpression(), !2671)
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef %s) #10, !dbg !2702
    #dbg_value(ptr %in.addr.1.lcssa, !2674, !DIExpression(), !2671)
    #dbg_value(i32 0, !2672, !DIExpression(), !2671)
  %cmp.not = icmp ult i32 %sub2, %r, !dbg !2677
  br i1 %cmp.not, label %for.cond3.preheader, label %for.cond.preheader, !dbg !2678, !llvm.loop !2703

for.body7:                                        ; preds = %for.cond3.preheader, %for.body7
  %i.135 = phi i32 [ %inc18, %for.body7 ], [ %pos.addr.0.lcssa, %for.cond3.preheader ]
  %in.addr.234 = phi ptr [ %incdec.ptr8, %for.body7 ], [ %in.addr.0.lcssa, %for.cond3.preheader ]
    #dbg_value(i32 %i.135, !2679, !DIExpression(), !2671)
    #dbg_value(ptr %in.addr.234, !2674, !DIExpression(), !2671)
  %incdec.ptr8 = getelementptr inbounds nuw i8, ptr %in.addr.234, i32 1, !dbg !2705
    #dbg_value(ptr %incdec.ptr8, !2674, !DIExpression(), !2671)
  %2 = load i8, ptr %in.addr.234, align 1, !dbg !2706
  %conv9 = zext i8 %2 to i64, !dbg !2707
  %rem10 = shl i32 %i.135, 3, !dbg !2708
  %mul11 = and i32 %rem10, 56, !dbg !2708
  %sh_prom12 = zext nneg i32 %mul11 to i64, !dbg !2709
  %shl13 = shl nuw i64 %conv9, %sh_prom12, !dbg !2709
  %div1420 = lshr i32 %i.135, 3, !dbg !2710
  %arrayidx15 = getelementptr inbounds nuw i64, ptr %s, i32 %div1420, !dbg !2711
  %3 = load i64, ptr %arrayidx15, align 8, !dbg !2712
  %xor16 = xor i64 %shl13, %3, !dbg !2712
  store i64 %xor16, ptr %arrayidx15, align 8, !dbg !2712
  %inc18 = add nuw nsw i32 %i.135, 1, !dbg !2713
    #dbg_value(i32 %inc18, !2679, !DIExpression(), !2671)
  %exitcond37.not = icmp eq i32 %inc18, %add.lcssa, !dbg !2685
  br i1 %exitcond37.not, label %for.end19, label %for.body7, !dbg !2688, !llvm.loop !2714

for.end19:                                        ; preds = %for.body7, %for.cond3.preheader
  %i.1.lcssa = phi i32 [ %pos.addr.0.lcssa, %for.cond3.preheader ], [ %add.lcssa, %for.body7 ], !dbg !2716
  ret i32 %i.1.lcssa, !dbg !2717
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc void @KeccakF1600_StatePermute(ptr nocapture noundef %state) unnamed_addr #2 !dbg !2718 {
entry:
    #dbg_value(ptr %state, !2719, !DIExpression(), !2720)
  %0 = load i64, ptr %state, align 8, !dbg !2721
    #dbg_value(i64 %0, !2722, !DIExpression(), !2720)
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !2723
  %1 = load i64, ptr %arrayidx1, align 8, !dbg !2723
    #dbg_value(i64 %1, !2724, !DIExpression(), !2720)
  %arrayidx2 = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !2725
  %2 = load i64, ptr %arrayidx2, align 8, !dbg !2725
    #dbg_value(i64 %2, !2726, !DIExpression(), !2720)
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !2727
  %3 = load i64, ptr %arrayidx3, align 8, !dbg !2727
    #dbg_value(i64 %3, !2728, !DIExpression(), !2720)
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !2729
  %4 = load i64, ptr %arrayidx4, align 8, !dbg !2729
    #dbg_value(i64 %4, !2730, !DIExpression(), !2720)
  %arrayidx5 = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !2731
  %5 = load i64, ptr %arrayidx5, align 8, !dbg !2731
    #dbg_value(i64 %5, !2732, !DIExpression(), !2720)
  %arrayidx6 = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !2733
  %6 = load i64, ptr %arrayidx6, align 8, !dbg !2733
    #dbg_value(i64 %6, !2734, !DIExpression(), !2720)
  %arrayidx7 = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !2735
  %7 = load i64, ptr %arrayidx7, align 8, !dbg !2735
    #dbg_value(i64 %7, !2736, !DIExpression(), !2720)
  %arrayidx8 = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !2737
  %8 = load i64, ptr %arrayidx8, align 8, !dbg !2737
    #dbg_value(i64 %8, !2738, !DIExpression(), !2720)
  %arrayidx9 = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !2739
  %9 = load i64, ptr %arrayidx9, align 8, !dbg !2739
    #dbg_value(i64 %9, !2740, !DIExpression(), !2720)
  %arrayidx10 = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !2741
  %10 = load i64, ptr %arrayidx10, align 8, !dbg !2741
    #dbg_value(i64 %10, !2742, !DIExpression(), !2720)
  %arrayidx11 = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !2743
  %11 = load i64, ptr %arrayidx11, align 8, !dbg !2743
    #dbg_value(i64 %11, !2744, !DIExpression(), !2720)
  %arrayidx12 = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !2745
  %12 = load i64, ptr %arrayidx12, align 8, !dbg !2745
    #dbg_value(i64 %12, !2746, !DIExpression(), !2720)
  %arrayidx13 = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !2747
  %13 = load i64, ptr %arrayidx13, align 8, !dbg !2747
    #dbg_value(i64 %13, !2748, !DIExpression(), !2720)
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !2749
  %14 = load i64, ptr %arrayidx14, align 8, !dbg !2749
    #dbg_value(i64 %14, !2750, !DIExpression(), !2720)
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !2751
  %15 = load i64, ptr %arrayidx15, align 8, !dbg !2751
    #dbg_value(i64 %15, !2752, !DIExpression(), !2720)
  %arrayidx16 = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !2753
  %16 = load i64, ptr %arrayidx16, align 8, !dbg !2753
    #dbg_value(i64 %16, !2754, !DIExpression(), !2720)
  %arrayidx17 = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !2755
  %17 = load i64, ptr %arrayidx17, align 8, !dbg !2755
    #dbg_value(i64 %17, !2756, !DIExpression(), !2720)
  %arrayidx18 = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !2757
  %18 = load i64, ptr %arrayidx18, align 8, !dbg !2757
    #dbg_value(i64 %18, !2758, !DIExpression(), !2720)
  %arrayidx19 = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !2759
  %19 = load i64, ptr %arrayidx19, align 8, !dbg !2759
    #dbg_value(i64 %19, !2760, !DIExpression(), !2720)
  %arrayidx20 = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !2761
  %20 = load i64, ptr %arrayidx20, align 8, !dbg !2761
    #dbg_value(i64 %20, !2762, !DIExpression(), !2720)
  %arrayidx21 = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !2763
  %21 = load i64, ptr %arrayidx21, align 8, !dbg !2763
    #dbg_value(i64 %21, !2764, !DIExpression(), !2720)
  %arrayidx22 = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !2765
  %22 = load i64, ptr %arrayidx22, align 8, !dbg !2765
    #dbg_value(i64 %22, !2766, !DIExpression(), !2720)
  %arrayidx23 = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !2767
  %23 = load i64, ptr %arrayidx23, align 8, !dbg !2767
    #dbg_value(i64 %23, !2768, !DIExpression(), !2720)
  %arrayidx24 = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !2769
  %24 = load i64, ptr %arrayidx24, align 8, !dbg !2769
    #dbg_value(i64 %24, !2770, !DIExpression(), !2720)
    #dbg_value(i32 0, !2771, !DIExpression(), !2720)
    #dbg_value(i64 %0, !2722, !DIExpression(), !2720)
    #dbg_value(i64 %1, !2724, !DIExpression(), !2720)
    #dbg_value(i64 %2, !2726, !DIExpression(), !2720)
    #dbg_value(i64 %3, !2728, !DIExpression(), !2720)
    #dbg_value(i64 %4, !2730, !DIExpression(), !2720)
    #dbg_value(i64 %5, !2732, !DIExpression(), !2720)
    #dbg_value(i64 %6, !2734, !DIExpression(), !2720)
    #dbg_value(i64 %7, !2736, !DIExpression(), !2720)
    #dbg_value(i64 %8, !2738, !DIExpression(), !2720)
    #dbg_value(i64 %9, !2740, !DIExpression(), !2720)
    #dbg_value(i64 %10, !2742, !DIExpression(), !2720)
    #dbg_value(i64 %11, !2744, !DIExpression(), !2720)
    #dbg_value(i64 %12, !2746, !DIExpression(), !2720)
    #dbg_value(i64 %13, !2748, !DIExpression(), !2720)
    #dbg_value(i64 %14, !2750, !DIExpression(), !2720)
    #dbg_value(i64 %15, !2752, !DIExpression(), !2720)
    #dbg_value(i64 %16, !2754, !DIExpression(), !2720)
    #dbg_value(i64 %17, !2756, !DIExpression(), !2720)
    #dbg_value(i64 %18, !2758, !DIExpression(), !2720)
    #dbg_value(i64 %19, !2760, !DIExpression(), !2720)
    #dbg_value(i64 %20, !2762, !DIExpression(), !2720)
    #dbg_value(i64 %21, !2764, !DIExpression(), !2720)
    #dbg_value(i64 %22, !2766, !DIExpression(), !2720)
    #dbg_value(i64 %23, !2768, !DIExpression(), !2720)
  br label %for.body, !dbg !2772

for.body:                                         ; preds = %entry, %for.body
  %round.0473 = phi i32 [ 0, %entry ], [ %add448, %for.body ]
  %Aba.0472 = phi i64 [ %0, %entry ], [ %xor295, %for.body ]
  %Abe.0471 = phi i64 [ %1, %entry ], [ %xor298, %for.body ]
  %Abi.0470 = phi i64 [ %2, %entry ], [ %xor301, %for.body ]
  %Abo.0469 = phi i64 [ %3, %entry ], [ %xor304, %for.body ]
  %Abu.0468 = phi i64 [ %4, %entry ], [ %xor307, %for.body ]
  %Aga.0467 = phi i64 [ %5, %entry ], [ %xor330, %for.body ]
  %Age.0466 = phi i64 [ %6, %entry ], [ %xor333, %for.body ]
  %Agi.0465 = phi i64 [ %7, %entry ], [ %xor336, %for.body ]
  %Ago.0464 = phi i64 [ %8, %entry ], [ %xor339, %for.body ]
  %Agu.0463 = phi i64 [ %9, %entry ], [ %xor342, %for.body ]
  %Aka.0462 = phi i64 [ %10, %entry ], [ %xor365, %for.body ]
  %Ake.0461 = phi i64 [ %11, %entry ], [ %xor368, %for.body ]
  %Aki.0460 = phi i64 [ %12, %entry ], [ %xor371, %for.body ]
  %Ako.0459 = phi i64 [ %13, %entry ], [ %xor374, %for.body ]
  %Aku.0458 = phi i64 [ %14, %entry ], [ %xor377, %for.body ]
  %Ama.0457 = phi i64 [ %15, %entry ], [ %xor400, %for.body ]
  %Ame.0456 = phi i64 [ %16, %entry ], [ %xor403, %for.body ]
  %Ami.0455 = phi i64 [ %17, %entry ], [ %xor406, %for.body ]
  %Amo.0454 = phi i64 [ %18, %entry ], [ %xor409, %for.body ]
  %Amu.0453 = phi i64 [ %19, %entry ], [ %xor412, %for.body ]
  %Asa.0452 = phi i64 [ %20, %entry ], [ %xor435, %for.body ]
  %Ase.0451 = phi i64 [ %21, %entry ], [ %xor438, %for.body ]
  %Asi.0450 = phi i64 [ %22, %entry ], [ %xor441, %for.body ]
  %Aso.0449 = phi i64 [ %23, %entry ], [ %xor444, %for.body ]
  %Asu.0448 = phi i64 [ %24, %entry ], [ %xor447, %for.body ]
    #dbg_value(i32 %round.0473, !2771, !DIExpression(), !2720)
    #dbg_value(i64 %Aba.0472, !2722, !DIExpression(), !2720)
    #dbg_value(i64 %Abe.0471, !2724, !DIExpression(), !2720)
    #dbg_value(i64 %Abi.0470, !2726, !DIExpression(), !2720)
    #dbg_value(i64 %Abo.0469, !2728, !DIExpression(), !2720)
    #dbg_value(i64 %Abu.0468, !2730, !DIExpression(), !2720)
    #dbg_value(i64 %Aga.0467, !2732, !DIExpression(), !2720)
    #dbg_value(i64 %Age.0466, !2734, !DIExpression(), !2720)
    #dbg_value(i64 %Agi.0465, !2736, !DIExpression(), !2720)
    #dbg_value(i64 %Ago.0464, !2738, !DIExpression(), !2720)
    #dbg_value(i64 %Agu.0463, !2740, !DIExpression(), !2720)
    #dbg_value(i64 %Aka.0462, !2742, !DIExpression(), !2720)
    #dbg_value(i64 %Ake.0461, !2744, !DIExpression(), !2720)
    #dbg_value(i64 %Aki.0460, !2746, !DIExpression(), !2720)
    #dbg_value(i64 %Ako.0459, !2748, !DIExpression(), !2720)
    #dbg_value(i64 %Aku.0458, !2750, !DIExpression(), !2720)
    #dbg_value(i64 %Ama.0457, !2752, !DIExpression(), !2720)
    #dbg_value(i64 %Ame.0456, !2754, !DIExpression(), !2720)
    #dbg_value(i64 %Ami.0455, !2756, !DIExpression(), !2720)
    #dbg_value(i64 %Amo.0454, !2758, !DIExpression(), !2720)
    #dbg_value(i64 %Amu.0453, !2760, !DIExpression(), !2720)
    #dbg_value(i64 %Asa.0452, !2762, !DIExpression(), !2720)
    #dbg_value(i64 %Ase.0451, !2764, !DIExpression(), !2720)
    #dbg_value(i64 %Asi.0450, !2766, !DIExpression(), !2720)
    #dbg_value(i64 %Aso.0449, !2768, !DIExpression(), !2720)
    #dbg_value(i64 %Asu.0448, !2770, !DIExpression(), !2720)
  %xor = xor i64 %Ama.0457, %Asa.0452, !dbg !2774
  %xor25 = xor i64 %xor, %Aka.0462, !dbg !2777
  %xor26 = xor i64 %xor25, %Aga.0467, !dbg !2778
  %xor27 = xor i64 %xor26, %Aba.0472, !dbg !2779
    #dbg_value(i64 %xor27, !2780, !DIExpression(), !2720)
  %xor28 = xor i64 %Ame.0456, %Ase.0451, !dbg !2781
  %xor29 = xor i64 %xor28, %Ake.0461, !dbg !2782
  %xor30 = xor i64 %xor29, %Age.0466, !dbg !2783
  %xor31 = xor i64 %xor30, %Abe.0471, !dbg !2784
    #dbg_value(i64 %xor31, !2785, !DIExpression(), !2720)
  %xor32 = xor i64 %Ami.0455, %Asi.0450, !dbg !2786
  %xor33 = xor i64 %xor32, %Aki.0460, !dbg !2787
  %xor34 = xor i64 %xor33, %Agi.0465, !dbg !2788
  %xor35 = xor i64 %xor34, %Abi.0470, !dbg !2789
    #dbg_value(i64 %xor35, !2790, !DIExpression(), !2720)
  %xor36 = xor i64 %Amo.0454, %Aso.0449, !dbg !2791
  %xor37 = xor i64 %xor36, %Ako.0459, !dbg !2792
  %xor38 = xor i64 %xor37, %Ago.0464, !dbg !2793
  %xor39 = xor i64 %xor38, %Abo.0469, !dbg !2794
    #dbg_value(i64 %xor39, !2795, !DIExpression(), !2720)
  %xor40 = xor i64 %Amu.0453, %Asu.0448, !dbg !2796
  %xor41 = xor i64 %xor40, %Aku.0458, !dbg !2797
  %xor42 = xor i64 %xor41, %Agu.0463, !dbg !2798
  %xor43 = xor i64 %xor42, %Abu.0468, !dbg !2799
    #dbg_value(i64 %xor43, !2800, !DIExpression(), !2720)
  %25 = shl i64 %xor31, 1, !dbg !2801
  %26 = lshr i64 %xor31, 63, !dbg !2801
  %27 = or i64 %25, %26, !dbg !2801
  %xor45 = xor i64 %27, %xor43, !dbg !2802
    #dbg_value(i64 %xor45, !2803, !DIExpression(), !2720)
  %28 = shl i64 %xor35, 1, !dbg !2804
  %29 = lshr i64 %xor35, 63, !dbg !2804
  %30 = or i64 %28, %29, !dbg !2804
  %xor49 = xor i64 %xor27, %30, !dbg !2805
    #dbg_value(i64 %xor49, !2806, !DIExpression(), !2720)
  %31 = shl i64 %xor39, 1, !dbg !2807
  %32 = lshr i64 %xor39, 63, !dbg !2807
  %33 = or i64 %31, %32, !dbg !2807
  %xor53 = xor i64 %xor31, %33, !dbg !2808
    #dbg_value(i64 %xor53, !2809, !DIExpression(), !2720)
  %34 = shl i64 %xor43, 1, !dbg !2810
  %35 = lshr i64 %xor43, 63, !dbg !2810
  %36 = or i64 %34, %35, !dbg !2810
  %xor57 = xor i64 %xor35, %36, !dbg !2811
    #dbg_value(i64 %xor57, !2812, !DIExpression(), !2720)
  %37 = shl i64 %xor27, 1, !dbg !2813
  %38 = lshr i64 %xor27, 63, !dbg !2813
  %39 = or i64 %37, %38, !dbg !2813
  %xor61 = xor i64 %39, %xor39, !dbg !2814
    #dbg_value(i64 %xor61, !2815, !DIExpression(), !2720)
  %xor62 = xor i64 %xor45, %Aba.0472, !dbg !2816
    #dbg_value(i64 %xor62, !2722, !DIExpression(), !2720)
    #dbg_value(i64 %xor62, !2780, !DIExpression(), !2720)
  %xor63 = xor i64 %xor49, %Age.0466, !dbg !2817
    #dbg_value(i64 %xor63, !2734, !DIExpression(), !2720)
  %40 = shl i64 %xor63, 44, !dbg !2818
  %41 = lshr i64 %xor63, 20, !dbg !2818
  %42 = or i64 %40, %41, !dbg !2818
    #dbg_value(i64 %42, !2785, !DIExpression(), !2720)
  %xor67 = xor i64 %xor53, %Aki.0460, !dbg !2819
    #dbg_value(i64 %xor67, !2746, !DIExpression(), !2720)
  %43 = shl i64 %xor67, 43, !dbg !2820
  %44 = lshr i64 %xor67, 21, !dbg !2820
  %45 = or i64 %43, %44, !dbg !2820
    #dbg_value(i64 %45, !2790, !DIExpression(), !2720)
  %xor71 = xor i64 %xor57, %Amo.0454, !dbg !2821
    #dbg_value(i64 %xor71, !2758, !DIExpression(), !2720)
  %46 = shl i64 %xor71, 21, !dbg !2822
  %47 = lshr i64 %xor71, 43, !dbg !2822
  %48 = or i64 %46, %47, !dbg !2822
    #dbg_value(i64 %48, !2795, !DIExpression(), !2720)
  %xor75 = xor i64 %xor61, %Asu.0448, !dbg !2823
    #dbg_value(i64 %xor75, !2770, !DIExpression(), !2720)
  %49 = shl i64 %xor75, 14, !dbg !2824
  %50 = lshr i64 %xor75, 50, !dbg !2824
  %51 = or i64 %49, %50, !dbg !2824
    #dbg_value(i64 %51, !2800, !DIExpression(), !2720)
  %not = xor i64 %42, -1, !dbg !2825
  %and = and i64 %45, %not, !dbg !2826
    #dbg_value(!DIArgList(i64 %xor62, i64 %and), !2827, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !2720)
  %arrayidx80 = getelementptr inbounds nuw [24 x i64], ptr @pqcrystals_dilithium_fips202_ref_KeccakF_RoundConstants, i32 0, i32 %round.0473, !dbg !2828
  %52 = load i64, ptr %arrayidx80, align 8, !dbg !2828
  %53 = xor i64 %and, %52, !dbg !2829
  %xor81 = xor i64 %53, %xor62, !dbg !2829
    #dbg_value(i64 %xor81, !2827, !DIExpression(), !2720)
  %not82 = xor i64 %45, -1, !dbg !2830
  %and83 = and i64 %48, %not82, !dbg !2831
  %xor84 = xor i64 %42, %and83, !dbg !2832
    #dbg_value(i64 %xor84, !2833, !DIExpression(), !2720)
  %not85 = xor i64 %48, -1, !dbg !2834
  %and86 = and i64 %51, %not85, !dbg !2835
  %xor87 = xor i64 %and86, %45, !dbg !2836
    #dbg_value(i64 %xor87, !2837, !DIExpression(), !2720)
  %not88 = xor i64 %51, -1, !dbg !2838
  %and89 = and i64 %xor62, %not88, !dbg !2839
  %xor90 = xor i64 %and89, %48, !dbg !2840
    #dbg_value(i64 %xor90, !2841, !DIExpression(), !2720)
  %not91 = xor i64 %xor62, -1, !dbg !2842
  %and92 = and i64 %42, %not91, !dbg !2843
  %xor93 = xor i64 %51, %and92, !dbg !2844
    #dbg_value(i64 %xor93, !2845, !DIExpression(), !2720)
  %xor94 = xor i64 %xor57, %Abo.0469, !dbg !2846
    #dbg_value(i64 %xor94, !2728, !DIExpression(), !2720)
  %54 = shl i64 %xor94, 28, !dbg !2847
  %55 = lshr i64 %xor94, 36, !dbg !2847
  %56 = or i64 %54, %55, !dbg !2847
    #dbg_value(i64 %56, !2780, !DIExpression(), !2720)
  %xor98 = xor i64 %xor61, %Agu.0463, !dbg !2848
    #dbg_value(i64 %xor98, !2740, !DIExpression(), !2720)
  %57 = shl i64 %xor98, 20, !dbg !2849
  %58 = lshr i64 %xor98, 44, !dbg !2849
  %59 = or i64 %57, %58, !dbg !2849
    #dbg_value(i64 %59, !2785, !DIExpression(), !2720)
  %xor102 = xor i64 %xor45, %Aka.0462, !dbg !2850
    #dbg_value(i64 %xor102, !2742, !DIExpression(), !2720)
  %60 = shl i64 %xor102, 3, !dbg !2851
  %61 = lshr i64 %xor102, 61, !dbg !2851
  %62 = or i64 %60, %61, !dbg !2851
    #dbg_value(i64 %62, !2790, !DIExpression(), !2720)
  %xor106 = xor i64 %xor49, %Ame.0456, !dbg !2852
    #dbg_value(i64 %xor106, !2754, !DIExpression(), !2720)
  %63 = shl i64 %xor106, 45, !dbg !2853
  %64 = lshr i64 %xor106, 19, !dbg !2853
  %65 = or i64 %63, %64, !dbg !2853
    #dbg_value(i64 %65, !2795, !DIExpression(), !2720)
  %xor110 = xor i64 %xor53, %Asi.0450, !dbg !2854
    #dbg_value(i64 %xor110, !2766, !DIExpression(), !2720)
  %66 = shl i64 %xor110, 61, !dbg !2855
  %67 = lshr i64 %xor110, 3, !dbg !2855
  %68 = or i64 %66, %67, !dbg !2855
    #dbg_value(i64 %68, !2800, !DIExpression(), !2720)
  %not114 = xor i64 %59, -1, !dbg !2856
  %and115 = and i64 %62, %not114, !dbg !2857
  %xor116 = xor i64 %and115, %56, !dbg !2858
    #dbg_value(i64 %xor116, !2859, !DIExpression(), !2720)
  %not117 = xor i64 %62, -1, !dbg !2860
  %and118 = and i64 %65, %not117, !dbg !2861
  %xor119 = xor i64 %59, %and118, !dbg !2862
    #dbg_value(i64 %xor119, !2863, !DIExpression(), !2720)
  %not120 = xor i64 %65, -1, !dbg !2864
  %and121 = and i64 %68, %not120, !dbg !2865
  %xor122 = xor i64 %and121, %62, !dbg !2866
    #dbg_value(i64 %xor122, !2867, !DIExpression(), !2720)
  %not123 = xor i64 %68, -1, !dbg !2868
  %and124 = and i64 %56, %not123, !dbg !2869
  %xor125 = xor i64 %65, %and124, !dbg !2870
    #dbg_value(i64 %xor125, !2871, !DIExpression(), !2720)
  %not126 = xor i64 %56, -1, !dbg !2872
  %and127 = and i64 %59, %not126, !dbg !2873
  %xor128 = xor i64 %and127, %68, !dbg !2874
    #dbg_value(i64 %xor128, !2875, !DIExpression(), !2720)
  %xor129 = xor i64 %xor49, %Abe.0471, !dbg !2876
    #dbg_value(i64 %xor129, !2724, !DIExpression(), !2720)
  %69 = shl i64 %xor129, 1, !dbg !2877
  %70 = lshr i64 %xor129, 63, !dbg !2877
  %71 = or i64 %69, %70, !dbg !2877
    #dbg_value(i64 %71, !2780, !DIExpression(), !2720)
  %xor133 = xor i64 %xor53, %Agi.0465, !dbg !2878
    #dbg_value(i64 %xor133, !2736, !DIExpression(), !2720)
  %72 = shl i64 %xor133, 6, !dbg !2879
  %73 = lshr i64 %xor133, 58, !dbg !2879
  %74 = or i64 %72, %73, !dbg !2879
    #dbg_value(i64 %74, !2785, !DIExpression(), !2720)
  %xor137 = xor i64 %xor57, %Ako.0459, !dbg !2880
    #dbg_value(i64 %xor137, !2748, !DIExpression(), !2720)
  %75 = shl i64 %xor137, 25, !dbg !2881
  %76 = lshr i64 %xor137, 39, !dbg !2881
  %77 = or i64 %75, %76, !dbg !2881
    #dbg_value(i64 %77, !2790, !DIExpression(), !2720)
  %xor141 = xor i64 %xor61, %Amu.0453, !dbg !2882
    #dbg_value(i64 %xor141, !2760, !DIExpression(), !2720)
  %78 = shl i64 %xor141, 8, !dbg !2883
  %79 = lshr i64 %xor141, 56, !dbg !2883
  %80 = or i64 %78, %79, !dbg !2883
    #dbg_value(i64 %80, !2795, !DIExpression(), !2720)
  %xor145 = xor i64 %xor45, %Asa.0452, !dbg !2884
    #dbg_value(i64 %xor145, !2762, !DIExpression(), !2720)
  %81 = shl i64 %xor145, 18, !dbg !2885
  %82 = lshr i64 %xor145, 46, !dbg !2885
  %83 = or i64 %81, %82, !dbg !2885
    #dbg_value(i64 %83, !2800, !DIExpression(), !2720)
  %not149 = xor i64 %74, -1, !dbg !2886
  %and150 = and i64 %77, %not149, !dbg !2887
  %xor151 = xor i64 %71, %and150, !dbg !2888
    #dbg_value(i64 %xor151, !2889, !DIExpression(), !2720)
  %not152 = xor i64 %77, -1, !dbg !2890
  %and153 = and i64 %80, %not152, !dbg !2891
  %xor154 = xor i64 %and153, %74, !dbg !2892
    #dbg_value(i64 %xor154, !2893, !DIExpression(), !2720)
  %not155 = xor i64 %80, -1, !dbg !2894
  %and156 = and i64 %83, %not155, !dbg !2895
  %xor157 = xor i64 %and156, %77, !dbg !2896
    #dbg_value(i64 %xor157, !2897, !DIExpression(), !2720)
  %not158 = xor i64 %83, -1, !dbg !2898
  %and159 = and i64 %71, %not158, !dbg !2899
  %xor160 = xor i64 %80, %and159, !dbg !2900
    #dbg_value(i64 %xor160, !2901, !DIExpression(), !2720)
  %not161 = xor i64 %71, -1, !dbg !2902
  %and162 = and i64 %74, %not161, !dbg !2903
  %xor163 = xor i64 %and162, %83, !dbg !2904
    #dbg_value(i64 %xor163, !2905, !DIExpression(), !2720)
  %xor164 = xor i64 %xor61, %Abu.0468, !dbg !2906
    #dbg_value(i64 %xor164, !2730, !DIExpression(), !2720)
  %84 = shl i64 %xor164, 27, !dbg !2907
  %85 = lshr i64 %xor164, 37, !dbg !2907
  %86 = or i64 %84, %85, !dbg !2907
    #dbg_value(i64 %86, !2780, !DIExpression(), !2720)
  %xor168 = xor i64 %xor45, %Aga.0467, !dbg !2908
    #dbg_value(i64 %xor168, !2732, !DIExpression(), !2720)
  %87 = shl i64 %xor168, 36, !dbg !2909
  %88 = lshr i64 %xor168, 28, !dbg !2909
  %89 = or i64 %87, %88, !dbg !2909
    #dbg_value(i64 %89, !2785, !DIExpression(), !2720)
  %xor172 = xor i64 %xor49, %Ake.0461, !dbg !2910
    #dbg_value(i64 %xor172, !2744, !DIExpression(), !2720)
  %90 = shl i64 %xor172, 10, !dbg !2911
  %91 = lshr i64 %xor172, 54, !dbg !2911
  %92 = or i64 %90, %91, !dbg !2911
    #dbg_value(i64 %92, !2790, !DIExpression(), !2720)
  %xor176 = xor i64 %xor53, %Ami.0455, !dbg !2912
    #dbg_value(i64 %xor176, !2756, !DIExpression(), !2720)
  %93 = shl i64 %xor176, 15, !dbg !2913
  %94 = lshr i64 %xor176, 49, !dbg !2913
  %95 = or i64 %93, %94, !dbg !2913
    #dbg_value(i64 %95, !2795, !DIExpression(), !2720)
  %xor180 = xor i64 %xor57, %Aso.0449, !dbg !2914
    #dbg_value(i64 %xor180, !2768, !DIExpression(), !2720)
  %96 = shl i64 %xor180, 56, !dbg !2915
  %97 = lshr i64 %xor180, 8, !dbg !2915
  %98 = or i64 %96, %97, !dbg !2915
    #dbg_value(i64 %98, !2800, !DIExpression(), !2720)
  %not184 = xor i64 %89, -1, !dbg !2916
  %and185 = and i64 %92, %not184, !dbg !2917
  %xor186 = xor i64 %86, %and185, !dbg !2918
    #dbg_value(i64 %xor186, !2919, !DIExpression(), !2720)
  %not187 = xor i64 %92, -1, !dbg !2920
  %and188 = and i64 %95, %not187, !dbg !2921
  %xor189 = xor i64 %and188, %89, !dbg !2922
    #dbg_value(i64 %xor189, !2923, !DIExpression(), !2720)
  %not190 = xor i64 %95, -1, !dbg !2924
  %and191 = and i64 %98, %not190, !dbg !2925
  %xor192 = xor i64 %92, %and191, !dbg !2926
    #dbg_value(i64 %xor192, !2927, !DIExpression(), !2720)
  %not193 = xor i64 %98, -1, !dbg !2928
  %and194 = and i64 %86, %not193, !dbg !2929
  %xor195 = xor i64 %and194, %95, !dbg !2930
    #dbg_value(i64 %xor195, !2931, !DIExpression(), !2720)
  %not196 = xor i64 %86, -1, !dbg !2932
  %and197 = and i64 %89, %not196, !dbg !2933
  %xor198 = xor i64 %and197, %98, !dbg !2934
    #dbg_value(i64 %xor198, !2935, !DIExpression(), !2720)
  %xor199 = xor i64 %xor53, %Abi.0470, !dbg !2936
    #dbg_value(i64 %xor199, !2726, !DIExpression(), !2720)
  %99 = shl i64 %xor199, 62, !dbg !2937
  %100 = lshr i64 %xor199, 2, !dbg !2937
  %101 = or i64 %99, %100, !dbg !2937
    #dbg_value(i64 %101, !2780, !DIExpression(), !2720)
  %xor203 = xor i64 %xor57, %Ago.0464, !dbg !2938
    #dbg_value(i64 %xor203, !2738, !DIExpression(), !2720)
  %102 = shl i64 %xor203, 55, !dbg !2939
  %103 = lshr i64 %xor203, 9, !dbg !2939
  %104 = or i64 %102, %103, !dbg !2939
    #dbg_value(i64 %104, !2785, !DIExpression(), !2720)
  %xor207 = xor i64 %xor61, %Aku.0458, !dbg !2940
    #dbg_value(i64 %xor207, !2750, !DIExpression(), !2720)
  %105 = shl i64 %xor207, 39, !dbg !2941
  %106 = lshr i64 %xor207, 25, !dbg !2941
  %107 = or i64 %105, %106, !dbg !2941
    #dbg_value(i64 %107, !2790, !DIExpression(), !2720)
  %xor211 = xor i64 %xor45, %Ama.0457, !dbg !2942
    #dbg_value(i64 %xor211, !2752, !DIExpression(), !2720)
  %108 = shl i64 %xor211, 41, !dbg !2943
  %109 = lshr i64 %xor211, 23, !dbg !2943
  %110 = or i64 %108, %109, !dbg !2943
    #dbg_value(i64 %110, !2795, !DIExpression(), !2720)
  %xor215 = xor i64 %xor49, %Ase.0451, !dbg !2944
    #dbg_value(i64 %xor215, !2764, !DIExpression(), !2720)
  %111 = shl i64 %xor215, 2, !dbg !2945
  %112 = lshr i64 %xor215, 62, !dbg !2945
  %113 = or i64 %111, %112, !dbg !2945
    #dbg_value(i64 %113, !2800, !DIExpression(), !2720)
  %not219 = xor i64 %104, -1, !dbg !2946
  %and220 = and i64 %107, %not219, !dbg !2947
  %xor221 = xor i64 %and220, %101, !dbg !2948
    #dbg_value(i64 %xor221, !2949, !DIExpression(), !2720)
  %not222 = xor i64 %107, -1, !dbg !2950
  %and223 = and i64 %110, %not222, !dbg !2951
  %xor224 = xor i64 %and223, %104, !dbg !2952
    #dbg_value(i64 %xor224, !2953, !DIExpression(), !2720)
  %not225 = xor i64 %110, -1, !dbg !2954
  %and226 = and i64 %113, %not225, !dbg !2955
  %xor227 = xor i64 %107, %and226, !dbg !2956
    #dbg_value(i64 %xor227, !2957, !DIExpression(), !2720)
  %not228 = xor i64 %113, -1, !dbg !2958
  %and229 = and i64 %101, %not228, !dbg !2959
  %xor230 = xor i64 %and229, %110, !dbg !2960
    #dbg_value(i64 %xor230, !2961, !DIExpression(), !2720)
  %not231 = xor i64 %101, -1, !dbg !2962
  %and232 = and i64 %104, %not231, !dbg !2963
  %xor233 = xor i64 %113, %and232, !dbg !2964
    #dbg_value(i64 %xor233, !2965, !DIExpression(), !2720)
  %xor234 = xor i64 %xor186, %xor151, !dbg !2966
  %xor235 = xor i64 %xor234, %xor116, !dbg !2967
  %xor236 = xor i64 %xor235, %xor221, !dbg !2968
  %xor237 = xor i64 %xor236, %xor81, !dbg !2969
    #dbg_value(i64 %xor237, !2780, !DIExpression(), !2720)
  %xor238 = xor i64 %xor119, %xor84, !dbg !2970
  %xor239 = xor i64 %xor238, %xor189, !dbg !2971
  %xor240 = xor i64 %xor239, %xor154, !dbg !2972
  %xor241 = xor i64 %xor240, %xor224, !dbg !2973
    #dbg_value(i64 %xor241, !2785, !DIExpression(), !2720)
  %xor242 = xor i64 %xor122, %xor192, !dbg !2974
  %xor243 = xor i64 %xor242, %xor227, !dbg !2975
  %xor244 = xor i64 %xor243, %xor87, !dbg !2976
  %xor245 = xor i64 %xor244, %xor157, !dbg !2977
    #dbg_value(i64 %xor245, !2790, !DIExpression(), !2720)
  %xor246 = xor i64 %xor160, %xor125, !dbg !2978
  %xor247 = xor i64 %xor246, %xor230, !dbg !2979
  %xor248 = xor i64 %xor247, %xor90, !dbg !2980
  %xor249 = xor i64 %xor248, %xor195, !dbg !2981
    #dbg_value(i64 %xor249, !2795, !DIExpression(), !2720)
  %xor250 = xor i64 %xor93, %xor233, !dbg !2982
  %xor251 = xor i64 %xor250, %xor163, !dbg !2983
  %xor252 = xor i64 %xor251, %xor128, !dbg !2984
  %xor253 = xor i64 %xor252, %xor198, !dbg !2985
    #dbg_value(i64 %xor253, !2800, !DIExpression(), !2720)
  %114 = shl i64 %xor241, 1, !dbg !2986
  %115 = lshr i64 %xor241, 63, !dbg !2986
  %116 = or i64 %114, %115, !dbg !2986
  %xor257 = xor i64 %xor253, %116, !dbg !2987
    #dbg_value(i64 %xor257, !2803, !DIExpression(), !2720)
  %117 = shl i64 %xor245, 1, !dbg !2988
  %118 = lshr i64 %xor245, 63, !dbg !2988
  %119 = or i64 %117, %118, !dbg !2988
  %xor261 = xor i64 %xor237, %119, !dbg !2989
    #dbg_value(i64 %xor261, !2806, !DIExpression(), !2720)
  %120 = shl i64 %xor249, 1, !dbg !2990
  %121 = lshr i64 %xor249, 63, !dbg !2990
  %122 = or i64 %120, %121, !dbg !2990
  %xor265 = xor i64 %122, %xor241, !dbg !2991
    #dbg_value(i64 %xor265, !2809, !DIExpression(), !2720)
  %123 = shl i64 %xor253, 1, !dbg !2992
  %124 = lshr i64 %xor253, 63, !dbg !2992
  %125 = or i64 %123, %124, !dbg !2992
  %xor269 = xor i64 %125, %xor245, !dbg !2993
    #dbg_value(i64 %xor269, !2812, !DIExpression(), !2720)
  %126 = shl i64 %xor237, 1, !dbg !2994
  %127 = lshr i64 %xor237, 63, !dbg !2994
  %128 = or i64 %126, %127, !dbg !2994
  %xor273 = xor i64 %128, %xor249, !dbg !2995
    #dbg_value(i64 %xor273, !2815, !DIExpression(), !2720)
  %xor274 = xor i64 %xor81, %xor257, !dbg !2996
    #dbg_value(i64 %xor274, !2827, !DIExpression(), !2720)
    #dbg_value(i64 %xor274, !2780, !DIExpression(), !2720)
  %xor275 = xor i64 %xor261, %xor119, !dbg !2997
    #dbg_value(i64 %xor275, !2863, !DIExpression(), !2720)
  %129 = shl i64 %xor275, 44, !dbg !2998
  %130 = lshr i64 %xor275, 20, !dbg !2998
  %131 = or i64 %129, %130, !dbg !2998
    #dbg_value(i64 %131, !2785, !DIExpression(), !2720)
  %xor279 = xor i64 %xor265, %xor157, !dbg !2999
    #dbg_value(i64 %xor279, !2897, !DIExpression(), !2720)
  %132 = shl i64 %xor279, 43, !dbg !3000
  %133 = lshr i64 %xor279, 21, !dbg !3000
  %134 = or i64 %132, %133, !dbg !3000
    #dbg_value(i64 %134, !2790, !DIExpression(), !2720)
  %xor283 = xor i64 %xor269, %xor195, !dbg !3001
    #dbg_value(i64 %xor283, !2931, !DIExpression(), !2720)
  %135 = shl i64 %xor283, 21, !dbg !3002
  %136 = lshr i64 %xor283, 43, !dbg !3002
  %137 = or i64 %135, %136, !dbg !3002
    #dbg_value(i64 %137, !2795, !DIExpression(), !2720)
  %xor287 = xor i64 %xor273, %xor233, !dbg !3003
    #dbg_value(i64 %xor287, !2965, !DIExpression(), !2720)
  %138 = shl i64 %xor287, 14, !dbg !3004
  %139 = lshr i64 %xor287, 50, !dbg !3004
  %140 = or i64 %138, %139, !dbg !3004
    #dbg_value(i64 %140, !2800, !DIExpression(), !2720)
  %not291 = xor i64 %131, -1, !dbg !3005
  %and292 = and i64 %134, %not291, !dbg !3006
    #dbg_value(!DIArgList(i64 %xor274, i64 %and292), !2722, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !2720)
  %add = or disjoint i32 %round.0473, 1, !dbg !3007
  %arrayidx294 = getelementptr inbounds nuw [24 x i64], ptr @pqcrystals_dilithium_fips202_ref_KeccakF_RoundConstants, i32 0, i32 %add, !dbg !3008
  %141 = load i64, ptr %arrayidx294, align 8, !dbg !3008
  %142 = xor i64 %141, %and292, !dbg !3009
  %xor295 = xor i64 %142, %xor274, !dbg !3009
    #dbg_value(i64 %xor295, !2722, !DIExpression(), !2720)
  %not296 = xor i64 %134, -1, !dbg !3010
  %and297 = and i64 %137, %not296, !dbg !3011
  %xor298 = xor i64 %131, %and297, !dbg !3012
    #dbg_value(i64 %xor298, !2724, !DIExpression(), !2720)
  %not299 = xor i64 %137, -1, !dbg !3013
  %and300 = and i64 %140, %not299, !dbg !3014
  %xor301 = xor i64 %and300, %134, !dbg !3015
    #dbg_value(i64 %xor301, !2726, !DIExpression(), !2720)
  %not302 = xor i64 %140, -1, !dbg !3016
  %and303 = and i64 %xor274, %not302, !dbg !3017
  %xor304 = xor i64 %and303, %137, !dbg !3018
    #dbg_value(i64 %xor304, !2728, !DIExpression(), !2720)
  %not305 = xor i64 %xor274, -1, !dbg !3019
  %and306 = and i64 %131, %not305, !dbg !3020
  %xor307 = xor i64 %140, %and306, !dbg !3021
    #dbg_value(i64 %xor307, !2730, !DIExpression(), !2720)
  %xor308 = xor i64 %xor269, %xor90, !dbg !3022
    #dbg_value(i64 %xor308, !2841, !DIExpression(), !2720)
  %143 = shl i64 %xor308, 28, !dbg !3023
  %144 = lshr i64 %xor308, 36, !dbg !3023
  %145 = or i64 %143, %144, !dbg !3023
    #dbg_value(i64 %145, !2780, !DIExpression(), !2720)
  %xor312 = xor i64 %xor273, %xor128, !dbg !3024
    #dbg_value(i64 %xor312, !2875, !DIExpression(), !2720)
  %146 = shl i64 %xor312, 20, !dbg !3025
  %147 = lshr i64 %xor312, 44, !dbg !3025
  %148 = or i64 %146, %147, !dbg !3025
    #dbg_value(i64 %148, !2785, !DIExpression(), !2720)
  %xor316 = xor i64 %xor257, %xor151, !dbg !3026
    #dbg_value(i64 %xor316, !2889, !DIExpression(), !2720)
  %149 = shl i64 %xor316, 3, !dbg !3027
  %150 = lshr i64 %xor316, 61, !dbg !3027
  %151 = or i64 %149, %150, !dbg !3027
    #dbg_value(i64 %151, !2790, !DIExpression(), !2720)
  %xor320 = xor i64 %xor261, %xor189, !dbg !3028
    #dbg_value(i64 %xor320, !2923, !DIExpression(), !2720)
  %152 = shl i64 %xor320, 45, !dbg !3029
  %153 = lshr i64 %xor320, 19, !dbg !3029
  %154 = or i64 %152, %153, !dbg !3029
    #dbg_value(i64 %154, !2795, !DIExpression(), !2720)
  %xor324 = xor i64 %xor265, %xor227, !dbg !3030
    #dbg_value(i64 %xor324, !2957, !DIExpression(), !2720)
  %155 = shl i64 %xor324, 61, !dbg !3031
  %156 = lshr i64 %xor324, 3, !dbg !3031
  %157 = or i64 %155, %156, !dbg !3031
    #dbg_value(i64 %157, !2800, !DIExpression(), !2720)
  %not328 = xor i64 %148, -1, !dbg !3032
  %and329 = and i64 %151, %not328, !dbg !3033
  %xor330 = xor i64 %and329, %145, !dbg !3034
    #dbg_value(i64 %xor330, !2732, !DIExpression(), !2720)
  %not331 = xor i64 %151, -1, !dbg !3035
  %and332 = and i64 %154, %not331, !dbg !3036
  %xor333 = xor i64 %148, %and332, !dbg !3037
    #dbg_value(i64 %xor333, !2734, !DIExpression(), !2720)
  %not334 = xor i64 %154, -1, !dbg !3038
  %and335 = and i64 %157, %not334, !dbg !3039
  %xor336 = xor i64 %and335, %151, !dbg !3040
    #dbg_value(i64 %xor336, !2736, !DIExpression(), !2720)
  %not337 = xor i64 %157, -1, !dbg !3041
  %and338 = and i64 %145, %not337, !dbg !3042
  %xor339 = xor i64 %154, %and338, !dbg !3043
    #dbg_value(i64 %xor339, !2738, !DIExpression(), !2720)
  %not340 = xor i64 %145, -1, !dbg !3044
  %and341 = and i64 %148, %not340, !dbg !3045
  %xor342 = xor i64 %and341, %157, !dbg !3046
    #dbg_value(i64 %xor342, !2740, !DIExpression(), !2720)
  %xor343 = xor i64 %xor261, %xor84, !dbg !3047
    #dbg_value(i64 %xor343, !2833, !DIExpression(), !2720)
  %158 = shl i64 %xor343, 1, !dbg !3048
  %159 = lshr i64 %xor343, 63, !dbg !3048
  %160 = or i64 %158, %159, !dbg !3048
    #dbg_value(i64 %160, !2780, !DIExpression(), !2720)
  %xor347 = xor i64 %xor265, %xor122, !dbg !3049
    #dbg_value(i64 %xor347, !2867, !DIExpression(), !2720)
  %161 = shl i64 %xor347, 6, !dbg !3050
  %162 = lshr i64 %xor347, 58, !dbg !3050
  %163 = or i64 %161, %162, !dbg !3050
    #dbg_value(i64 %163, !2785, !DIExpression(), !2720)
  %xor351 = xor i64 %xor269, %xor160, !dbg !3051
    #dbg_value(i64 %xor351, !2901, !DIExpression(), !2720)
  %164 = shl i64 %xor351, 25, !dbg !3052
  %165 = lshr i64 %xor351, 39, !dbg !3052
  %166 = or i64 %164, %165, !dbg !3052
    #dbg_value(i64 %166, !2790, !DIExpression(), !2720)
  %xor355 = xor i64 %xor273, %xor198, !dbg !3053
    #dbg_value(i64 %xor355, !2935, !DIExpression(), !2720)
  %167 = shl i64 %xor355, 8, !dbg !3054
  %168 = lshr i64 %xor355, 56, !dbg !3054
  %169 = or i64 %167, %168, !dbg !3054
    #dbg_value(i64 %169, !2795, !DIExpression(), !2720)
  %xor359 = xor i64 %xor257, %xor221, !dbg !3055
    #dbg_value(i64 %xor359, !2949, !DIExpression(), !2720)
  %170 = shl i64 %xor359, 18, !dbg !3056
  %171 = lshr i64 %xor359, 46, !dbg !3056
  %172 = or i64 %170, %171, !dbg !3056
    #dbg_value(i64 %172, !2800, !DIExpression(), !2720)
  %not363 = xor i64 %163, -1, !dbg !3057
  %and364 = and i64 %166, %not363, !dbg !3058
  %xor365 = xor i64 %160, %and364, !dbg !3059
    #dbg_value(i64 %xor365, !2742, !DIExpression(), !2720)
  %not366 = xor i64 %166, -1, !dbg !3060
  %and367 = and i64 %169, %not366, !dbg !3061
  %xor368 = xor i64 %and367, %163, !dbg !3062
    #dbg_value(i64 %xor368, !2744, !DIExpression(), !2720)
  %not369 = xor i64 %169, -1, !dbg !3063
  %and370 = and i64 %172, %not369, !dbg !3064
  %xor371 = xor i64 %and370, %166, !dbg !3065
    #dbg_value(i64 %xor371, !2746, !DIExpression(), !2720)
  %not372 = xor i64 %172, -1, !dbg !3066
  %and373 = and i64 %160, %not372, !dbg !3067
  %xor374 = xor i64 %169, %and373, !dbg !3068
    #dbg_value(i64 %xor374, !2748, !DIExpression(), !2720)
  %not375 = xor i64 %160, -1, !dbg !3069
  %and376 = and i64 %163, %not375, !dbg !3070
  %xor377 = xor i64 %and376, %172, !dbg !3071
    #dbg_value(i64 %xor377, !2750, !DIExpression(), !2720)
  %xor378 = xor i64 %xor273, %xor93, !dbg !3072
    #dbg_value(i64 %xor378, !2845, !DIExpression(), !2720)
  %173 = shl i64 %xor378, 27, !dbg !3073
  %174 = lshr i64 %xor378, 37, !dbg !3073
  %175 = or i64 %173, %174, !dbg !3073
    #dbg_value(i64 %175, !2780, !DIExpression(), !2720)
  %xor382 = xor i64 %xor257, %xor116, !dbg !3074
    #dbg_value(i64 %xor382, !2859, !DIExpression(), !2720)
  %176 = shl i64 %xor382, 36, !dbg !3075
  %177 = lshr i64 %xor382, 28, !dbg !3075
  %178 = or i64 %176, %177, !dbg !3075
    #dbg_value(i64 %178, !2785, !DIExpression(), !2720)
  %xor386 = xor i64 %xor261, %xor154, !dbg !3076
    #dbg_value(i64 %xor386, !2893, !DIExpression(), !2720)
  %179 = shl i64 %xor386, 10, !dbg !3077
  %180 = lshr i64 %xor386, 54, !dbg !3077
  %181 = or i64 %179, %180, !dbg !3077
    #dbg_value(i64 %181, !2790, !DIExpression(), !2720)
  %xor390 = xor i64 %xor265, %xor192, !dbg !3078
    #dbg_value(i64 %xor390, !2927, !DIExpression(), !2720)
  %182 = shl i64 %xor390, 15, !dbg !3079
  %183 = lshr i64 %xor390, 49, !dbg !3079
  %184 = or i64 %182, %183, !dbg !3079
    #dbg_value(i64 %184, !2795, !DIExpression(), !2720)
  %xor394 = xor i64 %xor269, %xor230, !dbg !3080
    #dbg_value(i64 %xor394, !2961, !DIExpression(), !2720)
  %185 = shl i64 %xor394, 56, !dbg !3081
  %186 = lshr i64 %xor394, 8, !dbg !3081
  %187 = or i64 %185, %186, !dbg !3081
    #dbg_value(i64 %187, !2800, !DIExpression(), !2720)
  %not398 = xor i64 %178, -1, !dbg !3082
  %and399 = and i64 %181, %not398, !dbg !3083
  %xor400 = xor i64 %175, %and399, !dbg !3084
    #dbg_value(i64 %xor400, !2752, !DIExpression(), !2720)
  %not401 = xor i64 %181, -1, !dbg !3085
  %and402 = and i64 %184, %not401, !dbg !3086
  %xor403 = xor i64 %and402, %178, !dbg !3087
    #dbg_value(i64 %xor403, !2754, !DIExpression(), !2720)
  %not404 = xor i64 %184, -1, !dbg !3088
  %and405 = and i64 %187, %not404, !dbg !3089
  %xor406 = xor i64 %181, %and405, !dbg !3090
    #dbg_value(i64 %xor406, !2756, !DIExpression(), !2720)
  %not407 = xor i64 %187, -1, !dbg !3091
  %and408 = and i64 %175, %not407, !dbg !3092
  %xor409 = xor i64 %and408, %184, !dbg !3093
    #dbg_value(i64 %xor409, !2758, !DIExpression(), !2720)
  %not410 = xor i64 %175, -1, !dbg !3094
  %and411 = and i64 %178, %not410, !dbg !3095
  %xor412 = xor i64 %and411, %187, !dbg !3096
    #dbg_value(i64 %xor412, !2760, !DIExpression(), !2720)
  %xor413 = xor i64 %xor265, %xor87, !dbg !3097
    #dbg_value(i64 %xor413, !2837, !DIExpression(), !2720)
  %188 = shl i64 %xor413, 62, !dbg !3098
  %189 = lshr i64 %xor413, 2, !dbg !3098
  %190 = or i64 %188, %189, !dbg !3098
    #dbg_value(i64 %190, !2780, !DIExpression(), !2720)
  %xor417 = xor i64 %xor269, %xor125, !dbg !3099
    #dbg_value(i64 %xor417, !2871, !DIExpression(), !2720)
  %191 = shl i64 %xor417, 55, !dbg !3100
  %192 = lshr i64 %xor417, 9, !dbg !3100
  %193 = or i64 %191, %192, !dbg !3100
    #dbg_value(i64 %193, !2785, !DIExpression(), !2720)
  %xor421 = xor i64 %xor273, %xor163, !dbg !3101
    #dbg_value(i64 %xor421, !2905, !DIExpression(), !2720)
  %194 = shl i64 %xor421, 39, !dbg !3102
  %195 = lshr i64 %xor421, 25, !dbg !3102
  %196 = or i64 %194, %195, !dbg !3102
    #dbg_value(i64 %196, !2790, !DIExpression(), !2720)
  %xor425 = xor i64 %xor257, %xor186, !dbg !3103
    #dbg_value(i64 %xor425, !2919, !DIExpression(), !2720)
  %197 = shl i64 %xor425, 41, !dbg !3104
  %198 = lshr i64 %xor425, 23, !dbg !3104
  %199 = or i64 %197, %198, !dbg !3104
    #dbg_value(i64 %199, !2795, !DIExpression(), !2720)
  %xor429 = xor i64 %xor261, %xor224, !dbg !3105
    #dbg_value(i64 %xor429, !2953, !DIExpression(), !2720)
  %200 = shl i64 %xor429, 2, !dbg !3106
  %201 = lshr i64 %xor429, 62, !dbg !3106
  %202 = or i64 %200, %201, !dbg !3106
    #dbg_value(i64 %202, !2800, !DIExpression(), !2720)
  %not433 = xor i64 %193, -1, !dbg !3107
  %and434 = and i64 %196, %not433, !dbg !3108
  %xor435 = xor i64 %and434, %190, !dbg !3109
    #dbg_value(i64 %xor435, !2762, !DIExpression(), !2720)
  %not436 = xor i64 %196, -1, !dbg !3110
  %and437 = and i64 %199, %not436, !dbg !3111
  %xor438 = xor i64 %and437, %193, !dbg !3112
    #dbg_value(i64 %xor438, !2764, !DIExpression(), !2720)
  %not439 = xor i64 %199, -1, !dbg !3113
  %and440 = and i64 %202, %not439, !dbg !3114
  %xor441 = xor i64 %196, %and440, !dbg !3115
    #dbg_value(i64 %xor441, !2766, !DIExpression(), !2720)
  %not442 = xor i64 %202, -1, !dbg !3116
  %and443 = and i64 %190, %not442, !dbg !3117
  %xor444 = xor i64 %and443, %199, !dbg !3118
    #dbg_value(i64 %xor444, !2768, !DIExpression(), !2720)
  %not445 = xor i64 %190, -1, !dbg !3119
  %and446 = and i64 %193, %not445, !dbg !3120
  %xor447 = xor i64 %202, %and446, !dbg !3121
    #dbg_value(i64 %xor447, !2770, !DIExpression(), !2720)
  %add448 = add nuw nsw i32 %round.0473, 2, !dbg !3122
    #dbg_value(i32 %add448, !2771, !DIExpression(), !2720)
  %cmp = icmp samesign ult i32 %round.0473, 22, !dbg !3123
  br i1 %cmp, label %for.body, label %for.end, !dbg !2772, !llvm.loop !3124

for.end:                                          ; preds = %for.body
  store i64 %xor295, ptr %state, align 8, !dbg !3126
  store i64 %xor298, ptr %arrayidx1, align 8, !dbg !3127
  store i64 %xor301, ptr %arrayidx2, align 8, !dbg !3128
  store i64 %xor304, ptr %arrayidx3, align 8, !dbg !3129
  store i64 %xor307, ptr %arrayidx4, align 8, !dbg !3130
  store i64 %xor330, ptr %arrayidx5, align 8, !dbg !3131
  store i64 %xor333, ptr %arrayidx6, align 8, !dbg !3132
  store i64 %xor336, ptr %arrayidx7, align 8, !dbg !3133
  store i64 %xor339, ptr %arrayidx8, align 8, !dbg !3134
  store i64 %xor342, ptr %arrayidx9, align 8, !dbg !3135
  store i64 %xor365, ptr %arrayidx10, align 8, !dbg !3136
  store i64 %xor368, ptr %arrayidx11, align 8, !dbg !3137
  store i64 %xor371, ptr %arrayidx12, align 8, !dbg !3138
  store i64 %xor374, ptr %arrayidx13, align 8, !dbg !3139
  store i64 %xor377, ptr %arrayidx14, align 8, !dbg !3140
  store i64 %xor400, ptr %arrayidx15, align 8, !dbg !3141
  store i64 %xor403, ptr %arrayidx16, align 8, !dbg !3142
  store i64 %xor406, ptr %arrayidx17, align 8, !dbg !3143
  store i64 %xor409, ptr %arrayidx18, align 8, !dbg !3144
  store i64 %xor412, ptr %arrayidx19, align 8, !dbg !3145
  store i64 %xor435, ptr %arrayidx20, align 8, !dbg !3146
  store i64 %xor438, ptr %arrayidx21, align 8, !dbg !3147
  store i64 %xor441, ptr %arrayidx22, align 8, !dbg !3148
  store i64 %xor444, ptr %arrayidx23, align 8, !dbg !3149
  store i64 %xor447, ptr %arrayidx24, align 8, !dbg !3150
  ret void, !dbg !3151
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_finalize(ptr nocapture noundef %state) local_unnamed_addr #6 !dbg !3152 {
entry:
    #dbg_value(ptr %state, !3153, !DIExpression(), !3154)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3155
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3155
  %conv = trunc i64 %0 to i32, !dbg !3156
    #dbg_value(ptr %state, !438, !DIExpression(), !3157)
    #dbg_value(i32 %conv, !444, !DIExpression(), !3157)
    #dbg_value(i32 168, !445, !DIExpression(), !3157)
    #dbg_value(i8 31, !446, !DIExpression(), !3157)
  %rem.i = shl i32 %conv, 3, !dbg !3159
  %mul.i = and i32 %rem.i, 56, !dbg !3159
  %sh_prom.i = zext nneg i32 %mul.i to i64, !dbg !3160
  %shl.i = shl nuw nsw i64 31, %sh_prom.i, !dbg !3160
  %div3.i = lshr i32 %conv, 3, !dbg !3161
  %arrayidx.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i, !dbg !3162
  %1 = load i64, ptr %arrayidx.i, align 8, !dbg !3163
  %xor.i = xor i64 %shl.i, %1, !dbg !3163
  store i64 %xor.i, ptr %arrayidx.i, align 8, !dbg !3163
  %arrayidx2.i = getelementptr i8, ptr %state, i32 160, !dbg !3164
  %2 = load i64, ptr %arrayidx2.i, align 8, !dbg !3165
  %xor3.i = xor i64 %2, -9223372036854775808, !dbg !3165
  store i64 %xor3.i, ptr %arrayidx2.i, align 8, !dbg !3165
  store i64 168, ptr %arrayidx, align 8, !dbg !3166
  ret void, !dbg !3167
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_squeeze(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !3168 {
entry:
    #dbg_value(ptr %out, !3169, !DIExpression(), !3170)
    #dbg_value(i32 %outlen, !3171, !DIExpression(), !3170)
    #dbg_value(ptr %state, !3172, !DIExpression(), !3170)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3173
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3173
  %conv = trunc i64 %0 to i32, !dbg !3174
  %call = tail call fastcc i32 @keccak_squeeze(ptr noundef %out, i32 noundef %outlen, ptr noundef %state, i32 noundef %conv, i32 noundef 168) #10, !dbg !3175
    #dbg_value(i32 %call, !3176, !DIExpression(), !3170)
  %conv1 = zext i32 %call to i64, !dbg !3177
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !3178
  ret void, !dbg !3179
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @keccak_squeeze(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef %s, i32 noundef %pos, i32 noundef range(i32 136, 169) %r) unnamed_addr #2 !dbg !3180 {
entry:
    #dbg_value(ptr %out, !3183, !DIExpression(), !3184)
    #dbg_value(i32 %outlen, !3185, !DIExpression(), !3184)
    #dbg_value(ptr %s, !3186, !DIExpression(), !3184)
    #dbg_value(i32 %pos, !3187, !DIExpression(), !3184)
    #dbg_value(i32 %r, !3188, !DIExpression(), !3184)
  %tobool.not20 = icmp eq i32 %outlen, 0, !dbg !3189
  br i1 %tobool.not20, label %while.end, label %while.body, !dbg !3189

while.body:                                       ; preds = %entry, %for.end
  %out.addr.023 = phi ptr [ %out.addr.1.lcssa, %for.end ], [ %out, %entry ]
  %pos.addr.022 = phi i32 [ %i.0.lcssa, %for.end ], [ %pos, %entry ]
  %outlen.addr.021 = phi i32 [ %sub3, %for.end ], [ %outlen, %entry ]
    #dbg_value(ptr %out.addr.023, !3183, !DIExpression(), !3184)
    #dbg_value(i32 %pos.addr.022, !3187, !DIExpression(), !3184)
    #dbg_value(i32 %outlen.addr.021, !3185, !DIExpression(), !3184)
  %cmp = icmp eq i32 %pos.addr.022, %r, !dbg !3190
  br i1 %cmp, label %if.then, label %if.end, !dbg !3190

if.then:                                          ; preds = %while.body
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef %s) #10, !dbg !3193
    #dbg_value(i32 0, !3187, !DIExpression(), !3184)
  br label %if.end, !dbg !3195

if.end:                                           ; preds = %if.then, %while.body
  %pos.addr.1 = phi i32 [ 0, %if.then ], [ %pos.addr.022, %while.body ]
    #dbg_value(i32 %pos.addr.1, !3187, !DIExpression(), !3184)
    #dbg_value(i32 %pos.addr.1, !3196, !DIExpression(), !3184)
  %add = add i32 %pos.addr.1, %outlen.addr.021
  %0 = icmp ult i32 %r, %add, !dbg !3197
  %1 = select i1 %0, i32 %r, i32 %add, !dbg !3197
    #dbg_value(ptr %out.addr.023, !3183, !DIExpression(), !3184)
  %or.cond16 = icmp ult i32 %pos.addr.1, %1, !dbg !3199
  br i1 %or.cond16, label %for.body, label %for.end, !dbg !3199

for.body:                                         ; preds = %if.end, %for.body
  %i.018 = phi i32 [ %inc, %for.body ], [ %pos.addr.1, %if.end ]
  %out.addr.117 = phi ptr [ %incdec.ptr, %for.body ], [ %out.addr.023, %if.end ]
    #dbg_value(i32 %i.018, !3196, !DIExpression(), !3184)
    #dbg_value(ptr %out.addr.117, !3183, !DIExpression(), !3184)
  %div15 = lshr i32 %i.018, 3, !dbg !3201
  %arrayidx = getelementptr inbounds nuw i64, ptr %s, i32 %div15, !dbg !3202
  %2 = load i64, ptr %arrayidx, align 8, !dbg !3202
  %rem = shl i32 %i.018, 3, !dbg !3203
  %mul = and i32 %rem, 56, !dbg !3203
  %sh_prom = zext nneg i32 %mul to i64, !dbg !3204
  %shr = lshr i64 %2, %sh_prom, !dbg !3204
  %conv = trunc i64 %shr to i8, !dbg !3202
  %incdec.ptr = getelementptr inbounds nuw i8, ptr %out.addr.117, i32 1, !dbg !3205
    #dbg_value(ptr %incdec.ptr, !3183, !DIExpression(), !3184)
  store i8 %conv, ptr %out.addr.117, align 1, !dbg !3206
  %inc = add nuw nsw i32 %i.018, 1, !dbg !3207
    #dbg_value(i32 %inc, !3196, !DIExpression(), !3184)
  %exitcond.not = icmp eq i32 %inc, %1, !dbg !3199
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !3199, !llvm.loop !3208

for.end:                                          ; preds = %for.body, %if.end
  %out.addr.1.lcssa = phi ptr [ %out.addr.023, %if.end ], [ %incdec.ptr, %for.body ]
  %i.0.lcssa = phi i32 [ %pos.addr.1, %if.end ], [ %1, %for.body ], !dbg !3211
  %sub3 = sub i32 %add, %i.0.lcssa, !dbg !3212
    #dbg_value(ptr %out.addr.1.lcssa, !3183, !DIExpression(), !3184)
    #dbg_value(i32 %i.0.lcssa, !3187, !DIExpression(), !3184)
    #dbg_value(i32 %sub3, !3185, !DIExpression(), !3184)
  %tobool.not = icmp eq i32 %sub3, 0, !dbg !3189
  br i1 %tobool.not, label %while.end, label %while.body, !dbg !3189, !llvm.loop !3213

while.end:                                        ; preds = %for.end, %entry
  %pos.addr.0.lcssa = phi i32 [ %pos, %entry ], [ %i.0.lcssa, %for.end ]
  ret i32 %pos.addr.0.lcssa, !dbg !3215
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_absorb_once(ptr nocapture noundef initializes((0, 200)) %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3216 {
entry:
    #dbg_value(ptr %state, !3217, !DIExpression(), !3218)
    #dbg_value(ptr %in, !3219, !DIExpression(), !3218)
    #dbg_value(i32 %inlen, !3220, !DIExpression(), !3218)
  tail call fastcc void @keccak_absorb_once(ptr noundef %state, i32 noundef 168, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3221
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3222
  store i64 168, ptr %arrayidx, align 8, !dbg !3223
  ret void, !dbg !3224
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc void @keccak_absorb_once(ptr nocapture noundef initializes((0, 200)) %s, i32 noundef range(i32 72, 169) %r, ptr nocapture noundef readonly %in, i32 noundef %inlen, i8 noundef zeroext range(i8 6, 32) %p) unnamed_addr #2 !dbg !3225 {
entry:
    #dbg_value(ptr %s, !3228, !DIExpression(), !3229)
    #dbg_value(i32 %r, !3230, !DIExpression(), !3229)
    #dbg_value(ptr %in, !3231, !DIExpression(), !3229)
    #dbg_value(i32 %inlen, !3232, !DIExpression(), !3229)
    #dbg_value(i8 %p, !3233, !DIExpression(), !3229)
    #dbg_value(i32 0, !3234, !DIExpression(), !3229)
  store i64 0, ptr %s, align 8, !dbg !3235
    #dbg_value(i32 1, !3234, !DIExpression(), !3229)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !3238
  store i64 0, ptr %arrayidx.1, align 8, !dbg !3235
    #dbg_value(i32 2, !3234, !DIExpression(), !3229)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !3238
  store i64 0, ptr %arrayidx.2, align 8, !dbg !3235
    #dbg_value(i32 3, !3234, !DIExpression(), !3229)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !3238
  store i64 0, ptr %arrayidx.3, align 8, !dbg !3235
    #dbg_value(i32 4, !3234, !DIExpression(), !3229)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %s, i32 32, !dbg !3238
  store i64 0, ptr %arrayidx.4, align 8, !dbg !3235
    #dbg_value(i32 5, !3234, !DIExpression(), !3229)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %s, i32 40, !dbg !3238
  store i64 0, ptr %arrayidx.5, align 8, !dbg !3235
    #dbg_value(i32 6, !3234, !DIExpression(), !3229)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %s, i32 48, !dbg !3238
  store i64 0, ptr %arrayidx.6, align 8, !dbg !3235
    #dbg_value(i32 7, !3234, !DIExpression(), !3229)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %s, i32 56, !dbg !3238
  store i64 0, ptr %arrayidx.7, align 8, !dbg !3235
    #dbg_value(i32 8, !3234, !DIExpression(), !3229)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %s, i32 64, !dbg !3238
  store i64 0, ptr %arrayidx.8, align 8, !dbg !3235
    #dbg_value(i32 9, !3234, !DIExpression(), !3229)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %s, i32 72, !dbg !3238
  store i64 0, ptr %arrayidx.9, align 8, !dbg !3235
    #dbg_value(i32 10, !3234, !DIExpression(), !3229)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %s, i32 80, !dbg !3238
  store i64 0, ptr %arrayidx.10, align 8, !dbg !3235
    #dbg_value(i32 11, !3234, !DIExpression(), !3229)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %s, i32 88, !dbg !3238
  store i64 0, ptr %arrayidx.11, align 8, !dbg !3235
    #dbg_value(i32 12, !3234, !DIExpression(), !3229)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %s, i32 96, !dbg !3238
  store i64 0, ptr %arrayidx.12, align 8, !dbg !3235
    #dbg_value(i32 13, !3234, !DIExpression(), !3229)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %s, i32 104, !dbg !3238
  store i64 0, ptr %arrayidx.13, align 8, !dbg !3235
    #dbg_value(i32 14, !3234, !DIExpression(), !3229)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %s, i32 112, !dbg !3238
  store i64 0, ptr %arrayidx.14, align 8, !dbg !3235
    #dbg_value(i32 15, !3234, !DIExpression(), !3229)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %s, i32 120, !dbg !3238
  store i64 0, ptr %arrayidx.15, align 8, !dbg !3235
    #dbg_value(i32 16, !3234, !DIExpression(), !3229)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %s, i32 128, !dbg !3238
  store i64 0, ptr %arrayidx.16, align 8, !dbg !3235
    #dbg_value(i32 17, !3234, !DIExpression(), !3229)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %s, i32 136, !dbg !3238
  store i64 0, ptr %arrayidx.17, align 8, !dbg !3235
    #dbg_value(i32 18, !3234, !DIExpression(), !3229)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %s, i32 144, !dbg !3238
  store i64 0, ptr %arrayidx.18, align 8, !dbg !3235
    #dbg_value(i32 19, !3234, !DIExpression(), !3229)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %s, i32 152, !dbg !3238
  store i64 0, ptr %arrayidx.19, align 8, !dbg !3235
    #dbg_value(i32 20, !3234, !DIExpression(), !3229)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %s, i32 160, !dbg !3238
  store i64 0, ptr %arrayidx.20, align 8, !dbg !3235
    #dbg_value(i32 21, !3234, !DIExpression(), !3229)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %s, i32 168, !dbg !3238
  store i64 0, ptr %arrayidx.21, align 8, !dbg !3235
    #dbg_value(i32 22, !3234, !DIExpression(), !3229)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %s, i32 176, !dbg !3238
  store i64 0, ptr %arrayidx.22, align 8, !dbg !3235
    #dbg_value(i32 23, !3234, !DIExpression(), !3229)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %s, i32 184, !dbg !3238
  store i64 0, ptr %arrayidx.23, align 8, !dbg !3235
    #dbg_value(i32 24, !3234, !DIExpression(), !3229)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %s, i32 192, !dbg !3238
  store i64 0, ptr %arrayidx.24, align 8, !dbg !3235
    #dbg_value(i32 25, !3234, !DIExpression(), !3229)
  %cmp1.not34 = icmp ult i32 %inlen, %r, !dbg !3239
  br i1 %cmp1.not34, label %for.cond10.preheader, label %for.cond2.preheader.lr.ph, !dbg !3240

for.cond2.preheader.lr.ph:                        ; preds = %entry
  %div30 = lshr i32 %r, 3
  br label %for.body4.preheader, !dbg !3240

for.body4.preheader:                              ; preds = %for.end8, %for.cond2.preheader.lr.ph
  %in.addr.036 = phi ptr [ %in, %for.cond2.preheader.lr.ph ], [ %add.ptr9, %for.end8 ]
  %inlen.addr.035 = phi i32 [ %inlen, %for.cond2.preheader.lr.ph ], [ %sub, %for.end8 ]
    #dbg_value(ptr %in.addr.036, !3231, !DIExpression(), !3229)
    #dbg_value(i32 %inlen.addr.035, !3232, !DIExpression(), !3229)
    #dbg_value(i32 0, !3234, !DIExpression(), !3229)
  br label %for.body4, !dbg !3241

for.cond10.preheader:                             ; preds = %for.end8, %entry
  %inlen.addr.0.lcssa = phi i32 [ %inlen, %entry ], [ %sub, %for.end8 ]
  %in.addr.0.lcssa = phi ptr [ %in, %entry ], [ %add.ptr9, %for.end8 ]
    #dbg_value(i32 0, !3234, !DIExpression(), !3229)
  %cmp1138.not = icmp eq i32 %inlen.addr.0.lcssa, 0, !dbg !3244
  br i1 %cmp1138.not, label %for.end20, label %for.body12, !dbg !3247

for.body4:                                        ; preds = %for.body4.preheader, %for.body4
  %i.133 = phi i32 [ %inc7, %for.body4 ], [ 0, %for.body4.preheader ]
    #dbg_value(i32 %i.133, !3234, !DIExpression(), !3229)
  %mul = shl nuw nsw i32 %i.133, 3, !dbg !3248
  %add.ptr = getelementptr inbounds nuw i8, ptr %in.addr.036, i32 %mul, !dbg !3250
    #dbg_value(ptr %add.ptr, !3251, !DIExpression(), !3255)
    #dbg_value(i64 0, !3257, !DIExpression(), !3255)
    #dbg_value(i32 0, !3258, !DIExpression(), !3255)
  %0 = load i8, ptr %add.ptr, align 1, !dbg !3259
  %conv.i = zext i8 %0 to i64, !dbg !3262
    #dbg_value(i64 %conv.i, !3257, !DIExpression(), !3255)
    #dbg_value(i32 1, !3258, !DIExpression(), !3255)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 1, !dbg !3259
  %1 = load i8, ptr %arrayidx.1.i, align 1, !dbg !3259
  %conv.1.i = zext i8 %1 to i64, !dbg !3262
  %shl.1.i = shl nuw nsw i64 %conv.1.i, 8, !dbg !3263
  %or.1.i = or disjoint i64 %shl.1.i, %conv.i, !dbg !3264
    #dbg_value(i64 %or.1.i, !3257, !DIExpression(), !3255)
    #dbg_value(i32 2, !3258, !DIExpression(), !3255)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 2, !dbg !3259
  %2 = load i8, ptr %arrayidx.2.i, align 1, !dbg !3259
  %conv.2.i = zext i8 %2 to i64, !dbg !3262
  %shl.2.i = shl nuw nsw i64 %conv.2.i, 16, !dbg !3263
  %or.2.i = or disjoint i64 %or.1.i, %shl.2.i, !dbg !3264
    #dbg_value(i64 %or.2.i, !3257, !DIExpression(), !3255)
    #dbg_value(i32 3, !3258, !DIExpression(), !3255)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 3, !dbg !3259
  %3 = load i8, ptr %arrayidx.3.i, align 1, !dbg !3259
  %conv.3.i = zext i8 %3 to i64, !dbg !3262
  %shl.3.i = shl nuw nsw i64 %conv.3.i, 24, !dbg !3263
  %or.3.i = or disjoint i64 %or.2.i, %shl.3.i, !dbg !3264
    #dbg_value(i64 %or.3.i, !3257, !DIExpression(), !3255)
    #dbg_value(i32 4, !3258, !DIExpression(), !3255)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 4, !dbg !3259
  %4 = load i8, ptr %arrayidx.4.i, align 1, !dbg !3259
  %conv.4.i = zext i8 %4 to i64, !dbg !3262
  %shl.4.i = shl nuw nsw i64 %conv.4.i, 32, !dbg !3263
  %or.4.i = or disjoint i64 %or.3.i, %shl.4.i, !dbg !3264
    #dbg_value(i64 %or.4.i, !3257, !DIExpression(), !3255)
    #dbg_value(i32 5, !3258, !DIExpression(), !3255)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 5, !dbg !3259
  %5 = load i8, ptr %arrayidx.5.i, align 1, !dbg !3259
  %conv.5.i = zext i8 %5 to i64, !dbg !3262
  %shl.5.i = shl nuw nsw i64 %conv.5.i, 40, !dbg !3263
  %or.5.i = or i64 %or.4.i, %shl.5.i, !dbg !3264
    #dbg_value(i64 %or.5.i, !3257, !DIExpression(), !3255)
    #dbg_value(i32 6, !3258, !DIExpression(), !3255)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 6, !dbg !3259
  %6 = load i8, ptr %arrayidx.6.i, align 1, !dbg !3259
  %conv.6.i = zext i8 %6 to i64, !dbg !3262
  %shl.6.i = shl nuw nsw i64 %conv.6.i, 48, !dbg !3263
  %or.6.i = or i64 %or.5.i, %shl.6.i, !dbg !3264
    #dbg_value(i64 %or.6.i, !3257, !DIExpression(), !3255)
    #dbg_value(i32 7, !3258, !DIExpression(), !3255)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 7, !dbg !3259
  %7 = load i8, ptr %arrayidx.7.i, align 1, !dbg !3259
  %conv.7.i = zext i8 %7 to i64, !dbg !3262
  %shl.7.i = shl nuw i64 %conv.7.i, 56, !dbg !3263
  %or.7.i = or i64 %or.6.i, %shl.7.i, !dbg !3264
    #dbg_value(i64 %or.7.i, !3257, !DIExpression(), !3255)
    #dbg_value(i32 8, !3258, !DIExpression(), !3255)
  %arrayidx5 = getelementptr inbounds nuw i64, ptr %s, i32 %i.133, !dbg !3265
  %8 = load i64, ptr %arrayidx5, align 8, !dbg !3266
  %xor = xor i64 %or.7.i, %8, !dbg !3266
  store i64 %xor, ptr %arrayidx5, align 8, !dbg !3266
  %inc7 = add nuw nsw i32 %i.133, 1, !dbg !3267
    #dbg_value(i32 %inc7, !3234, !DIExpression(), !3229)
  %exitcond.not = icmp eq i32 %inc7, %div30, !dbg !3268
  br i1 %exitcond.not, label %for.end8, label %for.body4, !dbg !3241, !llvm.loop !3269

for.end8:                                         ; preds = %for.body4
  %add.ptr9 = getelementptr inbounds nuw i8, ptr %in.addr.036, i32 %r, !dbg !3271
    #dbg_value(ptr %add.ptr9, !3231, !DIExpression(), !3229)
  %sub = sub i32 %inlen.addr.035, %r, !dbg !3272
    #dbg_value(i32 %sub, !3232, !DIExpression(), !3229)
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef nonnull %s) #10, !dbg !3273
  %cmp1.not = icmp ult i32 %sub, %r, !dbg !3239
  br i1 %cmp1.not, label %for.cond10.preheader, label %for.body4.preheader, !dbg !3240, !llvm.loop !3274

for.body12:                                       ; preds = %for.cond10.preheader, %for.body12
  %i.239 = phi i32 [ %inc19, %for.body12 ], [ 0, %for.cond10.preheader ]
    #dbg_value(i32 %i.239, !3234, !DIExpression(), !3229)
  %arrayidx13 = getelementptr inbounds nuw i8, ptr %in.addr.0.lcssa, i32 %i.239, !dbg !3276
  %9 = load i8, ptr %arrayidx13, align 1, !dbg !3276
  %conv = zext i8 %9 to i64, !dbg !3277
  %rem = shl i32 %i.239, 3, !dbg !3278
  %mul14 = and i32 %rem, 56, !dbg !3278
  %sh_prom = zext nneg i32 %mul14 to i64, !dbg !3279
  %shl = shl nuw i64 %conv, %sh_prom, !dbg !3279
  %div1529 = lshr i32 %i.239, 3, !dbg !3280
  %arrayidx16 = getelementptr inbounds nuw i64, ptr %s, i32 %div1529, !dbg !3281
  %10 = load i64, ptr %arrayidx16, align 8, !dbg !3282
  %xor17 = xor i64 %shl, %10, !dbg !3282
  store i64 %xor17, ptr %arrayidx16, align 8, !dbg !3282
  %inc19 = add nuw nsw i32 %i.239, 1, !dbg !3283
    #dbg_value(i32 %inc19, !3234, !DIExpression(), !3229)
  %exitcond41.not = icmp eq i32 %inc19, %inlen.addr.0.lcssa, !dbg !3244
  br i1 %exitcond41.not, label %for.end20, label %for.body12, !dbg !3247, !llvm.loop !3284

for.end20:                                        ; preds = %for.body12, %for.cond10.preheader
  %conv21 = zext nneg i8 %p to i64, !dbg !3286
  %rem22 = shl i32 %inlen.addr.0.lcssa, 3, !dbg !3287
  %mul23 = and i32 %rem22, 56, !dbg !3287
  %sh_prom24 = zext nneg i32 %mul23 to i64, !dbg !3288
  %shl25 = shl nuw nsw i64 %conv21, %sh_prom24, !dbg !3288
  %div2627 = lshr i32 %inlen.addr.0.lcssa, 3, !dbg !3289
  %arrayidx27 = getelementptr inbounds nuw i64, ptr %s, i32 %div2627, !dbg !3290
  %11 = load i64, ptr %arrayidx27, align 8, !dbg !3291
  %xor28 = xor i64 %11, %shl25, !dbg !3291
  store i64 %xor28, ptr %arrayidx27, align 8, !dbg !3291
  %sub29 = add nsw i32 %r, -1, !dbg !3292
  %div3028 = lshr i32 %sub29, 3, !dbg !3293
  %arrayidx31 = getelementptr inbounds nuw i64, ptr %s, i32 %div3028, !dbg !3294
  %12 = load i64, ptr %arrayidx31, align 8, !dbg !3295
  %xor32 = xor i64 %12, -9223372036854775808, !dbg !3295
  store i64 %xor32, ptr %arrayidx31, align 8, !dbg !3295
  ret void, !dbg !3296
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_squeezeblocks(ptr nocapture noundef writeonly %out, i32 noundef %nblocks, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !1767 {
entry:
    #dbg_value(ptr %out, !1766, !DIExpression(), !3297)
    #dbg_value(i32 %nblocks, !1770, !DIExpression(), !3297)
    #dbg_value(ptr %state, !1771, !DIExpression(), !3297)
  tail call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %nblocks, ptr noundef %state, i32 noundef 168) #10, !dbg !3298
  ret void, !dbg !3299
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc void @keccak_squeezeblocks(ptr nocapture noundef writeonly %out, i32 noundef %nblocks, ptr nocapture noundef %s, i32 noundef range(i32 136, 169) %r) unnamed_addr #2 !dbg !3300 {
entry:
    #dbg_value(ptr %out, !3303, !DIExpression(), !3304)
    #dbg_value(i32 %nblocks, !3305, !DIExpression(), !3304)
    #dbg_value(ptr %s, !3306, !DIExpression(), !3304)
    #dbg_value(i32 %r, !3307, !DIExpression(), !3304)
  %tobool.not10 = icmp eq i32 %nblocks, 0, !dbg !3308
  br i1 %tobool.not10, label %while.end, label %while.body.lr.ph, !dbg !3308

while.body.lr.ph:                                 ; preds = %entry
  %div8 = lshr i32 %r, 3
  br label %while.body, !dbg !3308

while.body:                                       ; preds = %while.body.lr.ph, %for.end
  %out.addr.012 = phi ptr [ %out, %while.body.lr.ph ], [ %add.ptr1, %for.end ]
  %nblocks.addr.011 = phi i32 [ %nblocks, %while.body.lr.ph ], [ %sub, %for.end ]
    #dbg_value(ptr %out.addr.012, !3303, !DIExpression(), !3304)
    #dbg_value(i32 %nblocks.addr.011, !3305, !DIExpression(), !3304)
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef %s) #10, !dbg !3309
    #dbg_value(i32 0, !3311, !DIExpression(), !3304)
  br label %for.body, !dbg !3312

for.body:                                         ; preds = %while.body, %for.body
  %i.09 = phi i32 [ 0, %while.body ], [ %inc, %for.body ]
    #dbg_value(i32 %i.09, !3311, !DIExpression(), !3304)
  %mul = shl nuw nsw i32 %i.09, 3, !dbg !3314
  %add.ptr = getelementptr inbounds nuw i8, ptr %out.addr.012, i32 %mul, !dbg !3316
  %arrayidx = getelementptr inbounds nuw i64, ptr %s, i32 %i.09, !dbg !3317
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3317
  tail call fastcc void @store64(ptr noundef %add.ptr, i64 noundef %0) #10, !dbg !3318
  %inc = add nuw nsw i32 %i.09, 1, !dbg !3319
    #dbg_value(i32 %inc, !3311, !DIExpression(), !3304)
  %exitcond.not = icmp eq i32 %inc, %div8, !dbg !3320
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !3312, !llvm.loop !3321

for.end:                                          ; preds = %for.body
  %add.ptr1 = getelementptr inbounds nuw i8, ptr %out.addr.012, i32 %r, !dbg !3323
    #dbg_value(ptr %add.ptr1, !3303, !DIExpression(), !3304)
  %sub = add i32 %nblocks.addr.011, -1, !dbg !3324
    #dbg_value(i32 %sub, !3305, !DIExpression(), !3304)
  %tobool.not = icmp eq i32 %sub, 0, !dbg !3308
  br i1 %tobool.not, label %while.end, label %while.body, !dbg !3308, !llvm.loop !3325

while.end:                                        ; preds = %for.end, %entry
  ret void, !dbg !3327
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define internal fastcc void @store64(ptr nocapture noundef writeonly initializes((0, 8)) %x, i64 noundef %u) unnamed_addr #5 !dbg !3328 {
entry:
    #dbg_value(ptr %x, !3331, !DIExpression(), !3332)
    #dbg_value(i64 %u, !3333, !DIExpression(), !3332)
    #dbg_value(i32 0, !3334, !DIExpression(), !3332)
    #dbg_value(i32 0, !3334, !DIExpression(), !3332)
  %conv = trunc i64 %u to i8, !dbg !3335
  store i8 %conv, ptr %x, align 1, !dbg !3338
    #dbg_value(i32 1, !3334, !DIExpression(), !3332)
  %shr.1 = lshr i64 %u, 8, !dbg !3339
  %conv.1 = trunc i64 %shr.1 to i8, !dbg !3335
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %x, i32 1, !dbg !3340
  store i8 %conv.1, ptr %arrayidx.1, align 1, !dbg !3338
    #dbg_value(i32 2, !3334, !DIExpression(), !3332)
  %shr.2 = lshr i64 %u, 16, !dbg !3339
  %conv.2 = trunc i64 %shr.2 to i8, !dbg !3335
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %x, i32 2, !dbg !3340
  store i8 %conv.2, ptr %arrayidx.2, align 1, !dbg !3338
    #dbg_value(i32 3, !3334, !DIExpression(), !3332)
  %shr.3 = lshr i64 %u, 24, !dbg !3339
  %conv.3 = trunc i64 %shr.3 to i8, !dbg !3335
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %x, i32 3, !dbg !3340
  store i8 %conv.3, ptr %arrayidx.3, align 1, !dbg !3338
    #dbg_value(i32 4, !3334, !DIExpression(), !3332)
  %shr.4 = lshr i64 %u, 32, !dbg !3339
  %conv.4 = trunc i64 %shr.4 to i8, !dbg !3335
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %x, i32 4, !dbg !3340
  store i8 %conv.4, ptr %arrayidx.4, align 1, !dbg !3338
    #dbg_value(i32 5, !3334, !DIExpression(), !3332)
  %shr.5 = lshr i64 %u, 40, !dbg !3339
  %conv.5 = trunc i64 %shr.5 to i8, !dbg !3335
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %x, i32 5, !dbg !3340
  store i8 %conv.5, ptr %arrayidx.5, align 1, !dbg !3338
    #dbg_value(i32 6, !3334, !DIExpression(), !3332)
  %shr.6 = lshr i64 %u, 48, !dbg !3339
  %conv.6 = trunc i64 %shr.6 to i8, !dbg !3335
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %x, i32 6, !dbg !3340
  store i8 %conv.6, ptr %arrayidx.6, align 1, !dbg !3338
    #dbg_value(i32 7, !3334, !DIExpression(), !3332)
  %shr.7 = lshr i64 %u, 56, !dbg !3339
  %conv.7 = trunc nuw i64 %shr.7 to i8, !dbg !3335
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %x, i32 7, !dbg !3340
  store i8 %conv.7, ptr %arrayidx.7, align 1, !dbg !3338
    #dbg_value(i32 8, !3334, !DIExpression(), !3332)
  ret void, !dbg !3341
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_init(ptr nocapture noundef writeonly initializes((0, 208)) %state) local_unnamed_addr #5 !dbg !392 {
entry:
    #dbg_value(ptr %state, !391, !DIExpression(), !3342)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !3343
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3344
  store i64 0, ptr %arrayidx, align 8, !dbg !3345
  ret void, !dbg !3346
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_absorb(ptr nocapture noundef %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !413 {
entry:
    #dbg_value(ptr %state, !412, !DIExpression(), !3347)
    #dbg_value(ptr %in, !418, !DIExpression(), !3347)
    #dbg_value(i32 %inlen, !419, !DIExpression(), !3347)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3348
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3348
  %conv = trunc i64 %0 to i32, !dbg !3349
  %call = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %conv, i32 noundef 136, ptr noundef %in, i32 noundef %inlen) #10, !dbg !3350
    #dbg_value(i32 %call, !421, !DIExpression(), !3347)
  %conv1 = zext i32 %call to i64, !dbg !3351
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !3352
  ret void, !dbg !3353
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_finalize(ptr nocapture noundef %state) local_unnamed_addr #6 !dbg !435 {
entry:
    #dbg_value(ptr %state, !434, !DIExpression(), !3354)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3355
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3355
  %conv = trunc i64 %0 to i32, !dbg !3356
    #dbg_value(ptr %state, !438, !DIExpression(), !3357)
    #dbg_value(i32 %conv, !444, !DIExpression(), !3357)
    #dbg_value(i32 136, !445, !DIExpression(), !3357)
    #dbg_value(i8 31, !446, !DIExpression(), !3357)
  %rem.i = shl i32 %conv, 3, !dbg !3359
  %mul.i = and i32 %rem.i, 56, !dbg !3359
  %sh_prom.i = zext nneg i32 %mul.i to i64, !dbg !3360
  %shl.i = shl nuw nsw i64 31, %sh_prom.i, !dbg !3360
  %div3.i = lshr i32 %conv, 3, !dbg !3361
  %arrayidx.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i, !dbg !3362
  %1 = load i64, ptr %arrayidx.i, align 8, !dbg !3363
  %xor.i = xor i64 %shl.i, %1, !dbg !3363
  store i64 %xor.i, ptr %arrayidx.i, align 8, !dbg !3363
  %arrayidx2.i = getelementptr i8, ptr %state, i32 128, !dbg !3364
  %2 = load i64, ptr %arrayidx2.i, align 8, !dbg !3365
  %xor3.i = xor i64 %2, -9223372036854775808, !dbg !3365
  store i64 %xor3.i, ptr %arrayidx2.i, align 8, !dbg !3365
  store i64 136, ptr %arrayidx, align 8, !dbg !3366
  ret void, !dbg !3367
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_squeeze(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !455 {
entry:
    #dbg_value(ptr %out, !454, !DIExpression(), !3368)
    #dbg_value(i32 %outlen, !460, !DIExpression(), !3368)
    #dbg_value(ptr %state, !461, !DIExpression(), !3368)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3369
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3369
  %conv = trunc i64 %0 to i32, !dbg !3370
  %call = tail call fastcc i32 @keccak_squeeze(ptr noundef %out, i32 noundef %outlen, ptr noundef %state, i32 noundef %conv, i32 noundef 136) #10, !dbg !3371
    #dbg_value(i32 %call, !463, !DIExpression(), !3368)
  %conv1 = zext i32 %call to i64, !dbg !3372
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !3373
  ret void, !dbg !3374
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_absorb_once(ptr nocapture noundef initializes((0, 200)) %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3375 {
entry:
    #dbg_value(ptr %state, !3376, !DIExpression(), !3377)
    #dbg_value(ptr %in, !3378, !DIExpression(), !3377)
    #dbg_value(i32 %inlen, !3379, !DIExpression(), !3377)
  tail call fastcc void @keccak_absorb_once(ptr noundef %state, i32 noundef 136, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3380
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3381
  store i64 136, ptr %arrayidx, align 8, !dbg !3382
  ret void, !dbg !3383
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_squeezeblocks(ptr nocapture noundef writeonly %out, i32 noundef %nblocks, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !1852 {
entry:
    #dbg_value(ptr %out, !1851, !DIExpression(), !3384)
    #dbg_value(i32 %nblocks, !1855, !DIExpression(), !3384)
    #dbg_value(ptr %state, !1856, !DIExpression(), !3384)
  tail call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %nblocks, ptr noundef %state, i32 noundef 136) #10, !dbg !3385
  ret void, !dbg !3386
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3387 {
entry:
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %out, !3390, !DIExpression(), !3391)
    #dbg_value(i32 %outlen, !3392, !DIExpression(), !3391)
    #dbg_value(ptr %in, !3393, !DIExpression(), !3391)
    #dbg_value(i32 %inlen, !3394, !DIExpression(), !3391)
    #dbg_declare(ptr %state, !3395, !DIExpression(), !3396)
    #dbg_value(ptr %state, !3217, !DIExpression(), !3397)
    #dbg_value(ptr %in, !3219, !DIExpression(), !3397)
    #dbg_value(i32 %inlen, !3220, !DIExpression(), !3397)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %state, i32 noundef 168, ptr noundef readonly %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3399
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3400
  store i64 168, ptr %arrayidx.i, align 8, !dbg !3401
  %div = udiv i32 %outlen, 168, !dbg !3402
    #dbg_value(i32 %div, !3403, !DIExpression(), !3391)
    #dbg_value(ptr %out, !1766, !DIExpression(), !3404)
    #dbg_value(i32 %div, !1770, !DIExpression(), !3404)
    #dbg_value(ptr %state, !1771, !DIExpression(), !3404)
  call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %div, ptr noundef nonnull %state, i32 noundef 168) #10, !dbg !3406
  %mul = mul nuw i32 %div, 168, !dbg !3407
  %sub = sub i32 %outlen, %mul, !dbg !3408
    #dbg_value(i32 %sub, !3392, !DIExpression(), !3391)
  %add.ptr = getelementptr inbounds nuw i8, ptr %out, i32 %mul, !dbg !3409
    #dbg_value(ptr %add.ptr, !3390, !DIExpression(), !3391)
    #dbg_value(ptr %add.ptr, !3169, !DIExpression(), !3410)
    #dbg_value(i32 %sub, !3171, !DIExpression(), !3410)
    #dbg_value(ptr %state, !3172, !DIExpression(), !3410)
  %0 = load i64, ptr %arrayidx.i, align 8, !dbg !3412
  %conv.i = trunc i64 %0 to i32, !dbg !3413
  %call.i = call fastcc i32 @keccak_squeeze(ptr noundef %add.ptr, i32 noundef %sub, ptr noundef nonnull %state, i32 noundef %conv.i, i32 noundef 168) #10, !dbg !3414
    #dbg_value(i32 %call.i, !3176, !DIExpression(), !3410)
  ret void, !dbg !3415
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3416 {
entry:
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %out, !3417, !DIExpression(), !3418)
    #dbg_value(i32 %outlen, !3419, !DIExpression(), !3418)
    #dbg_value(ptr %in, !3420, !DIExpression(), !3418)
    #dbg_value(i32 %inlen, !3421, !DIExpression(), !3418)
    #dbg_declare(ptr %state, !3422, !DIExpression(), !3423)
    #dbg_value(ptr %state, !3376, !DIExpression(), !3424)
    #dbg_value(ptr %in, !3378, !DIExpression(), !3424)
    #dbg_value(i32 %inlen, !3379, !DIExpression(), !3424)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %state, i32 noundef 136, ptr noundef readonly %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3426
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3427
  store i64 136, ptr %arrayidx.i, align 8, !dbg !3428
  %div = udiv i32 %outlen, 136, !dbg !3429
    #dbg_value(i32 %div, !3430, !DIExpression(), !3418)
    #dbg_value(ptr %out, !1851, !DIExpression(), !3431)
    #dbg_value(i32 %div, !1855, !DIExpression(), !3431)
    #dbg_value(ptr %state, !1856, !DIExpression(), !3431)
  call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %div, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !3433
  %mul = mul nuw i32 %div, 136, !dbg !3434
  %sub = sub i32 %outlen, %mul, !dbg !3435
    #dbg_value(i32 %sub, !3419, !DIExpression(), !3418)
  %add.ptr = getelementptr inbounds nuw i8, ptr %out, i32 %mul, !dbg !3436
    #dbg_value(ptr %add.ptr, !3417, !DIExpression(), !3418)
    #dbg_value(ptr %add.ptr, !454, !DIExpression(), !3437)
    #dbg_value(i32 %sub, !460, !DIExpression(), !3437)
    #dbg_value(ptr %state, !461, !DIExpression(), !3437)
  %0 = load i64, ptr %arrayidx.i, align 8, !dbg !3439
  %conv.i = trunc i64 %0 to i32, !dbg !3440
  %call.i = call fastcc i32 @keccak_squeeze(ptr noundef %add.ptr, i32 noundef %sub, ptr noundef nonnull %state, i32 noundef %conv.i, i32 noundef 136) #10, !dbg !3441
    #dbg_value(i32 %call.i, !463, !DIExpression(), !3437)
  ret void, !dbg !3442
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_sha3_256(ptr nocapture noundef writeonly initializes((0, 32)) %h, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3443 {
entry:
  %s = alloca [25 x i64], align 8
    #dbg_value(ptr %h, !3446, !DIExpression(), !3447)
    #dbg_value(ptr %in, !3448, !DIExpression(), !3447)
    #dbg_value(i32 %inlen, !3449, !DIExpression(), !3447)
    #dbg_declare(ptr %s, !3450, !DIExpression(), !3454)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %s, i32 noundef 136, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 6) #10, !dbg !3455
  call fastcc void @KeccakF1600_StatePermute(ptr noundef nonnull %s) #10, !dbg !3456
    #dbg_value(i32 0, !3457, !DIExpression(), !3447)
    #dbg_value(i32 0, !3457, !DIExpression(), !3447)
  %0 = load i64, ptr %s, align 8, !dbg !3458
  tail call fastcc void @store64(ptr noundef %h, i64 noundef %0) #10, !dbg !3461
    #dbg_value(i32 1, !3457, !DIExpression(), !3447)
  %add.ptr.1 = getelementptr inbounds nuw i8, ptr %h, i32 8, !dbg !3462
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !3458
  %1 = load i64, ptr %arrayidx.1, align 8, !dbg !3458
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.1, i64 noundef %1) #10, !dbg !3461
    #dbg_value(i32 2, !3457, !DIExpression(), !3447)
  %add.ptr.2 = getelementptr inbounds nuw i8, ptr %h, i32 16, !dbg !3462
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !3458
  %2 = load i64, ptr %arrayidx.2, align 8, !dbg !3458
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.2, i64 noundef %2) #10, !dbg !3461
    #dbg_value(i32 3, !3457, !DIExpression(), !3447)
  %add.ptr.3 = getelementptr inbounds nuw i8, ptr %h, i32 24, !dbg !3462
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !3458
  %3 = load i64, ptr %arrayidx.3, align 8, !dbg !3458
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.3, i64 noundef %3) #10, !dbg !3461
    #dbg_value(i32 4, !3457, !DIExpression(), !3447)
  ret void, !dbg !3463
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_sha3_512(ptr nocapture noundef writeonly initializes((0, 64)) %h, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3464 {
entry:
  %s = alloca [25 x i64], align 8
    #dbg_value(ptr %h, !3465, !DIExpression(), !3466)
    #dbg_value(ptr %in, !3467, !DIExpression(), !3466)
    #dbg_value(i32 %inlen, !3468, !DIExpression(), !3466)
    #dbg_declare(ptr %s, !3469, !DIExpression(), !3470)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %s, i32 noundef 72, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 6) #10, !dbg !3471
  call fastcc void @KeccakF1600_StatePermute(ptr noundef nonnull %s) #10, !dbg !3472
    #dbg_value(i32 0, !3473, !DIExpression(), !3466)
    #dbg_value(i32 0, !3473, !DIExpression(), !3466)
  %0 = load i64, ptr %s, align 8, !dbg !3474
  tail call fastcc void @store64(ptr noundef %h, i64 noundef %0) #10, !dbg !3477
    #dbg_value(i32 1, !3473, !DIExpression(), !3466)
  %add.ptr.1 = getelementptr inbounds nuw i8, ptr %h, i32 8, !dbg !3478
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !3474
  %1 = load i64, ptr %arrayidx.1, align 8, !dbg !3474
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.1, i64 noundef %1) #10, !dbg !3477
    #dbg_value(i32 2, !3473, !DIExpression(), !3466)
  %add.ptr.2 = getelementptr inbounds nuw i8, ptr %h, i32 16, !dbg !3478
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !3474
  %2 = load i64, ptr %arrayidx.2, align 8, !dbg !3474
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.2, i64 noundef %2) #10, !dbg !3477
    #dbg_value(i32 3, !3473, !DIExpression(), !3466)
  %add.ptr.3 = getelementptr inbounds nuw i8, ptr %h, i32 24, !dbg !3478
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !3474
  %3 = load i64, ptr %arrayidx.3, align 8, !dbg !3474
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.3, i64 noundef %3) #10, !dbg !3477
    #dbg_value(i32 4, !3473, !DIExpression(), !3466)
  %add.ptr.4 = getelementptr inbounds nuw i8, ptr %h, i32 32, !dbg !3478
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %s, i32 32, !dbg !3474
  %4 = load i64, ptr %arrayidx.4, align 8, !dbg !3474
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.4, i64 noundef %4) #10, !dbg !3477
    #dbg_value(i32 5, !3473, !DIExpression(), !3466)
  %add.ptr.5 = getelementptr inbounds nuw i8, ptr %h, i32 40, !dbg !3478
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %s, i32 40, !dbg !3474
  %5 = load i64, ptr %arrayidx.5, align 8, !dbg !3474
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.5, i64 noundef %5) #10, !dbg !3477
    #dbg_value(i32 6, !3473, !DIExpression(), !3466)
  %add.ptr.6 = getelementptr inbounds nuw i8, ptr %h, i32 48, !dbg !3478
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %s, i32 48, !dbg !3474
  %6 = load i64, ptr %arrayidx.6, align 8, !dbg !3474
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.6, i64 noundef %6) #10, !dbg !3477
    #dbg_value(i32 7, !3473, !DIExpression(), !3466)
  %add.ptr.7 = getelementptr inbounds nuw i8, ptr %h, i32 56, !dbg !3478
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %s, i32 56, !dbg !3474
  %7 = load i64, ptr %arrayidx.7, align 8, !dbg !3474
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.7, i64 noundef %7) #10, !dbg !3477
    #dbg_value(i32 8, !3473, !DIExpression(), !3466)
  ret void, !dbg !3479
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_dilithium_shake128_stream_init(ptr nocapture noundef initializes((0, 208)) %state, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !3480 {
entry:
  %t = alloca [2 x i8], align 1
    #dbg_value(ptr %state, !3484, !DIExpression(), !3485)
    #dbg_value(ptr %seed, !3486, !DIExpression(), !3485)
    #dbg_value(i16 %nonce, !3487, !DIExpression(), !3485)
    #dbg_declare(ptr %t, !3488, !DIExpression(), !3492)
  %conv = trunc i16 %nonce to i8, !dbg !3493
  store i8 %conv, ptr %t, align 1, !dbg !3494
  %0 = lshr i16 %nonce, 8, !dbg !3495
  %conv2 = trunc nuw i16 %0 to i8, !dbg !3496
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %t, i32 1, !dbg !3497
  store i8 %conv2, ptr %arrayidx3, align 1, !dbg !3498
    #dbg_value(ptr %state, !2645, !DIExpression(), !3499)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !3501
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3502
  store i64 0, ptr %arrayidx.i, align 8, !dbg !3503
    #dbg_value(ptr %state, !2656, !DIExpression(), !3504)
    #dbg_value(ptr %seed, !2658, !DIExpression(), !3504)
    #dbg_value(i32 32, !2659, !DIExpression(), !3504)
  %call.i = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef 0, i32 noundef 168, ptr noundef readonly %seed, i32 noundef 32) #10, !dbg !3506
    #dbg_value(i32 %call.i, !2663, !DIExpression(), !3504)
  %conv1.i = zext i32 %call.i to i64, !dbg !3507
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !3508
    #dbg_value(ptr %state, !2656, !DIExpression(), !3509)
    #dbg_value(ptr %t, !2658, !DIExpression(), !3509)
    #dbg_value(i32 2, !2659, !DIExpression(), !3509)
  %call.i8 = call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %call.i, i32 noundef 168, ptr noundef nonnull readonly %t, i32 noundef 2) #10, !dbg !3511
    #dbg_value(i32 %call.i8, !2663, !DIExpression(), !3509)
  %conv1.i9 = zext i32 %call.i8 to i64, !dbg !3512
  store i64 %conv1.i9, ptr %arrayidx.i, align 8, !dbg !3513
    #dbg_value(ptr %state, !3153, !DIExpression(), !3514)
    #dbg_value(ptr %state, !438, !DIExpression(), !3516)
    #dbg_value(i32 %call.i8, !444, !DIExpression(), !3516)
    #dbg_value(i32 168, !445, !DIExpression(), !3516)
    #dbg_value(i8 31, !446, !DIExpression(), !3516)
  %rem.i.i = shl i32 %call.i8, 3, !dbg !3518
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !3518
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !3519
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !3519
  %div3.i.i = lshr i32 %call.i8, 3, !dbg !3520
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !3521
  %1 = load i64, ptr %arrayidx.i.i, align 8, !dbg !3522
  %xor.i.i = xor i64 %shl.i.i, %1, !dbg !3522
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !3522
  %arrayidx2.i.i = getelementptr i8, ptr %state, i32 160, !dbg !3523
  %2 = load i64, ptr %arrayidx2.i.i, align 8, !dbg !3524
  %xor3.i.i = xor i64 %2, -9223372036854775808, !dbg !3524
  store i64 %xor3.i.i, ptr %arrayidx2.i.i, align 8, !dbg !3524
  store i64 168, ptr %arrayidx.i, align 8, !dbg !3525
  ret void, !dbg !3526
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_dilithium_shake256_stream_init(ptr nocapture noundef initializes((0, 208)) %state, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !3527 {
entry:
  %t = alloca [2 x i8], align 1
    #dbg_value(ptr %state, !3528, !DIExpression(), !3529)
    #dbg_value(ptr %seed, !3530, !DIExpression(), !3529)
    #dbg_value(i16 %nonce, !3531, !DIExpression(), !3529)
    #dbg_declare(ptr %t, !3532, !DIExpression(), !3533)
  %conv = trunc i16 %nonce to i8, !dbg !3534
  store i8 %conv, ptr %t, align 1, !dbg !3535
  %0 = lshr i16 %nonce, 8, !dbg !3536
  %conv2 = trunc nuw i16 %0 to i8, !dbg !3537
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %t, i32 1, !dbg !3538
  store i8 %conv2, ptr %arrayidx3, align 1, !dbg !3539
    #dbg_value(ptr %state, !391, !DIExpression(), !3540)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !3542
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3543
  store i64 0, ptr %arrayidx.i, align 8, !dbg !3544
    #dbg_value(ptr %state, !412, !DIExpression(), !3545)
    #dbg_value(ptr %seed, !418, !DIExpression(), !3545)
    #dbg_value(i32 64, !419, !DIExpression(), !3545)
  %call.i = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef 0, i32 noundef 136, ptr noundef readonly %seed, i32 noundef 64) #10, !dbg !3547
    #dbg_value(i32 %call.i, !421, !DIExpression(), !3545)
  %conv1.i = zext i32 %call.i to i64, !dbg !3548
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !3549
    #dbg_value(ptr %state, !412, !DIExpression(), !3550)
    #dbg_value(ptr %t, !418, !DIExpression(), !3550)
    #dbg_value(i32 2, !419, !DIExpression(), !3550)
  %call.i8 = call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %call.i, i32 noundef 136, ptr noundef nonnull readonly %t, i32 noundef 2) #10, !dbg !3552
    #dbg_value(i32 %call.i8, !421, !DIExpression(), !3550)
  %conv1.i9 = zext i32 %call.i8 to i64, !dbg !3553
  store i64 %conv1.i9, ptr %arrayidx.i, align 8, !dbg !3554
    #dbg_value(ptr %state, !434, !DIExpression(), !3555)
    #dbg_value(ptr %state, !438, !DIExpression(), !3557)
    #dbg_value(i32 %call.i8, !444, !DIExpression(), !3557)
    #dbg_value(i32 136, !445, !DIExpression(), !3557)
    #dbg_value(i8 31, !446, !DIExpression(), !3557)
  %rem.i.i = shl i32 %call.i8, 3, !dbg !3559
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !3559
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !3560
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !3560
  %div3.i.i = lshr i32 %call.i8, 3, !dbg !3561
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !3562
  %1 = load i64, ptr %arrayidx.i.i, align 8, !dbg !3563
  %xor.i.i = xor i64 %shl.i.i, %1, !dbg !3563
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !3563
  %arrayidx2.i.i = getelementptr i8, ptr %state, i32 128, !dbg !3564
  %2 = load i64, ptr %arrayidx2.i.i, align 8, !dbg !3565
  %xor3.i.i = xor i64 %2, -9223372036854775808, !dbg !3565
  store i64 %xor3.i.i, ptr %arrayidx2.i.i, align 8, !dbg !3565
  store i64 136, ptr %arrayidx.i, align 8, !dbg !3566
  ret void, !dbg !3567
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_pack_pk(ptr nocapture noundef writeonly initializes((0, 32)) %pk, ptr nocapture noundef readonly %rho, ptr nocapture noundef readonly %t1) local_unnamed_addr #2 !dbg !3568 {
entry:
    #dbg_value(ptr %pk, !3572, !DIExpression(), !3573)
    #dbg_value(ptr %rho, !3574, !DIExpression(), !3573)
    #dbg_value(ptr %t1, !3575, !DIExpression(), !3573)
    #dbg_value(i32 0, !3576, !DIExpression(), !3573)
    #dbg_value(i32 0, !3576, !DIExpression(), !3573)
  %0 = load i8, ptr %rho, align 1, !dbg !3577
  store i8 %0, ptr %pk, align 1, !dbg !3580
    #dbg_value(i32 1, !3576, !DIExpression(), !3573)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3577
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3577
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %pk, i32 1, !dbg !3581
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3580
    #dbg_value(i32 2, !3576, !DIExpression(), !3573)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3577
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3577
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %pk, i32 2, !dbg !3581
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3580
    #dbg_value(i32 3, !3576, !DIExpression(), !3573)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3577
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3577
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %pk, i32 3, !dbg !3581
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3580
    #dbg_value(i32 4, !3576, !DIExpression(), !3573)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3577
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3577
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %pk, i32 4, !dbg !3581
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3580
    #dbg_value(i32 5, !3576, !DIExpression(), !3573)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3577
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3577
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %pk, i32 5, !dbg !3581
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3580
    #dbg_value(i32 6, !3576, !DIExpression(), !3573)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3577
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3577
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %pk, i32 6, !dbg !3581
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3580
    #dbg_value(i32 7, !3576, !DIExpression(), !3573)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3577
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3577
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %pk, i32 7, !dbg !3581
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3580
    #dbg_value(i32 8, !3576, !DIExpression(), !3573)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3577
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3577
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %pk, i32 8, !dbg !3581
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3580
    #dbg_value(i32 9, !3576, !DIExpression(), !3573)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3577
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3577
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %pk, i32 9, !dbg !3581
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3580
    #dbg_value(i32 10, !3576, !DIExpression(), !3573)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3577
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3577
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %pk, i32 10, !dbg !3581
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3580
    #dbg_value(i32 11, !3576, !DIExpression(), !3573)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3577
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3577
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %pk, i32 11, !dbg !3581
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3580
    #dbg_value(i32 12, !3576, !DIExpression(), !3573)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3577
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3577
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %pk, i32 12, !dbg !3581
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3580
    #dbg_value(i32 13, !3576, !DIExpression(), !3573)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3577
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3577
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %pk, i32 13, !dbg !3581
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3580
    #dbg_value(i32 14, !3576, !DIExpression(), !3573)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3577
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3577
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %pk, i32 14, !dbg !3581
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3580
    #dbg_value(i32 15, !3576, !DIExpression(), !3573)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3577
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3577
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %pk, i32 15, !dbg !3581
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3580
    #dbg_value(i32 16, !3576, !DIExpression(), !3573)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3577
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3577
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %pk, i32 16, !dbg !3581
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3580
    #dbg_value(i32 17, !3576, !DIExpression(), !3573)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3577
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3577
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %pk, i32 17, !dbg !3581
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3580
    #dbg_value(i32 18, !3576, !DIExpression(), !3573)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3577
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3577
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %pk, i32 18, !dbg !3581
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3580
    #dbg_value(i32 19, !3576, !DIExpression(), !3573)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3577
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3577
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %pk, i32 19, !dbg !3581
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3580
    #dbg_value(i32 20, !3576, !DIExpression(), !3573)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3577
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3577
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %pk, i32 20, !dbg !3581
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3580
    #dbg_value(i32 21, !3576, !DIExpression(), !3573)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3577
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3577
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %pk, i32 21, !dbg !3581
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3580
    #dbg_value(i32 22, !3576, !DIExpression(), !3573)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3577
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3577
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %pk, i32 22, !dbg !3581
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3580
    #dbg_value(i32 23, !3576, !DIExpression(), !3573)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3577
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3577
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %pk, i32 23, !dbg !3581
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3580
    #dbg_value(i32 24, !3576, !DIExpression(), !3573)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3577
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3577
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %pk, i32 24, !dbg !3581
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3580
    #dbg_value(i32 25, !3576, !DIExpression(), !3573)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3577
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3577
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %pk, i32 25, !dbg !3581
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3580
    #dbg_value(i32 26, !3576, !DIExpression(), !3573)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3577
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3577
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %pk, i32 26, !dbg !3581
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3580
    #dbg_value(i32 27, !3576, !DIExpression(), !3573)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3577
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3577
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %pk, i32 27, !dbg !3581
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3580
    #dbg_value(i32 28, !3576, !DIExpression(), !3573)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3577
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3577
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %pk, i32 28, !dbg !3581
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3580
    #dbg_value(i32 29, !3576, !DIExpression(), !3573)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3577
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3577
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %pk, i32 29, !dbg !3581
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3580
    #dbg_value(i32 30, !3576, !DIExpression(), !3573)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3577
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3577
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %pk, i32 30, !dbg !3581
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3580
    #dbg_value(i32 31, !3576, !DIExpression(), !3573)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3577
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3577
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %pk, i32 31, !dbg !3581
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3580
    #dbg_value(i32 32, !3576, !DIExpression(), !3573)
  %add.ptr = getelementptr inbounds nuw i8, ptr %pk, i32 32, !dbg !3582
    #dbg_value(ptr %add.ptr, !3572, !DIExpression(), !3573)
    #dbg_value(i32 0, !3576, !DIExpression(), !3573)
    #dbg_value(i32 0, !3576, !DIExpression(), !3573)
  tail call void @pqcrystals_dilithium3_ref_polyt1_pack(ptr noundef nonnull %add.ptr, ptr noundef %t1) #10, !dbg !3583
    #dbg_value(i32 1, !3576, !DIExpression(), !3573)
  %add.ptr5.1 = getelementptr inbounds nuw i8, ptr %pk, i32 352, !dbg !3586
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %t1, i32 1024, !dbg !3587
  tail call void @pqcrystals_dilithium3_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.1, ptr noundef nonnull %arrayidx6.1) #10, !dbg !3583
    #dbg_value(i32 2, !3576, !DIExpression(), !3573)
  %add.ptr5.2 = getelementptr inbounds nuw i8, ptr %pk, i32 672, !dbg !3586
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %t1, i32 2048, !dbg !3587
  tail call void @pqcrystals_dilithium3_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.2, ptr noundef nonnull %arrayidx6.2) #10, !dbg !3583
    #dbg_value(i32 3, !3576, !DIExpression(), !3573)
  %add.ptr5.3 = getelementptr inbounds nuw i8, ptr %pk, i32 992, !dbg !3586
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %t1, i32 3072, !dbg !3587
  tail call void @pqcrystals_dilithium3_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.3, ptr noundef nonnull %arrayidx6.3) #10, !dbg !3583
    #dbg_value(i32 4, !3576, !DIExpression(), !3573)
  %add.ptr5.4 = getelementptr inbounds nuw i8, ptr %pk, i32 1312, !dbg !3586
  %arrayidx6.4 = getelementptr inbounds nuw i8, ptr %t1, i32 4096, !dbg !3587
  tail call void @pqcrystals_dilithium3_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.4, ptr noundef nonnull %arrayidx6.4) #10, !dbg !3583
    #dbg_value(i32 5, !3576, !DIExpression(), !3573)
  %add.ptr5.5 = getelementptr inbounds nuw i8, ptr %pk, i32 1632, !dbg !3586
  %arrayidx6.5 = getelementptr inbounds nuw i8, ptr %t1, i32 5120, !dbg !3587
  tail call void @pqcrystals_dilithium3_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.5, ptr noundef nonnull %arrayidx6.5) #10, !dbg !3583
    #dbg_value(i32 6, !3576, !DIExpression(), !3573)
  ret void, !dbg !3588
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_unpack_pk(ptr nocapture noundef writeonly initializes((0, 32)) %rho, ptr nocapture noundef writeonly %t1, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !3589 {
entry:
    #dbg_value(ptr %rho, !3592, !DIExpression(), !3593)
    #dbg_value(ptr %t1, !3594, !DIExpression(), !3593)
    #dbg_value(ptr %pk, !3595, !DIExpression(), !3593)
    #dbg_value(i32 0, !3596, !DIExpression(), !3593)
    #dbg_value(i32 0, !3596, !DIExpression(), !3593)
  %0 = load i8, ptr %pk, align 1, !dbg !3597
  store i8 %0, ptr %rho, align 1, !dbg !3600
    #dbg_value(i32 1, !3596, !DIExpression(), !3593)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %pk, i32 1, !dbg !3597
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3597
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3601
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3600
    #dbg_value(i32 2, !3596, !DIExpression(), !3593)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %pk, i32 2, !dbg !3597
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3597
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3601
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3600
    #dbg_value(i32 3, !3596, !DIExpression(), !3593)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %pk, i32 3, !dbg !3597
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3597
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3601
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3600
    #dbg_value(i32 4, !3596, !DIExpression(), !3593)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %pk, i32 4, !dbg !3597
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3597
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3601
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3600
    #dbg_value(i32 5, !3596, !DIExpression(), !3593)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %pk, i32 5, !dbg !3597
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3597
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3601
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3600
    #dbg_value(i32 6, !3596, !DIExpression(), !3593)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %pk, i32 6, !dbg !3597
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3597
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3601
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3600
    #dbg_value(i32 7, !3596, !DIExpression(), !3593)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %pk, i32 7, !dbg !3597
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3597
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3601
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3600
    #dbg_value(i32 8, !3596, !DIExpression(), !3593)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %pk, i32 8, !dbg !3597
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3597
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3601
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3600
    #dbg_value(i32 9, !3596, !DIExpression(), !3593)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %pk, i32 9, !dbg !3597
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3597
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3601
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3600
    #dbg_value(i32 10, !3596, !DIExpression(), !3593)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %pk, i32 10, !dbg !3597
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3597
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3601
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3600
    #dbg_value(i32 11, !3596, !DIExpression(), !3593)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %pk, i32 11, !dbg !3597
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3597
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3601
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3600
    #dbg_value(i32 12, !3596, !DIExpression(), !3593)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %pk, i32 12, !dbg !3597
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3597
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3601
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3600
    #dbg_value(i32 13, !3596, !DIExpression(), !3593)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %pk, i32 13, !dbg !3597
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3597
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3601
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3600
    #dbg_value(i32 14, !3596, !DIExpression(), !3593)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %pk, i32 14, !dbg !3597
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3597
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3601
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3600
    #dbg_value(i32 15, !3596, !DIExpression(), !3593)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %pk, i32 15, !dbg !3597
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3597
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3601
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3600
    #dbg_value(i32 16, !3596, !DIExpression(), !3593)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %pk, i32 16, !dbg !3597
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3597
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3601
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3600
    #dbg_value(i32 17, !3596, !DIExpression(), !3593)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %pk, i32 17, !dbg !3597
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3597
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3601
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3600
    #dbg_value(i32 18, !3596, !DIExpression(), !3593)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %pk, i32 18, !dbg !3597
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3597
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3601
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3600
    #dbg_value(i32 19, !3596, !DIExpression(), !3593)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %pk, i32 19, !dbg !3597
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3597
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3601
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3600
    #dbg_value(i32 20, !3596, !DIExpression(), !3593)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %pk, i32 20, !dbg !3597
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3597
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3601
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3600
    #dbg_value(i32 21, !3596, !DIExpression(), !3593)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %pk, i32 21, !dbg !3597
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3597
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3601
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3600
    #dbg_value(i32 22, !3596, !DIExpression(), !3593)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %pk, i32 22, !dbg !3597
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3597
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3601
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3600
    #dbg_value(i32 23, !3596, !DIExpression(), !3593)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %pk, i32 23, !dbg !3597
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3597
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3601
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3600
    #dbg_value(i32 24, !3596, !DIExpression(), !3593)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %pk, i32 24, !dbg !3597
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3597
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3601
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3600
    #dbg_value(i32 25, !3596, !DIExpression(), !3593)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %pk, i32 25, !dbg !3597
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3597
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3601
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3600
    #dbg_value(i32 26, !3596, !DIExpression(), !3593)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %pk, i32 26, !dbg !3597
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3597
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3601
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3600
    #dbg_value(i32 27, !3596, !DIExpression(), !3593)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %pk, i32 27, !dbg !3597
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3597
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3601
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3600
    #dbg_value(i32 28, !3596, !DIExpression(), !3593)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %pk, i32 28, !dbg !3597
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3597
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3601
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3600
    #dbg_value(i32 29, !3596, !DIExpression(), !3593)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %pk, i32 29, !dbg !3597
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3597
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3601
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3600
    #dbg_value(i32 30, !3596, !DIExpression(), !3593)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %pk, i32 30, !dbg !3597
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3597
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3601
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3600
    #dbg_value(i32 31, !3596, !DIExpression(), !3593)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %pk, i32 31, !dbg !3597
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3597
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3601
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3600
    #dbg_value(i32 32, !3596, !DIExpression(), !3593)
  %add.ptr = getelementptr inbounds nuw i8, ptr %pk, i32 32, !dbg !3602
    #dbg_value(ptr %add.ptr, !3595, !DIExpression(), !3593)
    #dbg_value(i32 0, !3596, !DIExpression(), !3593)
    #dbg_value(i32 0, !3596, !DIExpression(), !3593)
  tail call void @pqcrystals_dilithium3_ref_polyt1_unpack(ptr noundef %t1, ptr noundef nonnull %add.ptr) #10, !dbg !3603
    #dbg_value(i32 1, !3596, !DIExpression(), !3593)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %t1, i32 1024, !dbg !3606
  %add.ptr6.1 = getelementptr inbounds nuw i8, ptr %pk, i32 352, !dbg !3607
  tail call void @pqcrystals_dilithium3_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.1, ptr noundef nonnull %add.ptr6.1) #10, !dbg !3603
    #dbg_value(i32 2, !3596, !DIExpression(), !3593)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %t1, i32 2048, !dbg !3606
  %add.ptr6.2 = getelementptr inbounds nuw i8, ptr %pk, i32 672, !dbg !3607
  tail call void @pqcrystals_dilithium3_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.2, ptr noundef nonnull %add.ptr6.2) #10, !dbg !3603
    #dbg_value(i32 3, !3596, !DIExpression(), !3593)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %t1, i32 3072, !dbg !3606
  %add.ptr6.3 = getelementptr inbounds nuw i8, ptr %pk, i32 992, !dbg !3607
  tail call void @pqcrystals_dilithium3_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.3, ptr noundef nonnull %add.ptr6.3) #10, !dbg !3603
    #dbg_value(i32 4, !3596, !DIExpression(), !3593)
  %arrayidx5.4 = getelementptr inbounds nuw i8, ptr %t1, i32 4096, !dbg !3606
  %add.ptr6.4 = getelementptr inbounds nuw i8, ptr %pk, i32 1312, !dbg !3607
  tail call void @pqcrystals_dilithium3_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.4, ptr noundef nonnull %add.ptr6.4) #10, !dbg !3603
    #dbg_value(i32 5, !3596, !DIExpression(), !3593)
  %arrayidx5.5 = getelementptr inbounds nuw i8, ptr %t1, i32 5120, !dbg !3606
  %add.ptr6.5 = getelementptr inbounds nuw i8, ptr %pk, i32 1632, !dbg !3607
  tail call void @pqcrystals_dilithium3_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.5, ptr noundef nonnull %add.ptr6.5) #10, !dbg !3603
    #dbg_value(i32 6, !3596, !DIExpression(), !3593)
  ret void, !dbg !3608
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_pack_sk(ptr nocapture noundef writeonly initializes((0, 64)) %sk, ptr nocapture noundef readonly %rho, ptr nocapture noundef readonly %tr, ptr nocapture noundef readonly %key, ptr nocapture noundef readonly %t0, ptr nocapture noundef readonly %s1, ptr nocapture noundef readonly %s2) local_unnamed_addr #2 !dbg !3609 {
entry:
    #dbg_value(ptr %sk, !3612, !DIExpression(), !3613)
    #dbg_value(ptr %rho, !3614, !DIExpression(), !3613)
    #dbg_value(ptr %tr, !3615, !DIExpression(), !3613)
    #dbg_value(ptr %key, !3616, !DIExpression(), !3613)
    #dbg_value(ptr %t0, !3617, !DIExpression(), !3613)
    #dbg_value(ptr %s1, !3618, !DIExpression(), !3613)
    #dbg_value(ptr %s2, !3619, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
  %0 = load i8, ptr %rho, align 1, !dbg !3621
  store i8 %0, ptr %sk, align 1, !dbg !3624
    #dbg_value(i32 1, !3620, !DIExpression(), !3613)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3621
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3621
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1, !dbg !3625
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3624
    #dbg_value(i32 2, !3620, !DIExpression(), !3613)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3621
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3621
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %sk, i32 2, !dbg !3625
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3624
    #dbg_value(i32 3, !3620, !DIExpression(), !3613)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3621
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3621
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %sk, i32 3, !dbg !3625
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3624
    #dbg_value(i32 4, !3620, !DIExpression(), !3613)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3621
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3621
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %sk, i32 4, !dbg !3625
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3624
    #dbg_value(i32 5, !3620, !DIExpression(), !3613)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3621
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3621
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %sk, i32 5, !dbg !3625
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3624
    #dbg_value(i32 6, !3620, !DIExpression(), !3613)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3621
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3621
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %sk, i32 6, !dbg !3625
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3624
    #dbg_value(i32 7, !3620, !DIExpression(), !3613)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3621
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3621
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %sk, i32 7, !dbg !3625
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3624
    #dbg_value(i32 8, !3620, !DIExpression(), !3613)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3621
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3621
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %sk, i32 8, !dbg !3625
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3624
    #dbg_value(i32 9, !3620, !DIExpression(), !3613)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3621
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3621
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %sk, i32 9, !dbg !3625
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3624
    #dbg_value(i32 10, !3620, !DIExpression(), !3613)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3621
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3621
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %sk, i32 10, !dbg !3625
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3624
    #dbg_value(i32 11, !3620, !DIExpression(), !3613)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3621
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3621
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %sk, i32 11, !dbg !3625
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3624
    #dbg_value(i32 12, !3620, !DIExpression(), !3613)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3621
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3621
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %sk, i32 12, !dbg !3625
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3624
    #dbg_value(i32 13, !3620, !DIExpression(), !3613)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3621
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3621
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %sk, i32 13, !dbg !3625
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3624
    #dbg_value(i32 14, !3620, !DIExpression(), !3613)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3621
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3621
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %sk, i32 14, !dbg !3625
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3624
    #dbg_value(i32 15, !3620, !DIExpression(), !3613)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3621
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3621
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %sk, i32 15, !dbg !3625
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3624
    #dbg_value(i32 16, !3620, !DIExpression(), !3613)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3621
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3621
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %sk, i32 16, !dbg !3625
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3624
    #dbg_value(i32 17, !3620, !DIExpression(), !3613)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3621
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3621
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %sk, i32 17, !dbg !3625
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3624
    #dbg_value(i32 18, !3620, !DIExpression(), !3613)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3621
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3621
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %sk, i32 18, !dbg !3625
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3624
    #dbg_value(i32 19, !3620, !DIExpression(), !3613)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3621
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3621
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %sk, i32 19, !dbg !3625
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3624
    #dbg_value(i32 20, !3620, !DIExpression(), !3613)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3621
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3621
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %sk, i32 20, !dbg !3625
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3624
    #dbg_value(i32 21, !3620, !DIExpression(), !3613)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3621
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3621
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %sk, i32 21, !dbg !3625
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3624
    #dbg_value(i32 22, !3620, !DIExpression(), !3613)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3621
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3621
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %sk, i32 22, !dbg !3625
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3624
    #dbg_value(i32 23, !3620, !DIExpression(), !3613)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3621
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3621
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %sk, i32 23, !dbg !3625
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3624
    #dbg_value(i32 24, !3620, !DIExpression(), !3613)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3621
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3621
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %sk, i32 24, !dbg !3625
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3624
    #dbg_value(i32 25, !3620, !DIExpression(), !3613)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3621
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3621
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %sk, i32 25, !dbg !3625
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3624
    #dbg_value(i32 26, !3620, !DIExpression(), !3613)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3621
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3621
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %sk, i32 26, !dbg !3625
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3624
    #dbg_value(i32 27, !3620, !DIExpression(), !3613)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3621
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3621
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %sk, i32 27, !dbg !3625
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3624
    #dbg_value(i32 28, !3620, !DIExpression(), !3613)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3621
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3621
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %sk, i32 28, !dbg !3625
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3624
    #dbg_value(i32 29, !3620, !DIExpression(), !3613)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3621
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3621
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %sk, i32 29, !dbg !3625
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3624
    #dbg_value(i32 30, !3620, !DIExpression(), !3613)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3621
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3621
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %sk, i32 30, !dbg !3625
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3624
    #dbg_value(i32 31, !3620, !DIExpression(), !3613)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3621
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3621
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %sk, i32 31, !dbg !3625
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3624
    #dbg_value(i32 32, !3620, !DIExpression(), !3613)
  %add.ptr = getelementptr inbounds nuw i8, ptr %sk, i32 32, !dbg !3626
    #dbg_value(ptr %add.ptr, !3612, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
  %32 = load i8, ptr %key, align 1, !dbg !3627
  store i8 %32, ptr %add.ptr, align 1, !dbg !3630
    #dbg_value(i32 1, !3620, !DIExpression(), !3613)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %key, i32 1, !dbg !3627
  %33 = load i8, ptr %arrayidx5.1, align 1, !dbg !3627
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %sk, i32 33, !dbg !3631
  store i8 %33, ptr %arrayidx6.1, align 1, !dbg !3630
    #dbg_value(i32 2, !3620, !DIExpression(), !3613)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %key, i32 2, !dbg !3627
  %34 = load i8, ptr %arrayidx5.2, align 1, !dbg !3627
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %sk, i32 34, !dbg !3631
  store i8 %34, ptr %arrayidx6.2, align 1, !dbg !3630
    #dbg_value(i32 3, !3620, !DIExpression(), !3613)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %key, i32 3, !dbg !3627
  %35 = load i8, ptr %arrayidx5.3, align 1, !dbg !3627
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %sk, i32 35, !dbg !3631
  store i8 %35, ptr %arrayidx6.3, align 1, !dbg !3630
    #dbg_value(i32 4, !3620, !DIExpression(), !3613)
  %arrayidx5.4 = getelementptr inbounds nuw i8, ptr %key, i32 4, !dbg !3627
  %36 = load i8, ptr %arrayidx5.4, align 1, !dbg !3627
  %arrayidx6.4 = getelementptr inbounds nuw i8, ptr %sk, i32 36, !dbg !3631
  store i8 %36, ptr %arrayidx6.4, align 1, !dbg !3630
    #dbg_value(i32 5, !3620, !DIExpression(), !3613)
  %arrayidx5.5 = getelementptr inbounds nuw i8, ptr %key, i32 5, !dbg !3627
  %37 = load i8, ptr %arrayidx5.5, align 1, !dbg !3627
  %arrayidx6.5 = getelementptr inbounds nuw i8, ptr %sk, i32 37, !dbg !3631
  store i8 %37, ptr %arrayidx6.5, align 1, !dbg !3630
    #dbg_value(i32 6, !3620, !DIExpression(), !3613)
  %arrayidx5.6 = getelementptr inbounds nuw i8, ptr %key, i32 6, !dbg !3627
  %38 = load i8, ptr %arrayidx5.6, align 1, !dbg !3627
  %arrayidx6.6 = getelementptr inbounds nuw i8, ptr %sk, i32 38, !dbg !3631
  store i8 %38, ptr %arrayidx6.6, align 1, !dbg !3630
    #dbg_value(i32 7, !3620, !DIExpression(), !3613)
  %arrayidx5.7 = getelementptr inbounds nuw i8, ptr %key, i32 7, !dbg !3627
  %39 = load i8, ptr %arrayidx5.7, align 1, !dbg !3627
  %arrayidx6.7 = getelementptr inbounds nuw i8, ptr %sk, i32 39, !dbg !3631
  store i8 %39, ptr %arrayidx6.7, align 1, !dbg !3630
    #dbg_value(i32 8, !3620, !DIExpression(), !3613)
  %arrayidx5.8 = getelementptr inbounds nuw i8, ptr %key, i32 8, !dbg !3627
  %40 = load i8, ptr %arrayidx5.8, align 1, !dbg !3627
  %arrayidx6.8 = getelementptr inbounds nuw i8, ptr %sk, i32 40, !dbg !3631
  store i8 %40, ptr %arrayidx6.8, align 1, !dbg !3630
    #dbg_value(i32 9, !3620, !DIExpression(), !3613)
  %arrayidx5.9 = getelementptr inbounds nuw i8, ptr %key, i32 9, !dbg !3627
  %41 = load i8, ptr %arrayidx5.9, align 1, !dbg !3627
  %arrayidx6.9 = getelementptr inbounds nuw i8, ptr %sk, i32 41, !dbg !3631
  store i8 %41, ptr %arrayidx6.9, align 1, !dbg !3630
    #dbg_value(i32 10, !3620, !DIExpression(), !3613)
  %arrayidx5.10 = getelementptr inbounds nuw i8, ptr %key, i32 10, !dbg !3627
  %42 = load i8, ptr %arrayidx5.10, align 1, !dbg !3627
  %arrayidx6.10 = getelementptr inbounds nuw i8, ptr %sk, i32 42, !dbg !3631
  store i8 %42, ptr %arrayidx6.10, align 1, !dbg !3630
    #dbg_value(i32 11, !3620, !DIExpression(), !3613)
  %arrayidx5.11 = getelementptr inbounds nuw i8, ptr %key, i32 11, !dbg !3627
  %43 = load i8, ptr %arrayidx5.11, align 1, !dbg !3627
  %arrayidx6.11 = getelementptr inbounds nuw i8, ptr %sk, i32 43, !dbg !3631
  store i8 %43, ptr %arrayidx6.11, align 1, !dbg !3630
    #dbg_value(i32 12, !3620, !DIExpression(), !3613)
  %arrayidx5.12 = getelementptr inbounds nuw i8, ptr %key, i32 12, !dbg !3627
  %44 = load i8, ptr %arrayidx5.12, align 1, !dbg !3627
  %arrayidx6.12 = getelementptr inbounds nuw i8, ptr %sk, i32 44, !dbg !3631
  store i8 %44, ptr %arrayidx6.12, align 1, !dbg !3630
    #dbg_value(i32 13, !3620, !DIExpression(), !3613)
  %arrayidx5.13 = getelementptr inbounds nuw i8, ptr %key, i32 13, !dbg !3627
  %45 = load i8, ptr %arrayidx5.13, align 1, !dbg !3627
  %arrayidx6.13 = getelementptr inbounds nuw i8, ptr %sk, i32 45, !dbg !3631
  store i8 %45, ptr %arrayidx6.13, align 1, !dbg !3630
    #dbg_value(i32 14, !3620, !DIExpression(), !3613)
  %arrayidx5.14 = getelementptr inbounds nuw i8, ptr %key, i32 14, !dbg !3627
  %46 = load i8, ptr %arrayidx5.14, align 1, !dbg !3627
  %arrayidx6.14 = getelementptr inbounds nuw i8, ptr %sk, i32 46, !dbg !3631
  store i8 %46, ptr %arrayidx6.14, align 1, !dbg !3630
    #dbg_value(i32 15, !3620, !DIExpression(), !3613)
  %arrayidx5.15 = getelementptr inbounds nuw i8, ptr %key, i32 15, !dbg !3627
  %47 = load i8, ptr %arrayidx5.15, align 1, !dbg !3627
  %arrayidx6.15 = getelementptr inbounds nuw i8, ptr %sk, i32 47, !dbg !3631
  store i8 %47, ptr %arrayidx6.15, align 1, !dbg !3630
    #dbg_value(i32 16, !3620, !DIExpression(), !3613)
  %arrayidx5.16 = getelementptr inbounds nuw i8, ptr %key, i32 16, !dbg !3627
  %48 = load i8, ptr %arrayidx5.16, align 1, !dbg !3627
  %arrayidx6.16 = getelementptr inbounds nuw i8, ptr %sk, i32 48, !dbg !3631
  store i8 %48, ptr %arrayidx6.16, align 1, !dbg !3630
    #dbg_value(i32 17, !3620, !DIExpression(), !3613)
  %arrayidx5.17 = getelementptr inbounds nuw i8, ptr %key, i32 17, !dbg !3627
  %49 = load i8, ptr %arrayidx5.17, align 1, !dbg !3627
  %arrayidx6.17 = getelementptr inbounds nuw i8, ptr %sk, i32 49, !dbg !3631
  store i8 %49, ptr %arrayidx6.17, align 1, !dbg !3630
    #dbg_value(i32 18, !3620, !DIExpression(), !3613)
  %arrayidx5.18 = getelementptr inbounds nuw i8, ptr %key, i32 18, !dbg !3627
  %50 = load i8, ptr %arrayidx5.18, align 1, !dbg !3627
  %arrayidx6.18 = getelementptr inbounds nuw i8, ptr %sk, i32 50, !dbg !3631
  store i8 %50, ptr %arrayidx6.18, align 1, !dbg !3630
    #dbg_value(i32 19, !3620, !DIExpression(), !3613)
  %arrayidx5.19 = getelementptr inbounds nuw i8, ptr %key, i32 19, !dbg !3627
  %51 = load i8, ptr %arrayidx5.19, align 1, !dbg !3627
  %arrayidx6.19 = getelementptr inbounds nuw i8, ptr %sk, i32 51, !dbg !3631
  store i8 %51, ptr %arrayidx6.19, align 1, !dbg !3630
    #dbg_value(i32 20, !3620, !DIExpression(), !3613)
  %arrayidx5.20 = getelementptr inbounds nuw i8, ptr %key, i32 20, !dbg !3627
  %52 = load i8, ptr %arrayidx5.20, align 1, !dbg !3627
  %arrayidx6.20 = getelementptr inbounds nuw i8, ptr %sk, i32 52, !dbg !3631
  store i8 %52, ptr %arrayidx6.20, align 1, !dbg !3630
    #dbg_value(i32 21, !3620, !DIExpression(), !3613)
  %arrayidx5.21 = getelementptr inbounds nuw i8, ptr %key, i32 21, !dbg !3627
  %53 = load i8, ptr %arrayidx5.21, align 1, !dbg !3627
  %arrayidx6.21 = getelementptr inbounds nuw i8, ptr %sk, i32 53, !dbg !3631
  store i8 %53, ptr %arrayidx6.21, align 1, !dbg !3630
    #dbg_value(i32 22, !3620, !DIExpression(), !3613)
  %arrayidx5.22 = getelementptr inbounds nuw i8, ptr %key, i32 22, !dbg !3627
  %54 = load i8, ptr %arrayidx5.22, align 1, !dbg !3627
  %arrayidx6.22 = getelementptr inbounds nuw i8, ptr %sk, i32 54, !dbg !3631
  store i8 %54, ptr %arrayidx6.22, align 1, !dbg !3630
    #dbg_value(i32 23, !3620, !DIExpression(), !3613)
  %arrayidx5.23 = getelementptr inbounds nuw i8, ptr %key, i32 23, !dbg !3627
  %55 = load i8, ptr %arrayidx5.23, align 1, !dbg !3627
  %arrayidx6.23 = getelementptr inbounds nuw i8, ptr %sk, i32 55, !dbg !3631
  store i8 %55, ptr %arrayidx6.23, align 1, !dbg !3630
    #dbg_value(i32 24, !3620, !DIExpression(), !3613)
  %arrayidx5.24 = getelementptr inbounds nuw i8, ptr %key, i32 24, !dbg !3627
  %56 = load i8, ptr %arrayidx5.24, align 1, !dbg !3627
  %arrayidx6.24 = getelementptr inbounds nuw i8, ptr %sk, i32 56, !dbg !3631
  store i8 %56, ptr %arrayidx6.24, align 1, !dbg !3630
    #dbg_value(i32 25, !3620, !DIExpression(), !3613)
  %arrayidx5.25 = getelementptr inbounds nuw i8, ptr %key, i32 25, !dbg !3627
  %57 = load i8, ptr %arrayidx5.25, align 1, !dbg !3627
  %arrayidx6.25 = getelementptr inbounds nuw i8, ptr %sk, i32 57, !dbg !3631
  store i8 %57, ptr %arrayidx6.25, align 1, !dbg !3630
    #dbg_value(i32 26, !3620, !DIExpression(), !3613)
  %arrayidx5.26 = getelementptr inbounds nuw i8, ptr %key, i32 26, !dbg !3627
  %58 = load i8, ptr %arrayidx5.26, align 1, !dbg !3627
  %arrayidx6.26 = getelementptr inbounds nuw i8, ptr %sk, i32 58, !dbg !3631
  store i8 %58, ptr %arrayidx6.26, align 1, !dbg !3630
    #dbg_value(i32 27, !3620, !DIExpression(), !3613)
  %arrayidx5.27 = getelementptr inbounds nuw i8, ptr %key, i32 27, !dbg !3627
  %59 = load i8, ptr %arrayidx5.27, align 1, !dbg !3627
  %arrayidx6.27 = getelementptr inbounds nuw i8, ptr %sk, i32 59, !dbg !3631
  store i8 %59, ptr %arrayidx6.27, align 1, !dbg !3630
    #dbg_value(i32 28, !3620, !DIExpression(), !3613)
  %arrayidx5.28 = getelementptr inbounds nuw i8, ptr %key, i32 28, !dbg !3627
  %60 = load i8, ptr %arrayidx5.28, align 1, !dbg !3627
  %arrayidx6.28 = getelementptr inbounds nuw i8, ptr %sk, i32 60, !dbg !3631
  store i8 %60, ptr %arrayidx6.28, align 1, !dbg !3630
    #dbg_value(i32 29, !3620, !DIExpression(), !3613)
  %arrayidx5.29 = getelementptr inbounds nuw i8, ptr %key, i32 29, !dbg !3627
  %61 = load i8, ptr %arrayidx5.29, align 1, !dbg !3627
  %arrayidx6.29 = getelementptr inbounds nuw i8, ptr %sk, i32 61, !dbg !3631
  store i8 %61, ptr %arrayidx6.29, align 1, !dbg !3630
    #dbg_value(i32 30, !3620, !DIExpression(), !3613)
  %arrayidx5.30 = getelementptr inbounds nuw i8, ptr %key, i32 30, !dbg !3627
  %62 = load i8, ptr %arrayidx5.30, align 1, !dbg !3627
  %arrayidx6.30 = getelementptr inbounds nuw i8, ptr %sk, i32 62, !dbg !3631
  store i8 %62, ptr %arrayidx6.30, align 1, !dbg !3630
    #dbg_value(i32 31, !3620, !DIExpression(), !3613)
  %arrayidx5.31 = getelementptr inbounds nuw i8, ptr %key, i32 31, !dbg !3627
  %63 = load i8, ptr %arrayidx5.31, align 1, !dbg !3627
  %arrayidx6.31 = getelementptr inbounds nuw i8, ptr %sk, i32 63, !dbg !3631
  store i8 %63, ptr %arrayidx6.31, align 1, !dbg !3630
    #dbg_value(i32 32, !3620, !DIExpression(), !3613)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sk, i32 64, !dbg !3632
    #dbg_value(ptr %add.ptr10, !3612, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
  %sk57 = ptrtoint ptr %sk to i32, !dbg !3621
  %tr58 = ptrtoint ptr %tr to i32, !dbg !3621
  %64 = add i32 %sk57, 64, !dbg !3633
  %65 = sub i32 %64, %tr58, !dbg !3633
  %diff.check = icmp ult i32 %65, 4, !dbg !3633
  br i1 %diff.check, label %for.body13, label %vector.body, !dbg !3633

vector.body:                                      ; preds = %entry
  %wide.load = load <4 x i8>, ptr %tr, align 1, !dbg !3635
  store <4 x i8> %wide.load, ptr %add.ptr10, align 1, !dbg !3637
  %66 = getelementptr inbounds nuw i8, ptr %tr, i32 4, !dbg !3635
  %wide.load.1 = load <4 x i8>, ptr %66, align 1, !dbg !3635
  %67 = getelementptr inbounds nuw i8, ptr %sk, i32 68, !dbg !3638
  store <4 x i8> %wide.load.1, ptr %67, align 1, !dbg !3637
  %68 = getelementptr inbounds nuw i8, ptr %tr, i32 8, !dbg !3635
  %wide.load.2 = load <4 x i8>, ptr %68, align 1, !dbg !3635
  %69 = getelementptr inbounds nuw i8, ptr %sk, i32 72, !dbg !3638
  store <4 x i8> %wide.load.2, ptr %69, align 1, !dbg !3637
  %70 = getelementptr inbounds nuw i8, ptr %tr, i32 12, !dbg !3635
  %wide.load.3 = load <4 x i8>, ptr %70, align 1, !dbg !3635
  %71 = getelementptr inbounds nuw i8, ptr %sk, i32 76, !dbg !3638
  store <4 x i8> %wide.load.3, ptr %71, align 1, !dbg !3637
  %72 = getelementptr inbounds nuw i8, ptr %tr, i32 16, !dbg !3635
  %wide.load.4 = load <4 x i8>, ptr %72, align 1, !dbg !3635
  %73 = getelementptr inbounds nuw i8, ptr %sk, i32 80, !dbg !3638
  store <4 x i8> %wide.load.4, ptr %73, align 1, !dbg !3637
  %74 = getelementptr inbounds nuw i8, ptr %tr, i32 20, !dbg !3635
  %wide.load.5 = load <4 x i8>, ptr %74, align 1, !dbg !3635
  %75 = getelementptr inbounds nuw i8, ptr %sk, i32 84, !dbg !3638
  store <4 x i8> %wide.load.5, ptr %75, align 1, !dbg !3637
  %76 = getelementptr inbounds nuw i8, ptr %tr, i32 24, !dbg !3635
  %wide.load.6 = load <4 x i8>, ptr %76, align 1, !dbg !3635
  %77 = getelementptr inbounds nuw i8, ptr %sk, i32 88, !dbg !3638
  store <4 x i8> %wide.load.6, ptr %77, align 1, !dbg !3637
  %78 = getelementptr inbounds nuw i8, ptr %tr, i32 28, !dbg !3635
  %wide.load.7 = load <4 x i8>, ptr %78, align 1, !dbg !3635
  %79 = getelementptr inbounds nuw i8, ptr %sk, i32 92, !dbg !3638
  store <4 x i8> %wide.load.7, ptr %79, align 1, !dbg !3637
  %80 = getelementptr inbounds nuw i8, ptr %tr, i32 32, !dbg !3635
  %wide.load.8 = load <4 x i8>, ptr %80, align 1, !dbg !3635
  %81 = getelementptr inbounds nuw i8, ptr %sk, i32 96, !dbg !3638
  store <4 x i8> %wide.load.8, ptr %81, align 1, !dbg !3637
  %82 = getelementptr inbounds nuw i8, ptr %tr, i32 36, !dbg !3635
  %wide.load.9 = load <4 x i8>, ptr %82, align 1, !dbg !3635
  %83 = getelementptr inbounds nuw i8, ptr %sk, i32 100, !dbg !3638
  store <4 x i8> %wide.load.9, ptr %83, align 1, !dbg !3637
  %84 = getelementptr inbounds nuw i8, ptr %tr, i32 40, !dbg !3635
  %wide.load.10 = load <4 x i8>, ptr %84, align 1, !dbg !3635
  %85 = getelementptr inbounds nuw i8, ptr %sk, i32 104, !dbg !3638
  store <4 x i8> %wide.load.10, ptr %85, align 1, !dbg !3637
  %86 = getelementptr inbounds nuw i8, ptr %tr, i32 44, !dbg !3635
  %wide.load.11 = load <4 x i8>, ptr %86, align 1, !dbg !3635
  %87 = getelementptr inbounds nuw i8, ptr %sk, i32 108, !dbg !3638
  store <4 x i8> %wide.load.11, ptr %87, align 1, !dbg !3637
  %88 = getelementptr inbounds nuw i8, ptr %tr, i32 48, !dbg !3635
  %wide.load.12 = load <4 x i8>, ptr %88, align 1, !dbg !3635
  %89 = getelementptr inbounds nuw i8, ptr %sk, i32 112, !dbg !3638
  store <4 x i8> %wide.load.12, ptr %89, align 1, !dbg !3637
  %90 = getelementptr inbounds nuw i8, ptr %tr, i32 52, !dbg !3635
  %wide.load.13 = load <4 x i8>, ptr %90, align 1, !dbg !3635
  %91 = getelementptr inbounds nuw i8, ptr %sk, i32 116, !dbg !3638
  store <4 x i8> %wide.load.13, ptr %91, align 1, !dbg !3637
  %92 = getelementptr inbounds nuw i8, ptr %tr, i32 56, !dbg !3635
  %wide.load.14 = load <4 x i8>, ptr %92, align 1, !dbg !3635
  %93 = getelementptr inbounds nuw i8, ptr %sk, i32 120, !dbg !3638
  store <4 x i8> %wide.load.14, ptr %93, align 1, !dbg !3637
  %94 = getelementptr inbounds nuw i8, ptr %tr, i32 60, !dbg !3635
  %wide.load.15 = load <4 x i8>, ptr %94, align 1, !dbg !3635
  %95 = getelementptr inbounds nuw i8, ptr %sk, i32 124, !dbg !3638
  store <4 x i8> %wide.load.15, ptr %95, align 1, !dbg !3637
  br label %for.end18, !dbg !3639

for.body13:                                       ; preds = %entry, %for.body13
  %i.250 = phi i32 [ %inc17, %for.body13 ], [ 0, %entry ]
    #dbg_value(i32 %i.250, !3620, !DIExpression(), !3613)
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %tr, i32 %i.250, !dbg !3635
  %96 = load i8, ptr %arrayidx14, align 1, !dbg !3635
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %i.250, !dbg !3638
  store i8 %96, ptr %arrayidx15, align 1, !dbg !3637
  %inc17 = add nuw nsw i32 %i.250, 1, !dbg !3640
    #dbg_value(i32 %inc17, !3620, !DIExpression(), !3613)
  %exitcond.not = icmp eq i32 %inc17, 64, !dbg !3641
  br i1 %exitcond.not, label %for.end18, label %for.body13, !dbg !3633, !llvm.loop !3642

for.end18:                                        ; preds = %for.body13, %vector.body
  %add.ptr19 = getelementptr inbounds nuw i8, ptr %sk, i32 128, !dbg !3639
    #dbg_value(ptr %add.ptr19, !3612, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
    #dbg_value(ptr %add.ptr19, !2060, !DIExpression(), !3644)
    #dbg_value(!DIArgList(ptr %s1, i32 0), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3644)
    #dbg_value(i32 0, !2063, !DIExpression(), !3644)
  br label %for.body.i, !dbg !3648

for.body.i:                                       ; preds = %for.body.i, %for.end18
  %i.06.i = phi i32 [ 0, %for.end18 ], [ %inc.i, %for.body.i ]
    #dbg_value(i32 %i.06.i, !2063, !DIExpression(), !3644)
  %mul.i = shl nuw nsw i32 %i.06.i, 1, !dbg !3649
  %arrayidx.i = getelementptr inbounds nuw [5 x [256 x i32]], ptr %s1, i32 0, i32 0, i32 %mul.i, !dbg !3650
  %97 = load i32, ptr %arrayidx.i, align 4, !dbg !3650
  %conv.i = sub i32 4, %97, !dbg !3651
    #dbg_value(!DIArgList(i8 4, i32 %97), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3644)
  %add3.i = or disjoint i32 %mul.i, 1, !dbg !3652
  %arrayidx4.i = getelementptr inbounds nuw [5 x [256 x i32]], ptr %s1, i32 0, i32 0, i32 %add3.i, !dbg !3653
  %98 = load i32, ptr %arrayidx4.i, align 4, !dbg !3653
    #dbg_value(!DIArgList(i8 4, i32 %98), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3644)
  %99 = shl i32 %98, 4, !dbg !3654
  %conv11.i = sub i32 64, %99, !dbg !3654
  %or.i = or i32 %conv11.i, %conv.i, !dbg !3655
  %conv12.i = trunc i32 %or.i to i8, !dbg !3656
  %arrayidx13.i = getelementptr inbounds nuw i8, ptr %add.ptr19, i32 %i.06.i, !dbg !3657
  store i8 %conv12.i, ptr %arrayidx13.i, align 1, !dbg !3658
  %inc.i = add nuw nsw i32 %i.06.i, 1, !dbg !3659
    #dbg_value(i32 %inc.i, !2063, !DIExpression(), !3644)
  %exitcond.not.i = icmp eq i32 %inc.i, 128, !dbg !3660
  br i1 %exitcond.not.i, label %pqcrystals_dilithium3_ref_polyeta_pack.exit, label %for.body.i, !dbg !3648, !llvm.loop !3661

pqcrystals_dilithium3_ref_polyeta_pack.exit:      ; preds = %for.body.i
    #dbg_value(i32 1, !3620, !DIExpression(), !3613)
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr %sk, i32 256, !dbg !3663
    #dbg_value(ptr %add.ptr23.1, !2060, !DIExpression(), !3644)
    #dbg_value(!DIArgList(ptr %s1, i32 1), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3644)
    #dbg_value(i32 0, !2063, !DIExpression(), !3644)
  br label %for.body.i.1, !dbg !3648

for.body.i.1:                                     ; preds = %for.body.i.1, %pqcrystals_dilithium3_ref_polyeta_pack.exit
  %i.06.i.1 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyeta_pack.exit ], [ %inc.i.1, %for.body.i.1 ]
    #dbg_value(i32 %i.06.i.1, !2063, !DIExpression(), !3644)
  %mul.i.1 = shl nuw nsw i32 %i.06.i.1, 1, !dbg !3649
  %arrayidx.i.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %s1, i32 0, i32 1, i32 %mul.i.1, !dbg !3650
  %100 = load i32, ptr %arrayidx.i.1, align 4, !dbg !3650
  %conv.i.1 = sub i32 4, %100, !dbg !3651
    #dbg_value(!DIArgList(i8 4, i32 %100), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3644)
  %add3.i.1 = or disjoint i32 %mul.i.1, 1, !dbg !3652
  %arrayidx4.i.1 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %s1, i32 0, i32 1, i32 %add3.i.1, !dbg !3653
  %101 = load i32, ptr %arrayidx4.i.1, align 4, !dbg !3653
    #dbg_value(!DIArgList(i8 4, i32 %101), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3644)
  %102 = shl i32 %101, 4, !dbg !3654
  %conv11.i.1 = sub i32 64, %102, !dbg !3654
  %or.i.1 = or i32 %conv11.i.1, %conv.i.1, !dbg !3655
  %conv12.i.1 = trunc i32 %or.i.1 to i8, !dbg !3656
  %arrayidx13.i.1 = getelementptr inbounds nuw i8, ptr %add.ptr23.1, i32 %i.06.i.1, !dbg !3657
  store i8 %conv12.i.1, ptr %arrayidx13.i.1, align 1, !dbg !3658
  %inc.i.1 = add nuw nsw i32 %i.06.i.1, 1, !dbg !3659
    #dbg_value(i32 %inc.i.1, !2063, !DIExpression(), !3644)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 128, !dbg !3660
  br i1 %exitcond.not.i.1, label %pqcrystals_dilithium3_ref_polyeta_pack.exit.1, label %for.body.i.1, !dbg !3648, !llvm.loop !3661

pqcrystals_dilithium3_ref_polyeta_pack.exit.1:    ; preds = %for.body.i.1
    #dbg_value(i32 2, !3620, !DIExpression(), !3613)
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr %sk, i32 384, !dbg !3663
    #dbg_value(ptr %add.ptr23.2, !2060, !DIExpression(), !3644)
    #dbg_value(!DIArgList(ptr %s1, i32 2), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3644)
    #dbg_value(i32 0, !2063, !DIExpression(), !3644)
  br label %for.body.i.2, !dbg !3648

for.body.i.2:                                     ; preds = %for.body.i.2, %pqcrystals_dilithium3_ref_polyeta_pack.exit.1
  %i.06.i.2 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyeta_pack.exit.1 ], [ %inc.i.2, %for.body.i.2 ]
    #dbg_value(i32 %i.06.i.2, !2063, !DIExpression(), !3644)
  %mul.i.2 = shl nuw nsw i32 %i.06.i.2, 1, !dbg !3649
  %arrayidx.i.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %s1, i32 0, i32 2, i32 %mul.i.2, !dbg !3650
  %103 = load i32, ptr %arrayidx.i.2, align 4, !dbg !3650
  %conv.i.2 = sub i32 4, %103, !dbg !3651
    #dbg_value(!DIArgList(i8 4, i32 %103), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3644)
  %add3.i.2 = or disjoint i32 %mul.i.2, 1, !dbg !3652
  %arrayidx4.i.2 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %s1, i32 0, i32 2, i32 %add3.i.2, !dbg !3653
  %104 = load i32, ptr %arrayidx4.i.2, align 4, !dbg !3653
    #dbg_value(!DIArgList(i8 4, i32 %104), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3644)
  %105 = shl i32 %104, 4, !dbg !3654
  %conv11.i.2 = sub i32 64, %105, !dbg !3654
  %or.i.2 = or i32 %conv11.i.2, %conv.i.2, !dbg !3655
  %conv12.i.2 = trunc i32 %or.i.2 to i8, !dbg !3656
  %arrayidx13.i.2 = getelementptr inbounds nuw i8, ptr %add.ptr23.2, i32 %i.06.i.2, !dbg !3657
  store i8 %conv12.i.2, ptr %arrayidx13.i.2, align 1, !dbg !3658
  %inc.i.2 = add nuw nsw i32 %i.06.i.2, 1, !dbg !3659
    #dbg_value(i32 %inc.i.2, !2063, !DIExpression(), !3644)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 128, !dbg !3660
  br i1 %exitcond.not.i.2, label %pqcrystals_dilithium3_ref_polyeta_pack.exit.2, label %for.body.i.2, !dbg !3648, !llvm.loop !3661

pqcrystals_dilithium3_ref_polyeta_pack.exit.2:    ; preds = %for.body.i.2
    #dbg_value(i32 3, !3620, !DIExpression(), !3613)
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr %sk, i32 512, !dbg !3663
    #dbg_value(ptr %add.ptr23.3, !2060, !DIExpression(), !3644)
    #dbg_value(!DIArgList(ptr %s1, i32 3), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3644)
    #dbg_value(i32 0, !2063, !DIExpression(), !3644)
  br label %for.body.i.3, !dbg !3648

for.body.i.3:                                     ; preds = %for.body.i.3, %pqcrystals_dilithium3_ref_polyeta_pack.exit.2
  %i.06.i.3 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyeta_pack.exit.2 ], [ %inc.i.3, %for.body.i.3 ]
    #dbg_value(i32 %i.06.i.3, !2063, !DIExpression(), !3644)
  %mul.i.3 = shl nuw nsw i32 %i.06.i.3, 1, !dbg !3649
  %arrayidx.i.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %s1, i32 0, i32 3, i32 %mul.i.3, !dbg !3650
  %106 = load i32, ptr %arrayidx.i.3, align 4, !dbg !3650
  %conv.i.3 = sub i32 4, %106, !dbg !3651
    #dbg_value(!DIArgList(i8 4, i32 %106), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3644)
  %add3.i.3 = or disjoint i32 %mul.i.3, 1, !dbg !3652
  %arrayidx4.i.3 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %s1, i32 0, i32 3, i32 %add3.i.3, !dbg !3653
  %107 = load i32, ptr %arrayidx4.i.3, align 4, !dbg !3653
    #dbg_value(!DIArgList(i8 4, i32 %107), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3644)
  %108 = shl i32 %107, 4, !dbg !3654
  %conv11.i.3 = sub i32 64, %108, !dbg !3654
  %or.i.3 = or i32 %conv11.i.3, %conv.i.3, !dbg !3655
  %conv12.i.3 = trunc i32 %or.i.3 to i8, !dbg !3656
  %arrayidx13.i.3 = getelementptr inbounds nuw i8, ptr %add.ptr23.3, i32 %i.06.i.3, !dbg !3657
  store i8 %conv12.i.3, ptr %arrayidx13.i.3, align 1, !dbg !3658
  %inc.i.3 = add nuw nsw i32 %i.06.i.3, 1, !dbg !3659
    #dbg_value(i32 %inc.i.3, !2063, !DIExpression(), !3644)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 128, !dbg !3660
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium3_ref_polyeta_pack.exit.3, label %for.body.i.3, !dbg !3648, !llvm.loop !3661

pqcrystals_dilithium3_ref_polyeta_pack.exit.3:    ; preds = %for.body.i.3
    #dbg_value(i32 4, !3620, !DIExpression(), !3613)
  %add.ptr23.4 = getelementptr inbounds nuw i8, ptr %sk, i32 640, !dbg !3663
    #dbg_value(ptr %add.ptr23.4, !2060, !DIExpression(), !3644)
    #dbg_value(!DIArgList(ptr %s1, i32 4), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3644)
    #dbg_value(i32 0, !2063, !DIExpression(), !3644)
  br label %for.body.i.4, !dbg !3648

for.body.i.4:                                     ; preds = %for.body.i.4, %pqcrystals_dilithium3_ref_polyeta_pack.exit.3
  %i.06.i.4 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyeta_pack.exit.3 ], [ %inc.i.4, %for.body.i.4 ]
    #dbg_value(i32 %i.06.i.4, !2063, !DIExpression(), !3644)
  %mul.i.4 = shl nuw nsw i32 %i.06.i.4, 1, !dbg !3649
  %arrayidx.i.4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %s1, i32 0, i32 4, i32 %mul.i.4, !dbg !3650
  %109 = load i32, ptr %arrayidx.i.4, align 4, !dbg !3650
  %conv.i.4 = sub i32 4, %109, !dbg !3651
    #dbg_value(!DIArgList(i8 4, i32 %109), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3644)
  %add3.i.4 = or disjoint i32 %mul.i.4, 1, !dbg !3652
  %arrayidx4.i.4 = getelementptr inbounds nuw [5 x [256 x i32]], ptr %s1, i32 0, i32 4, i32 %add3.i.4, !dbg !3653
  %110 = load i32, ptr %arrayidx4.i.4, align 4, !dbg !3653
    #dbg_value(!DIArgList(i8 4, i32 %110), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3644)
  %111 = shl i32 %110, 4, !dbg !3654
  %conv11.i.4 = sub i32 64, %111, !dbg !3654
  %or.i.4 = or i32 %conv11.i.4, %conv.i.4, !dbg !3655
  %conv12.i.4 = trunc i32 %or.i.4 to i8, !dbg !3656
  %arrayidx13.i.4 = getelementptr inbounds nuw i8, ptr %add.ptr23.4, i32 %i.06.i.4, !dbg !3657
  store i8 %conv12.i.4, ptr %arrayidx13.i.4, align 1, !dbg !3658
  %inc.i.4 = add nuw nsw i32 %i.06.i.4, 1, !dbg !3659
    #dbg_value(i32 %inc.i.4, !2063, !DIExpression(), !3644)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 128, !dbg !3660
  br i1 %exitcond.not.i.4, label %pqcrystals_dilithium3_ref_polyeta_pack.exit.4, label %for.body.i.4, !dbg !3648, !llvm.loop !3661

pqcrystals_dilithium3_ref_polyeta_pack.exit.4:    ; preds = %for.body.i.4
    #dbg_value(i32 5, !3620, !DIExpression(), !3613)
  %add.ptr28 = getelementptr inbounds nuw i8, ptr %sk, i32 768, !dbg !3664
    #dbg_value(ptr %add.ptr28, !3612, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
    #dbg_value(ptr %add.ptr28, !2060, !DIExpression(), !3665)
    #dbg_value(!DIArgList(ptr %s2, i32 0), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3665)
    #dbg_value(i32 0, !2063, !DIExpression(), !3665)
  br label %for.body.i34, !dbg !3669

for.body.i34:                                     ; preds = %for.body.i34, %pqcrystals_dilithium3_ref_polyeta_pack.exit.4
  %i.06.i35 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyeta_pack.exit.4 ], [ %inc.i45, %for.body.i34 ]
    #dbg_value(i32 %i.06.i35, !2063, !DIExpression(), !3665)
  %mul.i36 = shl nuw nsw i32 %i.06.i35, 1, !dbg !3670
  %arrayidx.i37 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 0, i32 %mul.i36, !dbg !3671
  %112 = load i32, ptr %arrayidx.i37, align 4, !dbg !3671
  %conv.i38 = sub i32 4, %112, !dbg !3672
    #dbg_value(!DIArgList(i8 4, i32 %112), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3665)
  %add3.i39 = or disjoint i32 %mul.i36, 1, !dbg !3673
  %arrayidx4.i40 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 0, i32 %add3.i39, !dbg !3674
  %113 = load i32, ptr %arrayidx4.i40, align 4, !dbg !3674
    #dbg_value(!DIArgList(i8 4, i32 %113), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3665)
  %114 = shl i32 %113, 4, !dbg !3675
  %conv11.i41 = sub i32 64, %114, !dbg !3675
  %or.i42 = or i32 %conv11.i41, %conv.i38, !dbg !3676
  %conv12.i43 = trunc i32 %or.i42 to i8, !dbg !3677
  %arrayidx13.i44 = getelementptr inbounds nuw i8, ptr %add.ptr28, i32 %i.06.i35, !dbg !3678
  store i8 %conv12.i43, ptr %arrayidx13.i44, align 1, !dbg !3679
  %inc.i45 = add nuw nsw i32 %i.06.i35, 1, !dbg !3680
    #dbg_value(i32 %inc.i45, !2063, !DIExpression(), !3665)
  %exitcond.not.i46 = icmp eq i32 %inc.i45, 128, !dbg !3681
  br i1 %exitcond.not.i46, label %pqcrystals_dilithium3_ref_polyeta_pack.exit47, label %for.body.i34, !dbg !3669, !llvm.loop !3682

pqcrystals_dilithium3_ref_polyeta_pack.exit47:    ; preds = %for.body.i34
    #dbg_value(i32 1, !3620, !DIExpression(), !3613)
  %add.ptr33.1 = getelementptr inbounds nuw i8, ptr %sk, i32 896, !dbg !3684
    #dbg_value(ptr %add.ptr33.1, !2060, !DIExpression(), !3665)
    #dbg_value(!DIArgList(ptr %s2, i32 1), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3665)
    #dbg_value(i32 0, !2063, !DIExpression(), !3665)
  br label %for.body.i34.1, !dbg !3669

for.body.i34.1:                                   ; preds = %for.body.i34.1, %pqcrystals_dilithium3_ref_polyeta_pack.exit47
  %i.06.i35.1 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyeta_pack.exit47 ], [ %inc.i45.1, %for.body.i34.1 ]
    #dbg_value(i32 %i.06.i35.1, !2063, !DIExpression(), !3665)
  %mul.i36.1 = shl nuw nsw i32 %i.06.i35.1, 1, !dbg !3670
  %arrayidx.i37.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 1, i32 %mul.i36.1, !dbg !3671
  %115 = load i32, ptr %arrayidx.i37.1, align 4, !dbg !3671
  %conv.i38.1 = sub i32 4, %115, !dbg !3672
    #dbg_value(!DIArgList(i8 4, i32 %115), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3665)
  %add3.i39.1 = or disjoint i32 %mul.i36.1, 1, !dbg !3673
  %arrayidx4.i40.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 1, i32 %add3.i39.1, !dbg !3674
  %116 = load i32, ptr %arrayidx4.i40.1, align 4, !dbg !3674
    #dbg_value(!DIArgList(i8 4, i32 %116), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3665)
  %117 = shl i32 %116, 4, !dbg !3675
  %conv11.i41.1 = sub i32 64, %117, !dbg !3675
  %or.i42.1 = or i32 %conv11.i41.1, %conv.i38.1, !dbg !3676
  %conv12.i43.1 = trunc i32 %or.i42.1 to i8, !dbg !3677
  %arrayidx13.i44.1 = getelementptr inbounds nuw i8, ptr %add.ptr33.1, i32 %i.06.i35.1, !dbg !3678
  store i8 %conv12.i43.1, ptr %arrayidx13.i44.1, align 1, !dbg !3679
  %inc.i45.1 = add nuw nsw i32 %i.06.i35.1, 1, !dbg !3680
    #dbg_value(i32 %inc.i45.1, !2063, !DIExpression(), !3665)
  %exitcond.not.i46.1 = icmp eq i32 %inc.i45.1, 128, !dbg !3681
  br i1 %exitcond.not.i46.1, label %pqcrystals_dilithium3_ref_polyeta_pack.exit47.1, label %for.body.i34.1, !dbg !3669, !llvm.loop !3682

pqcrystals_dilithium3_ref_polyeta_pack.exit47.1:  ; preds = %for.body.i34.1
    #dbg_value(i32 2, !3620, !DIExpression(), !3613)
  %add.ptr33.2 = getelementptr inbounds nuw i8, ptr %sk, i32 1024, !dbg !3684
    #dbg_value(ptr %add.ptr33.2, !2060, !DIExpression(), !3665)
    #dbg_value(!DIArgList(ptr %s2, i32 2), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3665)
    #dbg_value(i32 0, !2063, !DIExpression(), !3665)
  br label %for.body.i34.2, !dbg !3669

for.body.i34.2:                                   ; preds = %for.body.i34.2, %pqcrystals_dilithium3_ref_polyeta_pack.exit47.1
  %i.06.i35.2 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyeta_pack.exit47.1 ], [ %inc.i45.2, %for.body.i34.2 ]
    #dbg_value(i32 %i.06.i35.2, !2063, !DIExpression(), !3665)
  %mul.i36.2 = shl nuw nsw i32 %i.06.i35.2, 1, !dbg !3670
  %arrayidx.i37.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 2, i32 %mul.i36.2, !dbg !3671
  %118 = load i32, ptr %arrayidx.i37.2, align 4, !dbg !3671
  %conv.i38.2 = sub i32 4, %118, !dbg !3672
    #dbg_value(!DIArgList(i8 4, i32 %118), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3665)
  %add3.i39.2 = or disjoint i32 %mul.i36.2, 1, !dbg !3673
  %arrayidx4.i40.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 2, i32 %add3.i39.2, !dbg !3674
  %119 = load i32, ptr %arrayidx4.i40.2, align 4, !dbg !3674
    #dbg_value(!DIArgList(i8 4, i32 %119), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3665)
  %120 = shl i32 %119, 4, !dbg !3675
  %conv11.i41.2 = sub i32 64, %120, !dbg !3675
  %or.i42.2 = or i32 %conv11.i41.2, %conv.i38.2, !dbg !3676
  %conv12.i43.2 = trunc i32 %or.i42.2 to i8, !dbg !3677
  %arrayidx13.i44.2 = getelementptr inbounds nuw i8, ptr %add.ptr33.2, i32 %i.06.i35.2, !dbg !3678
  store i8 %conv12.i43.2, ptr %arrayidx13.i44.2, align 1, !dbg !3679
  %inc.i45.2 = add nuw nsw i32 %i.06.i35.2, 1, !dbg !3680
    #dbg_value(i32 %inc.i45.2, !2063, !DIExpression(), !3665)
  %exitcond.not.i46.2 = icmp eq i32 %inc.i45.2, 128, !dbg !3681
  br i1 %exitcond.not.i46.2, label %pqcrystals_dilithium3_ref_polyeta_pack.exit47.2, label %for.body.i34.2, !dbg !3669, !llvm.loop !3682

pqcrystals_dilithium3_ref_polyeta_pack.exit47.2:  ; preds = %for.body.i34.2
    #dbg_value(i32 3, !3620, !DIExpression(), !3613)
  %add.ptr33.3 = getelementptr inbounds nuw i8, ptr %sk, i32 1152, !dbg !3684
    #dbg_value(ptr %add.ptr33.3, !2060, !DIExpression(), !3665)
    #dbg_value(!DIArgList(ptr %s2, i32 3), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3665)
    #dbg_value(i32 0, !2063, !DIExpression(), !3665)
  br label %for.body.i34.3, !dbg !3669

for.body.i34.3:                                   ; preds = %for.body.i34.3, %pqcrystals_dilithium3_ref_polyeta_pack.exit47.2
  %i.06.i35.3 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyeta_pack.exit47.2 ], [ %inc.i45.3, %for.body.i34.3 ]
    #dbg_value(i32 %i.06.i35.3, !2063, !DIExpression(), !3665)
  %mul.i36.3 = shl nuw nsw i32 %i.06.i35.3, 1, !dbg !3670
  %arrayidx.i37.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 3, i32 %mul.i36.3, !dbg !3671
  %121 = load i32, ptr %arrayidx.i37.3, align 4, !dbg !3671
  %conv.i38.3 = sub i32 4, %121, !dbg !3672
    #dbg_value(!DIArgList(i8 4, i32 %121), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3665)
  %add3.i39.3 = or disjoint i32 %mul.i36.3, 1, !dbg !3673
  %arrayidx4.i40.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 3, i32 %add3.i39.3, !dbg !3674
  %122 = load i32, ptr %arrayidx4.i40.3, align 4, !dbg !3674
    #dbg_value(!DIArgList(i8 4, i32 %122), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3665)
  %123 = shl i32 %122, 4, !dbg !3675
  %conv11.i41.3 = sub i32 64, %123, !dbg !3675
  %or.i42.3 = or i32 %conv11.i41.3, %conv.i38.3, !dbg !3676
  %conv12.i43.3 = trunc i32 %or.i42.3 to i8, !dbg !3677
  %arrayidx13.i44.3 = getelementptr inbounds nuw i8, ptr %add.ptr33.3, i32 %i.06.i35.3, !dbg !3678
  store i8 %conv12.i43.3, ptr %arrayidx13.i44.3, align 1, !dbg !3679
  %inc.i45.3 = add nuw nsw i32 %i.06.i35.3, 1, !dbg !3680
    #dbg_value(i32 %inc.i45.3, !2063, !DIExpression(), !3665)
  %exitcond.not.i46.3 = icmp eq i32 %inc.i45.3, 128, !dbg !3681
  br i1 %exitcond.not.i46.3, label %pqcrystals_dilithium3_ref_polyeta_pack.exit47.3, label %for.body.i34.3, !dbg !3669, !llvm.loop !3682

pqcrystals_dilithium3_ref_polyeta_pack.exit47.3:  ; preds = %for.body.i34.3
    #dbg_value(i32 4, !3620, !DIExpression(), !3613)
  %add.ptr33.4 = getelementptr inbounds nuw i8, ptr %sk, i32 1280, !dbg !3684
    #dbg_value(ptr %add.ptr33.4, !2060, !DIExpression(), !3665)
    #dbg_value(!DIArgList(ptr %s2, i32 4), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3665)
    #dbg_value(i32 0, !2063, !DIExpression(), !3665)
  br label %for.body.i34.4, !dbg !3669

for.body.i34.4:                                   ; preds = %for.body.i34.4, %pqcrystals_dilithium3_ref_polyeta_pack.exit47.3
  %i.06.i35.4 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyeta_pack.exit47.3 ], [ %inc.i45.4, %for.body.i34.4 ]
    #dbg_value(i32 %i.06.i35.4, !2063, !DIExpression(), !3665)
  %mul.i36.4 = shl nuw nsw i32 %i.06.i35.4, 1, !dbg !3670
  %arrayidx.i37.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 4, i32 %mul.i36.4, !dbg !3671
  %124 = load i32, ptr %arrayidx.i37.4, align 4, !dbg !3671
  %conv.i38.4 = sub i32 4, %124, !dbg !3672
    #dbg_value(!DIArgList(i8 4, i32 %124), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3665)
  %add3.i39.4 = or disjoint i32 %mul.i36.4, 1, !dbg !3673
  %arrayidx4.i40.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 4, i32 %add3.i39.4, !dbg !3674
  %125 = load i32, ptr %arrayidx4.i40.4, align 4, !dbg !3674
    #dbg_value(!DIArgList(i8 4, i32 %125), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3665)
  %126 = shl i32 %125, 4, !dbg !3675
  %conv11.i41.4 = sub i32 64, %126, !dbg !3675
  %or.i42.4 = or i32 %conv11.i41.4, %conv.i38.4, !dbg !3676
  %conv12.i43.4 = trunc i32 %or.i42.4 to i8, !dbg !3677
  %arrayidx13.i44.4 = getelementptr inbounds nuw i8, ptr %add.ptr33.4, i32 %i.06.i35.4, !dbg !3678
  store i8 %conv12.i43.4, ptr %arrayidx13.i44.4, align 1, !dbg !3679
  %inc.i45.4 = add nuw nsw i32 %i.06.i35.4, 1, !dbg !3680
    #dbg_value(i32 %inc.i45.4, !2063, !DIExpression(), !3665)
  %exitcond.not.i46.4 = icmp eq i32 %inc.i45.4, 128, !dbg !3681
  br i1 %exitcond.not.i46.4, label %pqcrystals_dilithium3_ref_polyeta_pack.exit47.4, label %for.body.i34.4, !dbg !3669, !llvm.loop !3682

pqcrystals_dilithium3_ref_polyeta_pack.exit47.4:  ; preds = %for.body.i34.4
    #dbg_value(i32 5, !3620, !DIExpression(), !3613)
  %add.ptr33.5 = getelementptr inbounds nuw i8, ptr %sk, i32 1408, !dbg !3684
    #dbg_value(ptr %add.ptr33.5, !2060, !DIExpression(), !3665)
    #dbg_value(!DIArgList(ptr %s2, i32 5), !2062, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !3665)
    #dbg_value(i32 0, !2063, !DIExpression(), !3665)
  br label %for.body.i34.5, !dbg !3669

for.body.i34.5:                                   ; preds = %for.body.i34.5, %pqcrystals_dilithium3_ref_polyeta_pack.exit47.4
  %i.06.i35.5 = phi i32 [ 0, %pqcrystals_dilithium3_ref_polyeta_pack.exit47.4 ], [ %inc.i45.5, %for.body.i34.5 ]
    #dbg_value(i32 %i.06.i35.5, !2063, !DIExpression(), !3665)
  %mul.i36.5 = shl nuw nsw i32 %i.06.i35.5, 1, !dbg !3670
  %arrayidx.i37.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 5, i32 %mul.i36.5, !dbg !3671
  %127 = load i32, ptr %arrayidx.i37.5, align 4, !dbg !3671
  %conv.i38.5 = sub i32 4, %127, !dbg !3672
    #dbg_value(!DIArgList(i8 4, i32 %127), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !3665)
  %add3.i39.5 = or disjoint i32 %mul.i36.5, 1, !dbg !3673
  %arrayidx4.i40.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %s2, i32 0, i32 5, i32 %add3.i39.5, !dbg !3674
  %128 = load i32, ptr %arrayidx4.i40.5, align 4, !dbg !3674
    #dbg_value(!DIArgList(i8 4, i32 %128), !2071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !3665)
  %129 = shl i32 %128, 4, !dbg !3675
  %conv11.i41.5 = sub i32 64, %129, !dbg !3675
  %or.i42.5 = or i32 %conv11.i41.5, %conv.i38.5, !dbg !3676
  %conv12.i43.5 = trunc i32 %or.i42.5 to i8, !dbg !3677
  %arrayidx13.i44.5 = getelementptr inbounds nuw i8, ptr %add.ptr33.5, i32 %i.06.i35.5, !dbg !3678
  store i8 %conv12.i43.5, ptr %arrayidx13.i44.5, align 1, !dbg !3679
  %inc.i45.5 = add nuw nsw i32 %i.06.i35.5, 1, !dbg !3680
    #dbg_value(i32 %inc.i45.5, !2063, !DIExpression(), !3665)
  %exitcond.not.i46.5 = icmp eq i32 %inc.i45.5, 128, !dbg !3681
  br i1 %exitcond.not.i46.5, label %pqcrystals_dilithium3_ref_polyeta_pack.exit47.5, label %for.body.i34.5, !dbg !3669, !llvm.loop !3682

pqcrystals_dilithium3_ref_polyeta_pack.exit47.5:  ; preds = %for.body.i34.5
    #dbg_value(i32 6, !3620, !DIExpression(), !3613)
  %add.ptr38 = getelementptr inbounds nuw i8, ptr %sk, i32 1536, !dbg !3685
    #dbg_value(ptr %add.ptr38, !3612, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
    #dbg_value(i32 0, !3620, !DIExpression(), !3613)
  tail call void @pqcrystals_dilithium3_ref_polyt0_pack(ptr noundef nonnull %add.ptr38, ptr noundef %t0) #10, !dbg !3686
    #dbg_value(i32 1, !3620, !DIExpression(), !3613)
  %add.ptr43.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1952, !dbg !3689
  %arrayidx44.1 = getelementptr inbounds nuw i8, ptr %t0, i32 1024, !dbg !3690
  tail call void @pqcrystals_dilithium3_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.1, ptr noundef nonnull %arrayidx44.1) #10, !dbg !3686
    #dbg_value(i32 2, !3620, !DIExpression(), !3613)
  %add.ptr43.2 = getelementptr inbounds nuw i8, ptr %sk, i32 2368, !dbg !3689
  %arrayidx44.2 = getelementptr inbounds nuw i8, ptr %t0, i32 2048, !dbg !3690
  tail call void @pqcrystals_dilithium3_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.2, ptr noundef nonnull %arrayidx44.2) #10, !dbg !3686
    #dbg_value(i32 3, !3620, !DIExpression(), !3613)
  %add.ptr43.3 = getelementptr inbounds nuw i8, ptr %sk, i32 2784, !dbg !3689
  %arrayidx44.3 = getelementptr inbounds nuw i8, ptr %t0, i32 3072, !dbg !3690
  tail call void @pqcrystals_dilithium3_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.3, ptr noundef nonnull %arrayidx44.3) #10, !dbg !3686
    #dbg_value(i32 4, !3620, !DIExpression(), !3613)
  %add.ptr43.4 = getelementptr inbounds nuw i8, ptr %sk, i32 3200, !dbg !3689
  %arrayidx44.4 = getelementptr inbounds nuw i8, ptr %t0, i32 4096, !dbg !3690
  tail call void @pqcrystals_dilithium3_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.4, ptr noundef nonnull %arrayidx44.4) #10, !dbg !3686
    #dbg_value(i32 5, !3620, !DIExpression(), !3613)
  %add.ptr43.5 = getelementptr inbounds nuw i8, ptr %sk, i32 3616, !dbg !3689
  %arrayidx44.5 = getelementptr inbounds nuw i8, ptr %t0, i32 5120, !dbg !3690
  tail call void @pqcrystals_dilithium3_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.5, ptr noundef nonnull %arrayidx44.5) #10, !dbg !3686
    #dbg_value(i32 6, !3620, !DIExpression(), !3613)
  ret void, !dbg !3691
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_unpack_sk(ptr nocapture noundef writeonly initializes((0, 32)) %rho, ptr nocapture noundef writeonly %tr, ptr nocapture noundef writeonly initializes((0, 32)) %key, ptr nocapture noundef writeonly %t0, ptr nocapture noundef writeonly %s1, ptr nocapture noundef writeonly %s2, ptr nocapture noundef readonly %sk) local_unnamed_addr #2 !dbg !3692 {
entry:
    #dbg_value(ptr %rho, !3695, !DIExpression(), !3696)
    #dbg_value(ptr %tr, !3697, !DIExpression(), !3696)
    #dbg_value(ptr %key, !3698, !DIExpression(), !3696)
    #dbg_value(ptr %t0, !3699, !DIExpression(), !3696)
    #dbg_value(ptr %s1, !3700, !DIExpression(), !3696)
    #dbg_value(ptr %s2, !3701, !DIExpression(), !3696)
    #dbg_value(ptr %sk, !3702, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
  %0 = load i8, ptr %sk, align 1, !dbg !3704
  store i8 %0, ptr %rho, align 1, !dbg !3707
    #dbg_value(i32 1, !3703, !DIExpression(), !3696)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1, !dbg !3704
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3704
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3708
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3707
    #dbg_value(i32 2, !3703, !DIExpression(), !3696)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %sk, i32 2, !dbg !3704
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3704
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3708
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3707
    #dbg_value(i32 3, !3703, !DIExpression(), !3696)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %sk, i32 3, !dbg !3704
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3704
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3708
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3707
    #dbg_value(i32 4, !3703, !DIExpression(), !3696)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %sk, i32 4, !dbg !3704
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3704
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3708
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3707
    #dbg_value(i32 5, !3703, !DIExpression(), !3696)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %sk, i32 5, !dbg !3704
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3704
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3708
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3707
    #dbg_value(i32 6, !3703, !DIExpression(), !3696)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %sk, i32 6, !dbg !3704
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3704
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3708
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3707
    #dbg_value(i32 7, !3703, !DIExpression(), !3696)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %sk, i32 7, !dbg !3704
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3704
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3708
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3707
    #dbg_value(i32 8, !3703, !DIExpression(), !3696)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %sk, i32 8, !dbg !3704
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3704
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3708
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3707
    #dbg_value(i32 9, !3703, !DIExpression(), !3696)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %sk, i32 9, !dbg !3704
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3704
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3708
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3707
    #dbg_value(i32 10, !3703, !DIExpression(), !3696)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %sk, i32 10, !dbg !3704
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3704
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3708
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3707
    #dbg_value(i32 11, !3703, !DIExpression(), !3696)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %sk, i32 11, !dbg !3704
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3704
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3708
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3707
    #dbg_value(i32 12, !3703, !DIExpression(), !3696)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %sk, i32 12, !dbg !3704
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3704
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3708
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3707
    #dbg_value(i32 13, !3703, !DIExpression(), !3696)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %sk, i32 13, !dbg !3704
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3704
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3708
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3707
    #dbg_value(i32 14, !3703, !DIExpression(), !3696)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %sk, i32 14, !dbg !3704
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3704
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3708
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3707
    #dbg_value(i32 15, !3703, !DIExpression(), !3696)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %sk, i32 15, !dbg !3704
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3704
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3708
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3707
    #dbg_value(i32 16, !3703, !DIExpression(), !3696)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %sk, i32 16, !dbg !3704
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3704
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3708
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3707
    #dbg_value(i32 17, !3703, !DIExpression(), !3696)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %sk, i32 17, !dbg !3704
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3704
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3708
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3707
    #dbg_value(i32 18, !3703, !DIExpression(), !3696)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %sk, i32 18, !dbg !3704
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3704
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3708
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3707
    #dbg_value(i32 19, !3703, !DIExpression(), !3696)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %sk, i32 19, !dbg !3704
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3704
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3708
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3707
    #dbg_value(i32 20, !3703, !DIExpression(), !3696)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %sk, i32 20, !dbg !3704
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3704
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3708
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3707
    #dbg_value(i32 21, !3703, !DIExpression(), !3696)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %sk, i32 21, !dbg !3704
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3704
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3708
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3707
    #dbg_value(i32 22, !3703, !DIExpression(), !3696)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %sk, i32 22, !dbg !3704
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3704
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3708
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3707
    #dbg_value(i32 23, !3703, !DIExpression(), !3696)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %sk, i32 23, !dbg !3704
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3704
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3708
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3707
    #dbg_value(i32 24, !3703, !DIExpression(), !3696)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %sk, i32 24, !dbg !3704
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3704
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3708
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3707
    #dbg_value(i32 25, !3703, !DIExpression(), !3696)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %sk, i32 25, !dbg !3704
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3704
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3708
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3707
    #dbg_value(i32 26, !3703, !DIExpression(), !3696)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %sk, i32 26, !dbg !3704
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3704
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3708
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3707
    #dbg_value(i32 27, !3703, !DIExpression(), !3696)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %sk, i32 27, !dbg !3704
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3704
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3708
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3707
    #dbg_value(i32 28, !3703, !DIExpression(), !3696)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %sk, i32 28, !dbg !3704
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3704
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3708
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3707
    #dbg_value(i32 29, !3703, !DIExpression(), !3696)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %sk, i32 29, !dbg !3704
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3704
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3708
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3707
    #dbg_value(i32 30, !3703, !DIExpression(), !3696)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %sk, i32 30, !dbg !3704
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3704
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3708
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3707
    #dbg_value(i32 31, !3703, !DIExpression(), !3696)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %sk, i32 31, !dbg !3704
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3704
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3708
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3707
    #dbg_value(i32 32, !3703, !DIExpression(), !3696)
  %add.ptr = getelementptr inbounds nuw i8, ptr %sk, i32 32, !dbg !3709
    #dbg_value(ptr %add.ptr, !3702, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
  %32 = load i8, ptr %add.ptr, align 1, !dbg !3710
  store i8 %32, ptr %key, align 1, !dbg !3713
    #dbg_value(i32 1, !3703, !DIExpression(), !3696)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %sk, i32 33, !dbg !3710
  %33 = load i8, ptr %arrayidx5.1, align 1, !dbg !3710
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %key, i32 1, !dbg !3714
  store i8 %33, ptr %arrayidx6.1, align 1, !dbg !3713
    #dbg_value(i32 2, !3703, !DIExpression(), !3696)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %sk, i32 34, !dbg !3710
  %34 = load i8, ptr %arrayidx5.2, align 1, !dbg !3710
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %key, i32 2, !dbg !3714
  store i8 %34, ptr %arrayidx6.2, align 1, !dbg !3713
    #dbg_value(i32 3, !3703, !DIExpression(), !3696)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %sk, i32 35, !dbg !3710
  %35 = load i8, ptr %arrayidx5.3, align 1, !dbg !3710
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %key, i32 3, !dbg !3714
  store i8 %35, ptr %arrayidx6.3, align 1, !dbg !3713
    #dbg_value(i32 4, !3703, !DIExpression(), !3696)
  %arrayidx5.4 = getelementptr inbounds nuw i8, ptr %sk, i32 36, !dbg !3710
  %36 = load i8, ptr %arrayidx5.4, align 1, !dbg !3710
  %arrayidx6.4 = getelementptr inbounds nuw i8, ptr %key, i32 4, !dbg !3714
  store i8 %36, ptr %arrayidx6.4, align 1, !dbg !3713
    #dbg_value(i32 5, !3703, !DIExpression(), !3696)
  %arrayidx5.5 = getelementptr inbounds nuw i8, ptr %sk, i32 37, !dbg !3710
  %37 = load i8, ptr %arrayidx5.5, align 1, !dbg !3710
  %arrayidx6.5 = getelementptr inbounds nuw i8, ptr %key, i32 5, !dbg !3714
  store i8 %37, ptr %arrayidx6.5, align 1, !dbg !3713
    #dbg_value(i32 6, !3703, !DIExpression(), !3696)
  %arrayidx5.6 = getelementptr inbounds nuw i8, ptr %sk, i32 38, !dbg !3710
  %38 = load i8, ptr %arrayidx5.6, align 1, !dbg !3710
  %arrayidx6.6 = getelementptr inbounds nuw i8, ptr %key, i32 6, !dbg !3714
  store i8 %38, ptr %arrayidx6.6, align 1, !dbg !3713
    #dbg_value(i32 7, !3703, !DIExpression(), !3696)
  %arrayidx5.7 = getelementptr inbounds nuw i8, ptr %sk, i32 39, !dbg !3710
  %39 = load i8, ptr %arrayidx5.7, align 1, !dbg !3710
  %arrayidx6.7 = getelementptr inbounds nuw i8, ptr %key, i32 7, !dbg !3714
  store i8 %39, ptr %arrayidx6.7, align 1, !dbg !3713
    #dbg_value(i32 8, !3703, !DIExpression(), !3696)
  %arrayidx5.8 = getelementptr inbounds nuw i8, ptr %sk, i32 40, !dbg !3710
  %40 = load i8, ptr %arrayidx5.8, align 1, !dbg !3710
  %arrayidx6.8 = getelementptr inbounds nuw i8, ptr %key, i32 8, !dbg !3714
  store i8 %40, ptr %arrayidx6.8, align 1, !dbg !3713
    #dbg_value(i32 9, !3703, !DIExpression(), !3696)
  %arrayidx5.9 = getelementptr inbounds nuw i8, ptr %sk, i32 41, !dbg !3710
  %41 = load i8, ptr %arrayidx5.9, align 1, !dbg !3710
  %arrayidx6.9 = getelementptr inbounds nuw i8, ptr %key, i32 9, !dbg !3714
  store i8 %41, ptr %arrayidx6.9, align 1, !dbg !3713
    #dbg_value(i32 10, !3703, !DIExpression(), !3696)
  %arrayidx5.10 = getelementptr inbounds nuw i8, ptr %sk, i32 42, !dbg !3710
  %42 = load i8, ptr %arrayidx5.10, align 1, !dbg !3710
  %arrayidx6.10 = getelementptr inbounds nuw i8, ptr %key, i32 10, !dbg !3714
  store i8 %42, ptr %arrayidx6.10, align 1, !dbg !3713
    #dbg_value(i32 11, !3703, !DIExpression(), !3696)
  %arrayidx5.11 = getelementptr inbounds nuw i8, ptr %sk, i32 43, !dbg !3710
  %43 = load i8, ptr %arrayidx5.11, align 1, !dbg !3710
  %arrayidx6.11 = getelementptr inbounds nuw i8, ptr %key, i32 11, !dbg !3714
  store i8 %43, ptr %arrayidx6.11, align 1, !dbg !3713
    #dbg_value(i32 12, !3703, !DIExpression(), !3696)
  %arrayidx5.12 = getelementptr inbounds nuw i8, ptr %sk, i32 44, !dbg !3710
  %44 = load i8, ptr %arrayidx5.12, align 1, !dbg !3710
  %arrayidx6.12 = getelementptr inbounds nuw i8, ptr %key, i32 12, !dbg !3714
  store i8 %44, ptr %arrayidx6.12, align 1, !dbg !3713
    #dbg_value(i32 13, !3703, !DIExpression(), !3696)
  %arrayidx5.13 = getelementptr inbounds nuw i8, ptr %sk, i32 45, !dbg !3710
  %45 = load i8, ptr %arrayidx5.13, align 1, !dbg !3710
  %arrayidx6.13 = getelementptr inbounds nuw i8, ptr %key, i32 13, !dbg !3714
  store i8 %45, ptr %arrayidx6.13, align 1, !dbg !3713
    #dbg_value(i32 14, !3703, !DIExpression(), !3696)
  %arrayidx5.14 = getelementptr inbounds nuw i8, ptr %sk, i32 46, !dbg !3710
  %46 = load i8, ptr %arrayidx5.14, align 1, !dbg !3710
  %arrayidx6.14 = getelementptr inbounds nuw i8, ptr %key, i32 14, !dbg !3714
  store i8 %46, ptr %arrayidx6.14, align 1, !dbg !3713
    #dbg_value(i32 15, !3703, !DIExpression(), !3696)
  %arrayidx5.15 = getelementptr inbounds nuw i8, ptr %sk, i32 47, !dbg !3710
  %47 = load i8, ptr %arrayidx5.15, align 1, !dbg !3710
  %arrayidx6.15 = getelementptr inbounds nuw i8, ptr %key, i32 15, !dbg !3714
  store i8 %47, ptr %arrayidx6.15, align 1, !dbg !3713
    #dbg_value(i32 16, !3703, !DIExpression(), !3696)
  %arrayidx5.16 = getelementptr inbounds nuw i8, ptr %sk, i32 48, !dbg !3710
  %48 = load i8, ptr %arrayidx5.16, align 1, !dbg !3710
  %arrayidx6.16 = getelementptr inbounds nuw i8, ptr %key, i32 16, !dbg !3714
  store i8 %48, ptr %arrayidx6.16, align 1, !dbg !3713
    #dbg_value(i32 17, !3703, !DIExpression(), !3696)
  %arrayidx5.17 = getelementptr inbounds nuw i8, ptr %sk, i32 49, !dbg !3710
  %49 = load i8, ptr %arrayidx5.17, align 1, !dbg !3710
  %arrayidx6.17 = getelementptr inbounds nuw i8, ptr %key, i32 17, !dbg !3714
  store i8 %49, ptr %arrayidx6.17, align 1, !dbg !3713
    #dbg_value(i32 18, !3703, !DIExpression(), !3696)
  %arrayidx5.18 = getelementptr inbounds nuw i8, ptr %sk, i32 50, !dbg !3710
  %50 = load i8, ptr %arrayidx5.18, align 1, !dbg !3710
  %arrayidx6.18 = getelementptr inbounds nuw i8, ptr %key, i32 18, !dbg !3714
  store i8 %50, ptr %arrayidx6.18, align 1, !dbg !3713
    #dbg_value(i32 19, !3703, !DIExpression(), !3696)
  %arrayidx5.19 = getelementptr inbounds nuw i8, ptr %sk, i32 51, !dbg !3710
  %51 = load i8, ptr %arrayidx5.19, align 1, !dbg !3710
  %arrayidx6.19 = getelementptr inbounds nuw i8, ptr %key, i32 19, !dbg !3714
  store i8 %51, ptr %arrayidx6.19, align 1, !dbg !3713
    #dbg_value(i32 20, !3703, !DIExpression(), !3696)
  %arrayidx5.20 = getelementptr inbounds nuw i8, ptr %sk, i32 52, !dbg !3710
  %52 = load i8, ptr %arrayidx5.20, align 1, !dbg !3710
  %arrayidx6.20 = getelementptr inbounds nuw i8, ptr %key, i32 20, !dbg !3714
  store i8 %52, ptr %arrayidx6.20, align 1, !dbg !3713
    #dbg_value(i32 21, !3703, !DIExpression(), !3696)
  %arrayidx5.21 = getelementptr inbounds nuw i8, ptr %sk, i32 53, !dbg !3710
  %53 = load i8, ptr %arrayidx5.21, align 1, !dbg !3710
  %arrayidx6.21 = getelementptr inbounds nuw i8, ptr %key, i32 21, !dbg !3714
  store i8 %53, ptr %arrayidx6.21, align 1, !dbg !3713
    #dbg_value(i32 22, !3703, !DIExpression(), !3696)
  %arrayidx5.22 = getelementptr inbounds nuw i8, ptr %sk, i32 54, !dbg !3710
  %54 = load i8, ptr %arrayidx5.22, align 1, !dbg !3710
  %arrayidx6.22 = getelementptr inbounds nuw i8, ptr %key, i32 22, !dbg !3714
  store i8 %54, ptr %arrayidx6.22, align 1, !dbg !3713
    #dbg_value(i32 23, !3703, !DIExpression(), !3696)
  %arrayidx5.23 = getelementptr inbounds nuw i8, ptr %sk, i32 55, !dbg !3710
  %55 = load i8, ptr %arrayidx5.23, align 1, !dbg !3710
  %arrayidx6.23 = getelementptr inbounds nuw i8, ptr %key, i32 23, !dbg !3714
  store i8 %55, ptr %arrayidx6.23, align 1, !dbg !3713
    #dbg_value(i32 24, !3703, !DIExpression(), !3696)
  %arrayidx5.24 = getelementptr inbounds nuw i8, ptr %sk, i32 56, !dbg !3710
  %56 = load i8, ptr %arrayidx5.24, align 1, !dbg !3710
  %arrayidx6.24 = getelementptr inbounds nuw i8, ptr %key, i32 24, !dbg !3714
  store i8 %56, ptr %arrayidx6.24, align 1, !dbg !3713
    #dbg_value(i32 25, !3703, !DIExpression(), !3696)
  %arrayidx5.25 = getelementptr inbounds nuw i8, ptr %sk, i32 57, !dbg !3710
  %57 = load i8, ptr %arrayidx5.25, align 1, !dbg !3710
  %arrayidx6.25 = getelementptr inbounds nuw i8, ptr %key, i32 25, !dbg !3714
  store i8 %57, ptr %arrayidx6.25, align 1, !dbg !3713
    #dbg_value(i32 26, !3703, !DIExpression(), !3696)
  %arrayidx5.26 = getelementptr inbounds nuw i8, ptr %sk, i32 58, !dbg !3710
  %58 = load i8, ptr %arrayidx5.26, align 1, !dbg !3710
  %arrayidx6.26 = getelementptr inbounds nuw i8, ptr %key, i32 26, !dbg !3714
  store i8 %58, ptr %arrayidx6.26, align 1, !dbg !3713
    #dbg_value(i32 27, !3703, !DIExpression(), !3696)
  %arrayidx5.27 = getelementptr inbounds nuw i8, ptr %sk, i32 59, !dbg !3710
  %59 = load i8, ptr %arrayidx5.27, align 1, !dbg !3710
  %arrayidx6.27 = getelementptr inbounds nuw i8, ptr %key, i32 27, !dbg !3714
  store i8 %59, ptr %arrayidx6.27, align 1, !dbg !3713
    #dbg_value(i32 28, !3703, !DIExpression(), !3696)
  %arrayidx5.28 = getelementptr inbounds nuw i8, ptr %sk, i32 60, !dbg !3710
  %60 = load i8, ptr %arrayidx5.28, align 1, !dbg !3710
  %arrayidx6.28 = getelementptr inbounds nuw i8, ptr %key, i32 28, !dbg !3714
  store i8 %60, ptr %arrayidx6.28, align 1, !dbg !3713
    #dbg_value(i32 29, !3703, !DIExpression(), !3696)
  %arrayidx5.29 = getelementptr inbounds nuw i8, ptr %sk, i32 61, !dbg !3710
  %61 = load i8, ptr %arrayidx5.29, align 1, !dbg !3710
  %arrayidx6.29 = getelementptr inbounds nuw i8, ptr %key, i32 29, !dbg !3714
  store i8 %61, ptr %arrayidx6.29, align 1, !dbg !3713
    #dbg_value(i32 30, !3703, !DIExpression(), !3696)
  %arrayidx5.30 = getelementptr inbounds nuw i8, ptr %sk, i32 62, !dbg !3710
  %62 = load i8, ptr %arrayidx5.30, align 1, !dbg !3710
  %arrayidx6.30 = getelementptr inbounds nuw i8, ptr %key, i32 30, !dbg !3714
  store i8 %62, ptr %arrayidx6.30, align 1, !dbg !3713
    #dbg_value(i32 31, !3703, !DIExpression(), !3696)
  %arrayidx5.31 = getelementptr inbounds nuw i8, ptr %sk, i32 63, !dbg !3710
  %63 = load i8, ptr %arrayidx5.31, align 1, !dbg !3710
  %arrayidx6.31 = getelementptr inbounds nuw i8, ptr %key, i32 31, !dbg !3714
  store i8 %63, ptr %arrayidx6.31, align 1, !dbg !3713
    #dbg_value(i32 32, !3703, !DIExpression(), !3696)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sk, i32 64, !dbg !3715
    #dbg_value(ptr %add.ptr10, !3702, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
  %tr43 = ptrtoint ptr %tr to i32, !dbg !3704
  %sk44 = ptrtoint ptr %sk to i32, !dbg !3704
  %64 = add i32 %tr43, -64, !dbg !3716
  %65 = sub i32 %64, %sk44, !dbg !3716
  %diff.check = icmp ult i32 %65, 4, !dbg !3716
  br i1 %diff.check, label %for.body13, label %vector.body, !dbg !3716

vector.body:                                      ; preds = %entry
  %wide.load = load <4 x i8>, ptr %add.ptr10, align 1, !dbg !3718
  store <4 x i8> %wide.load, ptr %tr, align 1, !dbg !3720
  %66 = getelementptr inbounds nuw i8, ptr %sk, i32 68, !dbg !3718
  %wide.load.1 = load <4 x i8>, ptr %66, align 1, !dbg !3718
  %67 = getelementptr inbounds nuw i8, ptr %tr, i32 4, !dbg !3721
  store <4 x i8> %wide.load.1, ptr %67, align 1, !dbg !3720
  %68 = getelementptr inbounds nuw i8, ptr %sk, i32 72, !dbg !3718
  %wide.load.2 = load <4 x i8>, ptr %68, align 1, !dbg !3718
  %69 = getelementptr inbounds nuw i8, ptr %tr, i32 8, !dbg !3721
  store <4 x i8> %wide.load.2, ptr %69, align 1, !dbg !3720
  %70 = getelementptr inbounds nuw i8, ptr %sk, i32 76, !dbg !3718
  %wide.load.3 = load <4 x i8>, ptr %70, align 1, !dbg !3718
  %71 = getelementptr inbounds nuw i8, ptr %tr, i32 12, !dbg !3721
  store <4 x i8> %wide.load.3, ptr %71, align 1, !dbg !3720
  %72 = getelementptr inbounds nuw i8, ptr %sk, i32 80, !dbg !3718
  %wide.load.4 = load <4 x i8>, ptr %72, align 1, !dbg !3718
  %73 = getelementptr inbounds nuw i8, ptr %tr, i32 16, !dbg !3721
  store <4 x i8> %wide.load.4, ptr %73, align 1, !dbg !3720
  %74 = getelementptr inbounds nuw i8, ptr %sk, i32 84, !dbg !3718
  %wide.load.5 = load <4 x i8>, ptr %74, align 1, !dbg !3718
  %75 = getelementptr inbounds nuw i8, ptr %tr, i32 20, !dbg !3721
  store <4 x i8> %wide.load.5, ptr %75, align 1, !dbg !3720
  %76 = getelementptr inbounds nuw i8, ptr %sk, i32 88, !dbg !3718
  %wide.load.6 = load <4 x i8>, ptr %76, align 1, !dbg !3718
  %77 = getelementptr inbounds nuw i8, ptr %tr, i32 24, !dbg !3721
  store <4 x i8> %wide.load.6, ptr %77, align 1, !dbg !3720
  %78 = getelementptr inbounds nuw i8, ptr %sk, i32 92, !dbg !3718
  %wide.load.7 = load <4 x i8>, ptr %78, align 1, !dbg !3718
  %79 = getelementptr inbounds nuw i8, ptr %tr, i32 28, !dbg !3721
  store <4 x i8> %wide.load.7, ptr %79, align 1, !dbg !3720
  %80 = getelementptr inbounds nuw i8, ptr %sk, i32 96, !dbg !3718
  %wide.load.8 = load <4 x i8>, ptr %80, align 1, !dbg !3718
  %81 = getelementptr inbounds nuw i8, ptr %tr, i32 32, !dbg !3721
  store <4 x i8> %wide.load.8, ptr %81, align 1, !dbg !3720
  %82 = getelementptr inbounds nuw i8, ptr %sk, i32 100, !dbg !3718
  %wide.load.9 = load <4 x i8>, ptr %82, align 1, !dbg !3718
  %83 = getelementptr inbounds nuw i8, ptr %tr, i32 36, !dbg !3721
  store <4 x i8> %wide.load.9, ptr %83, align 1, !dbg !3720
  %84 = getelementptr inbounds nuw i8, ptr %sk, i32 104, !dbg !3718
  %wide.load.10 = load <4 x i8>, ptr %84, align 1, !dbg !3718
  %85 = getelementptr inbounds nuw i8, ptr %tr, i32 40, !dbg !3721
  store <4 x i8> %wide.load.10, ptr %85, align 1, !dbg !3720
  %86 = getelementptr inbounds nuw i8, ptr %sk, i32 108, !dbg !3718
  %wide.load.11 = load <4 x i8>, ptr %86, align 1, !dbg !3718
  %87 = getelementptr inbounds nuw i8, ptr %tr, i32 44, !dbg !3721
  store <4 x i8> %wide.load.11, ptr %87, align 1, !dbg !3720
  %88 = getelementptr inbounds nuw i8, ptr %sk, i32 112, !dbg !3718
  %wide.load.12 = load <4 x i8>, ptr %88, align 1, !dbg !3718
  %89 = getelementptr inbounds nuw i8, ptr %tr, i32 48, !dbg !3721
  store <4 x i8> %wide.load.12, ptr %89, align 1, !dbg !3720
  %90 = getelementptr inbounds nuw i8, ptr %sk, i32 116, !dbg !3718
  %wide.load.13 = load <4 x i8>, ptr %90, align 1, !dbg !3718
  %91 = getelementptr inbounds nuw i8, ptr %tr, i32 52, !dbg !3721
  store <4 x i8> %wide.load.13, ptr %91, align 1, !dbg !3720
  %92 = getelementptr inbounds nuw i8, ptr %sk, i32 120, !dbg !3718
  %wide.load.14 = load <4 x i8>, ptr %92, align 1, !dbg !3718
  %93 = getelementptr inbounds nuw i8, ptr %tr, i32 56, !dbg !3721
  store <4 x i8> %wide.load.14, ptr %93, align 1, !dbg !3720
  %94 = getelementptr inbounds nuw i8, ptr %sk, i32 124, !dbg !3718
  %wide.load.15 = load <4 x i8>, ptr %94, align 1, !dbg !3718
  %95 = getelementptr inbounds nuw i8, ptr %tr, i32 60, !dbg !3721
  store <4 x i8> %wide.load.15, ptr %95, align 1, !dbg !3720
  br label %for.end18, !dbg !3722

for.body13:                                       ; preds = %entry, %for.body13
  %i.236 = phi i32 [ %inc17, %for.body13 ], [ 0, %entry ]
    #dbg_value(i32 %i.236, !3703, !DIExpression(), !3696)
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %i.236, !dbg !3718
  %96 = load i8, ptr %arrayidx14, align 1, !dbg !3718
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %tr, i32 %i.236, !dbg !3721
  store i8 %96, ptr %arrayidx15, align 1, !dbg !3720
  %inc17 = add nuw nsw i32 %i.236, 1, !dbg !3723
    #dbg_value(i32 %inc17, !3703, !DIExpression(), !3696)
  %exitcond.not = icmp eq i32 %inc17, 64, !dbg !3724
  br i1 %exitcond.not, label %for.end18, label %for.body13, !dbg !3716, !llvm.loop !3725

for.end18:                                        ; preds = %for.body13, %vector.body
  %add.ptr19 = getelementptr inbounds nuw i8, ptr %sk, i32 128, !dbg !3722
    #dbg_value(ptr %add.ptr19, !3702, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef %s1, ptr noundef nonnull %add.ptr19) #10, !dbg !3727
    #dbg_value(i32 1, !3703, !DIExpression(), !3696)
  %arrayidx23.1 = getelementptr inbounds nuw i8, ptr %s1, i32 1024, !dbg !3730
  %add.ptr24.1 = getelementptr inbounds nuw i8, ptr %sk, i32 256, !dbg !3731
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.1, ptr noundef nonnull %add.ptr24.1) #10, !dbg !3727
    #dbg_value(i32 2, !3703, !DIExpression(), !3696)
  %arrayidx23.2 = getelementptr inbounds nuw i8, ptr %s1, i32 2048, !dbg !3730
  %add.ptr24.2 = getelementptr inbounds nuw i8, ptr %sk, i32 384, !dbg !3731
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.2, ptr noundef nonnull %add.ptr24.2) #10, !dbg !3727
    #dbg_value(i32 3, !3703, !DIExpression(), !3696)
  %arrayidx23.3 = getelementptr inbounds nuw i8, ptr %s1, i32 3072, !dbg !3730
  %add.ptr24.3 = getelementptr inbounds nuw i8, ptr %sk, i32 512, !dbg !3731
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.3, ptr noundef nonnull %add.ptr24.3) #10, !dbg !3727
    #dbg_value(i32 4, !3703, !DIExpression(), !3696)
  %arrayidx23.4 = getelementptr inbounds nuw i8, ptr %s1, i32 4096, !dbg !3730
  %add.ptr24.4 = getelementptr inbounds nuw i8, ptr %sk, i32 640, !dbg !3731
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.4, ptr noundef nonnull %add.ptr24.4) #10, !dbg !3727
    #dbg_value(i32 5, !3703, !DIExpression(), !3696)
  %add.ptr28 = getelementptr inbounds nuw i8, ptr %sk, i32 768, !dbg !3732
    #dbg_value(ptr %add.ptr28, !3702, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef %s2, ptr noundef nonnull %add.ptr28) #10, !dbg !3733
    #dbg_value(i32 1, !3703, !DIExpression(), !3696)
  %arrayidx32.1 = getelementptr inbounds nuw i8, ptr %s2, i32 1024, !dbg !3736
  %add.ptr34.1 = getelementptr inbounds nuw i8, ptr %sk, i32 896, !dbg !3737
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.1, ptr noundef nonnull %add.ptr34.1) #10, !dbg !3733
    #dbg_value(i32 2, !3703, !DIExpression(), !3696)
  %arrayidx32.2 = getelementptr inbounds nuw i8, ptr %s2, i32 2048, !dbg !3736
  %add.ptr34.2 = getelementptr inbounds nuw i8, ptr %sk, i32 1024, !dbg !3737
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.2, ptr noundef nonnull %add.ptr34.2) #10, !dbg !3733
    #dbg_value(i32 3, !3703, !DIExpression(), !3696)
  %arrayidx32.3 = getelementptr inbounds nuw i8, ptr %s2, i32 3072, !dbg !3736
  %add.ptr34.3 = getelementptr inbounds nuw i8, ptr %sk, i32 1152, !dbg !3737
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.3, ptr noundef nonnull %add.ptr34.3) #10, !dbg !3733
    #dbg_value(i32 4, !3703, !DIExpression(), !3696)
  %arrayidx32.4 = getelementptr inbounds nuw i8, ptr %s2, i32 4096, !dbg !3736
  %add.ptr34.4 = getelementptr inbounds nuw i8, ptr %sk, i32 1280, !dbg !3737
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.4, ptr noundef nonnull %add.ptr34.4) #10, !dbg !3733
    #dbg_value(i32 5, !3703, !DIExpression(), !3696)
  %arrayidx32.5 = getelementptr inbounds nuw i8, ptr %s2, i32 5120, !dbg !3736
  %add.ptr34.5 = getelementptr inbounds nuw i8, ptr %sk, i32 1408, !dbg !3737
  tail call void @pqcrystals_dilithium3_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.5, ptr noundef nonnull %add.ptr34.5) #10, !dbg !3733
    #dbg_value(i32 6, !3703, !DIExpression(), !3696)
  %add.ptr38 = getelementptr inbounds nuw i8, ptr %sk, i32 1536, !dbg !3738
    #dbg_value(ptr %add.ptr38, !3702, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
    #dbg_value(i32 0, !3703, !DIExpression(), !3696)
  tail call void @pqcrystals_dilithium3_ref_polyt0_unpack(ptr noundef %t0, ptr noundef nonnull %add.ptr38) #10, !dbg !3739
    #dbg_value(i32 1, !3703, !DIExpression(), !3696)
  %arrayidx42.1 = getelementptr inbounds nuw i8, ptr %t0, i32 1024, !dbg !3742
  %add.ptr44.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1952, !dbg !3743
  tail call void @pqcrystals_dilithium3_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.1, ptr noundef nonnull %add.ptr44.1) #10, !dbg !3739
    #dbg_value(i32 2, !3703, !DIExpression(), !3696)
  %arrayidx42.2 = getelementptr inbounds nuw i8, ptr %t0, i32 2048, !dbg !3742
  %add.ptr44.2 = getelementptr inbounds nuw i8, ptr %sk, i32 2368, !dbg !3743
  tail call void @pqcrystals_dilithium3_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.2, ptr noundef nonnull %add.ptr44.2) #10, !dbg !3739
    #dbg_value(i32 3, !3703, !DIExpression(), !3696)
  %arrayidx42.3 = getelementptr inbounds nuw i8, ptr %t0, i32 3072, !dbg !3742
  %add.ptr44.3 = getelementptr inbounds nuw i8, ptr %sk, i32 2784, !dbg !3743
  tail call void @pqcrystals_dilithium3_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.3, ptr noundef nonnull %add.ptr44.3) #10, !dbg !3739
    #dbg_value(i32 4, !3703, !DIExpression(), !3696)
  %arrayidx42.4 = getelementptr inbounds nuw i8, ptr %t0, i32 4096, !dbg !3742
  %add.ptr44.4 = getelementptr inbounds nuw i8, ptr %sk, i32 3200, !dbg !3743
  tail call void @pqcrystals_dilithium3_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.4, ptr noundef nonnull %add.ptr44.4) #10, !dbg !3739
    #dbg_value(i32 5, !3703, !DIExpression(), !3696)
  %arrayidx42.5 = getelementptr inbounds nuw i8, ptr %t0, i32 5120, !dbg !3742
  %add.ptr44.5 = getelementptr inbounds nuw i8, ptr %sk, i32 3616, !dbg !3743
  tail call void @pqcrystals_dilithium3_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.5, ptr noundef nonnull %add.ptr44.5) #10, !dbg !3739
    #dbg_value(i32 6, !3703, !DIExpression(), !3696)
  ret void, !dbg !3744
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium3_ref_pack_sig(ptr nocapture noundef writeonly initializes((0, 48)) %sig, ptr nocapture noundef readonly %c, ptr nocapture noundef readonly %z, ptr nocapture noundef readonly %h) local_unnamed_addr #2 !dbg !3745 {
entry:
    #dbg_value(ptr %sig, !3748, !DIExpression(), !3749)
    #dbg_value(ptr %c, !3750, !DIExpression(), !3749)
    #dbg_value(ptr %z, !3751, !DIExpression(), !3749)
    #dbg_value(ptr %h, !3752, !DIExpression(), !3749)
    #dbg_value(i32 0, !3753, !DIExpression(), !3749)
    #dbg_value(i32 0, !3753, !DIExpression(), !3749)
  %0 = load i8, ptr %c, align 1, !dbg !3754
  store i8 %0, ptr %sig, align 1, !dbg !3757
    #dbg_value(i32 1, !3753, !DIExpression(), !3749)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %c, i32 1, !dbg !3754
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3754
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %sig, i32 1, !dbg !3758
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3757
    #dbg_value(i32 2, !3753, !DIExpression(), !3749)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %c, i32 2, !dbg !3754
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3754
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %sig, i32 2, !dbg !3758
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3757
    #dbg_value(i32 3, !3753, !DIExpression(), !3749)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %c, i32 3, !dbg !3754
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3754
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %sig, i32 3, !dbg !3758
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3757
    #dbg_value(i32 4, !3753, !DIExpression(), !3749)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %c, i32 4, !dbg !3754
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3754
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %sig, i32 4, !dbg !3758
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3757
    #dbg_value(i32 5, !3753, !DIExpression(), !3749)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %c, i32 5, !dbg !3754
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3754
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %sig, i32 5, !dbg !3758
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3757
    #dbg_value(i32 6, !3753, !DIExpression(), !3749)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %c, i32 6, !dbg !3754
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3754
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %sig, i32 6, !dbg !3758
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3757
    #dbg_value(i32 7, !3753, !DIExpression(), !3749)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %c, i32 7, !dbg !3754
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3754
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %sig, i32 7, !dbg !3758
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3757
    #dbg_value(i32 8, !3753, !DIExpression(), !3749)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %c, i32 8, !dbg !3754
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3754
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %sig, i32 8, !dbg !3758
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3757
    #dbg_value(i32 9, !3753, !DIExpression(), !3749)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %c, i32 9, !dbg !3754
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3754
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %sig, i32 9, !dbg !3758
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3757
    #dbg_value(i32 10, !3753, !DIExpression(), !3749)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %c, i32 10, !dbg !3754
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3754
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %sig, i32 10, !dbg !3758
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3757
    #dbg_value(i32 11, !3753, !DIExpression(), !3749)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %c, i32 11, !dbg !3754
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3754
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %sig, i32 11, !dbg !3758
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3757
    #dbg_value(i32 12, !3753, !DIExpression(), !3749)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %c, i32 12, !dbg !3754
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3754
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %sig, i32 12, !dbg !3758
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3757
    #dbg_value(i32 13, !3753, !DIExpression(), !3749)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %c, i32 13, !dbg !3754
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3754
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %sig, i32 13, !dbg !3758
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3757
    #dbg_value(i32 14, !3753, !DIExpression(), !3749)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %c, i32 14, !dbg !3754
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3754
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %sig, i32 14, !dbg !3758
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3757
    #dbg_value(i32 15, !3753, !DIExpression(), !3749)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %c, i32 15, !dbg !3754
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3754
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %sig, i32 15, !dbg !3758
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3757
    #dbg_value(i32 16, !3753, !DIExpression(), !3749)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %c, i32 16, !dbg !3754
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3754
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %sig, i32 16, !dbg !3758
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3757
    #dbg_value(i32 17, !3753, !DIExpression(), !3749)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %c, i32 17, !dbg !3754
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3754
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %sig, i32 17, !dbg !3758
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3757
    #dbg_value(i32 18, !3753, !DIExpression(), !3749)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %c, i32 18, !dbg !3754
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3754
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %sig, i32 18, !dbg !3758
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3757
    #dbg_value(i32 19, !3753, !DIExpression(), !3749)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %c, i32 19, !dbg !3754
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3754
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %sig, i32 19, !dbg !3758
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3757
    #dbg_value(i32 20, !3753, !DIExpression(), !3749)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %c, i32 20, !dbg !3754
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3754
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %sig, i32 20, !dbg !3758
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3757
    #dbg_value(i32 21, !3753, !DIExpression(), !3749)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %c, i32 21, !dbg !3754
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3754
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %sig, i32 21, !dbg !3758
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3757
    #dbg_value(i32 22, !3753, !DIExpression(), !3749)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %c, i32 22, !dbg !3754
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3754
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %sig, i32 22, !dbg !3758
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3757
    #dbg_value(i32 23, !3753, !DIExpression(), !3749)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %c, i32 23, !dbg !3754
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3754
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %sig, i32 23, !dbg !3758
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3757
    #dbg_value(i32 24, !3753, !DIExpression(), !3749)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %c, i32 24, !dbg !3754
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3754
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %sig, i32 24, !dbg !3758
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3757
    #dbg_value(i32 25, !3753, !DIExpression(), !3749)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %c, i32 25, !dbg !3754
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3754
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %sig, i32 25, !dbg !3758
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3757
    #dbg_value(i32 26, !3753, !DIExpression(), !3749)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %c, i32 26, !dbg !3754
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3754
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %sig, i32 26, !dbg !3758
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3757
    #dbg_value(i32 27, !3753, !DIExpression(), !3749)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %c, i32 27, !dbg !3754
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3754
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %sig, i32 27, !dbg !3758
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3757
    #dbg_value(i32 28, !3753, !DIExpression(), !3749)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %c, i32 28, !dbg !3754
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3754
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %sig, i32 28, !dbg !3758
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3757
    #dbg_value(i32 29, !3753, !DIExpression(), !3749)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %c, i32 29, !dbg !3754
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3754
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %sig, i32 29, !dbg !3758
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3757
    #dbg_value(i32 30, !3753, !DIExpression(), !3749)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %c, i32 30, !dbg !3754
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3754
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %sig, i32 30, !dbg !3758
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3757
    #dbg_value(i32 31, !3753, !DIExpression(), !3749)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %c, i32 31, !dbg !3754
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3754
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %sig, i32 31, !dbg !3758
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3757
    #dbg_value(i32 32, !3753, !DIExpression(), !3749)
  %arrayidx.32 = getelementptr inbounds nuw i8, ptr %c, i32 32, !dbg !3754
  %32 = load i8, ptr %arrayidx.32, align 1, !dbg !3754
  %arrayidx1.32 = getelementptr inbounds nuw i8, ptr %sig, i32 32, !dbg !3758
  store i8 %32, ptr %arrayidx1.32, align 1, !dbg !3757
    #dbg_value(i32 33, !3753, !DIExpression(), !3749)
  %arrayidx.33 = getelementptr inbounds nuw i8, ptr %c, i32 33, !dbg !3754
  %33 = load i8, ptr %arrayidx.33, align 1, !dbg !3754
  %arrayidx1.33 = getelementptr inbounds nuw i8, ptr %sig, i32 33, !dbg !3758
  store i8 %33, ptr %arrayidx1.33, align 1, !dbg !3757
    #dbg_value(i32 34, !3753, !DIExpression(), !3749)
  %arrayidx.34 = getelementptr inbounds nuw i8, ptr %c, i32 34, !dbg !3754
  %34 = load i8, ptr %arrayidx.34, align 1, !dbg !3754
  %arrayidx1.34 = getelementptr inbounds nuw i8, ptr %sig, i32 34, !dbg !3758
  store i8 %34, ptr %arrayidx1.34, align 1, !dbg !3757
    #dbg_value(i32 35, !3753, !DIExpression(), !3749)
  %arrayidx.35 = getelementptr inbounds nuw i8, ptr %c, i32 35, !dbg !3754
  %35 = load i8, ptr %arrayidx.35, align 1, !dbg !3754
  %arrayidx1.35 = getelementptr inbounds nuw i8, ptr %sig, i32 35, !dbg !3758
  store i8 %35, ptr %arrayidx1.35, align 1, !dbg !3757
    #dbg_value(i32 36, !3753, !DIExpression(), !3749)
  %arrayidx.36 = getelementptr inbounds nuw i8, ptr %c, i32 36, !dbg !3754
  %36 = load i8, ptr %arrayidx.36, align 1, !dbg !3754
  %arrayidx1.36 = getelementptr inbounds nuw i8, ptr %sig, i32 36, !dbg !3758
  store i8 %36, ptr %arrayidx1.36, align 1, !dbg !3757
    #dbg_value(i32 37, !3753, !DIExpression(), !3749)
  %arrayidx.37 = getelementptr inbounds nuw i8, ptr %c, i32 37, !dbg !3754
  %37 = load i8, ptr %arrayidx.37, align 1, !dbg !3754
  %arrayidx1.37 = getelementptr inbounds nuw i8, ptr %sig, i32 37, !dbg !3758
  store i8 %37, ptr %arrayidx1.37, align 1, !dbg !3757
    #dbg_value(i32 38, !3753, !DIExpression(), !3749)
  %arrayidx.38 = getelementptr inbounds nuw i8, ptr %c, i32 38, !dbg !3754
  %38 = load i8, ptr %arrayidx.38, align 1, !dbg !3754
  %arrayidx1.38 = getelementptr inbounds nuw i8, ptr %sig, i32 38, !dbg !3758
  store i8 %38, ptr %arrayidx1.38, align 1, !dbg !3757
    #dbg_value(i32 39, !3753, !DIExpression(), !3749)
  %arrayidx.39 = getelementptr inbounds nuw i8, ptr %c, i32 39, !dbg !3754
  %39 = load i8, ptr %arrayidx.39, align 1, !dbg !3754
  %arrayidx1.39 = getelementptr inbounds nuw i8, ptr %sig, i32 39, !dbg !3758
  store i8 %39, ptr %arrayidx1.39, align 1, !dbg !3757
    #dbg_value(i32 40, !3753, !DIExpression(), !3749)
  %arrayidx.40 = getelementptr inbounds nuw i8, ptr %c, i32 40, !dbg !3754
  %40 = load i8, ptr %arrayidx.40, align 1, !dbg !3754
  %arrayidx1.40 = getelementptr inbounds nuw i8, ptr %sig, i32 40, !dbg !3758
  store i8 %40, ptr %arrayidx1.40, align 1, !dbg !3757
    #dbg_value(i32 41, !3753, !DIExpression(), !3749)
  %arrayidx.41 = getelementptr inbounds nuw i8, ptr %c, i32 41, !dbg !3754
  %41 = load i8, ptr %arrayidx.41, align 1, !dbg !3754
  %arrayidx1.41 = getelementptr inbounds nuw i8, ptr %sig, i32 41, !dbg !3758
  store i8 %41, ptr %arrayidx1.41, align 1, !dbg !3757
    #dbg_value(i32 42, !3753, !DIExpression(), !3749)
  %arrayidx.42 = getelementptr inbounds nuw i8, ptr %c, i32 42, !dbg !3754
  %42 = load i8, ptr %arrayidx.42, align 1, !dbg !3754
  %arrayidx1.42 = getelementptr inbounds nuw i8, ptr %sig, i32 42, !dbg !3758
  store i8 %42, ptr %arrayidx1.42, align 1, !dbg !3757
    #dbg_value(i32 43, !3753, !DIExpression(), !3749)
  %arrayidx.43 = getelementptr inbounds nuw i8, ptr %c, i32 43, !dbg !3754
  %43 = load i8, ptr %arrayidx.43, align 1, !dbg !3754
  %arrayidx1.43 = getelementptr inbounds nuw i8, ptr %sig, i32 43, !dbg !3758
  store i8 %43, ptr %arrayidx1.43, align 1, !dbg !3757
    #dbg_value(i32 44, !3753, !DIExpression(), !3749)
  %arrayidx.44 = getelementptr inbounds nuw i8, ptr %c, i32 44, !dbg !3754
  %44 = load i8, ptr %arrayidx.44, align 1, !dbg !3754
  %arrayidx1.44 = getelementptr inbounds nuw i8, ptr %sig, i32 44, !dbg !3758
  store i8 %44, ptr %arrayidx1.44, align 1, !dbg !3757
    #dbg_value(i32 45, !3753, !DIExpression(), !3749)
  %arrayidx.45 = getelementptr inbounds nuw i8, ptr %c, i32 45, !dbg !3754
  %45 = load i8, ptr %arrayidx.45, align 1, !dbg !3754
  %arrayidx1.45 = getelementptr inbounds nuw i8, ptr %sig, i32 45, !dbg !3758
  store i8 %45, ptr %arrayidx1.45, align 1, !dbg !3757
    #dbg_value(i32 46, !3753, !DIExpression(), !3749)
  %arrayidx.46 = getelementptr inbounds nuw i8, ptr %c, i32 46, !dbg !3754
  %46 = load i8, ptr %arrayidx.46, align 1, !dbg !3754
  %arrayidx1.46 = getelementptr inbounds nuw i8, ptr %sig, i32 46, !dbg !3758
  store i8 %46, ptr %arrayidx1.46, align 1, !dbg !3757
    #dbg_value(i32 47, !3753, !DIExpression(), !3749)
  %arrayidx.47 = getelementptr inbounds nuw i8, ptr %c, i32 47, !dbg !3754
  %47 = load i8, ptr %arrayidx.47, align 1, !dbg !3754
  %arrayidx1.47 = getelementptr inbounds nuw i8, ptr %sig, i32 47, !dbg !3758
  store i8 %47, ptr %arrayidx1.47, align 1, !dbg !3757
    #dbg_value(i32 48, !3753, !DIExpression(), !3749)
  %add.ptr = getelementptr inbounds nuw i8, ptr %sig, i32 48, !dbg !3759
    #dbg_value(ptr %add.ptr, !3748, !DIExpression(), !3749)
    #dbg_value(i32 0, !3753, !DIExpression(), !3749)
    #dbg_value(i32 0, !3753, !DIExpression(), !3749)
  tail call void @pqcrystals_dilithium3_ref_polyz_pack(ptr noundef nonnull %add.ptr, ptr noundef %z) #10, !dbg !3760
    #dbg_value(i32 1, !3753, !DIExpression(), !3749)
  %add.ptr5.1 = getelementptr inbounds nuw i8, ptr %sig, i32 688, !dbg !3763
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %z, i32 1024, !dbg !3764
  tail call void @pqcrystals_dilithium3_ref_polyz_pack(ptr noundef nonnull %add.ptr5.1, ptr noundef nonnull %arrayidx6.1) #10, !dbg !3760
    #dbg_value(i32 2, !3753, !DIExpression(), !3749)
  %add.ptr5.2 = getelementptr inbounds nuw i8, ptr %sig, i32 1328, !dbg !3763
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %z, i32 2048, !dbg !3764
  tail call void @pqcrystals_dilithium3_ref_polyz_pack(ptr noundef nonnull %add.ptr5.2, ptr noundef nonnull %arrayidx6.2) #10, !dbg !3760
    #dbg_value(i32 3, !3753, !DIExpression(), !3749)
  %add.ptr5.3 = getelementptr inbounds nuw i8, ptr %sig, i32 1968, !dbg !3763
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %z, i32 3072, !dbg !3764
  tail call void @pqcrystals_dilithium3_ref_polyz_pack(ptr noundef nonnull %add.ptr5.3, ptr noundef nonnull %arrayidx6.3) #10, !dbg !3760
    #dbg_value(i32 4, !3753, !DIExpression(), !3749)
  %add.ptr5.4 = getelementptr inbounds nuw i8, ptr %sig, i32 2608, !dbg !3763
  %arrayidx6.4 = getelementptr inbounds nuw i8, ptr %z, i32 4096, !dbg !3764
  tail call void @pqcrystals_dilithium3_ref_polyz_pack(ptr noundef nonnull %add.ptr5.4, ptr noundef nonnull %arrayidx6.4) #10, !dbg !3760
    #dbg_value(i32 5, !3753, !DIExpression(), !3749)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sig, i32 3248, !dbg !3765
    #dbg_value(ptr %add.ptr10, !3748, !DIExpression(), !3749)
    #dbg_value(i32 0, !3753, !DIExpression(), !3749)
    #dbg_value(i32 0, !3753, !DIExpression(), !3749)
  store i8 0, ptr %add.ptr10, align 1, !dbg !3766
    #dbg_value(i32 1, !3753, !DIExpression(), !3749)
  %arrayidx14.1 = getelementptr inbounds nuw i8, ptr %sig, i32 3249, !dbg !3769
  store i8 0, ptr %arrayidx14.1, align 1, !dbg !3766
    #dbg_value(i32 2, !3753, !DIExpression(), !3749)
  %arrayidx14.2 = getelementptr inbounds nuw i8, ptr %sig, i32 3250, !dbg !3769
  store i8 0, ptr %arrayidx14.2, align 1, !dbg !3766
    #dbg_value(i32 3, !3753, !DIExpression(), !3749)
  %arrayidx14.3 = getelementptr inbounds nuw i8, ptr %sig, i32 3251, !dbg !3769
  store i8 0, ptr %arrayidx14.3, align 1, !dbg !3766
    #dbg_value(i32 4, !3753, !DIExpression(), !3749)
  %arrayidx14.4 = getelementptr inbounds nuw i8, ptr %sig, i32 3252, !dbg !3769
  store i8 0, ptr %arrayidx14.4, align 1, !dbg !3766
    #dbg_value(i32 5, !3753, !DIExpression(), !3749)
  %arrayidx14.5 = getelementptr inbounds nuw i8, ptr %sig, i32 3253, !dbg !3769
  store i8 0, ptr %arrayidx14.5, align 1, !dbg !3766
    #dbg_value(i32 6, !3753, !DIExpression(), !3749)
  %arrayidx14.6 = getelementptr inbounds nuw i8, ptr %sig, i32 3254, !dbg !3769
  store i8 0, ptr %arrayidx14.6, align 1, !dbg !3766
    #dbg_value(i32 7, !3753, !DIExpression(), !3749)
  %arrayidx14.7 = getelementptr inbounds nuw i8, ptr %sig, i32 3255, !dbg !3769
  store i8 0, ptr %arrayidx14.7, align 1, !dbg !3766
    #dbg_value(i32 8, !3753, !DIExpression(), !3749)
  %arrayidx14.8 = getelementptr inbounds nuw i8, ptr %sig, i32 3256, !dbg !3769
  store i8 0, ptr %arrayidx14.8, align 1, !dbg !3766
    #dbg_value(i32 9, !3753, !DIExpression(), !3749)
  %arrayidx14.9 = getelementptr inbounds nuw i8, ptr %sig, i32 3257, !dbg !3769
  store i8 0, ptr %arrayidx14.9, align 1, !dbg !3766
    #dbg_value(i32 10, !3753, !DIExpression(), !3749)
  %arrayidx14.10 = getelementptr inbounds nuw i8, ptr %sig, i32 3258, !dbg !3769
  store i8 0, ptr %arrayidx14.10, align 1, !dbg !3766
    #dbg_value(i32 11, !3753, !DIExpression(), !3749)
  %arrayidx14.11 = getelementptr inbounds nuw i8, ptr %sig, i32 3259, !dbg !3769
  store i8 0, ptr %arrayidx14.11, align 1, !dbg !3766
    #dbg_value(i32 12, !3753, !DIExpression(), !3749)
  %arrayidx14.12 = getelementptr inbounds nuw i8, ptr %sig, i32 3260, !dbg !3769
  store i8 0, ptr %arrayidx14.12, align 1, !dbg !3766
    #dbg_value(i32 13, !3753, !DIExpression(), !3749)
  %arrayidx14.13 = getelementptr inbounds nuw i8, ptr %sig, i32 3261, !dbg !3769
  store i8 0, ptr %arrayidx14.13, align 1, !dbg !3766
    #dbg_value(i32 14, !3753, !DIExpression(), !3749)
  %arrayidx14.14 = getelementptr inbounds nuw i8, ptr %sig, i32 3262, !dbg !3769
  store i8 0, ptr %arrayidx14.14, align 1, !dbg !3766
    #dbg_value(i32 15, !3753, !DIExpression(), !3749)
  %arrayidx14.15 = getelementptr inbounds nuw i8, ptr %sig, i32 3263, !dbg !3769
  store i8 0, ptr %arrayidx14.15, align 1, !dbg !3766
    #dbg_value(i32 16, !3753, !DIExpression(), !3749)
  %arrayidx14.16 = getelementptr inbounds nuw i8, ptr %sig, i32 3264, !dbg !3769
  store i8 0, ptr %arrayidx14.16, align 1, !dbg !3766
    #dbg_value(i32 17, !3753, !DIExpression(), !3749)
  %arrayidx14.17 = getelementptr inbounds nuw i8, ptr %sig, i32 3265, !dbg !3769
  store i8 0, ptr %arrayidx14.17, align 1, !dbg !3766
    #dbg_value(i32 18, !3753, !DIExpression(), !3749)
  %arrayidx14.18 = getelementptr inbounds nuw i8, ptr %sig, i32 3266, !dbg !3769
  store i8 0, ptr %arrayidx14.18, align 1, !dbg !3766
    #dbg_value(i32 19, !3753, !DIExpression(), !3749)
  %arrayidx14.19 = getelementptr inbounds nuw i8, ptr %sig, i32 3267, !dbg !3769
  store i8 0, ptr %arrayidx14.19, align 1, !dbg !3766
    #dbg_value(i32 20, !3753, !DIExpression(), !3749)
  %arrayidx14.20 = getelementptr inbounds nuw i8, ptr %sig, i32 3268, !dbg !3769
  store i8 0, ptr %arrayidx14.20, align 1, !dbg !3766
    #dbg_value(i32 21, !3753, !DIExpression(), !3749)
  %arrayidx14.21 = getelementptr inbounds nuw i8, ptr %sig, i32 3269, !dbg !3769
  store i8 0, ptr %arrayidx14.21, align 1, !dbg !3766
    #dbg_value(i32 22, !3753, !DIExpression(), !3749)
  %arrayidx14.22 = getelementptr inbounds nuw i8, ptr %sig, i32 3270, !dbg !3769
  store i8 0, ptr %arrayidx14.22, align 1, !dbg !3766
    #dbg_value(i32 23, !3753, !DIExpression(), !3749)
  %arrayidx14.23 = getelementptr inbounds nuw i8, ptr %sig, i32 3271, !dbg !3769
  store i8 0, ptr %arrayidx14.23, align 1, !dbg !3766
    #dbg_value(i32 24, !3753, !DIExpression(), !3749)
  %arrayidx14.24 = getelementptr inbounds nuw i8, ptr %sig, i32 3272, !dbg !3769
  store i8 0, ptr %arrayidx14.24, align 1, !dbg !3766
    #dbg_value(i32 25, !3753, !DIExpression(), !3749)
  %arrayidx14.25 = getelementptr inbounds nuw i8, ptr %sig, i32 3273, !dbg !3769
  store i8 0, ptr %arrayidx14.25, align 1, !dbg !3766
    #dbg_value(i32 26, !3753, !DIExpression(), !3749)
  %arrayidx14.26 = getelementptr inbounds nuw i8, ptr %sig, i32 3274, !dbg !3769
  store i8 0, ptr %arrayidx14.26, align 1, !dbg !3766
    #dbg_value(i32 27, !3753, !DIExpression(), !3749)
  %arrayidx14.27 = getelementptr inbounds nuw i8, ptr %sig, i32 3275, !dbg !3769
  store i8 0, ptr %arrayidx14.27, align 1, !dbg !3766
    #dbg_value(i32 28, !3753, !DIExpression(), !3749)
  %arrayidx14.28 = getelementptr inbounds nuw i8, ptr %sig, i32 3276, !dbg !3769
  store i8 0, ptr %arrayidx14.28, align 1, !dbg !3766
    #dbg_value(i32 29, !3753, !DIExpression(), !3749)
  %arrayidx14.29 = getelementptr inbounds nuw i8, ptr %sig, i32 3277, !dbg !3769
  store i8 0, ptr %arrayidx14.29, align 1, !dbg !3766
    #dbg_value(i32 30, !3753, !DIExpression(), !3749)
  %arrayidx14.30 = getelementptr inbounds nuw i8, ptr %sig, i32 3278, !dbg !3769
  store i8 0, ptr %arrayidx14.30, align 1, !dbg !3766
    #dbg_value(i32 31, !3753, !DIExpression(), !3749)
  %arrayidx14.31 = getelementptr inbounds nuw i8, ptr %sig, i32 3279, !dbg !3769
  store i8 0, ptr %arrayidx14.31, align 1, !dbg !3766
    #dbg_value(i32 32, !3753, !DIExpression(), !3749)
  %arrayidx14.32 = getelementptr inbounds nuw i8, ptr %sig, i32 3280, !dbg !3769
  store i8 0, ptr %arrayidx14.32, align 1, !dbg !3766
    #dbg_value(i32 33, !3753, !DIExpression(), !3749)
  %arrayidx14.33 = getelementptr inbounds nuw i8, ptr %sig, i32 3281, !dbg !3769
  store i8 0, ptr %arrayidx14.33, align 1, !dbg !3766
    #dbg_value(i32 34, !3753, !DIExpression(), !3749)
  %arrayidx14.34 = getelementptr inbounds nuw i8, ptr %sig, i32 3282, !dbg !3769
  store i8 0, ptr %arrayidx14.34, align 1, !dbg !3766
    #dbg_value(i32 35, !3753, !DIExpression(), !3749)
  %arrayidx14.35 = getelementptr inbounds nuw i8, ptr %sig, i32 3283, !dbg !3769
  store i8 0, ptr %arrayidx14.35, align 1, !dbg !3766
    #dbg_value(i32 36, !3753, !DIExpression(), !3749)
  %arrayidx14.36 = getelementptr inbounds nuw i8, ptr %sig, i32 3284, !dbg !3769
  store i8 0, ptr %arrayidx14.36, align 1, !dbg !3766
    #dbg_value(i32 37, !3753, !DIExpression(), !3749)
  %arrayidx14.37 = getelementptr inbounds nuw i8, ptr %sig, i32 3285, !dbg !3769
  store i8 0, ptr %arrayidx14.37, align 1, !dbg !3766
    #dbg_value(i32 38, !3753, !DIExpression(), !3749)
  %arrayidx14.38 = getelementptr inbounds nuw i8, ptr %sig, i32 3286, !dbg !3769
  store i8 0, ptr %arrayidx14.38, align 1, !dbg !3766
    #dbg_value(i32 39, !3753, !DIExpression(), !3749)
  %arrayidx14.39 = getelementptr inbounds nuw i8, ptr %sig, i32 3287, !dbg !3769
  store i8 0, ptr %arrayidx14.39, align 1, !dbg !3766
    #dbg_value(i32 40, !3753, !DIExpression(), !3749)
  %arrayidx14.40 = getelementptr inbounds nuw i8, ptr %sig, i32 3288, !dbg !3769
  store i8 0, ptr %arrayidx14.40, align 1, !dbg !3766
    #dbg_value(i32 41, !3753, !DIExpression(), !3749)
  %arrayidx14.41 = getelementptr inbounds nuw i8, ptr %sig, i32 3289, !dbg !3769
  store i8 0, ptr %arrayidx14.41, align 1, !dbg !3766
    #dbg_value(i32 42, !3753, !DIExpression(), !3749)
  %arrayidx14.42 = getelementptr inbounds nuw i8, ptr %sig, i32 3290, !dbg !3769
  store i8 0, ptr %arrayidx14.42, align 1, !dbg !3766
    #dbg_value(i32 43, !3753, !DIExpression(), !3749)
  %arrayidx14.43 = getelementptr inbounds nuw i8, ptr %sig, i32 3291, !dbg !3769
  store i8 0, ptr %arrayidx14.43, align 1, !dbg !3766
    #dbg_value(i32 44, !3753, !DIExpression(), !3749)
  %arrayidx14.44 = getelementptr inbounds nuw i8, ptr %sig, i32 3292, !dbg !3769
  store i8 0, ptr %arrayidx14.44, align 1, !dbg !3766
    #dbg_value(i32 45, !3753, !DIExpression(), !3749)
  %arrayidx14.45 = getelementptr inbounds nuw i8, ptr %sig, i32 3293, !dbg !3769
  store i8 0, ptr %arrayidx14.45, align 1, !dbg !3766
    #dbg_value(i32 46, !3753, !DIExpression(), !3749)
  %arrayidx14.46 = getelementptr inbounds nuw i8, ptr %sig, i32 3294, !dbg !3769
  store i8 0, ptr %arrayidx14.46, align 1, !dbg !3766
    #dbg_value(i32 47, !3753, !DIExpression(), !3749)
  %arrayidx14.47 = getelementptr inbounds nuw i8, ptr %sig, i32 3295, !dbg !3769
  store i8 0, ptr %arrayidx14.47, align 1, !dbg !3766
    #dbg_value(i32 48, !3753, !DIExpression(), !3749)
  %arrayidx14.48 = getelementptr inbounds nuw i8, ptr %sig, i32 3296, !dbg !3769
  store i8 0, ptr %arrayidx14.48, align 1, !dbg !3766
    #dbg_value(i32 49, !3753, !DIExpression(), !3749)
  %arrayidx14.49 = getelementptr inbounds nuw i8, ptr %sig, i32 3297, !dbg !3769
  store i8 0, ptr %arrayidx14.49, align 1, !dbg !3766
    #dbg_value(i32 50, !3753, !DIExpression(), !3749)
  %arrayidx14.50 = getelementptr inbounds nuw i8, ptr %sig, i32 3298, !dbg !3769
  store i8 0, ptr %arrayidx14.50, align 1, !dbg !3766
    #dbg_value(i32 51, !3753, !DIExpression(), !3749)
  %arrayidx14.51 = getelementptr inbounds nuw i8, ptr %sig, i32 3299, !dbg !3769
  store i8 0, ptr %arrayidx14.51, align 1, !dbg !3766
    #dbg_value(i32 52, !3753, !DIExpression(), !3749)
  %arrayidx14.52 = getelementptr inbounds nuw i8, ptr %sig, i32 3300, !dbg !3769
  store i8 0, ptr %arrayidx14.52, align 1, !dbg !3766
    #dbg_value(i32 53, !3753, !DIExpression(), !3749)
  %arrayidx14.53 = getelementptr inbounds nuw i8, ptr %sig, i32 3301, !dbg !3769
  store i8 0, ptr %arrayidx14.53, align 1, !dbg !3766
    #dbg_value(i32 54, !3753, !DIExpression(), !3749)
  %arrayidx14.54 = getelementptr inbounds nuw i8, ptr %sig, i32 3302, !dbg !3769
  store i8 0, ptr %arrayidx14.54, align 1, !dbg !3766
    #dbg_value(i32 55, !3753, !DIExpression(), !3749)
  %arrayidx14.55 = getelementptr inbounds nuw i8, ptr %sig, i32 3303, !dbg !3769
  store i8 0, ptr %arrayidx14.55, align 1, !dbg !3766
    #dbg_value(i32 56, !3753, !DIExpression(), !3749)
  %arrayidx14.56 = getelementptr inbounds nuw i8, ptr %sig, i32 3304, !dbg !3769
  store i8 0, ptr %arrayidx14.56, align 1, !dbg !3766
    #dbg_value(i32 57, !3753, !DIExpression(), !3749)
  %arrayidx14.57 = getelementptr inbounds nuw i8, ptr %sig, i32 3305, !dbg !3769
  store i8 0, ptr %arrayidx14.57, align 1, !dbg !3766
    #dbg_value(i32 58, !3753, !DIExpression(), !3749)
  %arrayidx14.58 = getelementptr inbounds nuw i8, ptr %sig, i32 3306, !dbg !3769
  store i8 0, ptr %arrayidx14.58, align 1, !dbg !3766
    #dbg_value(i32 59, !3753, !DIExpression(), !3749)
  %arrayidx14.59 = getelementptr inbounds nuw i8, ptr %sig, i32 3307, !dbg !3769
  store i8 0, ptr %arrayidx14.59, align 1, !dbg !3766
    #dbg_value(i32 60, !3753, !DIExpression(), !3749)
  %arrayidx14.60 = getelementptr inbounds nuw i8, ptr %sig, i32 3308, !dbg !3769
  store i8 0, ptr %arrayidx14.60, align 1, !dbg !3766
    #dbg_value(i32 61, !3753, !DIExpression(), !3749)
  %invariant.gep = getelementptr inbounds nuw i8, ptr %sig, i32 3303, !dbg !3770
    #dbg_value(i32 0, !3772, !DIExpression(), !3749)
    #dbg_value(i32 0, !3753, !DIExpression(), !3749)
    #dbg_value(i32 0, !3753, !DIExpression(), !3749)
    #dbg_value(i32 0, !3772, !DIExpression(), !3749)
    #dbg_value(i32 0, !3773, !DIExpression(), !3749)
  br label %for.body23, !dbg !3774

for.body23:                                       ; preds = %entry, %for.inc29
  %k.129 = phi i32 [ 0, %entry ], [ %k.2, %for.inc29 ]
  %j.028 = phi i32 [ 0, %entry ], [ %inc30, %for.inc29 ]
    #dbg_value(i32 %k.129, !3772, !DIExpression(), !3749)
    #dbg_value(i32 %j.028, !3773, !DIExpression(), !3749)
  %arrayidx25 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 0, i32 %j.028, !dbg !3778
  %48 = load i32, ptr %arrayidx25, align 4, !dbg !3778
  %cmp26.not = icmp eq i32 %48, 0, !dbg !3781
  br i1 %cmp26.not, label %for.inc29, label %if.then, !dbg !3781

if.then:                                          ; preds = %for.body23
  %conv = trunc nuw i32 %j.028 to i8, !dbg !3782
  %inc27 = add i32 %k.129, 1, !dbg !3783
    #dbg_value(i32 %inc27, !3772, !DIExpression(), !3749)
  %arrayidx28 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129, !dbg !3784
  store i8 %conv, ptr %arrayidx28, align 1, !dbg !3785
  br label %for.inc29, !dbg !3784

for.inc29:                                        ; preds = %for.body23, %if.then
  %k.2 = phi i32 [ %inc27, %if.then ], [ %k.129, %for.body23 ], !dbg !3749
    #dbg_value(i32 %k.2, !3772, !DIExpression(), !3749)
  %inc30 = add nuw nsw i32 %j.028, 1, !dbg !3786
    #dbg_value(i32 %inc30, !3773, !DIExpression(), !3749)
  %exitcond.not = icmp eq i32 %inc30, 256, !dbg !3787
  br i1 %exitcond.not, label %for.end31, label %for.body23, !dbg !3774, !llvm.loop !3788

for.end31:                                        ; preds = %for.inc29
  %conv32 = trunc i32 %k.2 to i8, !dbg !3790
  store i8 %conv32, ptr %invariant.gep, align 1, !dbg !3791
    #dbg_value(i32 %k.2, !3772, !DIExpression(), !3749)
    #dbg_value(i32 1, !3753, !DIExpression(), !3749)
    #dbg_value(i32 0, !3773, !DIExpression(), !3749)
  br label %for.body23.1, !dbg !3774

for.body23.1:                                     ; preds = %for.inc29.1, %for.end31
  %k.129.1 = phi i32 [ %k.2, %for.end31 ], [ %k.2.1, %for.inc29.1 ]
  %j.028.1 = phi i32 [ 0, %for.end31 ], [ %inc30.1, %for.inc29.1 ]
    #dbg_value(i32 %k.129.1, !3772, !DIExpression(), !3749)
    #dbg_value(i32 %j.028.1, !3773, !DIExpression(), !3749)
  %arrayidx25.1 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 1, i32 %j.028.1, !dbg !3778
  %49 = load i32, ptr %arrayidx25.1, align 4, !dbg !3778
  %cmp26.not.1 = icmp eq i32 %49, 0, !dbg !3781
  br i1 %cmp26.not.1, label %for.inc29.1, label %if.then.1, !dbg !3781

if.then.1:                                        ; preds = %for.body23.1
  %conv.1 = trunc nuw i32 %j.028.1 to i8, !dbg !3782
  %inc27.1 = add i32 %k.129.1, 1, !dbg !3783
    #dbg_value(i32 %inc27.1, !3772, !DIExpression(), !3749)
  %arrayidx28.1 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.1, !dbg !3784
  store i8 %conv.1, ptr %arrayidx28.1, align 1, !dbg !3785
  br label %for.inc29.1, !dbg !3784

for.inc29.1:                                      ; preds = %if.then.1, %for.body23.1
  %k.2.1 = phi i32 [ %inc27.1, %if.then.1 ], [ %k.129.1, %for.body23.1 ], !dbg !3749
    #dbg_value(i32 %k.2.1, !3772, !DIExpression(), !3749)
  %inc30.1 = add nuw nsw i32 %j.028.1, 1, !dbg !3786
    #dbg_value(i32 %inc30.1, !3773, !DIExpression(), !3749)
  %exitcond.1.not = icmp eq i32 %inc30.1, 256, !dbg !3787
  br i1 %exitcond.1.not, label %for.end31.1, label %for.body23.1, !dbg !3774, !llvm.loop !3788

for.end31.1:                                      ; preds = %for.inc29.1
  %conv32.1 = trunc i32 %k.2.1 to i8, !dbg !3790
  %gep.1 = getelementptr inbounds nuw i8, ptr %sig, i32 3304, !dbg !3792
  store i8 %conv32.1, ptr %gep.1, align 1, !dbg !3791
    #dbg_value(i32 %k.2.1, !3772, !DIExpression(), !3749)
    #dbg_value(i32 2, !3753, !DIExpression(), !3749)
    #dbg_value(i32 0, !3773, !DIExpression(), !3749)
  br label %for.body23.2, !dbg !3774

for.body23.2:                                     ; preds = %for.inc29.2, %for.end31.1
  %k.129.2 = phi i32 [ %k.2.1, %for.end31.1 ], [ %k.2.2, %for.inc29.2 ]
  %j.028.2 = phi i32 [ 0, %for.end31.1 ], [ %inc30.2, %for.inc29.2 ]
    #dbg_value(i32 %k.129.2, !3772, !DIExpression(), !3749)
    #dbg_value(i32 %j.028.2, !3773, !DIExpression(), !3749)
  %arrayidx25.2 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 2, i32 %j.028.2, !dbg !3778
  %50 = load i32, ptr %arrayidx25.2, align 4, !dbg !3778
  %cmp26.not.2 = icmp eq i32 %50, 0, !dbg !3781
  br i1 %cmp26.not.2, label %for.inc29.2, label %if.then.2, !dbg !3781

if.then.2:                                        ; preds = %for.body23.2
  %conv.2 = trunc nuw i32 %j.028.2 to i8, !dbg !3782
  %inc27.2 = add i32 %k.129.2, 1, !dbg !3783
    #dbg_value(i32 %inc27.2, !3772, !DIExpression(), !3749)
  %arrayidx28.2 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.2, !dbg !3784
  store i8 %conv.2, ptr %arrayidx28.2, align 1, !dbg !3785
  br label %for.inc29.2, !dbg !3784

for.inc29.2:                                      ; preds = %if.then.2, %for.body23.2
  %k.2.2 = phi i32 [ %inc27.2, %if.then.2 ], [ %k.129.2, %for.body23.2 ], !dbg !3749
    #dbg_value(i32 %k.2.2, !3772, !DIExpression(), !3749)
  %inc30.2 = add nuw nsw i32 %j.028.2, 1, !dbg !3786
    #dbg_value(i32 %inc30.2, !3773, !DIExpression(), !3749)
  %exitcond.2.not = icmp eq i32 %inc30.2, 256, !dbg !3787
  br i1 %exitcond.2.not, label %for.end31.2, label %for.body23.2, !dbg !3774, !llvm.loop !3788

for.end31.2:                                      ; preds = %for.inc29.2
  %conv32.2 = trunc i32 %k.2.2 to i8, !dbg !3790
  %gep.2 = getelementptr inbounds nuw i8, ptr %sig, i32 3305, !dbg !3792
  store i8 %conv32.2, ptr %gep.2, align 1, !dbg !3791
    #dbg_value(i32 %k.2.2, !3772, !DIExpression(), !3749)
    #dbg_value(i32 3, !3753, !DIExpression(), !3749)
    #dbg_value(i32 0, !3773, !DIExpression(), !3749)
  br label %for.body23.3, !dbg !3774

for.body23.3:                                     ; preds = %for.inc29.3, %for.end31.2
  %k.129.3 = phi i32 [ %k.2.2, %for.end31.2 ], [ %k.2.3, %for.inc29.3 ]
  %j.028.3 = phi i32 [ 0, %for.end31.2 ], [ %inc30.3, %for.inc29.3 ]
    #dbg_value(i32 %k.129.3, !3772, !DIExpression(), !3749)
    #dbg_value(i32 %j.028.3, !3773, !DIExpression(), !3749)
  %arrayidx25.3 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 3, i32 %j.028.3, !dbg !3778
  %51 = load i32, ptr %arrayidx25.3, align 4, !dbg !3778
  %cmp26.not.3 = icmp eq i32 %51, 0, !dbg !3781
  br i1 %cmp26.not.3, label %for.inc29.3, label %if.then.3, !dbg !3781

if.then.3:                                        ; preds = %for.body23.3
  %conv.3 = trunc nuw i32 %j.028.3 to i8, !dbg !3782
  %inc27.3 = add i32 %k.129.3, 1, !dbg !3783
    #dbg_value(i32 %inc27.3, !3772, !DIExpression(), !3749)
  %arrayidx28.3 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.3, !dbg !3784
  store i8 %conv.3, ptr %arrayidx28.3, align 1, !dbg !3785
  br label %for.inc29.3, !dbg !3784

for.inc29.3:                                      ; preds = %if.then.3, %for.body23.3
  %k.2.3 = phi i32 [ %inc27.3, %if.then.3 ], [ %k.129.3, %for.body23.3 ], !dbg !3749
    #dbg_value(i32 %k.2.3, !3772, !DIExpression(), !3749)
  %inc30.3 = add nuw nsw i32 %j.028.3, 1, !dbg !3786
    #dbg_value(i32 %inc30.3, !3773, !DIExpression(), !3749)
  %exitcond.3.not = icmp eq i32 %inc30.3, 256, !dbg !3787
  br i1 %exitcond.3.not, label %for.end31.3, label %for.body23.3, !dbg !3774, !llvm.loop !3788

for.end31.3:                                      ; preds = %for.inc29.3
  %conv32.3 = trunc i32 %k.2.3 to i8, !dbg !3790
  %gep.3 = getelementptr inbounds nuw i8, ptr %sig, i32 3306, !dbg !3792
  store i8 %conv32.3, ptr %gep.3, align 1, !dbg !3791
    #dbg_value(i32 %k.2.3, !3772, !DIExpression(), !3749)
    #dbg_value(i32 4, !3753, !DIExpression(), !3749)
    #dbg_value(i32 0, !3773, !DIExpression(), !3749)
  br label %for.body23.4, !dbg !3774

for.body23.4:                                     ; preds = %for.inc29.4, %for.end31.3
  %k.129.4 = phi i32 [ %k.2.3, %for.end31.3 ], [ %k.2.4, %for.inc29.4 ]
  %j.028.4 = phi i32 [ 0, %for.end31.3 ], [ %inc30.4, %for.inc29.4 ]
    #dbg_value(i32 %k.129.4, !3772, !DIExpression(), !3749)
    #dbg_value(i32 %j.028.4, !3773, !DIExpression(), !3749)
  %arrayidx25.4 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 4, i32 %j.028.4, !dbg !3778
  %52 = load i32, ptr %arrayidx25.4, align 4, !dbg !3778
  %cmp26.not.4 = icmp eq i32 %52, 0, !dbg !3781
  br i1 %cmp26.not.4, label %for.inc29.4, label %if.then.4, !dbg !3781

if.then.4:                                        ; preds = %for.body23.4
  %conv.4 = trunc nuw i32 %j.028.4 to i8, !dbg !3782
  %inc27.4 = add i32 %k.129.4, 1, !dbg !3783
    #dbg_value(i32 %inc27.4, !3772, !DIExpression(), !3749)
  %arrayidx28.4 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.4, !dbg !3784
  store i8 %conv.4, ptr %arrayidx28.4, align 1, !dbg !3785
  br label %for.inc29.4, !dbg !3784

for.inc29.4:                                      ; preds = %if.then.4, %for.body23.4
  %k.2.4 = phi i32 [ %inc27.4, %if.then.4 ], [ %k.129.4, %for.body23.4 ], !dbg !3749
    #dbg_value(i32 %k.2.4, !3772, !DIExpression(), !3749)
  %inc30.4 = add nuw nsw i32 %j.028.4, 1, !dbg !3786
    #dbg_value(i32 %inc30.4, !3773, !DIExpression(), !3749)
  %exitcond.4.not = icmp eq i32 %inc30.4, 256, !dbg !3787
  br i1 %exitcond.4.not, label %for.end31.4, label %for.body23.4, !dbg !3774, !llvm.loop !3788

for.end31.4:                                      ; preds = %for.inc29.4
  %conv32.4 = trunc i32 %k.2.4 to i8, !dbg !3790
  %gep.4 = getelementptr inbounds nuw i8, ptr %sig, i32 3307, !dbg !3792
  store i8 %conv32.4, ptr %gep.4, align 1, !dbg !3791
    #dbg_value(i32 %k.2.4, !3772, !DIExpression(), !3749)
    #dbg_value(i32 5, !3753, !DIExpression(), !3749)
    #dbg_value(i32 0, !3773, !DIExpression(), !3749)
  br label %for.body23.5, !dbg !3774

for.body23.5:                                     ; preds = %for.inc29.5, %for.end31.4
  %k.129.5 = phi i32 [ %k.2.4, %for.end31.4 ], [ %k.2.5, %for.inc29.5 ]
  %j.028.5 = phi i32 [ 0, %for.end31.4 ], [ %inc30.5, %for.inc29.5 ]
    #dbg_value(i32 %k.129.5, !3772, !DIExpression(), !3749)
    #dbg_value(i32 %j.028.5, !3773, !DIExpression(), !3749)
  %arrayidx25.5 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 5, i32 %j.028.5, !dbg !3778
  %53 = load i32, ptr %arrayidx25.5, align 4, !dbg !3778
  %cmp26.not.5 = icmp eq i32 %53, 0, !dbg !3781
  br i1 %cmp26.not.5, label %for.inc29.5, label %if.then.5, !dbg !3781

if.then.5:                                        ; preds = %for.body23.5
  %conv.5 = trunc nuw i32 %j.028.5 to i8, !dbg !3782
  %inc27.5 = add i32 %k.129.5, 1, !dbg !3783
    #dbg_value(i32 %inc27.5, !3772, !DIExpression(), !3749)
  %arrayidx28.5 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.5, !dbg !3784
  store i8 %conv.5, ptr %arrayidx28.5, align 1, !dbg !3785
  br label %for.inc29.5, !dbg !3784

for.inc29.5:                                      ; preds = %if.then.5, %for.body23.5
  %k.2.5 = phi i32 [ %inc27.5, %if.then.5 ], [ %k.129.5, %for.body23.5 ], !dbg !3749
    #dbg_value(i32 %k.2.5, !3772, !DIExpression(), !3749)
  %inc30.5 = add nuw nsw i32 %j.028.5, 1, !dbg !3786
    #dbg_value(i32 %inc30.5, !3773, !DIExpression(), !3749)
  %exitcond.5.not = icmp eq i32 %inc30.5, 256, !dbg !3787
  br i1 %exitcond.5.not, label %for.end31.5, label %for.body23.5, !dbg !3774, !llvm.loop !3788

for.end31.5:                                      ; preds = %for.inc29.5
  %conv32.5 = trunc i32 %k.2.5 to i8, !dbg !3790
  %gep.5 = getelementptr inbounds nuw i8, ptr %sig, i32 3308, !dbg !3792
  store i8 %conv32.5, ptr %gep.5, align 1, !dbg !3791
    #dbg_value(i32 %k.2.5, !3772, !DIExpression(), !3749)
    #dbg_value(i32 6, !3753, !DIExpression(), !3749)
  ret void, !dbg !3793
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium3_ref_unpack_sig(ptr nocapture noundef writeonly initializes((0, 48)) %c, ptr nocapture noundef writeonly %z, ptr nocapture noundef writeonly %h, ptr nocapture noundef readonly %sig) local_unnamed_addr #2 !dbg !3794 {
entry:
    #dbg_value(ptr %c, !3797, !DIExpression(), !3798)
    #dbg_value(ptr %z, !3799, !DIExpression(), !3798)
    #dbg_value(ptr %h, !3800, !DIExpression(), !3798)
    #dbg_value(ptr %sig, !3801, !DIExpression(), !3798)
    #dbg_value(i32 0, !3802, !DIExpression(), !3798)
  %0 = load i8, ptr %sig, align 1, !dbg !3803
  store i8 %0, ptr %c, align 1, !dbg !3806
    #dbg_value(i32 1, !3802, !DIExpression(), !3798)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %sig, i32 1, !dbg !3803
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3803
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %c, i32 1, !dbg !3807
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3806
    #dbg_value(i32 2, !3802, !DIExpression(), !3798)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %sig, i32 2, !dbg !3803
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3803
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %c, i32 2, !dbg !3807
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3806
    #dbg_value(i32 3, !3802, !DIExpression(), !3798)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %sig, i32 3, !dbg !3803
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3803
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %c, i32 3, !dbg !3807
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3806
    #dbg_value(i32 4, !3802, !DIExpression(), !3798)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %sig, i32 4, !dbg !3803
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3803
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %c, i32 4, !dbg !3807
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3806
    #dbg_value(i32 5, !3802, !DIExpression(), !3798)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %sig, i32 5, !dbg !3803
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3803
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %c, i32 5, !dbg !3807
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3806
    #dbg_value(i32 6, !3802, !DIExpression(), !3798)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %sig, i32 6, !dbg !3803
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3803
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %c, i32 6, !dbg !3807
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3806
    #dbg_value(i32 7, !3802, !DIExpression(), !3798)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %sig, i32 7, !dbg !3803
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3803
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %c, i32 7, !dbg !3807
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3806
    #dbg_value(i32 8, !3802, !DIExpression(), !3798)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %sig, i32 8, !dbg !3803
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3803
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %c, i32 8, !dbg !3807
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3806
    #dbg_value(i32 9, !3802, !DIExpression(), !3798)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %sig, i32 9, !dbg !3803
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3803
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %c, i32 9, !dbg !3807
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3806
    #dbg_value(i32 10, !3802, !DIExpression(), !3798)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %sig, i32 10, !dbg !3803
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3803
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %c, i32 10, !dbg !3807
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3806
    #dbg_value(i32 11, !3802, !DIExpression(), !3798)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %sig, i32 11, !dbg !3803
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3803
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %c, i32 11, !dbg !3807
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3806
    #dbg_value(i32 12, !3802, !DIExpression(), !3798)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %sig, i32 12, !dbg !3803
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3803
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %c, i32 12, !dbg !3807
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3806
    #dbg_value(i32 13, !3802, !DIExpression(), !3798)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %sig, i32 13, !dbg !3803
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3803
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %c, i32 13, !dbg !3807
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3806
    #dbg_value(i32 14, !3802, !DIExpression(), !3798)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %sig, i32 14, !dbg !3803
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3803
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %c, i32 14, !dbg !3807
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3806
    #dbg_value(i32 15, !3802, !DIExpression(), !3798)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %sig, i32 15, !dbg !3803
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3803
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %c, i32 15, !dbg !3807
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3806
    #dbg_value(i32 16, !3802, !DIExpression(), !3798)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %sig, i32 16, !dbg !3803
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3803
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %c, i32 16, !dbg !3807
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3806
    #dbg_value(i32 17, !3802, !DIExpression(), !3798)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %sig, i32 17, !dbg !3803
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3803
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %c, i32 17, !dbg !3807
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3806
    #dbg_value(i32 18, !3802, !DIExpression(), !3798)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %sig, i32 18, !dbg !3803
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3803
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %c, i32 18, !dbg !3807
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3806
    #dbg_value(i32 19, !3802, !DIExpression(), !3798)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %sig, i32 19, !dbg !3803
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3803
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %c, i32 19, !dbg !3807
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3806
    #dbg_value(i32 20, !3802, !DIExpression(), !3798)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %sig, i32 20, !dbg !3803
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3803
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %c, i32 20, !dbg !3807
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3806
    #dbg_value(i32 21, !3802, !DIExpression(), !3798)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %sig, i32 21, !dbg !3803
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3803
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %c, i32 21, !dbg !3807
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3806
    #dbg_value(i32 22, !3802, !DIExpression(), !3798)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %sig, i32 22, !dbg !3803
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3803
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %c, i32 22, !dbg !3807
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3806
    #dbg_value(i32 23, !3802, !DIExpression(), !3798)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %sig, i32 23, !dbg !3803
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3803
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %c, i32 23, !dbg !3807
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3806
    #dbg_value(i32 24, !3802, !DIExpression(), !3798)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %sig, i32 24, !dbg !3803
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3803
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %c, i32 24, !dbg !3807
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3806
    #dbg_value(i32 25, !3802, !DIExpression(), !3798)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %sig, i32 25, !dbg !3803
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3803
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %c, i32 25, !dbg !3807
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3806
    #dbg_value(i32 26, !3802, !DIExpression(), !3798)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %sig, i32 26, !dbg !3803
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3803
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %c, i32 26, !dbg !3807
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3806
    #dbg_value(i32 27, !3802, !DIExpression(), !3798)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %sig, i32 27, !dbg !3803
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3803
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %c, i32 27, !dbg !3807
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3806
    #dbg_value(i32 28, !3802, !DIExpression(), !3798)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %sig, i32 28, !dbg !3803
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3803
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %c, i32 28, !dbg !3807
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3806
    #dbg_value(i32 29, !3802, !DIExpression(), !3798)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %sig, i32 29, !dbg !3803
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3803
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %c, i32 29, !dbg !3807
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3806
    #dbg_value(i32 30, !3802, !DIExpression(), !3798)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %sig, i32 30, !dbg !3803
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3803
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %c, i32 30, !dbg !3807
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3806
    #dbg_value(i32 31, !3802, !DIExpression(), !3798)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %sig, i32 31, !dbg !3803
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3803
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %c, i32 31, !dbg !3807
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3806
    #dbg_value(i32 32, !3802, !DIExpression(), !3798)
  %arrayidx.32 = getelementptr inbounds nuw i8, ptr %sig, i32 32, !dbg !3803
  %32 = load i8, ptr %arrayidx.32, align 1, !dbg !3803
  %arrayidx1.32 = getelementptr inbounds nuw i8, ptr %c, i32 32, !dbg !3807
  store i8 %32, ptr %arrayidx1.32, align 1, !dbg !3806
    #dbg_value(i32 33, !3802, !DIExpression(), !3798)
  %arrayidx.33 = getelementptr inbounds nuw i8, ptr %sig, i32 33, !dbg !3803
  %33 = load i8, ptr %arrayidx.33, align 1, !dbg !3803
  %arrayidx1.33 = getelementptr inbounds nuw i8, ptr %c, i32 33, !dbg !3807
  store i8 %33, ptr %arrayidx1.33, align 1, !dbg !3806
    #dbg_value(i32 34, !3802, !DIExpression(), !3798)
  %arrayidx.34 = getelementptr inbounds nuw i8, ptr %sig, i32 34, !dbg !3803
  %34 = load i8, ptr %arrayidx.34, align 1, !dbg !3803
  %arrayidx1.34 = getelementptr inbounds nuw i8, ptr %c, i32 34, !dbg !3807
  store i8 %34, ptr %arrayidx1.34, align 1, !dbg !3806
    #dbg_value(i32 35, !3802, !DIExpression(), !3798)
  %arrayidx.35 = getelementptr inbounds nuw i8, ptr %sig, i32 35, !dbg !3803
  %35 = load i8, ptr %arrayidx.35, align 1, !dbg !3803
  %arrayidx1.35 = getelementptr inbounds nuw i8, ptr %c, i32 35, !dbg !3807
  store i8 %35, ptr %arrayidx1.35, align 1, !dbg !3806
    #dbg_value(i32 36, !3802, !DIExpression(), !3798)
  %arrayidx.36 = getelementptr inbounds nuw i8, ptr %sig, i32 36, !dbg !3803
  %36 = load i8, ptr %arrayidx.36, align 1, !dbg !3803
  %arrayidx1.36 = getelementptr inbounds nuw i8, ptr %c, i32 36, !dbg !3807
  store i8 %36, ptr %arrayidx1.36, align 1, !dbg !3806
    #dbg_value(i32 37, !3802, !DIExpression(), !3798)
  %arrayidx.37 = getelementptr inbounds nuw i8, ptr %sig, i32 37, !dbg !3803
  %37 = load i8, ptr %arrayidx.37, align 1, !dbg !3803
  %arrayidx1.37 = getelementptr inbounds nuw i8, ptr %c, i32 37, !dbg !3807
  store i8 %37, ptr %arrayidx1.37, align 1, !dbg !3806
    #dbg_value(i32 38, !3802, !DIExpression(), !3798)
  %arrayidx.38 = getelementptr inbounds nuw i8, ptr %sig, i32 38, !dbg !3803
  %38 = load i8, ptr %arrayidx.38, align 1, !dbg !3803
  %arrayidx1.38 = getelementptr inbounds nuw i8, ptr %c, i32 38, !dbg !3807
  store i8 %38, ptr %arrayidx1.38, align 1, !dbg !3806
    #dbg_value(i32 39, !3802, !DIExpression(), !3798)
  %arrayidx.39 = getelementptr inbounds nuw i8, ptr %sig, i32 39, !dbg !3803
  %39 = load i8, ptr %arrayidx.39, align 1, !dbg !3803
  %arrayidx1.39 = getelementptr inbounds nuw i8, ptr %c, i32 39, !dbg !3807
  store i8 %39, ptr %arrayidx1.39, align 1, !dbg !3806
    #dbg_value(i32 40, !3802, !DIExpression(), !3798)
  %arrayidx.40 = getelementptr inbounds nuw i8, ptr %sig, i32 40, !dbg !3803
  %40 = load i8, ptr %arrayidx.40, align 1, !dbg !3803
  %arrayidx1.40 = getelementptr inbounds nuw i8, ptr %c, i32 40, !dbg !3807
  store i8 %40, ptr %arrayidx1.40, align 1, !dbg !3806
    #dbg_value(i32 41, !3802, !DIExpression(), !3798)
  %arrayidx.41 = getelementptr inbounds nuw i8, ptr %sig, i32 41, !dbg !3803
  %41 = load i8, ptr %arrayidx.41, align 1, !dbg !3803
  %arrayidx1.41 = getelementptr inbounds nuw i8, ptr %c, i32 41, !dbg !3807
  store i8 %41, ptr %arrayidx1.41, align 1, !dbg !3806
    #dbg_value(i32 42, !3802, !DIExpression(), !3798)
  %arrayidx.42 = getelementptr inbounds nuw i8, ptr %sig, i32 42, !dbg !3803
  %42 = load i8, ptr %arrayidx.42, align 1, !dbg !3803
  %arrayidx1.42 = getelementptr inbounds nuw i8, ptr %c, i32 42, !dbg !3807
  store i8 %42, ptr %arrayidx1.42, align 1, !dbg !3806
    #dbg_value(i32 43, !3802, !DIExpression(), !3798)
  %arrayidx.43 = getelementptr inbounds nuw i8, ptr %sig, i32 43, !dbg !3803
  %43 = load i8, ptr %arrayidx.43, align 1, !dbg !3803
  %arrayidx1.43 = getelementptr inbounds nuw i8, ptr %c, i32 43, !dbg !3807
  store i8 %43, ptr %arrayidx1.43, align 1, !dbg !3806
    #dbg_value(i32 44, !3802, !DIExpression(), !3798)
  %arrayidx.44 = getelementptr inbounds nuw i8, ptr %sig, i32 44, !dbg !3803
  %44 = load i8, ptr %arrayidx.44, align 1, !dbg !3803
  %arrayidx1.44 = getelementptr inbounds nuw i8, ptr %c, i32 44, !dbg !3807
  store i8 %44, ptr %arrayidx1.44, align 1, !dbg !3806
    #dbg_value(i32 45, !3802, !DIExpression(), !3798)
  %arrayidx.45 = getelementptr inbounds nuw i8, ptr %sig, i32 45, !dbg !3803
  %45 = load i8, ptr %arrayidx.45, align 1, !dbg !3803
  %arrayidx1.45 = getelementptr inbounds nuw i8, ptr %c, i32 45, !dbg !3807
  store i8 %45, ptr %arrayidx1.45, align 1, !dbg !3806
    #dbg_value(i32 46, !3802, !DIExpression(), !3798)
  %arrayidx.46 = getelementptr inbounds nuw i8, ptr %sig, i32 46, !dbg !3803
  %46 = load i8, ptr %arrayidx.46, align 1, !dbg !3803
  %arrayidx1.46 = getelementptr inbounds nuw i8, ptr %c, i32 46, !dbg !3807
  store i8 %46, ptr %arrayidx1.46, align 1, !dbg !3806
    #dbg_value(i32 47, !3802, !DIExpression(), !3798)
  %arrayidx.47 = getelementptr inbounds nuw i8, ptr %sig, i32 47, !dbg !3803
  %47 = load i8, ptr %arrayidx.47, align 1, !dbg !3803
  %arrayidx1.47 = getelementptr inbounds nuw i8, ptr %c, i32 47, !dbg !3807
  store i8 %47, ptr %arrayidx1.47, align 1, !dbg !3806
    #dbg_value(i32 48, !3802, !DIExpression(), !3798)
  %add.ptr = getelementptr inbounds nuw i8, ptr %sig, i32 48, !dbg !3808
    #dbg_value(ptr %add.ptr, !3801, !DIExpression(), !3798)
    #dbg_value(i32 0, !3802, !DIExpression(), !3798)
  tail call void @pqcrystals_dilithium3_ref_polyz_unpack(ptr noundef %z, ptr noundef nonnull %add.ptr) #10, !dbg !3809
    #dbg_value(i32 1, !3802, !DIExpression(), !3798)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %z, i32 1024, !dbg !3812
  %add.ptr6.1 = getelementptr inbounds nuw i8, ptr %sig, i32 688, !dbg !3813
  tail call void @pqcrystals_dilithium3_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.1, ptr noundef nonnull %add.ptr6.1) #10, !dbg !3809
    #dbg_value(i32 2, !3802, !DIExpression(), !3798)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %z, i32 2048, !dbg !3812
  %add.ptr6.2 = getelementptr inbounds nuw i8, ptr %sig, i32 1328, !dbg !3813
  tail call void @pqcrystals_dilithium3_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.2, ptr noundef nonnull %add.ptr6.2) #10, !dbg !3809
    #dbg_value(i32 3, !3802, !DIExpression(), !3798)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %z, i32 3072, !dbg !3812
  %add.ptr6.3 = getelementptr inbounds nuw i8, ptr %sig, i32 1968, !dbg !3813
  tail call void @pqcrystals_dilithium3_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.3, ptr noundef nonnull %add.ptr6.3) #10, !dbg !3809
    #dbg_value(i32 4, !3802, !DIExpression(), !3798)
  %arrayidx5.4 = getelementptr inbounds nuw i8, ptr %z, i32 4096, !dbg !3812
  %add.ptr6.4 = getelementptr inbounds nuw i8, ptr %sig, i32 2608, !dbg !3813
  tail call void @pqcrystals_dilithium3_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.4, ptr noundef nonnull %add.ptr6.4) #10, !dbg !3809
    #dbg_value(i32 5, !3802, !DIExpression(), !3798)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sig, i32 3248, !dbg !3814
    #dbg_value(ptr %add.ptr10, !3801, !DIExpression(), !3798)
    #dbg_value(i32 0, !3815, !DIExpression(), !3798)
    #dbg_value(i32 0, !3802, !DIExpression(), !3798)
  %invariant.gep = getelementptr inbounds nuw i8, ptr %sig, i32 3303, !dbg !3816
  br label %for.cond14.preheader, !dbg !3818

for.cond14.preheader:                             ; preds = %entry, %for.end52
  %k.054 = phi i32 [ 0, %entry ], [ %conv33.lcssa, %for.end52 ]
  %i.253 = phi i32 [ 0, %entry ], [ %inc57, %for.end52 ]
    #dbg_value(i32 %k.054, !3815, !DIExpression(), !3798)
    #dbg_value(i32 %i.253, !3802, !DIExpression(), !3798)
    #dbg_value(i32 0, !3819, !DIExpression(), !3798)
  br label %for.body16, !dbg !3820

for.cond59.preheader:                             ; preds = %for.end52
    #dbg_value(i32 %conv33.lcssa, !3819, !DIExpression(), !3798)
  %cmp6055 = icmp samesign ult i32 %conv33.lcssa, 55, !dbg !3824
  br i1 %cmp6055, label %for.body62, label %return, !dbg !3827

for.body16:                                       ; preds = %for.cond14.preheader, %for.body16
  %j.049 = phi i32 [ 0, %for.cond14.preheader ], [ %inc20, %for.body16 ]
    #dbg_value(i32 %j.049, !3819, !DIExpression(), !3798)
  %arrayidx18 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 %i.253, i32 %j.049, !dbg !3828
  store i32 0, ptr %arrayidx18, align 4, !dbg !3830
  %inc20 = add nuw nsw i32 %j.049, 1, !dbg !3831
    #dbg_value(i32 %inc20, !3819, !DIExpression(), !3798)
  %exitcond.not = icmp eq i32 %inc20, 256, !dbg !3832
  br i1 %exitcond.not, label %for.end21, label %for.body16, !dbg !3820, !llvm.loop !3833

for.end21:                                        ; preds = %for.body16
  %gep = getelementptr inbounds nuw i8, ptr %invariant.gep, i32 %i.253, !dbg !3835
  %48 = load i8, ptr %gep, align 1, !dbg !3835
  %conv = zext i8 %48 to i32, !dbg !3835
  %cmp23 = icmp samesign ugt i32 %k.054, %conv, !dbg !3837
  %cmp28 = icmp ugt i8 %48, 55
  %or.cond = or i1 %cmp28, %cmp23, !dbg !3838
  br i1 %or.cond, label %return, label %for.cond30.preheader, !dbg !3838

for.cond30.preheader:                             ; preds = %for.end21
    #dbg_value(i32 %k.054, !3819, !DIExpression(), !3798)
  %cmp3451 = icmp samesign ult i32 %k.054, %conv, !dbg !3839
  br i1 %cmp3451, label %if.end46.peel, label %for.end52, !dbg !3842

if.end46.peel:                                    ; preds = %for.cond30.preheader
    #dbg_value(i32 %k.054, !3819, !DIExpression(), !3798)
  %arrayidx48.peel.phi.trans.insert = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.054
  %.pre = load i8, ptr %arrayidx48.peel.phi.trans.insert, align 1, !dbg !3843
  %idxprom.peel = zext i8 %.pre to i32, !dbg !3845
  %arrayidx49.peel = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 %i.253, i32 %idxprom.peel, !dbg !3845
  store i32 1, ptr %arrayidx49.peel, align 4, !dbg !3846
  %inc51.peel = add nuw nsw i32 %k.054, 1, !dbg !3847
    #dbg_value(i32 %inc51.peel, !3819, !DIExpression(), !3798)
  %49 = load i8, ptr %gep, align 1, !dbg !3848
  %conv33.peel = zext i8 %49 to i32, !dbg !3848
  %cmp34.peel = icmp samesign ult i32 %inc51.peel, %conv33.peel, !dbg !3839
  br i1 %cmp34.peel, label %for.body36, label %for.end52, !dbg !3842

for.body36:                                       ; preds = %if.end46.peel, %if.end46
  %j.152 = phi i32 [ %inc51, %if.end46 ], [ %inc51.peel, %if.end46.peel ]
    #dbg_value(i32 %j.152, !3819, !DIExpression(), !3798)
  %cmp37 = icmp samesign ugt i32 %j.152, %k.054, !dbg !3849
  %arrayidx39 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %j.152
  %50 = load i8, ptr %arrayidx39, align 1, !dbg !3851
  br i1 %cmp37, label %land.lhs.true, label %if.end46, !dbg !3852

land.lhs.true:                                    ; preds = %for.body36
  %arrayidx41 = getelementptr i8, ptr %arrayidx39, i32 -1, !dbg !3853
  %51 = load i8, ptr %arrayidx41, align 1, !dbg !3853
  %cmp43.not = icmp ugt i8 %50, %51, !dbg !3854
  br i1 %cmp43.not, label %if.end46, label %return, !dbg !3852

if.end46:                                         ; preds = %for.body36, %land.lhs.true
  %idxprom = zext i8 %50 to i32, !dbg !3845
  %arrayidx49 = getelementptr inbounds nuw [6 x [256 x i32]], ptr %h, i32 0, i32 %i.253, i32 %idxprom, !dbg !3845
  store i32 1, ptr %arrayidx49, align 4, !dbg !3846
  %inc51 = add nuw nsw i32 %j.152, 1, !dbg !3847
    #dbg_value(i32 %inc51, !3819, !DIExpression(), !3798)
  %52 = load i8, ptr %gep, align 1, !dbg !3848
  %conv33 = zext i8 %52 to i32, !dbg !3848
  %cmp34 = icmp samesign ult i32 %inc51, %conv33, !dbg !3839
  br i1 %cmp34, label %for.body36, label %for.end52, !dbg !3842, !llvm.loop !3855

for.end52:                                        ; preds = %if.end46, %if.end46.peel, %for.cond30.preheader
  %conv33.lcssa = phi i32 [ %conv, %for.cond30.preheader ], [ %conv33.peel, %if.end46.peel ], [ %conv33, %if.end46 ], !dbg !3848
    #dbg_value(i32 %conv33.lcssa, !3815, !DIExpression(), !3798)
  %inc57 = add nuw nsw i32 %i.253, 1, !dbg !3858
    #dbg_value(i32 %inc57, !3802, !DIExpression(), !3798)
  %exitcond64.not = icmp eq i32 %inc57, 6, !dbg !3859
  br i1 %exitcond64.not, label %for.cond59.preheader, label %for.cond14.preheader, !dbg !3818, !llvm.loop !3860

for.cond59:                                       ; preds = %for.body62
  %inc67 = add nuw nsw i32 %j.256, 1, !dbg !3862
    #dbg_value(i32 %inc67, !3819, !DIExpression(), !3798)
  %exitcond65.not = icmp eq i32 %inc67, 55, !dbg !3824
  br i1 %exitcond65.not, label %return, label %for.body62, !dbg !3827, !llvm.loop !3863

for.body62:                                       ; preds = %for.cond59.preheader, %for.cond59
  %j.256 = phi i32 [ %inc67, %for.cond59 ], [ %conv33.lcssa, %for.cond59.preheader ]
    #dbg_value(i32 %j.256, !3819, !DIExpression(), !3798)
  %arrayidx63 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %j.256, !dbg !3865
  %53 = load i8, ptr %arrayidx63, align 1, !dbg !3865
  %tobool.not = icmp eq i8 %53, 0, !dbg !3865
    #dbg_value(i32 %j.256, !3819, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3798)
  br i1 %tobool.not, label %for.cond59, label %return, !dbg !3865

return:                                           ; preds = %for.end21, %land.lhs.true, %for.body62, %for.cond59, %for.cond59.preheader
  %retval.0 = phi i32 [ 0, %for.cond59.preheader ], [ 1, %for.body62 ], [ 0, %for.cond59 ], [ 1, %land.lhs.true ], [ 1, %for.end21 ], !dbg !3798
  ret i32 %retval.0, !dbg !3867
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local range(i32 -262144, 262144) i32 @pqcrystals_dilithium3_ref_power2round(ptr nocapture noundef writeonly initializes((0, 4)) %a0, i32 noundef %a) local_unnamed_addr #5 !dbg !1413 {
entry:
    #dbg_value(ptr %a0, !1412, !DIExpression(), !3868)
    #dbg_value(i32 %a, !1420, !DIExpression(), !3868)
  %sub = add nsw i32 %a, 4095, !dbg !3869
  %shr = ashr i32 %sub, 13, !dbg !3870
    #dbg_value(i32 %shr, !1423, !DIExpression(), !3868)
  %shl = and i32 %sub, -8192, !dbg !3871
  %sub1 = sub nsw i32 %a, %shl, !dbg !3872
  store i32 %sub1, ptr %a0, align 4, !dbg !3873
  ret i32 %shr, !dbg !3874
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local range(i32 0, 16) i32 @pqcrystals_dilithium3_ref_decompose(ptr nocapture noundef writeonly initializes((0, 4)) %a0, i32 noundef %a) local_unnamed_addr #5 !dbg !1678 {
entry:
    #dbg_value(ptr %a0, !1677, !DIExpression(), !3875)
    #dbg_value(i32 %a, !1681, !DIExpression(), !3875)
  %add = add nsw i32 %a, 127, !dbg !3876
  %shr = ashr i32 %add, 7, !dbg !3877
    #dbg_value(i32 %shr, !1684, !DIExpression(), !3875)
  %mul = mul nsw i32 %shr, 1025, !dbg !3878
  %add1 = add nsw i32 %mul, 2097152, !dbg !3879
  %shr2 = lshr i32 %add1, 22, !dbg !3880
    #dbg_value(i32 %add1, !1684, !DIExpression(DW_OP_constu, 22, DW_OP_shra, DW_OP_stack_value), !3875)
  %and = and i32 %shr2, 15, !dbg !3881
    #dbg_value(i32 %and, !1684, !DIExpression(), !3875)
  %mul4.neg = mul nsw i32 %and, -523776, !dbg !3882
  %sub = add i32 %mul4.neg, %a, !dbg !3883
  %0 = icmp sgt i32 %sub, 4190208, !dbg !3884
  %and7.neg = select i1 %0, i32 -8380417, i32 0, !dbg !3885
  %sub8 = add i32 %and7.neg, %sub, !dbg !3886
  store i32 %sub8, ptr %a0, align 4, !dbg !3886
  ret i32 %and, !dbg !3887
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium3_ref_make_hint(i32 noundef %a0, i32 noundef %a1) local_unnamed_addr #4 !dbg !1472 {
entry:
    #dbg_value(i32 %a0, !1471, !DIExpression(), !3888)
    #dbg_value(i32 %a1, !1477, !DIExpression(), !3888)
  %0 = add i32 %a0, -261889, !dbg !3889
  %or.cond = icmp ult i32 %0, -523777, !dbg !3889
  %cmp3 = icmp eq i32 %a0, -261888, !dbg !3889
  %cmp4 = icmp ne i32 %a1, 0, !dbg !3889
  %or.cond1 = and i1 %cmp3, %cmp4, !dbg !3889
  %narrow = or i1 %or.cond, %or.cond1, !dbg !3889
  %retval.0 = zext i1 %narrow to i32, !dbg !3889
  ret i32 %retval.0, !dbg !3890
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 0, 16) i32 @pqcrystals_dilithium3_ref_use_hint(i32 noundef %a, i32 noundef %hint) local_unnamed_addr #4 !dbg !3891 {
entry:
    #dbg_value(i32 %a, !3894, !DIExpression(), !3895)
    #dbg_value(i32 %hint, !3896, !DIExpression(), !3895)
    #dbg_value(ptr undef, !1677, !DIExpression(), !3897)
    #dbg_value(i32 %a, !1681, !DIExpression(), !3897)
  %add.i = add nsw i32 %a, 127, !dbg !3899
  %shr.i = ashr i32 %add.i, 7, !dbg !3900
    #dbg_value(i32 %shr.i, !1684, !DIExpression(), !3897)
  %mul.i = mul nsw i32 %shr.i, 1025, !dbg !3901
  %add1.i = add nsw i32 %mul.i, 2097152, !dbg !3902
  %shr2.i = lshr i32 %add1.i, 22, !dbg !3903
    #dbg_value(i32 %add1.i, !1684, !DIExpression(DW_OP_constu, 22, DW_OP_shra, DW_OP_stack_value), !3897)
  %and.i = and i32 %shr2.i, 15, !dbg !3904
    #dbg_value(i32 %shr2.i, !1684, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !3897)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !3905, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !3895)
    #dbg_value(i32 %shr2.i, !3906, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !3895)
  %cmp = icmp eq i32 %hint, 0, !dbg !3907
  br i1 %cmp, label %return, label %if.end, !dbg !3907

if.end:                                           ; preds = %entry
  %mul4.neg.i = mul nsw i32 %and.i, -523776, !dbg !3909
  %sub.i = add i32 %mul4.neg.i, %a, !dbg !3910
  %0 = icmp sgt i32 %sub.i, 4190208, !dbg !3911
  %and7.neg.i = select i1 %0, i32 -8380417, i32 0, !dbg !3912
    #dbg_value(!DIArgList(i32 %and7.neg.i, i32 %sub.i), !3905, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !3895)
  %sub8.i = add i32 %and7.neg.i, %sub.i, !dbg !3913
    #dbg_value(i32 %sub8.i, !3905, !DIExpression(), !3895)
    #dbg_value(i32 %sub8.i, !3905, !DIExpression(), !3895)
  %cmp1 = icmp sgt i32 %sub8.i, 0, !dbg !3914
  br i1 %cmp1, label %if.then2, label %if.else, !dbg !3914

if.then2:                                         ; preds = %if.end
  %add = add nuw nsw i32 %shr2.i, 1, !dbg !3916
  %and = and i32 %add, 15, !dbg !3917
  br label %return, !dbg !3918

if.else:                                          ; preds = %if.end
  %sub = add nuw nsw i32 %shr2.i, 15, !dbg !3919
  %and3 = and i32 %sub, 15, !dbg !3920
  br label %return, !dbg !3921

return:                                           ; preds = %entry, %if.else, %if.then2
  %retval.0 = phi i32 [ %and, %if.then2 ], [ %and3, %if.else ], [ %and.i, %entry ], !dbg !3895
  ret i32 %retval.0, !dbg !3922
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: write)
define dso_local void @dilithium_memset(ptr nocapture noundef writeonly %dst, i8 noundef zeroext %val, i32 noundef %len) local_unnamed_addr #7 !dbg !3923 {
entry:
    #dbg_value(ptr %dst, !3928, !DIExpression(), !3929)
    #dbg_value(i8 %val, !3930, !DIExpression(), !3929)
    #dbg_value(i32 %len, !3931, !DIExpression(), !3929)
    #dbg_value(ptr %dst, !3932, !DIExpression(), !3929)
    #dbg_value(i32 0, !3933, !DIExpression(), !3935)
  %cmp3.not = icmp eq i32 %len, 0, !dbg !3936
  br i1 %cmp3.not, label %for.end, label %for.body.preheader, !dbg !3938

for.body.preheader:                               ; preds = %entry
  %min.iters.check = icmp ult i32 %len, 4, !dbg !3938
  br i1 %min.iters.check, label %for.body.preheader5, label %vector.ph, !dbg !3938

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %len, -4, !dbg !3938
  %broadcast.splatinsert = insertelement <4 x i8> poison, i8 %val, i64 0, !dbg !3938
  %broadcast.splat = shufflevector <4 x i8> %broadcast.splatinsert, <4 x i8> poison, <4 x i32> zeroinitializer, !dbg !3938
  br label %vector.body, !dbg !3938

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !3939
  %0 = getelementptr inbounds nuw i8, ptr %dst, i32 %index, !dbg !3940
  store <4 x i8> %broadcast.splat, ptr %0, align 1, !dbg !3941
  %index.next = add nuw i32 %index, 4, !dbg !3939
  %1 = icmp eq i32 %index.next, %n.vec, !dbg !3939
  br i1 %1, label %middle.block, label %vector.body, !dbg !3939, !llvm.loop !3942

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %len, %n.vec, !dbg !3938
  br i1 %cmp.n, label %for.end, label %for.body.preheader5, !dbg !3938

for.body.preheader5:                              ; preds = %for.body.preheader, %middle.block
  %i.04.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !3938

for.body:                                         ; preds = %for.body.preheader5, %for.body
  %i.04 = phi i32 [ %inc, %for.body ], [ %i.04.ph, %for.body.preheader5 ]
    #dbg_value(i32 %i.04, !3933, !DIExpression(), !3935)
  %arrayidx = getelementptr inbounds nuw i8, ptr %dst, i32 %i.04, !dbg !3940
  store i8 %val, ptr %arrayidx, align 1, !dbg !3941
  %inc = add nuw i32 %i.04, 1, !dbg !3939
    #dbg_value(i32 %inc, !3933, !DIExpression(), !3935)
  %exitcond.not = icmp eq i32 %inc, %len, !dbg !3936
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !3938, !llvm.loop !3944

for.end:                                          ; preds = %for.body, %middle.block, %entry
  ret void, !dbg !3945
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @dilithium_memcpy(ptr nocapture noundef writeonly %dst, ptr nocapture noundef readonly %src, i32 noundef %len) local_unnamed_addr #2 !dbg !3946 {
entry:
    #dbg_value(ptr %dst, !3951, !DIExpression(), !3952)
    #dbg_value(ptr %src, !3953, !DIExpression(), !3952)
    #dbg_value(i32 %len, !3954, !DIExpression(), !3952)
    #dbg_value(ptr %dst, !3955, !DIExpression(), !3952)
    #dbg_value(ptr %src, !3956, !DIExpression(), !3952)
    #dbg_value(i32 0, !3957, !DIExpression(), !3959)
  %cmp4.not = icmp eq i32 %len, 0, !dbg !3960
  br i1 %cmp4.not, label %for.end, label %for.body.preheader, !dbg !3962

for.body.preheader:                               ; preds = %entry
  %dst6 = ptrtoint ptr %dst to i32, !dbg !3960
  %src7 = ptrtoint ptr %src to i32, !dbg !3960
  %min.iters.check = icmp ult i32 %len, 4, !dbg !3962
  %0 = sub i32 %dst6, %src7, !dbg !3962
  %diff.check = icmp ult i32 %0, 4, !dbg !3962
  %or.cond = or i1 %min.iters.check, %diff.check, !dbg !3962
  br i1 %or.cond, label %for.body.preheader8, label %vector.ph, !dbg !3962

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %len, -4, !dbg !3962
  br label %vector.body, !dbg !3962

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !3963
  %1 = getelementptr inbounds nuw i8, ptr %src, i32 %index, !dbg !3964
  %wide.load = load <4 x i8>, ptr %1, align 1, !dbg !3964
  %2 = getelementptr inbounds nuw i8, ptr %dst, i32 %index, !dbg !3965
  store <4 x i8> %wide.load, ptr %2, align 1, !dbg !3966
  %index.next = add nuw i32 %index, 4, !dbg !3963
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !3963
  br i1 %3, label %middle.block, label %vector.body, !dbg !3963, !llvm.loop !3967

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %len, %n.vec, !dbg !3962
  br i1 %cmp.n, label %for.end, label %for.body.preheader8, !dbg !3962

for.body.preheader8:                              ; preds = %for.body.preheader, %middle.block
  %i.05.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !3962

for.body:                                         ; preds = %for.body.preheader8, %for.body
  %i.05 = phi i32 [ %inc, %for.body ], [ %i.05.ph, %for.body.preheader8 ]
    #dbg_value(i32 %i.05, !3957, !DIExpression(), !3959)
  %arrayidx = getelementptr inbounds nuw i8, ptr %src, i32 %i.05, !dbg !3964
  %4 = load i8, ptr %arrayidx, align 1, !dbg !3964
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %dst, i32 %i.05, !dbg !3965
  store i8 %4, ptr %arrayidx1, align 1, !dbg !3966
  %inc = add nuw i32 %i.05, 1, !dbg !3963
    #dbg_value(i32 %inc, !3957, !DIExpression(), !3959)
  %exitcond.not = icmp eq i32 %inc, %len, !dbg !3960
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !3962, !llvm.loop !3969

for.end:                                          ; preds = %for.body, %middle.block, %entry
  ret void, !dbg !3970
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #8

attributes #0 = { nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="cortex-m4" "target-features"="+armv7e-m,+dsp,+fp16,+hwdiv,+thumb-mode,+vfp2sp,+vfp3d16sp,+vfp4d16sp" }
attributes #1 = { "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="cortex-m4" "target-features"="+armv7e-m,+dsp,+fp16,+hwdiv,+thumb-mode,+vfp2sp,+vfp3d16sp,+vfp4d16sp" }
attributes #2 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="cortex-m4" "target-features"="+armv7e-m,+dsp,+fp16,+hwdiv,+thumb-mode,+vfp2sp,+vfp3d16sp,+vfp4d16sp" }
attributes #3 = { nofree norecurse nosync nounwind memory(argmem: read) "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="cortex-m4" "target-features"="+armv7e-m,+dsp,+fp16,+hwdiv,+thumb-mode,+vfp2sp,+vfp3d16sp,+vfp4d16sp" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="cortex-m4" "target-features"="+armv7e-m,+dsp,+fp16,+hwdiv,+thumb-mode,+vfp2sp,+vfp3d16sp,+vfp4d16sp" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="cortex-m4" "target-features"="+armv7e-m,+dsp,+fp16,+hwdiv,+thumb-mode,+vfp2sp,+vfp3d16sp,+vfp4d16sp" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="cortex-m4" "target-features"="+armv7e-m,+dsp,+fp16,+hwdiv,+thumb-mode,+vfp2sp,+vfp3d16sp,+vfp4d16sp" }
attributes #7 = { nofree norecurse nosync nounwind memory(argmem: write) "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="cortex-m4" "target-features"="+armv7e-m,+dsp,+fp16,+hwdiv,+thumb-mode,+vfp2sp,+vfp3d16sp,+vfp4d16sp" }
attributes #8 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nobuiltin nounwind "no-builtins" }
attributes #10 = { nobuiltin "no-builtins" }

!llvm.dbg.cu = !{!94, !56, !99, !100, !101, !68, !105, !83, !107, !108, !109, !110}
!llvm.ident = !{!112, !112, !112, !112, !112, !112, !112, !112, !112, !112, !112, !112}
!llvm.module.flags = !{!113, !114, !115, !116}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 24, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "../../../ref/test/test_dilithium.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 14)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 34, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 21)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 38, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 240, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 30)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 42, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 184, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 23)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 47, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 22)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(scope: null, file: !2, line: 59, type: !29, isLocal: true, isDefinition: true)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 224, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 28)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !2, line: 64, type: !29, isLocal: true, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !2, line: 65, type: !29, isLocal: true, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 152, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 19)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(name: "fd", scope: !43, file: !44, line: 58, type: !65, isLocal: true, isDefinition: true)
!43 = distinct !DISubprogram(name: "randombytes", scope: !44, file: !44, line: 57, type: !45, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !56, retainedNodes: !64)
!44 = !DIFile(filename: "../../../ref/randombytes.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!45 = !DISubroutineType(types: !46)
!46 = !{null, !47, !53}
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !49, line: 24, baseType: !50)
!49 = !DIFile(filename: "/usr/lib/arm-none-eabi/include/sys/_stdint.h", directory: "")
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint8_t", file: !51, line: 43, baseType: !52)
!51 = !DIFile(filename: "/usr/lib/arm-none-eabi/include/machine/_default_types.h", directory: "")
!52 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !54, line: 214, baseType: !55)
!54 = !DIFile(filename: "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h", directory: "")
!55 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!56 = distinct !DICompileUnit(language: DW_LANG_C11, file: !57, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !58, splitDebugInlining: false, nameTableKind: None)
!57 = !DIFile(filename: "../../../ref/<stdin>", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!58 = !{!41, !59}
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !44, line: 62, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 104, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 13)
!64 = !{}
!65 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "zetas", scope: !68, file: !74, line: 6, type: !75, isLocal: true, isDefinition: true)
!68 = distinct !DICompileUnit(language: DW_LANG_C11, file: !57, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !69, globals: !73, splitDebugInlining: false, nameTableKind: None)
!69 = !{!70}
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "int64_t", file: !49, line: 56, baseType: !71)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "__int64_t", file: !51, line: 103, baseType: !72)
!72 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!73 = !{!66}
!74 = !DIFile(filename: "../../../ref/ntt.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !76, size: 8192, elements: !79)
!76 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !77)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !49, line: 44, baseType: !78)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "__int32_t", file: !51, line: 77, baseType: !65)
!79 = !{!80}
!80 = !DISubrange(count: 256)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(name: "pqcrystals_dilithium_fips202_ref_KeccakF_RoundConstants", scope: !83, file: !89, line: 49, type: !90, isLocal: false, isDefinition: true)
!83 = distinct !DICompileUnit(language: DW_LANG_C11, file: !57, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !84, globals: !88, splitDebugInlining: false, nameTableKind: None)
!84 = !{!85, !55}
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !49, line: 60, baseType: !86)
!86 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !51, line: 105, baseType: !87)
!87 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!88 = !{!81}
!89 = !DIFile(filename: "../../../ref/fips202.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 1536, elements: !92)
!91 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !85)
!92 = !{!93}
!93 = !DISubrange(count: 24)
!94 = distinct !DICompileUnit(language: DW_LANG_C11, file: !95, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !96, globals: !98, splitDebugInlining: false, nameTableKind: None)
!95 = !DIFile(filename: "../../../ref/test/<stdin>", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!96 = !{!97, !47}
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!98 = !{!0, !7, !12, !17, !22, !27, !32, !34, !36}
!99 = distinct !DICompileUnit(language: DW_LANG_C11, file: !57, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!100 = distinct !DICompileUnit(language: DW_LANG_C11, file: !57, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!101 = distinct !DICompileUnit(language: DW_LANG_C11, file: !57, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !102, splitDebugInlining: false, nameTableKind: None)
!102 = !{!70, !85, !103}
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !49, line: 48, baseType: !104)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !51, line: 79, baseType: !55)
!105 = distinct !DICompileUnit(language: DW_LANG_C11, file: !57, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !106, splitDebugInlining: false, nameTableKind: None)
!106 = !{!70, !77}
!107 = distinct !DICompileUnit(language: DW_LANG_C11, file: !57, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!108 = distinct !DICompileUnit(language: DW_LANG_C11, file: !57, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!109 = distinct !DICompileUnit(language: DW_LANG_C11, file: !57, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!110 = distinct !DICompileUnit(language: DW_LANG_C11, file: !111, producer: "Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!111 = !DIFile(filename: "../<stdin>", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!112 = !{!"Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)"}
!113 = !{i32 2, !"Debug Info Version", i32 3}
!114 = !{i32 1, !"wchar_size", i32 4}
!115 = !{i32 1, !"min_enum_size", i32 4}
!116 = !{i32 1, !"Code Model", i32 1}
!117 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 11, type: !118, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !94, retainedNodes: !64)
!118 = !DISubroutineType(types: !119)
!119 = !{!65}
!120 = !DILocalVariable(name: "ctx", scope: !117, file: !2, line: 17, type: !121)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 112, elements: !5)
!122 = !DILocation(line: 17, column: 11, scope: !117)
!123 = !DILocalVariable(name: "m", scope: !117, file: !2, line: 18, type: !124)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 26944, elements: !125)
!125 = !{!126}
!126 = !DISubrange(count: 3368)
!127 = !DILocation(line: 18, column: 11, scope: !117)
!128 = !DILocalVariable(name: "m2", scope: !117, file: !2, line: 19, type: !124)
!129 = !DILocation(line: 19, column: 11, scope: !117)
!130 = !DILocalVariable(name: "sm", scope: !117, file: !2, line: 20, type: !124)
!131 = !DILocation(line: 20, column: 11, scope: !117)
!132 = !DILocalVariable(name: "pk", scope: !117, file: !2, line: 21, type: !133)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 15616, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 1952)
!136 = !DILocation(line: 21, column: 11, scope: !117)
!137 = !DILocalVariable(name: "sk", scope: !117, file: !2, line: 22, type: !138)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 32256, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 4032)
!141 = !DILocation(line: 22, column: 11, scope: !117)
!142 = !DILocation(line: 24, column: 3, scope: !117)
!143 = !DILocalVariable(name: "i", scope: !117, file: !2, line: 13, type: !53)
!144 = !DILocation(line: 0, scope: !117)
!145 = !DILocation(line: 26, column: 3, scope: !146)
!146 = distinct !DILexicalBlock(scope: !117, file: !2, line: 26, column: 3)
!147 = !DILocation(line: 26, column: 26, scope: !148)
!148 = distinct !DILexicalBlock(scope: !146, file: !2, line: 26, column: 3)
!149 = !DILocation(line: 26, column: 16, scope: !148)
!150 = distinct !{!150, !145, !151, !152}
!151 = !DILocation(line: 62, column: 3, scope: !146)
!152 = !{!"llvm.loop.mustprogress"}
!153 = !DILocation(line: 27, column: 5, scope: !154)
!154 = distinct !DILexicalBlock(scope: !148, file: !2, line: 26, column: 31)
!155 = !DILocation(line: 29, column: 5, scope: !154)
!156 = !DILocalVariable(name: "smlen", scope: !117, file: !2, line: 15, type: !53)
!157 = !DILocation(line: 30, column: 5, scope: !154)
!158 = !DILocation(line: 31, column: 43, scope: !154)
!159 = !DILocalVariable(name: "mlen", scope: !117, file: !2, line: 15, type: !53)
!160 = !DILocation(line: 31, column: 11, scope: !154)
!161 = !DILocalVariable(name: "ret", scope: !117, file: !2, line: 14, type: !65)
!162 = !DILocation(line: 33, column: 8, scope: !163)
!163 = distinct !DILexicalBlock(scope: !154, file: !2, line: 33, column: 8)
!164 = !DILocation(line: 34, column: 15, scope: !165)
!165 = distinct !DILexicalBlock(scope: !163, file: !2, line: 33, column: 13)
!166 = !DILocation(line: 34, column: 7, scope: !165)
!167 = !DILocation(line: 35, column: 7, scope: !165)
!168 = !DILocation(line: 37, column: 14, scope: !169)
!169 = distinct !DILexicalBlock(scope: !154, file: !2, line: 37, column: 8)
!170 = !DILocation(line: 38, column: 15, scope: !171)
!171 = distinct !DILexicalBlock(scope: !169, file: !2, line: 37, column: 38)
!172 = !DILocation(line: 38, column: 7, scope: !171)
!173 = !DILocation(line: 39, column: 7, scope: !171)
!174 = !DILocation(line: 41, column: 8, scope: !175)
!175 = distinct !DILexicalBlock(scope: !154, file: !2, line: 41, column: 8)
!176 = !DILocation(line: 41, column: 13, scope: !175)
!177 = !DILocation(line: 42, column: 15, scope: !178)
!178 = distinct !DILexicalBlock(scope: !175, file: !2, line: 41, column: 22)
!179 = !DILocation(line: 42, column: 7, scope: !178)
!180 = !DILocation(line: 43, column: 7, scope: !178)
!181 = !DILocalVariable(name: "j", scope: !117, file: !2, line: 13, type: !53)
!182 = !DILocation(line: 46, column: 10, scope: !183)
!183 = distinct !DILexicalBlock(scope: !184, file: !2, line: 46, column: 10)
!184 = distinct !DILexicalBlock(scope: !185, file: !2, line: 45, column: 31)
!185 = distinct !DILexicalBlock(scope: !186, file: !2, line: 45, column: 5)
!186 = distinct !DILexicalBlock(scope: !154, file: !2, line: 45, column: 5)
!187 = !DILocation(line: 46, column: 19, scope: !183)
!188 = !DILocation(line: 46, column: 16, scope: !183)
!189 = !DILocation(line: 45, scope: !186)
!190 = !DILocation(line: 47, column: 17, scope: !191)
!191 = distinct !DILexicalBlock(scope: !183, file: !2, line: 46, column: 25)
!192 = !DILocation(line: 47, column: 9, scope: !191)
!193 = !DILocation(line: 48, column: 9, scope: !191)
!194 = !DILocation(line: 45, column: 26, scope: !185)
!195 = !DILocation(line: 45, column: 18, scope: !185)
!196 = !DILocation(line: 45, column: 5, scope: !186)
!197 = distinct !{!197, !196, !198, !152}
!198 = !DILocation(line: 50, column: 5, scope: !186)
!199 = !DILocation(line: 52, column: 5, scope: !154)
!200 = !DILocation(line: 53, column: 5, scope: !154)
!201 = !DILocalVariable(name: "b", scope: !117, file: !2, line: 16, type: !48)
!202 = !DILocation(line: 54, column: 7, scope: !203)
!203 = distinct !DILexicalBlock(scope: !154, file: !2, line: 53, column: 8)
!204 = !DILocation(line: 55, column: 14, scope: !154)
!205 = !DILocation(line: 55, column: 13, scope: !154)
!206 = !DILocation(line: 55, column: 5, scope: !203)
!207 = distinct !{!207, !200, !208, !152}
!208 = !DILocation(line: 55, column: 15, scope: !154)
!209 = !DILocation(line: 56, column: 8, scope: !154)
!210 = !DILocation(line: 56, column: 10, scope: !154)
!211 = !DILocation(line: 56, column: 5, scope: !154)
!212 = !DILocation(line: 56, column: 35, scope: !154)
!213 = !DILocation(line: 57, column: 11, scope: !154)
!214 = !DILocation(line: 58, column: 9, scope: !215)
!215 = distinct !DILexicalBlock(scope: !154, file: !2, line: 58, column: 8)
!216 = !DILocation(line: 58, column: 8, scope: !215)
!217 = !DILocation(line: 59, column: 15, scope: !218)
!218 = distinct !DILexicalBlock(scope: !215, file: !2, line: 58, column: 14)
!219 = !DILocation(line: 59, column: 7, scope: !218)
!220 = !DILocation(line: 60, column: 7, scope: !218)
!221 = !DILocation(line: 64, column: 3, scope: !117)
!222 = !DILocation(line: 65, column: 3, scope: !117)
!223 = !DILocation(line: 66, column: 3, scope: !117)
!224 = !DILocation(line: 68, column: 3, scope: !117)
!225 = !DILocation(line: 69, column: 1, scope: !117)
!226 = !DILocalVariable(name: "out", arg: 1, scope: !43, file: !44, line: 57, type: !47)
!227 = !DILocation(line: 0, scope: !43)
!228 = !DILocalVariable(name: "outlen", arg: 2, scope: !43, file: !44, line: 57, type: !53)
!229 = !DILocation(line: 61, column: 9, scope: !43)
!230 = !DILocation(line: 61, column: 12, scope: !43)
!231 = !DILocation(line: 61, column: 3, scope: !43)
!232 = !DILocation(line: 69, column: 3, scope: !43)
!233 = !DILocation(line: 62, column: 10, scope: !234)
!234 = distinct !DILexicalBlock(scope: !43, file: !44, line: 61, column: 19)
!235 = !DILocation(line: 62, column: 8, scope: !234)
!236 = !DILocation(line: 63, column: 11, scope: !237)
!237 = distinct !DILexicalBlock(scope: !234, file: !44, line: 63, column: 8)
!238 = !DILocation(line: 63, column: 17, scope: !237)
!239 = !DILocation(line: 63, column: 20, scope: !237)
!240 = !DILocation(line: 63, column: 26, scope: !237)
!241 = !DILocation(line: 66, column: 7, scope: !242)
!242 = distinct !DILexicalBlock(scope: !237, file: !44, line: 65, column: 13)
!243 = distinct !{!243, !231, !244, !152}
!244 = !DILocation(line: 67, column: 3, scope: !43)
!245 = !DILocation(line: 70, column: 16, scope: !246)
!246 = distinct !DILexicalBlock(scope: !43, file: !44, line: 69, column: 21)
!247 = !DILocation(line: 70, column: 11, scope: !246)
!248 = !DILocalVariable(name: "ret", scope: !43, file: !44, line: 59, type: !249)
!249 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !250, line: 182, baseType: !251)
!250 = !DIFile(filename: "/usr/lib/arm-none-eabi/include/sys/types.h", directory: "")
!251 = !DIDerivedType(tag: DW_TAG_typedef, name: "_ssize_t", file: !252, line: 147, baseType: !65)
!252 = !DIFile(filename: "/usr/lib/arm-none-eabi/include/sys/_types.h", directory: "")
!253 = !DILocation(line: 71, column: 12, scope: !254)
!254 = distinct !DILexicalBlock(scope: !246, file: !44, line: 71, column: 8)
!255 = !DILocation(line: 71, column: 18, scope: !254)
!256 = !DILocation(line: 71, column: 21, scope: !254)
!257 = !DILocation(line: 71, column: 27, scope: !254)
!258 = distinct !{!258, !232, !259, !152}
!259 = !DILocation(line: 78, column: 3, scope: !43)
!260 = !DILocation(line: 74, column: 7, scope: !261)
!261 = distinct !DILexicalBlock(scope: !254, file: !44, line: 73, column: 13)
!262 = !DILocation(line: 76, column: 9, scope: !246)
!263 = !DILocation(line: 77, column: 12, scope: !246)
!264 = !DILocation(line: 79, column: 1, scope: !43)
!265 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_keypair", scope: !266, file: !266, line: 24, type: !267, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!266 = !DIFile(filename: "../../../ref/sign.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!267 = !DISubroutineType(types: !268)
!268 = !{!65, !47, !47}
!269 = !DILocalVariable(name: "pk", arg: 1, scope: !265, file: !266, line: 24, type: !47)
!270 = !DILocation(line: 0, scope: !265)
!271 = !DILocalVariable(name: "sk", arg: 2, scope: !265, file: !266, line: 24, type: !47)
!272 = !DILocalVariable(name: "seedbuf", scope: !265, file: !266, line: 25, type: !273)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 1024, elements: !274)
!274 = !{!275}
!275 = !DISubrange(count: 128)
!276 = !DILocation(line: 25, column: 11, scope: !265)
!277 = !DILocalVariable(name: "tr", scope: !265, file: !266, line: 26, type: !278)
!278 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 512, elements: !279)
!279 = !{!280}
!280 = !DISubrange(count: 64)
!281 = !DILocation(line: 26, column: 11, scope: !265)
!282 = !DILocalVariable(name: "mat", scope: !265, file: !266, line: 28, type: !283)
!283 = !DICompositeType(tag: DW_TAG_array_type, baseType: !284, size: 245760, elements: !292)
!284 = !DIDerivedType(tag: DW_TAG_typedef, name: "polyvecl", file: !285, line: 13, baseType: !286)
!285 = !DIFile(filename: "../../../ref/polyvec.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!286 = !DICompositeType(tag: DW_TAG_array_type, baseType: !287, size: 40960, elements: !290)
!287 = !DIDerivedType(tag: DW_TAG_typedef, name: "poly", file: !288, line: 11, baseType: !289)
!288 = !DIFile(filename: "../../../ref/poly.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 8192, elements: !79)
!290 = !{!291}
!291 = !DISubrange(count: 5)
!292 = !{!293}
!293 = !DISubrange(count: 6)
!294 = !DILocation(line: 28, column: 12, scope: !265)
!295 = !DILocalVariable(name: "s1", scope: !265, file: !266, line: 29, type: !284)
!296 = !DILocation(line: 29, column: 12, scope: !265)
!297 = !DILocalVariable(name: "s1hat", scope: !265, file: !266, line: 29, type: !284)
!298 = !DILocation(line: 29, column: 16, scope: !265)
!299 = !DILocalVariable(name: "s2", scope: !265, file: !266, line: 30, type: !300)
!300 = !DIDerivedType(tag: DW_TAG_typedef, name: "polyveck", file: !285, line: 49, baseType: !301)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !287, size: 49152, elements: !292)
!302 = !DILocation(line: 30, column: 12, scope: !265)
!303 = !DILocalVariable(name: "t1", scope: !265, file: !266, line: 30, type: !300)
!304 = !DILocation(line: 30, column: 16, scope: !265)
!305 = !DILocalVariable(name: "t0", scope: !265, file: !266, line: 30, type: !300)
!306 = !DILocation(line: 30, column: 20, scope: !265)
!307 = !DILocation(line: 33, column: 3, scope: !265)
!308 = !DILocation(line: 34, column: 3, scope: !265)
!309 = !DILocation(line: 34, column: 26, scope: !265)
!310 = !DILocation(line: 35, column: 3, scope: !265)
!311 = !DILocation(line: 35, column: 26, scope: !265)
!312 = !DILocation(line: 36, column: 3, scope: !265)
!313 = !DILocalVariable(name: "rho", scope: !265, file: !266, line: 27, type: !314)
!314 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !315, size: 32)
!315 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !48)
!316 = !DILocalVariable(name: "rhoprime", scope: !265, file: !266, line: 27, type: !314)
!317 = !DILocation(line: 39, column: 18, scope: !265)
!318 = !DILocalVariable(name: "key", scope: !265, file: !266, line: 27, type: !314)
!319 = !DILocation(line: 42, column: 3, scope: !265)
!320 = !DILocation(line: 45, column: 3, scope: !265)
!321 = !DILocation(line: 46, column: 3, scope: !265)
!322 = !DILocation(line: 49, column: 3, scope: !265)
!323 = !DILocation(line: 50, column: 3, scope: !265)
!324 = !DILocation(line: 51, column: 3, scope: !265)
!325 = !DILocation(line: 52, column: 3, scope: !265)
!326 = !DILocation(line: 53, column: 3, scope: !265)
!327 = !DILocation(line: 56, column: 3, scope: !265)
!328 = !DILocation(line: 59, column: 3, scope: !265)
!329 = !DILocation(line: 60, column: 3, scope: !265)
!330 = !DILocation(line: 61, column: 3, scope: !265)
!331 = !DILocation(line: 64, column: 3, scope: !265)
!332 = !DILocation(line: 65, column: 3, scope: !265)
!333 = !DILocation(line: 67, column: 3, scope: !265)
!334 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_signature_internal", scope: !266, file: !266, line: 87, type: !335, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!335 = !DISubroutineType(types: !336)
!336 = !{!65, !47, !337, !314, !53, !314, !53, !314, !314}
!337 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!338 = !DILocalVariable(name: "sig", arg: 1, scope: !334, file: !266, line: 87, type: !47)
!339 = !DILocation(line: 0, scope: !334)
!340 = !DILocalVariable(name: "siglen", arg: 2, scope: !334, file: !266, line: 87, type: !337)
!341 = !DILocalVariable(name: "m", arg: 3, scope: !334, file: !266, line: 88, type: !314)
!342 = !DILocalVariable(name: "mlen", arg: 4, scope: !334, file: !266, line: 88, type: !53)
!343 = !DILocalVariable(name: "pre", arg: 5, scope: !334, file: !266, line: 89, type: !314)
!344 = !DILocalVariable(name: "prelen", arg: 6, scope: !334, file: !266, line: 89, type: !53)
!345 = !DILocalVariable(name: "rnd", arg: 7, scope: !334, file: !266, line: 90, type: !314)
!346 = !DILocalVariable(name: "sk", arg: 8, scope: !334, file: !266, line: 91, type: !314)
!347 = !DILocalVariable(name: "seedbuf", scope: !334, file: !266, line: 93, type: !348)
!348 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 2048, elements: !79)
!349 = !DILocation(line: 93, column: 11, scope: !334)
!350 = !DILocalVariable(name: "nonce", scope: !334, file: !266, line: 95, type: !351)
!351 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint16_t", file: !49, line: 36, baseType: !352)
!352 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint16_t", file: !51, line: 57, baseType: !353)
!353 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!354 = !DILocalVariable(name: "mat", scope: !334, file: !266, line: 96, type: !283)
!355 = !DILocation(line: 96, column: 12, scope: !334)
!356 = !DILocalVariable(name: "s1", scope: !334, file: !266, line: 96, type: !284)
!357 = !DILocation(line: 96, column: 20, scope: !334)
!358 = !DILocalVariable(name: "y", scope: !334, file: !266, line: 96, type: !284)
!359 = !DILocation(line: 96, column: 24, scope: !334)
!360 = !DILocalVariable(name: "z", scope: !334, file: !266, line: 96, type: !284)
!361 = !DILocation(line: 96, column: 27, scope: !334)
!362 = !DILocalVariable(name: "t0", scope: !334, file: !266, line: 97, type: !300)
!363 = !DILocation(line: 97, column: 12, scope: !334)
!364 = !DILocalVariable(name: "s2", scope: !334, file: !266, line: 97, type: !300)
!365 = !DILocation(line: 97, column: 16, scope: !334)
!366 = !DILocalVariable(name: "w1", scope: !334, file: !266, line: 97, type: !300)
!367 = !DILocation(line: 97, column: 20, scope: !334)
!368 = !DILocalVariable(name: "w0", scope: !334, file: !266, line: 97, type: !300)
!369 = !DILocation(line: 97, column: 24, scope: !334)
!370 = !DILocalVariable(name: "h", scope: !334, file: !266, line: 97, type: !300)
!371 = !DILocation(line: 97, column: 28, scope: !334)
!372 = !DILocalVariable(name: "cp", scope: !334, file: !266, line: 98, type: !287)
!373 = !DILocation(line: 98, column: 8, scope: !334)
!374 = !DILocalVariable(name: "state", scope: !334, file: !266, line: 99, type: !375)
!375 = !DIDerivedType(tag: DW_TAG_typedef, name: "keccak_state", file: !376, line: 15, baseType: !377)
!376 = !DIFile(filename: "../../../ref/fips202.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!377 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 1664, elements: !378)
!378 = !{!379}
!379 = !DISubrange(count: 26)
!380 = !DILocation(line: 99, column: 16, scope: !334)
!381 = !DILocalVariable(name: "rho", scope: !334, file: !266, line: 94, type: !47)
!382 = !DILocation(line: 102, column: 12, scope: !334)
!383 = !DILocalVariable(name: "tr", scope: !334, file: !266, line: 94, type: !47)
!384 = !DILocation(line: 103, column: 12, scope: !334)
!385 = !DILocalVariable(name: "key", scope: !334, file: !266, line: 94, type: !47)
!386 = !DILocation(line: 104, column: 12, scope: !334)
!387 = !DILocalVariable(name: "mu", scope: !334, file: !266, line: 94, type: !47)
!388 = !DILocation(line: 105, column: 17, scope: !334)
!389 = !DILocalVariable(name: "rhoprime", scope: !334, file: !266, line: 94, type: !47)
!390 = !DILocation(line: 106, column: 3, scope: !334)
!391 = !DILocalVariable(name: "state", arg: 1, scope: !392, file: !89, line: 591, type: !395)
!392 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_init", scope: !89, file: !89, line: 591, type: !393, scopeLine: 591, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!393 = !DISubroutineType(types: !394)
!394 = !{null, !395}
!395 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !375, size: 32)
!396 = !DILocation(line: 0, scope: !392, inlinedAt: !397)
!397 = distinct !DILocation(line: 109, column: 3, scope: !334)
!398 = !DILocalVariable(name: "s", arg: 1, scope: !399, file: !89, line: 340, type: !402)
!399 = distinct !DISubprogram(name: "keccak_init", scope: !89, file: !89, line: 340, type: !400, scopeLine: 340, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!400 = !DISubroutineType(types: !401)
!401 = !{null, !402}
!402 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!403 = !DILocation(line: 0, scope: !399, inlinedAt: !404)
!404 = distinct !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !397)
!405 = !DILocalVariable(name: "i", scope: !399, file: !89, line: 341, type: !55)
!406 = !DILocation(line: 343, column: 10, scope: !407, inlinedAt: !404)
!407 = distinct !DILexicalBlock(scope: !408, file: !89, line: 342, column: 3)
!408 = distinct !DILexicalBlock(scope: !399, file: !89, line: 342, column: 3)
!409 = !DILocation(line: 343, column: 5, scope: !407, inlinedAt: !404)
!410 = !DILocation(line: 593, column: 3, scope: !392, inlinedAt: !397)
!411 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !397)
!412 = !DILocalVariable(name: "state", arg: 1, scope: !413, file: !89, line: 606, type: !395)
!413 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_absorb", scope: !89, file: !89, line: 606, type: !414, scopeLine: 606, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!414 = !DISubroutineType(types: !415)
!415 = !{null, !395, !314, !53}
!416 = !DILocation(line: 0, scope: !413, inlinedAt: !417)
!417 = distinct !DILocation(line: 110, column: 3, scope: !334)
!418 = !DILocalVariable(name: "in", arg: 2, scope: !413, file: !89, line: 606, type: !314)
!419 = !DILocalVariable(name: "inlen", arg: 3, scope: !413, file: !89, line: 606, type: !53)
!420 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !417)
!421 = !DILocalVariable(name: "pos", scope: !413, file: !89, line: 607, type: !55)
!422 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !417)
!423 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !417)
!424 = !DILocation(line: 0, scope: !413, inlinedAt: !425)
!425 = distinct !DILocation(line: 111, column: 3, scope: !334)
!426 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !425)
!427 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !425)
!428 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !425)
!429 = !DILocation(line: 0, scope: !413, inlinedAt: !430)
!430 = distinct !DILocation(line: 112, column: 3, scope: !334)
!431 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !430)
!432 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !430)
!433 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !430)
!434 = !DILocalVariable(name: "state", arg: 1, scope: !435, file: !89, line: 620, type: !395)
!435 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_finalize", scope: !89, file: !89, line: 620, type: !393, scopeLine: 620, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!436 = !DILocation(line: 0, scope: !435, inlinedAt: !437)
!437 = distinct !DILocation(line: 113, column: 3, scope: !334)
!438 = !DILocalVariable(name: "s", arg: 1, scope: !439, file: !89, line: 388, type: !402)
!439 = distinct !DISubprogram(name: "keccak_finalize", scope: !89, file: !89, line: 388, type: !440, scopeLine: 389, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!440 = !DISubroutineType(types: !441)
!441 = !{null, !402, !55, !55, !48}
!442 = !DILocation(line: 0, scope: !439, inlinedAt: !443)
!443 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !437)
!444 = !DILocalVariable(name: "pos", arg: 2, scope: !439, file: !89, line: 388, type: !55)
!445 = !DILocalVariable(name: "r", arg: 3, scope: !439, file: !89, line: 388, type: !55)
!446 = !DILocalVariable(name: "p", arg: 4, scope: !439, file: !89, line: 389, type: !48)
!447 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !443)
!448 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !443)
!449 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !443)
!450 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !443)
!451 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !443)
!452 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !443)
!453 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !437)
!454 = !DILocalVariable(name: "out", arg: 1, scope: !455, file: !89, line: 637, type: !47)
!455 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_squeeze", scope: !89, file: !89, line: 637, type: !456, scopeLine: 637, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!456 = !DISubroutineType(types: !457)
!457 = !{null, !47, !53, !395}
!458 = !DILocation(line: 0, scope: !455, inlinedAt: !459)
!459 = distinct !DILocation(line: 114, column: 3, scope: !334)
!460 = !DILocalVariable(name: "outlen", arg: 2, scope: !455, file: !89, line: 637, type: !53)
!461 = !DILocalVariable(name: "state", arg: 3, scope: !455, file: !89, line: 637, type: !395)
!462 = !DILocation(line: 639, column: 7, scope: !455, inlinedAt: !459)
!463 = !DILocalVariable(name: "pos", scope: !455, file: !89, line: 638, type: !55)
!464 = !DILocation(line: 0, scope: !392, inlinedAt: !465)
!465 = distinct !DILocation(line: 117, column: 3, scope: !334)
!466 = !DILocation(line: 0, scope: !399, inlinedAt: !467)
!467 = distinct !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !465)
!468 = !DILocation(line: 343, column: 10, scope: !407, inlinedAt: !467)
!469 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !465)
!470 = !DILocation(line: 0, scope: !413, inlinedAt: !471)
!471 = distinct !DILocation(line: 118, column: 3, scope: !334)
!472 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !471)
!473 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !471)
!474 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !471)
!475 = !DILocation(line: 0, scope: !413, inlinedAt: !476)
!476 = distinct !DILocation(line: 119, column: 3, scope: !334)
!477 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !476)
!478 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !476)
!479 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !476)
!480 = !DILocation(line: 0, scope: !413, inlinedAt: !481)
!481 = distinct !DILocation(line: 120, column: 3, scope: !334)
!482 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !481)
!483 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !481)
!484 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !481)
!485 = !DILocation(line: 0, scope: !435, inlinedAt: !486)
!486 = distinct !DILocation(line: 121, column: 3, scope: !334)
!487 = !DILocation(line: 0, scope: !439, inlinedAt: !488)
!488 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !486)
!489 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !488)
!490 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !488)
!491 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !488)
!492 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !488)
!493 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !488)
!494 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !488)
!495 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !486)
!496 = !DILocation(line: 0, scope: !455, inlinedAt: !497)
!497 = distinct !DILocation(line: 122, column: 3, scope: !334)
!498 = !DILocation(line: 639, column: 7, scope: !455, inlinedAt: !497)
!499 = !DILocation(line: 641, column: 31, scope: !455, inlinedAt: !497)
!500 = !DILocation(line: 641, column: 29, scope: !455, inlinedAt: !497)
!501 = !DILocation(line: 125, column: 3, scope: !334)
!502 = !DILocation(line: 126, column: 3, scope: !334)
!503 = !DILocation(line: 127, column: 3, scope: !334)
!504 = !DILocation(line: 128, column: 3, scope: !334)
!505 = !DILabel(scope: !334, name: "rej", file: !266, line: 130)
!506 = !DILocation(line: 130, column: 1, scope: !334)
!507 = !DILocation(line: 132, column: 46, scope: !334)
!508 = !DILocation(line: 132, column: 3, scope: !334)
!509 = !DILocation(line: 135, column: 3, scope: !334)
!510 = !DILocation(line: 136, column: 3, scope: !334)
!511 = !DILocation(line: 137, column: 3, scope: !334)
!512 = !DILocation(line: 138, column: 3, scope: !334)
!513 = !DILocation(line: 139, column: 3, scope: !334)
!514 = !DILocation(line: 142, column: 3, scope: !334)
!515 = !DILocation(line: 143, column: 3, scope: !334)
!516 = !DILocation(line: 144, column: 3, scope: !334)
!517 = !DILocation(line: 0, scope: !392, inlinedAt: !518)
!518 = distinct !DILocation(line: 146, column: 3, scope: !334)
!519 = !DILocation(line: 0, scope: !399, inlinedAt: !520)
!520 = distinct !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !518)
!521 = !DILocation(line: 343, column: 10, scope: !407, inlinedAt: !520)
!522 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !518)
!523 = !DILocation(line: 0, scope: !413, inlinedAt: !524)
!524 = distinct !DILocation(line: 147, column: 3, scope: !334)
!525 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !524)
!526 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !524)
!527 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !524)
!528 = !DILocation(line: 0, scope: !413, inlinedAt: !529)
!529 = distinct !DILocation(line: 148, column: 3, scope: !334)
!530 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !529)
!531 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !529)
!532 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !529)
!533 = !DILocation(line: 0, scope: !435, inlinedAt: !534)
!534 = distinct !DILocation(line: 149, column: 3, scope: !334)
!535 = !DILocation(line: 0, scope: !439, inlinedAt: !536)
!536 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !534)
!537 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !536)
!538 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !536)
!539 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !536)
!540 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !536)
!541 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !536)
!542 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !536)
!543 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !534)
!544 = !DILocation(line: 0, scope: !455, inlinedAt: !545)
!545 = distinct !DILocation(line: 150, column: 3, scope: !334)
!546 = !DILocation(line: 639, column: 7, scope: !455, inlinedAt: !545)
!547 = !DILocation(line: 641, column: 31, scope: !455, inlinedAt: !545)
!548 = !DILocation(line: 641, column: 29, scope: !455, inlinedAt: !545)
!549 = !DILocation(line: 151, column: 3, scope: !334)
!550 = !DILocalVariable(name: "a", arg: 1, scope: !551, file: !552, line: 122, type: !555)
!551 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_ntt", scope: !552, file: !552, line: 122, type: !553, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!552 = !DIFile(filename: "../../../ref/poly.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!553 = !DISubroutineType(types: !554)
!554 = !{null, !555}
!555 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 32)
!556 = !DILocation(line: 0, scope: !551, inlinedAt: !557)
!557 = distinct !DILocation(line: 152, column: 3, scope: !334)
!558 = !DILocation(line: 125, column: 3, scope: !551, inlinedAt: !557)
!559 = !DILocation(line: 155, column: 3, scope: !334)
!560 = !DILocation(line: 156, column: 3, scope: !334)
!561 = !DILocation(line: 157, column: 3, scope: !334)
!562 = !DILocation(line: 158, column: 3, scope: !334)
!563 = !DILocation(line: 159, column: 7, scope: !564)
!564 = distinct !DILexicalBlock(scope: !334, file: !266, line: 159, column: 7)
!565 = !DILocation(line: 164, column: 3, scope: !334)
!566 = !DILocation(line: 165, column: 3, scope: !334)
!567 = !DILocation(line: 166, column: 3, scope: !334)
!568 = !DILocation(line: 167, column: 3, scope: !334)
!569 = !DILocation(line: 168, column: 7, scope: !570)
!570 = distinct !DILexicalBlock(scope: !334, file: !266, line: 168, column: 7)
!571 = !DILocation(line: 172, column: 3, scope: !334)
!572 = !DILocation(line: 173, column: 3, scope: !334)
!573 = !DILocation(line: 174, column: 3, scope: !334)
!574 = !DILocation(line: 175, column: 7, scope: !575)
!575 = distinct !DILexicalBlock(scope: !334, file: !266, line: 175, column: 7)
!576 = !DILocation(line: 178, column: 3, scope: !334)
!577 = !DILocation(line: 179, column: 7, scope: !334)
!578 = !DILocalVariable(name: "n", scope: !334, file: !266, line: 92, type: !55)
!579 = !DILocation(line: 180, column: 9, scope: !580)
!580 = distinct !DILexicalBlock(scope: !334, file: !266, line: 180, column: 7)
!581 = !DILocation(line: 184, column: 3, scope: !334)
!582 = !DILocation(line: 185, column: 11, scope: !334)
!583 = !DILocation(line: 186, column: 3, scope: !334)
!584 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_signature", scope: !266, file: !266, line: 205, type: !585, scopeLine: 207, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!585 = !DISubroutineType(types: !586)
!586 = !{!65, !47, !337, !314, !53, !314, !53, !314}
!587 = !DILocalVariable(name: "sig", arg: 1, scope: !584, file: !266, line: 205, type: !47)
!588 = !DILocation(line: 0, scope: !584)
!589 = !DILocalVariable(name: "siglen", arg: 2, scope: !584, file: !266, line: 205, type: !337)
!590 = !DILocalVariable(name: "m", arg: 3, scope: !584, file: !266, line: 205, type: !314)
!591 = !DILocalVariable(name: "mlen", arg: 4, scope: !584, file: !266, line: 206, type: !53)
!592 = !DILocalVariable(name: "ctx", arg: 5, scope: !584, file: !266, line: 206, type: !314)
!593 = !DILocalVariable(name: "ctxlen", arg: 6, scope: !584, file: !266, line: 206, type: !53)
!594 = !DILocalVariable(name: "sk", arg: 7, scope: !584, file: !266, line: 207, type: !314)
!595 = !DILocalVariable(name: "pre", scope: !584, file: !266, line: 209, type: !596)
!596 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 2056, elements: !597)
!597 = !{!598}
!598 = !DISubrange(count: 257)
!599 = !DILocation(line: 209, column: 11, scope: !584)
!600 = !DILocalVariable(name: "rnd", scope: !584, file: !266, line: 210, type: !601)
!601 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 256, elements: !602)
!602 = !{!603}
!603 = !DISubrange(count: 32)
!604 = !DILocation(line: 210, column: 11, scope: !584)
!605 = !DILocation(line: 212, column: 14, scope: !606)
!606 = distinct !DILexicalBlock(scope: !584, file: !266, line: 212, column: 7)
!607 = !DILocation(line: 216, column: 10, scope: !584)
!608 = !DILocation(line: 217, column: 12, scope: !584)
!609 = !DILocation(line: 217, column: 3, scope: !584)
!610 = !DILocation(line: 217, column: 10, scope: !584)
!611 = !DILocalVariable(name: "i", scope: !584, file: !266, line: 208, type: !53)
!612 = !DILocation(line: 218, column: 17, scope: !613)
!613 = distinct !DILexicalBlock(scope: !614, file: !266, line: 218, column: 3)
!614 = distinct !DILexicalBlock(scope: !584, file: !266, line: 218, column: 3)
!615 = !DILocation(line: 218, column: 3, scope: !614)
!616 = !DILocation(line: 218, column: 28, scope: !613)
!617 = !DILocation(line: 219, column: 18, scope: !613)
!618 = !DILocation(line: 219, column: 11, scope: !613)
!619 = !DILocation(line: 219, column: 5, scope: !613)
!620 = !DILocation(line: 219, column: 16, scope: !613)
!621 = distinct !{!621, !615, !622, !152, !623, !624}
!622 = !DILocation(line: 219, column: 23, scope: !614)
!623 = !{!"llvm.loop.isvectorized", i32 1}
!624 = !{!"llvm.loop.unroll.runtime.disable"}
!625 = distinct !{!625, !615, !622, !152, !624, !623}
!626 = !DILocation(line: 222, column: 3, scope: !584)
!627 = !DILocation(line: 228, column: 63, scope: !584)
!628 = !DILocation(line: 228, column: 3, scope: !584)
!629 = !DILocation(line: 230, column: 3, scope: !584)
!630 = !DILocation(line: 231, column: 1, scope: !584)
!631 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref", scope: !266, file: !266, line: 251, type: !585, scopeLine: 252, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!632 = !DILocalVariable(name: "sm", arg: 1, scope: !631, file: !266, line: 251, type: !47)
!633 = !DILocation(line: 0, scope: !631)
!634 = !DILocalVariable(name: "smlen", arg: 2, scope: !631, file: !266, line: 251, type: !337)
!635 = !DILocalVariable(name: "m", arg: 3, scope: !631, file: !266, line: 251, type: !314)
!636 = !DILocalVariable(name: "mlen", arg: 4, scope: !631, file: !266, line: 251, type: !53)
!637 = !DILocalVariable(name: "ctx", arg: 5, scope: !631, file: !266, line: 252, type: !314)
!638 = !DILocalVariable(name: "ctxlen", arg: 6, scope: !631, file: !266, line: 252, type: !53)
!639 = !DILocalVariable(name: "sk", arg: 7, scope: !631, file: !266, line: 252, type: !314)
!640 = !DILocalVariable(name: "i", scope: !631, file: !266, line: 254, type: !53)
!641 = !DILocation(line: 256, column: 17, scope: !642)
!642 = distinct !DILexicalBlock(scope: !643, file: !266, line: 256, column: 3)
!643 = distinct !DILexicalBlock(scope: !631, file: !266, line: 256, column: 3)
!644 = !DILocation(line: 256, column: 3, scope: !643)
!645 = !DILocation(line: 256, column: 25, scope: !642)
!646 = !DILocation(line: 257, column: 50, scope: !642)
!647 = !DILocation(line: 257, column: 39, scope: !642)
!648 = !DILocation(line: 257, column: 32, scope: !642)
!649 = !DILocation(line: 257, column: 37, scope: !642)
!650 = distinct !{!650, !644, !651, !152, !623, !624}
!651 = !DILocation(line: 257, column: 53, scope: !643)
!652 = !DILocation(line: 257, column: 5, scope: !642)
!653 = distinct !{!653, !644, !651, !152, !623}
!654 = !DILocation(line: 258, column: 45, scope: !631)
!655 = !DILocation(line: 258, column: 9, scope: !631)
!656 = !DILocalVariable(name: "ret", scope: !631, file: !266, line: 253, type: !65)
!657 = !DILocation(line: 260, column: 10, scope: !631)
!658 = !DILocation(line: 261, column: 3, scope: !631)
!659 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_verify_internal", scope: !266, file: !266, line: 279, type: !660, scopeLine: 282, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!660 = !DISubroutineType(types: !661)
!661 = !{!65, !314, !53, !314, !53, !314, !53, !314}
!662 = !DILocalVariable(name: "sig", arg: 1, scope: !659, file: !266, line: 279, type: !314)
!663 = !DILocation(line: 0, scope: !659)
!664 = !DILocalVariable(name: "siglen", arg: 2, scope: !659, file: !266, line: 279, type: !53)
!665 = !DILocalVariable(name: "m", arg: 3, scope: !659, file: !266, line: 280, type: !314)
!666 = !DILocalVariable(name: "mlen", arg: 4, scope: !659, file: !266, line: 280, type: !53)
!667 = !DILocalVariable(name: "pre", arg: 5, scope: !659, file: !266, line: 281, type: !314)
!668 = !DILocalVariable(name: "prelen", arg: 6, scope: !659, file: !266, line: 281, type: !53)
!669 = !DILocalVariable(name: "pk", arg: 7, scope: !659, file: !266, line: 282, type: !314)
!670 = !DILocalVariable(name: "buf", scope: !659, file: !266, line: 284, type: !671)
!671 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 6144, elements: !672)
!672 = !{!673}
!673 = !DISubrange(count: 768)
!674 = !DILocation(line: 284, column: 11, scope: !659)
!675 = !DILocalVariable(name: "rho", scope: !659, file: !266, line: 285, type: !601)
!676 = !DILocation(line: 285, column: 11, scope: !659)
!677 = !DILocalVariable(name: "mu", scope: !659, file: !266, line: 286, type: !278)
!678 = !DILocation(line: 286, column: 11, scope: !659)
!679 = !DILocalVariable(name: "c", scope: !659, file: !266, line: 287, type: !680)
!680 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 384, elements: !681)
!681 = !{!682}
!682 = !DISubrange(count: 48)
!683 = !DILocation(line: 287, column: 11, scope: !659)
!684 = !DILocalVariable(name: "c2", scope: !659, file: !266, line: 288, type: !680)
!685 = !DILocation(line: 288, column: 11, scope: !659)
!686 = !DILocalVariable(name: "cp", scope: !659, file: !266, line: 289, type: !287)
!687 = !DILocation(line: 289, column: 8, scope: !659)
!688 = !DILocalVariable(name: "mat", scope: !659, file: !266, line: 290, type: !283)
!689 = !DILocation(line: 290, column: 12, scope: !659)
!690 = !DILocalVariable(name: "z", scope: !659, file: !266, line: 290, type: !284)
!691 = !DILocation(line: 290, column: 20, scope: !659)
!692 = !DILocalVariable(name: "t1", scope: !659, file: !266, line: 291, type: !300)
!693 = !DILocation(line: 291, column: 12, scope: !659)
!694 = !DILocalVariable(name: "w1", scope: !659, file: !266, line: 291, type: !300)
!695 = !DILocation(line: 291, column: 16, scope: !659)
!696 = !DILocalVariable(name: "h", scope: !659, file: !266, line: 291, type: !300)
!697 = !DILocation(line: 291, column: 20, scope: !659)
!698 = !DILocalVariable(name: "state", scope: !659, file: !266, line: 292, type: !375)
!699 = !DILocation(line: 292, column: 16, scope: !659)
!700 = !DILocation(line: 294, column: 14, scope: !701)
!701 = distinct !DILexicalBlock(scope: !659, file: !266, line: 294, column: 7)
!702 = !DILocation(line: 297, column: 3, scope: !659)
!703 = !DILocation(line: 298, column: 7, scope: !704)
!704 = distinct !DILexicalBlock(scope: !659, file: !266, line: 298, column: 7)
!705 = !DILocation(line: 300, column: 7, scope: !706)
!706 = distinct !DILexicalBlock(scope: !659, file: !266, line: 300, column: 7)
!707 = !DILocation(line: 304, column: 3, scope: !659)
!708 = !DILocation(line: 0, scope: !392, inlinedAt: !709)
!709 = distinct !DILocation(line: 305, column: 3, scope: !659)
!710 = !DILocation(line: 0, scope: !399, inlinedAt: !711)
!711 = distinct !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !709)
!712 = !DILocation(line: 343, column: 10, scope: !407, inlinedAt: !711)
!713 = !DILocation(line: 343, column: 5, scope: !407, inlinedAt: !711)
!714 = !DILocation(line: 593, column: 3, scope: !392, inlinedAt: !709)
!715 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !709)
!716 = !DILocation(line: 0, scope: !413, inlinedAt: !717)
!717 = distinct !DILocation(line: 306, column: 3, scope: !659)
!718 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !717)
!719 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !717)
!720 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !717)
!721 = !DILocation(line: 0, scope: !413, inlinedAt: !722)
!722 = distinct !DILocation(line: 307, column: 3, scope: !659)
!723 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !722)
!724 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !722)
!725 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !722)
!726 = !DILocation(line: 0, scope: !413, inlinedAt: !727)
!727 = distinct !DILocation(line: 308, column: 3, scope: !659)
!728 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !727)
!729 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !727)
!730 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !727)
!731 = !DILocation(line: 0, scope: !435, inlinedAt: !732)
!732 = distinct !DILocation(line: 309, column: 3, scope: !659)
!733 = !DILocation(line: 0, scope: !439, inlinedAt: !734)
!734 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !732)
!735 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !734)
!736 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !734)
!737 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !734)
!738 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !734)
!739 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !734)
!740 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !734)
!741 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !732)
!742 = !DILocation(line: 0, scope: !455, inlinedAt: !743)
!743 = distinct !DILocation(line: 310, column: 3, scope: !659)
!744 = !DILocation(line: 639, column: 7, scope: !455, inlinedAt: !743)
!745 = !DILocation(line: 313, column: 3, scope: !659)
!746 = !DILocation(line: 314, column: 3, scope: !659)
!747 = !DILocation(line: 316, column: 3, scope: !659)
!748 = !DILocation(line: 317, column: 3, scope: !659)
!749 = !DILocation(line: 0, scope: !551, inlinedAt: !750)
!750 = distinct !DILocation(line: 319, column: 3, scope: !659)
!751 = !DILocation(line: 125, column: 3, scope: !551, inlinedAt: !750)
!752 = !DILocation(line: 320, column: 3, scope: !659)
!753 = !DILocation(line: 321, column: 3, scope: !659)
!754 = !DILocation(line: 322, column: 3, scope: !659)
!755 = !DILocation(line: 324, column: 3, scope: !659)
!756 = !DILocation(line: 325, column: 3, scope: !659)
!757 = !DILocation(line: 326, column: 3, scope: !659)
!758 = !DILocation(line: 329, column: 3, scope: !659)
!759 = !DILocation(line: 330, column: 3, scope: !659)
!760 = !DILocation(line: 331, column: 3, scope: !659)
!761 = !DILocation(line: 0, scope: !392, inlinedAt: !762)
!762 = distinct !DILocation(line: 334, column: 3, scope: !659)
!763 = !DILocation(line: 0, scope: !399, inlinedAt: !764)
!764 = distinct !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !762)
!765 = !DILocation(line: 343, column: 10, scope: !407, inlinedAt: !764)
!766 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !762)
!767 = !DILocation(line: 0, scope: !413, inlinedAt: !768)
!768 = distinct !DILocation(line: 335, column: 3, scope: !659)
!769 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !768)
!770 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !768)
!771 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !768)
!772 = !DILocation(line: 0, scope: !413, inlinedAt: !773)
!773 = distinct !DILocation(line: 336, column: 3, scope: !659)
!774 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !773)
!775 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !773)
!776 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !773)
!777 = !DILocation(line: 0, scope: !435, inlinedAt: !778)
!778 = distinct !DILocation(line: 337, column: 3, scope: !659)
!779 = !DILocation(line: 0, scope: !439, inlinedAt: !780)
!780 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !778)
!781 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !780)
!782 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !780)
!783 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !780)
!784 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !780)
!785 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !780)
!786 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !780)
!787 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !778)
!788 = !DILocation(line: 0, scope: !455, inlinedAt: !789)
!789 = distinct !DILocation(line: 338, column: 3, scope: !659)
!790 = !DILocation(line: 639, column: 7, scope: !455, inlinedAt: !789)
!791 = !DILocalVariable(name: "i", scope: !659, file: !266, line: 283, type: !55)
!792 = !DILocation(line: 339, column: 3, scope: !793)
!793 = distinct !DILexicalBlock(scope: !659, file: !266, line: 339, column: 3)
!794 = !DILocation(line: 339, column: 32, scope: !795)
!795 = distinct !DILexicalBlock(scope: !793, file: !266, line: 339, column: 3)
!796 = !DILocation(line: 339, column: 17, scope: !795)
!797 = distinct !{!797, !792, !798, !152}
!798 = !DILocation(line: 341, column: 15, scope: !793)
!799 = !DILocation(line: 340, column: 9, scope: !800)
!800 = distinct !DILexicalBlock(scope: !795, file: !266, line: 340, column: 9)
!801 = !DILocation(line: 340, column: 17, scope: !800)
!802 = !DILocation(line: 340, column: 14, scope: !800)
!803 = !DILocation(line: 344, column: 1, scope: !659)
!804 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_verify", scope: !266, file: !266, line: 361, type: !660, scopeLine: 363, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!805 = !DILocalVariable(name: "sig", arg: 1, scope: !804, file: !266, line: 361, type: !314)
!806 = !DILocation(line: 0, scope: !804)
!807 = !DILocalVariable(name: "siglen", arg: 2, scope: !804, file: !266, line: 361, type: !53)
!808 = !DILocalVariable(name: "m", arg: 3, scope: !804, file: !266, line: 361, type: !314)
!809 = !DILocalVariable(name: "mlen", arg: 4, scope: !804, file: !266, line: 362, type: !53)
!810 = !DILocalVariable(name: "ctx", arg: 5, scope: !804, file: !266, line: 362, type: !314)
!811 = !DILocalVariable(name: "ctxlen", arg: 6, scope: !804, file: !266, line: 362, type: !53)
!812 = !DILocalVariable(name: "pk", arg: 7, scope: !804, file: !266, line: 363, type: !314)
!813 = !DILocalVariable(name: "pre", scope: !804, file: !266, line: 365, type: !596)
!814 = !DILocation(line: 365, column: 11, scope: !804)
!815 = !DILocation(line: 367, column: 14, scope: !816)
!816 = distinct !DILexicalBlock(scope: !804, file: !266, line: 367, column: 7)
!817 = !DILocation(line: 370, column: 10, scope: !804)
!818 = !DILocation(line: 371, column: 12, scope: !804)
!819 = !DILocation(line: 371, column: 3, scope: !804)
!820 = !DILocation(line: 371, column: 10, scope: !804)
!821 = !DILocalVariable(name: "i", scope: !804, file: !266, line: 364, type: !53)
!822 = !DILocation(line: 372, column: 17, scope: !823)
!823 = distinct !DILexicalBlock(scope: !824, file: !266, line: 372, column: 3)
!824 = distinct !DILexicalBlock(scope: !804, file: !266, line: 372, column: 3)
!825 = !DILocation(line: 372, column: 3, scope: !824)
!826 = !DILocation(line: 372, column: 28, scope: !823)
!827 = !DILocation(line: 373, column: 18, scope: !823)
!828 = !DILocation(line: 373, column: 11, scope: !823)
!829 = !DILocation(line: 373, column: 5, scope: !823)
!830 = !DILocation(line: 373, column: 16, scope: !823)
!831 = distinct !{!831, !825, !832, !152, !623, !624}
!832 = !DILocation(line: 373, column: 23, scope: !824)
!833 = distinct !{!833, !825, !832, !152, !624, !623}
!834 = !DILocation(line: 375, column: 67, scope: !804)
!835 = !DILocation(line: 375, column: 10, scope: !804)
!836 = !DILocation(line: 375, column: 3, scope: !804)
!837 = !DILocation(line: 376, column: 1, scope: !804)
!838 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_open", scope: !266, file: !266, line: 394, type: !585, scopeLine: 395, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!839 = !DILocalVariable(name: "m", arg: 1, scope: !838, file: !266, line: 394, type: !47)
!840 = !DILocation(line: 0, scope: !838)
!841 = !DILocalVariable(name: "mlen", arg: 2, scope: !838, file: !266, line: 394, type: !337)
!842 = !DILocalVariable(name: "sm", arg: 3, scope: !838, file: !266, line: 394, type: !314)
!843 = !DILocalVariable(name: "smlen", arg: 4, scope: !838, file: !266, line: 394, type: !53)
!844 = !DILocalVariable(name: "ctx", arg: 5, scope: !838, file: !266, line: 395, type: !314)
!845 = !DILocalVariable(name: "ctxlen", arg: 6, scope: !838, file: !266, line: 395, type: !53)
!846 = !DILocalVariable(name: "pk", arg: 7, scope: !838, file: !266, line: 395, type: !314)
!847 = !DILocation(line: 398, column: 13, scope: !848)
!848 = distinct !DILexicalBlock(scope: !838, file: !266, line: 398, column: 7)
!849 = !DILocation(line: 401, column: 17, scope: !838)
!850 = !DILocation(line: 401, column: 9, scope: !838)
!851 = !DILocation(line: 402, column: 47, scope: !852)
!852 = distinct !DILexicalBlock(scope: !838, file: !266, line: 402, column: 7)
!853 = !DILocation(line: 402, column: 7, scope: !852)
!854 = !DILabel(scope: !838, name: "badsig", file: !266, line: 412)
!855 = !DILocation(line: 412, column: 1, scope: !838)
!856 = !DILocation(line: 414, column: 9, scope: !838)
!857 = !DILocalVariable(name: "i", scope: !838, file: !266, line: 396, type: !53)
!858 = !DILocation(line: 415, column: 3, scope: !859)
!859 = distinct !DILexicalBlock(scope: !838, file: !266, line: 415, column: 3)
!860 = !DILocation(line: 407, column: 19, scope: !861)
!861 = distinct !DILexicalBlock(scope: !862, file: !266, line: 407, column: 5)
!862 = distinct !DILexicalBlock(scope: !863, file: !266, line: 407, column: 5)
!863 = distinct !DILexicalBlock(scope: !852, file: !266, line: 405, column: 8)
!864 = !DILocation(line: 407, column: 5, scope: !862)
!865 = !DILocation(line: 408, column: 14, scope: !861)
!866 = !DILocation(line: 408, column: 7, scope: !861)
!867 = !DILocation(line: 408, column: 12, scope: !861)
!868 = !DILocation(line: 407, column: 28, scope: !861)
!869 = !DILocation(line: 407, column: 21, scope: !861)
!870 = distinct !{!870, !864, !871, !152}
!871 = !DILocation(line: 408, column: 33, scope: !862)
!872 = !DILocation(line: 415, column: 17, scope: !873)
!873 = distinct !DILexicalBlock(scope: !859, file: !266, line: 415, column: 3)
!874 = !DILocation(line: 415, column: 26, scope: !873)
!875 = !DILocation(line: 416, column: 5, scope: !873)
!876 = !DILocation(line: 416, column: 10, scope: !873)
!877 = distinct !{!877, !858, !878, !152, !623, !624}
!878 = !DILocation(line: 416, column: 12, scope: !859)
!879 = distinct !{!879, !858, !878, !152, !624, !623}
!880 = !DILocation(line: 419, column: 1, scope: !838)
!881 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvec_matrix_expand", scope: !882, file: !882, line: 16, type: !883, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!882 = !DIFile(filename: "../../../ref/polyvec.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!883 = !DISubroutineType(types: !884)
!884 = !{null, !885, !314}
!885 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !284, size: 32)
!886 = !DILocalVariable(name: "mat", arg: 1, scope: !881, file: !882, line: 16, type: !885)
!887 = !DILocation(line: 0, scope: !881)
!888 = !DILocalVariable(name: "rho", arg: 2, scope: !881, file: !882, line: 16, type: !314)
!889 = !DILocalVariable(name: "i", scope: !881, file: !882, line: 17, type: !55)
!890 = !DILocation(line: 19, column: 3, scope: !891)
!891 = distinct !DILexicalBlock(scope: !881, file: !882, line: 19, column: 3)
!892 = !DILocalVariable(name: "j", scope: !881, file: !882, line: 17, type: !55)
!893 = !DILocation(line: 21, column: 21, scope: !894)
!894 = distinct !DILexicalBlock(scope: !895, file: !882, line: 20, column: 5)
!895 = distinct !DILexicalBlock(scope: !896, file: !882, line: 20, column: 5)
!896 = distinct !DILexicalBlock(scope: !891, file: !882, line: 19, column: 3)
!897 = !DILocation(line: 21, column: 37, scope: !894)
!898 = !DILocation(line: 21, column: 7, scope: !894)
!899 = !DILocation(line: 19, column: 22, scope: !896)
!900 = !DILocation(line: 19, column: 17, scope: !896)
!901 = distinct !{!901, !890, !902, !152}
!902 = !DILocation(line: 21, column: 49, scope: !891)
!903 = !DILocation(line: 22, column: 1, scope: !881)
!904 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvec_matrix_pointwise_montgomery", scope: !882, file: !882, line: 24, type: !905, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!905 = !DISubroutineType(types: !906)
!906 = !{null, !907, !908, !908}
!907 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !300, size: 32)
!908 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !909, size: 32)
!909 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !284)
!910 = !DILocalVariable(name: "t", arg: 1, scope: !904, file: !882, line: 24, type: !907)
!911 = !DILocation(line: 0, scope: !904)
!912 = !DILocalVariable(name: "mat", arg: 2, scope: !904, file: !882, line: 24, type: !908)
!913 = !DILocalVariable(name: "v", arg: 3, scope: !904, file: !882, line: 25, type: !908)
!914 = !DILocalVariable(name: "i", scope: !904, file: !882, line: 26, type: !55)
!915 = !DILocation(line: 29, column: 5, scope: !916)
!916 = distinct !DILexicalBlock(scope: !917, file: !882, line: 28, column: 3)
!917 = distinct !DILexicalBlock(scope: !904, file: !882, line: 28, column: 3)
!918 = !DILocation(line: 29, column: 40, scope: !916)
!919 = !DILocation(line: 29, column: 50, scope: !916)
!920 = !DILocation(line: 30, column: 1, scope: !904)
!921 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvecl_pointwise_acc_montgomery", scope: !882, file: !882, line: 117, type: !922, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!922 = !DISubroutineType(types: !923)
!923 = !{null, !555, !908, !908}
!924 = !DILocalVariable(name: "w", arg: 1, scope: !921, file: !882, line: 117, type: !555)
!925 = !DILocation(line: 0, scope: !921)
!926 = !DILocalVariable(name: "u", arg: 2, scope: !921, file: !882, line: 117, type: !908)
!927 = !DILocalVariable(name: "v", arg: 3, scope: !921, file: !882, line: 118, type: !908)
!928 = !DILocalVariable(name: "t", scope: !921, file: !882, line: 120, type: !287)
!929 = !DILocation(line: 120, column: 8, scope: !921)
!930 = !DILocalVariable(name: "c", arg: 1, scope: !931, file: !552, line: 158, type: !555)
!931 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_pointwise_montgomery", scope: !552, file: !552, line: 158, type: !932, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!932 = !DISubroutineType(types: !933)
!933 = !{null, !555, !934, !934}
!934 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !935, size: 32)
!935 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !287)
!936 = !DILocation(line: 0, scope: !931, inlinedAt: !937)
!937 = distinct !DILocation(line: 122, column: 3, scope: !921)
!938 = !DILocalVariable(name: "a", arg: 2, scope: !931, file: !552, line: 158, type: !934)
!939 = !DILocalVariable(name: "b", arg: 3, scope: !931, file: !552, line: 158, type: !934)
!940 = !DILocalVariable(name: "i", scope: !931, file: !552, line: 159, type: !55)
!941 = !DILocation(line: 162, column: 3, scope: !942, inlinedAt: !937)
!942 = distinct !DILexicalBlock(scope: !931, file: !552, line: 162, column: 3)
!943 = !DILocation(line: 163, column: 42, scope: !944, inlinedAt: !937)
!944 = distinct !DILexicalBlock(scope: !942, file: !552, line: 162, column: 3)
!945 = !DILocation(line: 163, column: 33, scope: !944, inlinedAt: !937)
!946 = !DILocation(line: 163, column: 52, scope: !944, inlinedAt: !937)
!947 = !DILocation(line: 163, column: 50, scope: !944, inlinedAt: !937)
!948 = !DILocalVariable(name: "a", arg: 1, scope: !949, file: !950, line: 15, type: !70)
!949 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_montgomery_reduce", scope: !950, file: !950, line: 15, type: !951, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!950 = !DIFile(filename: "../../../ref/reduce.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!951 = !DISubroutineType(types: !952)
!952 = !{!77, !70}
!953 = !DILocation(line: 0, scope: !949, inlinedAt: !954)
!954 = distinct !DILocation(line: 163, column: 15, scope: !944, inlinedAt: !937)
!955 = !DILocation(line: 18, column: 7, scope: !949, inlinedAt: !954)
!956 = !DILocalVariable(name: "t", scope: !949, file: !950, line: 16, type: !77)
!957 = !DILocation(line: 19, column: 12, scope: !949, inlinedAt: !954)
!958 = !DILocation(line: 19, column: 22, scope: !949, inlinedAt: !954)
!959 = !DILocation(line: 19, column: 10, scope: !949, inlinedAt: !954)
!960 = !DILocation(line: 19, column: 26, scope: !949, inlinedAt: !954)
!961 = !DILocation(line: 19, column: 7, scope: !949, inlinedAt: !954)
!962 = !DILocation(line: 163, column: 5, scope: !944, inlinedAt: !937)
!963 = !DILocation(line: 163, column: 13, scope: !944, inlinedAt: !937)
!964 = !DILocation(line: 162, column: 22, scope: !944, inlinedAt: !937)
!965 = !DILocation(line: 162, column: 17, scope: !944, inlinedAt: !937)
!966 = distinct !{!966, !941, !967, !152}
!967 = !DILocation(line: 163, column: 59, scope: !942, inlinedAt: !937)
!968 = !DILocation(line: 0, scope: !931, inlinedAt: !969)
!969 = distinct !DILocation(line: 124, column: 5, scope: !970)
!970 = distinct !DILexicalBlock(scope: !971, file: !882, line: 123, column: 27)
!971 = distinct !DILexicalBlock(scope: !972, file: !882, line: 123, column: 3)
!972 = distinct !DILexicalBlock(scope: !921, file: !882, line: 123, column: 3)
!973 = !DILocation(line: 163, column: 42, scope: !944, inlinedAt: !969)
!974 = !DILocation(line: 163, column: 33, scope: !944, inlinedAt: !969)
!975 = !DILocation(line: 163, column: 52, scope: !944, inlinedAt: !969)
!976 = !DILocation(line: 163, column: 50, scope: !944, inlinedAt: !969)
!977 = !DILocation(line: 0, scope: !949, inlinedAt: !978)
!978 = distinct !DILocation(line: 163, column: 15, scope: !944, inlinedAt: !969)
!979 = !DILocation(line: 18, column: 7, scope: !949, inlinedAt: !978)
!980 = !DILocation(line: 19, column: 12, scope: !949, inlinedAt: !978)
!981 = !DILocation(line: 19, column: 22, scope: !949, inlinedAt: !978)
!982 = !DILocation(line: 19, column: 10, scope: !949, inlinedAt: !978)
!983 = !DILocation(line: 19, column: 26, scope: !949, inlinedAt: !978)
!984 = !DILocation(line: 19, column: 7, scope: !949, inlinedAt: !978)
!985 = !DILocation(line: 163, column: 5, scope: !944, inlinedAt: !969)
!986 = !DILocation(line: 163, column: 13, scope: !944, inlinedAt: !969)
!987 = !DILocation(line: 162, column: 22, scope: !944, inlinedAt: !969)
!988 = !DILocation(line: 162, column: 17, scope: !944, inlinedAt: !969)
!989 = !DILocation(line: 162, column: 3, scope: !942, inlinedAt: !969)
!990 = distinct !{!990, !989, !991, !152}
!991 = !DILocation(line: 163, column: 59, scope: !942, inlinedAt: !969)
!992 = !DILocalVariable(name: "i", scope: !993, file: !552, line: 66, type: !55)
!993 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_add", scope: !552, file: !552, line: 65, type: !932, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!994 = !DILocation(line: 0, scope: !993, inlinedAt: !995)
!995 = distinct !DILocation(line: 125, column: 5, scope: !970)
!996 = !DILocation(line: 70, column: 15, scope: !997, inlinedAt: !995)
!997 = distinct !DILexicalBlock(scope: !998, file: !552, line: 69, column: 3)
!998 = distinct !DILexicalBlock(scope: !993, file: !552, line: 69, column: 3)
!999 = !DILocation(line: 70, column: 25, scope: !997, inlinedAt: !995)
!1000 = !DILocation(line: 70, column: 23, scope: !997, inlinedAt: !995)
!1001 = !DILocation(line: 70, column: 13, scope: !997, inlinedAt: !995)
!1002 = !DILocation(line: 69, column: 22, scope: !997, inlinedAt: !995)
!1003 = !DILocation(line: 69, column: 17, scope: !997, inlinedAt: !995)
!1004 = !DILocation(line: 69, column: 3, scope: !998, inlinedAt: !995)
!1005 = distinct !{!1005, !1004, !1006, !152}
!1006 = !DILocation(line: 70, column: 31, scope: !998, inlinedAt: !995)
!1007 = !DILocalVariable(name: "i", scope: !921, file: !882, line: 119, type: !55)
!1008 = !DILocation(line: 127, column: 1, scope: !921)
!1009 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvecl_uniform_eta", scope: !882, file: !882, line: 36, type: !1010, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1010 = !DISubroutineType(types: !1011)
!1011 = !{null, !885, !314, !351}
!1012 = !DILocalVariable(name: "v", arg: 1, scope: !1009, file: !882, line: 36, type: !885)
!1013 = !DILocation(line: 0, scope: !1009)
!1014 = !DILocalVariable(name: "seed", arg: 2, scope: !1009, file: !882, line: 36, type: !314)
!1015 = !DILocalVariable(name: "nonce", arg: 3, scope: !1009, file: !882, line: 37, type: !351)
!1016 = !DILocalVariable(name: "i", scope: !1009, file: !882, line: 38, type: !55)
!1017 = !DILocation(line: 41, column: 43, scope: !1018)
!1018 = distinct !DILexicalBlock(scope: !1019, file: !882, line: 40, column: 3)
!1019 = distinct !DILexicalBlock(scope: !1009, file: !882, line: 40, column: 3)
!1020 = !DILocation(line: 41, column: 5, scope: !1018)
!1021 = !DILocation(line: 41, column: 23, scope: !1018)
!1022 = !DILocation(line: 42, column: 1, scope: !1009)
!1023 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvecl_uniform_gamma1", scope: !882, file: !882, line: 44, type: !1010, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1024 = !DILocalVariable(name: "v", arg: 1, scope: !1023, file: !882, line: 44, type: !885)
!1025 = !DILocation(line: 0, scope: !1023)
!1026 = !DILocalVariable(name: "seed", arg: 2, scope: !1023, file: !882, line: 44, type: !314)
!1027 = !DILocalVariable(name: "nonce", arg: 3, scope: !1023, file: !882, line: 45, type: !351)
!1028 = !DILocalVariable(name: "i", scope: !1023, file: !882, line: 46, type: !55)
!1029 = !DILocation(line: 49, column: 41, scope: !1030)
!1030 = distinct !DILexicalBlock(scope: !1031, file: !882, line: 48, column: 3)
!1031 = distinct !DILexicalBlock(scope: !1023, file: !882, line: 48, column: 3)
!1032 = !DILocation(line: 49, column: 5, scope: !1030)
!1033 = !DILocation(line: 49, column: 26, scope: !1030)
!1034 = !DILocation(line: 50, column: 1, scope: !1023)
!1035 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvecl_reduce", scope: !882, file: !882, line: 52, type: !1036, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1036 = !DISubroutineType(types: !1037)
!1037 = !{null, !885}
!1038 = !DILocalVariable(name: "v", arg: 1, scope: !1035, file: !882, line: 52, type: !885)
!1039 = !DILocation(line: 0, scope: !1035)
!1040 = !DILocalVariable(name: "i", scope: !1035, file: !882, line: 53, type: !55)
!1041 = !DILocation(line: 32, column: 3, scope: !1042, inlinedAt: !1044)
!1042 = distinct !DILexicalBlock(scope: !1043, file: !552, line: 32, column: 3)
!1043 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_reduce", scope: !552, file: !552, line: 28, type: !553, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1044 = distinct !DILocation(line: 56, column: 5, scope: !1045)
!1045 = distinct !DILexicalBlock(scope: !1046, file: !882, line: 55, column: 3)
!1046 = distinct !DILexicalBlock(scope: !1035, file: !882, line: 55, column: 3)
!1047 = !DILocalVariable(name: "i", scope: !1043, file: !552, line: 29, type: !55)
!1048 = !DILocation(line: 0, scope: !1043, inlinedAt: !1044)
!1049 = !DILocation(line: 33, column: 24, scope: !1050, inlinedAt: !1044)
!1050 = distinct !DILexicalBlock(scope: !1042, file: !552, line: 32, column: 3)
!1051 = !DILocalVariable(name: "a", arg: 1, scope: !1052, file: !950, line: 33, type: !77)
!1052 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_reduce32", scope: !950, file: !950, line: 33, type: !1053, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!1053 = !DISubroutineType(types: !1054)
!1054 = !{!77, !77}
!1055 = !DILocation(line: 0, scope: !1052, inlinedAt: !1056)
!1056 = distinct !DILocation(line: 33, column: 15, scope: !1050, inlinedAt: !1044)
!1057 = !DILocation(line: 36, column: 10, scope: !1052, inlinedAt: !1056)
!1058 = !DILocation(line: 36, column: 23, scope: !1052, inlinedAt: !1056)
!1059 = !DILocalVariable(name: "t", scope: !1052, file: !950, line: 34, type: !77)
!1060 = !DILocation(line: 37, column: 12, scope: !1052, inlinedAt: !1056)
!1061 = !DILocation(line: 37, column: 9, scope: !1052, inlinedAt: !1056)
!1062 = !DILocation(line: 33, column: 13, scope: !1050, inlinedAt: !1044)
!1063 = !DILocation(line: 32, column: 22, scope: !1050, inlinedAt: !1044)
!1064 = !DILocation(line: 32, column: 17, scope: !1050, inlinedAt: !1044)
!1065 = distinct !{!1065, !1041, !1066, !152}
!1066 = !DILocation(line: 33, column: 31, scope: !1042, inlinedAt: !1044)
!1067 = !DILocation(line: 57, column: 1, scope: !1035)
!1068 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvecl_add", scope: !882, file: !882, line: 69, type: !1069, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1069 = !DISubroutineType(types: !1070)
!1070 = !{null, !885, !908, !908}
!1071 = !DILocalVariable(name: "w", arg: 1, scope: !1068, file: !882, line: 69, type: !885)
!1072 = !DILocation(line: 0, scope: !1068)
!1073 = !DILocalVariable(name: "u", arg: 2, scope: !1068, file: !882, line: 69, type: !908)
!1074 = !DILocalVariable(name: "v", arg: 3, scope: !1068, file: !882, line: 69, type: !908)
!1075 = !DILocalVariable(name: "i", scope: !1068, file: !882, line: 70, type: !55)
!1076 = !DILocation(line: 69, column: 3, scope: !998, inlinedAt: !1077)
!1077 = distinct !DILocation(line: 73, column: 5, scope: !1078)
!1078 = distinct !DILexicalBlock(scope: !1079, file: !882, line: 72, column: 3)
!1079 = distinct !DILexicalBlock(scope: !1068, file: !882, line: 72, column: 3)
!1080 = !DILocation(line: 0, scope: !993, inlinedAt: !1077)
!1081 = !DILocation(line: 70, column: 15, scope: !997, inlinedAt: !1077)
!1082 = !DILocation(line: 70, column: 25, scope: !997, inlinedAt: !1077)
!1083 = !DILocation(line: 70, column: 23, scope: !997, inlinedAt: !1077)
!1084 = !DILocation(line: 70, column: 5, scope: !997, inlinedAt: !1077)
!1085 = !DILocation(line: 70, column: 13, scope: !997, inlinedAt: !1077)
!1086 = !DILocation(line: 69, column: 22, scope: !997, inlinedAt: !1077)
!1087 = !DILocation(line: 69, column: 17, scope: !997, inlinedAt: !1077)
!1088 = distinct !{!1088, !1076, !1089, !152}
!1089 = !DILocation(line: 70, column: 31, scope: !998, inlinedAt: !1077)
!1090 = !DILocation(line: 74, column: 1, scope: !1068)
!1091 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvecl_ntt", scope: !882, file: !882, line: 84, type: !1036, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1092 = !DILocalVariable(name: "v", arg: 1, scope: !1091, file: !882, line: 84, type: !885)
!1093 = !DILocation(line: 0, scope: !1091)
!1094 = !DILocalVariable(name: "i", scope: !1091, file: !882, line: 85, type: !55)
!1095 = !DILocation(line: 0, scope: !551, inlinedAt: !1096)
!1096 = distinct !DILocation(line: 88, column: 5, scope: !1097)
!1097 = distinct !DILexicalBlock(scope: !1098, file: !882, line: 87, column: 3)
!1098 = distinct !DILexicalBlock(scope: !1091, file: !882, line: 87, column: 3)
!1099 = !DILocation(line: 125, column: 3, scope: !551, inlinedAt: !1096)
!1100 = !DILocation(line: 88, column: 15, scope: !1097)
!1101 = !DILocation(line: 89, column: 1, scope: !1091)
!1102 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvecl_invntt_tomont", scope: !882, file: !882, line: 91, type: !1036, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1103 = !DILocalVariable(name: "v", arg: 1, scope: !1102, file: !882, line: 91, type: !885)
!1104 = !DILocation(line: 0, scope: !1102)
!1105 = !DILocalVariable(name: "i", scope: !1102, file: !882, line: 92, type: !55)
!1106 = !DILocalVariable(name: "a", arg: 1, scope: !1107, file: !552, line: 139, type: !555)
!1107 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_invntt_tomont", scope: !552, file: !552, line: 139, type: !553, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1108 = !DILocation(line: 0, scope: !1107, inlinedAt: !1109)
!1109 = distinct !DILocation(line: 95, column: 5, scope: !1110)
!1110 = distinct !DILexicalBlock(scope: !1111, file: !882, line: 94, column: 3)
!1111 = distinct !DILexicalBlock(scope: !1102, file: !882, line: 94, column: 3)
!1112 = !DILocation(line: 142, column: 3, scope: !1107, inlinedAt: !1109)
!1113 = !DILocation(line: 95, column: 25, scope: !1110)
!1114 = !DILocation(line: 96, column: 1, scope: !1102)
!1115 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvecl_pointwise_poly_montgomery", scope: !882, file: !882, line: 98, type: !1116, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1116 = !DISubroutineType(types: !1117)
!1117 = !{null, !885, !934, !908}
!1118 = !DILocalVariable(name: "r", arg: 1, scope: !1115, file: !882, line: 98, type: !885)
!1119 = !DILocation(line: 0, scope: !1115)
!1120 = !DILocalVariable(name: "a", arg: 2, scope: !1115, file: !882, line: 98, type: !934)
!1121 = !DILocalVariable(name: "v", arg: 3, scope: !1115, file: !882, line: 99, type: !908)
!1122 = !DILocalVariable(name: "i", scope: !1115, file: !882, line: 100, type: !55)
!1123 = !DILocation(line: 162, column: 3, scope: !942, inlinedAt: !1124)
!1124 = distinct !DILocation(line: 103, column: 5, scope: !1125)
!1125 = distinct !DILexicalBlock(scope: !1126, file: !882, line: 102, column: 3)
!1126 = distinct !DILexicalBlock(scope: !1115, file: !882, line: 102, column: 3)
!1127 = !DILocation(line: 0, scope: !931, inlinedAt: !1124)
!1128 = !DILocation(line: 163, column: 42, scope: !944, inlinedAt: !1124)
!1129 = !DILocation(line: 163, column: 33, scope: !944, inlinedAt: !1124)
!1130 = !DILocation(line: 163, column: 52, scope: !944, inlinedAt: !1124)
!1131 = !DILocation(line: 163, column: 50, scope: !944, inlinedAt: !1124)
!1132 = !DILocation(line: 0, scope: !949, inlinedAt: !1133)
!1133 = distinct !DILocation(line: 163, column: 15, scope: !944, inlinedAt: !1124)
!1134 = !DILocation(line: 18, column: 7, scope: !949, inlinedAt: !1133)
!1135 = !DILocation(line: 19, column: 12, scope: !949, inlinedAt: !1133)
!1136 = !DILocation(line: 19, column: 22, scope: !949, inlinedAt: !1133)
!1137 = !DILocation(line: 19, column: 10, scope: !949, inlinedAt: !1133)
!1138 = !DILocation(line: 19, column: 26, scope: !949, inlinedAt: !1133)
!1139 = !DILocation(line: 19, column: 7, scope: !949, inlinedAt: !1133)
!1140 = !DILocation(line: 163, column: 5, scope: !944, inlinedAt: !1124)
!1141 = !DILocation(line: 163, column: 13, scope: !944, inlinedAt: !1124)
!1142 = !DILocation(line: 162, column: 22, scope: !944, inlinedAt: !1124)
!1143 = !DILocation(line: 162, column: 17, scope: !944, inlinedAt: !1124)
!1144 = distinct !{!1144, !1123, !1145, !152}
!1145 = !DILocation(line: 163, column: 59, scope: !942, inlinedAt: !1124)
!1146 = !DILocation(line: 104, column: 1, scope: !1115)
!1147 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyvecl_chknorm", scope: !882, file: !882, line: 141, type: !1148, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1148 = !DISubroutineType(types: !1149)
!1149 = !{!65, !908, !77}
!1150 = !DILocalVariable(name: "v", arg: 1, scope: !1147, file: !882, line: 141, type: !908)
!1151 = !DILocation(line: 0, scope: !1147)
!1152 = !DILocalVariable(name: "bound", arg: 2, scope: !1147, file: !882, line: 141, type: !77)
!1153 = !DILocalVariable(name: "i", scope: !1147, file: !882, line: 142, type: !55)
!1154 = !DILocation(line: 274, column: 9, scope: !1155, inlinedAt: !1159)
!1155 = distinct !DILexicalBlock(scope: !1156, file: !552, line: 274, column: 7)
!1156 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_chknorm", scope: !552, file: !552, line: 269, type: !1157, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1157 = !DISubroutineType(types: !1158)
!1158 = !{!65, !934, !77}
!1159 = distinct !DILocation(line: 145, column: 9, scope: !1160)
!1160 = distinct !DILexicalBlock(scope: !1161, file: !882, line: 145, column: 9)
!1161 = distinct !DILexicalBlock(scope: !1162, file: !882, line: 144, column: 3)
!1162 = distinct !DILexicalBlock(scope: !1147, file: !882, line: 144, column: 3)
!1163 = !DILocation(line: 280, column: 22, scope: !1164, inlinedAt: !1159)
!1164 = distinct !DILexicalBlock(scope: !1165, file: !552, line: 280, column: 3)
!1165 = distinct !DILexicalBlock(scope: !1156, file: !552, line: 280, column: 3)
!1166 = !DILocalVariable(name: "i", scope: !1156, file: !552, line: 270, type: !55)
!1167 = !DILocation(line: 0, scope: !1156, inlinedAt: !1159)
!1168 = !DILocation(line: 280, column: 17, scope: !1164, inlinedAt: !1159)
!1169 = !DILocation(line: 280, column: 3, scope: !1165, inlinedAt: !1159)
!1170 = distinct !{!1170, !1169, !1171, !152}
!1171 = !DILocation(line: 289, column: 3, scope: !1165, inlinedAt: !1159)
!1172 = !DILocation(line: 282, column: 9, scope: !1173, inlinedAt: !1159)
!1173 = distinct !DILexicalBlock(scope: !1164, file: !552, line: 280, column: 27)
!1174 = !DILocalVariable(name: "t", scope: !1156, file: !552, line: 271, type: !77)
!1175 = !DILocation(line: 283, column: 22, scope: !1173, inlinedAt: !1159)
!1176 = !DILocation(line: 283, column: 17, scope: !1173, inlinedAt: !1159)
!1177 = !DILocation(line: 285, column: 11, scope: !1178, inlinedAt: !1159)
!1178 = distinct !DILexicalBlock(scope: !1173, file: !552, line: 285, column: 9)
!1179 = !DILocation(line: 149, column: 1, scope: !1147)
!1180 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_uniform_eta", scope: !882, file: !882, line: 155, type: !1181, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1181 = !DISubroutineType(types: !1182)
!1182 = !{null, !907, !314, !351}
!1183 = !DILocalVariable(name: "v", arg: 1, scope: !1180, file: !882, line: 155, type: !907)
!1184 = !DILocation(line: 0, scope: !1180)
!1185 = !DILocalVariable(name: "seed", arg: 2, scope: !1180, file: !882, line: 155, type: !314)
!1186 = !DILocalVariable(name: "nonce", arg: 3, scope: !1180, file: !882, line: 156, type: !351)
!1187 = !DILocalVariable(name: "i", scope: !1180, file: !882, line: 157, type: !55)
!1188 = !DILocation(line: 160, column: 43, scope: !1189)
!1189 = distinct !DILexicalBlock(scope: !1190, file: !882, line: 159, column: 3)
!1190 = distinct !DILexicalBlock(scope: !1180, file: !882, line: 159, column: 3)
!1191 = !DILocation(line: 160, column: 5, scope: !1189)
!1192 = !DILocation(line: 160, column: 23, scope: !1189)
!1193 = !DILocation(line: 161, column: 1, scope: !1180)
!1194 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_reduce", scope: !882, file: !882, line: 171, type: !1195, scopeLine: 171, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1195 = !DISubroutineType(types: !1196)
!1196 = !{null, !907}
!1197 = !DILocalVariable(name: "v", arg: 1, scope: !1194, file: !882, line: 171, type: !907)
!1198 = !DILocation(line: 0, scope: !1194)
!1199 = !DILocalVariable(name: "i", scope: !1194, file: !882, line: 172, type: !55)
!1200 = !DILocation(line: 32, column: 3, scope: !1042, inlinedAt: !1201)
!1201 = distinct !DILocation(line: 175, column: 5, scope: !1202)
!1202 = distinct !DILexicalBlock(scope: !1203, file: !882, line: 174, column: 3)
!1203 = distinct !DILexicalBlock(scope: !1194, file: !882, line: 174, column: 3)
!1204 = !DILocation(line: 0, scope: !1043, inlinedAt: !1201)
!1205 = !DILocation(line: 33, column: 24, scope: !1050, inlinedAt: !1201)
!1206 = !DILocation(line: 0, scope: !1052, inlinedAt: !1207)
!1207 = distinct !DILocation(line: 33, column: 15, scope: !1050, inlinedAt: !1201)
!1208 = !DILocation(line: 36, column: 10, scope: !1052, inlinedAt: !1207)
!1209 = !DILocation(line: 36, column: 23, scope: !1052, inlinedAt: !1207)
!1210 = !DILocation(line: 37, column: 12, scope: !1052, inlinedAt: !1207)
!1211 = !DILocation(line: 37, column: 9, scope: !1052, inlinedAt: !1207)
!1212 = !DILocation(line: 33, column: 13, scope: !1050, inlinedAt: !1201)
!1213 = !DILocation(line: 32, column: 22, scope: !1050, inlinedAt: !1201)
!1214 = !DILocation(line: 32, column: 17, scope: !1050, inlinedAt: !1201)
!1215 = distinct !{!1215, !1200, !1216, !152}
!1216 = !DILocation(line: 33, column: 31, scope: !1042, inlinedAt: !1201)
!1217 = !DILocation(line: 176, column: 1, scope: !1194)
!1218 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_caddq", scope: !882, file: !882, line: 186, type: !1195, scopeLine: 186, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1219 = !DILocalVariable(name: "v", arg: 1, scope: !1218, file: !882, line: 186, type: !907)
!1220 = !DILocation(line: 0, scope: !1218)
!1221 = !DILocalVariable(name: "i", scope: !1218, file: !882, line: 187, type: !55)
!1222 = !DILocation(line: 50, column: 3, scope: !1223, inlinedAt: !1225)
!1223 = distinct !DILexicalBlock(scope: !1224, file: !552, line: 50, column: 3)
!1224 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_caddq", scope: !552, file: !552, line: 46, type: !553, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1225 = distinct !DILocation(line: 190, column: 5, scope: !1226)
!1226 = distinct !DILexicalBlock(scope: !1227, file: !882, line: 189, column: 3)
!1227 = distinct !DILexicalBlock(scope: !1218, file: !882, line: 189, column: 3)
!1228 = !DILocalVariable(name: "i", scope: !1224, file: !552, line: 47, type: !55)
!1229 = !DILocation(line: 0, scope: !1224, inlinedAt: !1225)
!1230 = !DILocation(line: 51, column: 21, scope: !1231, inlinedAt: !1225)
!1231 = distinct !DILexicalBlock(scope: !1223, file: !552, line: 50, column: 3)
!1232 = !DILocalVariable(name: "a", arg: 1, scope: !1233, file: !950, line: 50, type: !77)
!1233 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_caddq", scope: !950, file: !950, line: 50, type: !1053, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!1234 = !DILocation(line: 0, scope: !1233, inlinedAt: !1235)
!1235 = distinct !DILocation(line: 51, column: 15, scope: !1231, inlinedAt: !1225)
!1236 = !DILocation(line: 51, column: 18, scope: !1233, inlinedAt: !1235)
!1237 = !DILocation(line: 51, column: 5, scope: !1233, inlinedAt: !1235)
!1238 = !DILocation(line: 51, column: 13, scope: !1231, inlinedAt: !1225)
!1239 = !DILocation(line: 50, column: 22, scope: !1231, inlinedAt: !1225)
!1240 = !DILocation(line: 50, column: 17, scope: !1231, inlinedAt: !1225)
!1241 = distinct !{!1241, !1222, !1242, !152}
!1242 = !DILocation(line: 51, column: 28, scope: !1223, inlinedAt: !1225)
!1243 = !DILocation(line: 191, column: 1, scope: !1218)
!1244 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_add", scope: !882, file: !882, line: 203, type: !1245, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1245 = !DISubroutineType(types: !1246)
!1246 = !{null, !907, !1247, !1247}
!1247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1248, size: 32)
!1248 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !300)
!1249 = !DILocalVariable(name: "w", arg: 1, scope: !1244, file: !882, line: 203, type: !907)
!1250 = !DILocation(line: 0, scope: !1244)
!1251 = !DILocalVariable(name: "u", arg: 2, scope: !1244, file: !882, line: 203, type: !1247)
!1252 = !DILocalVariable(name: "v", arg: 3, scope: !1244, file: !882, line: 203, type: !1247)
!1253 = !DILocalVariable(name: "i", scope: !1244, file: !882, line: 204, type: !55)
!1254 = !DILocation(line: 69, column: 3, scope: !998, inlinedAt: !1255)
!1255 = distinct !DILocation(line: 207, column: 5, scope: !1256)
!1256 = distinct !DILexicalBlock(scope: !1257, file: !882, line: 206, column: 3)
!1257 = distinct !DILexicalBlock(scope: !1244, file: !882, line: 206, column: 3)
!1258 = !DILocation(line: 0, scope: !993, inlinedAt: !1255)
!1259 = !DILocation(line: 70, column: 15, scope: !997, inlinedAt: !1255)
!1260 = !DILocation(line: 70, column: 25, scope: !997, inlinedAt: !1255)
!1261 = !DILocation(line: 70, column: 23, scope: !997, inlinedAt: !1255)
!1262 = !DILocation(line: 70, column: 5, scope: !997, inlinedAt: !1255)
!1263 = !DILocation(line: 70, column: 13, scope: !997, inlinedAt: !1255)
!1264 = !DILocation(line: 69, column: 22, scope: !997, inlinedAt: !1255)
!1265 = !DILocation(line: 69, column: 17, scope: !997, inlinedAt: !1255)
!1266 = distinct !{!1266, !1254, !1267, !152}
!1267 = !DILocation(line: 70, column: 31, scope: !998, inlinedAt: !1255)
!1268 = !DILocation(line: 208, column: 1, scope: !1244)
!1269 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_sub", scope: !882, file: !882, line: 221, type: !1245, scopeLine: 221, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1270 = !DILocalVariable(name: "w", arg: 1, scope: !1269, file: !882, line: 221, type: !907)
!1271 = !DILocation(line: 0, scope: !1269)
!1272 = !DILocalVariable(name: "u", arg: 2, scope: !1269, file: !882, line: 221, type: !1247)
!1273 = !DILocalVariable(name: "v", arg: 3, scope: !1269, file: !882, line: 221, type: !1247)
!1274 = !DILocalVariable(name: "i", scope: !1269, file: !882, line: 222, type: !55)
!1275 = !DILocation(line: 90, column: 3, scope: !1276, inlinedAt: !1278)
!1276 = distinct !DILexicalBlock(scope: !1277, file: !552, line: 90, column: 3)
!1277 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_sub", scope: !552, file: !552, line: 86, type: !932, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1278 = distinct !DILocation(line: 225, column: 5, scope: !1279)
!1279 = distinct !DILexicalBlock(scope: !1280, file: !882, line: 224, column: 3)
!1280 = distinct !DILexicalBlock(scope: !1269, file: !882, line: 224, column: 3)
!1281 = !DILocalVariable(name: "i", scope: !1277, file: !552, line: 87, type: !55)
!1282 = !DILocation(line: 0, scope: !1277, inlinedAt: !1278)
!1283 = !DILocation(line: 91, column: 15, scope: !1284, inlinedAt: !1278)
!1284 = distinct !DILexicalBlock(scope: !1276, file: !552, line: 90, column: 3)
!1285 = !DILocation(line: 91, column: 25, scope: !1284, inlinedAt: !1278)
!1286 = !DILocation(line: 91, column: 23, scope: !1284, inlinedAt: !1278)
!1287 = !DILocation(line: 91, column: 5, scope: !1284, inlinedAt: !1278)
!1288 = !DILocation(line: 91, column: 13, scope: !1284, inlinedAt: !1278)
!1289 = !DILocation(line: 90, column: 22, scope: !1284, inlinedAt: !1278)
!1290 = !DILocation(line: 90, column: 17, scope: !1284, inlinedAt: !1278)
!1291 = distinct !{!1291, !1275, !1292, !152}
!1292 = !DILocation(line: 91, column: 31, scope: !1276, inlinedAt: !1278)
!1293 = !DILocation(line: 226, column: 1, scope: !1269)
!1294 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_shiftl", scope: !882, file: !882, line: 236, type: !1195, scopeLine: 236, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1295 = !DILocalVariable(name: "v", arg: 1, scope: !1294, file: !882, line: 236, type: !907)
!1296 = !DILocation(line: 0, scope: !1294)
!1297 = !DILocalVariable(name: "i", scope: !1294, file: !882, line: 237, type: !55)
!1298 = !DILocation(line: 108, column: 3, scope: !1299, inlinedAt: !1301)
!1299 = distinct !DILexicalBlock(scope: !1300, file: !552, line: 108, column: 3)
!1300 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_shiftl", scope: !552, file: !552, line: 104, type: !553, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1301 = distinct !DILocation(line: 240, column: 5, scope: !1302)
!1302 = distinct !DILexicalBlock(scope: !1303, file: !882, line: 239, column: 3)
!1303 = distinct !DILexicalBlock(scope: !1294, file: !882, line: 239, column: 3)
!1304 = !DILocalVariable(name: "i", scope: !1300, file: !552, line: 105, type: !55)
!1305 = !DILocation(line: 0, scope: !1300, inlinedAt: !1301)
!1306 = !DILocation(line: 109, column: 5, scope: !1307, inlinedAt: !1301)
!1307 = distinct !DILexicalBlock(scope: !1299, file: !552, line: 108, column: 3)
!1308 = !DILocation(line: 109, column: 13, scope: !1307, inlinedAt: !1301)
!1309 = !DILocation(line: 108, column: 22, scope: !1307, inlinedAt: !1301)
!1310 = !DILocation(line: 108, column: 17, scope: !1307, inlinedAt: !1301)
!1311 = distinct !{!1311, !1298, !1312, !152}
!1312 = !DILocation(line: 109, column: 17, scope: !1299, inlinedAt: !1301)
!1313 = !DILocation(line: 241, column: 1, scope: !1294)
!1314 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_ntt", scope: !882, file: !882, line: 251, type: !1195, scopeLine: 251, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1315 = !DILocalVariable(name: "v", arg: 1, scope: !1314, file: !882, line: 251, type: !907)
!1316 = !DILocation(line: 0, scope: !1314)
!1317 = !DILocalVariable(name: "i", scope: !1314, file: !882, line: 252, type: !55)
!1318 = !DILocation(line: 0, scope: !551, inlinedAt: !1319)
!1319 = distinct !DILocation(line: 255, column: 5, scope: !1320)
!1320 = distinct !DILexicalBlock(scope: !1321, file: !882, line: 254, column: 3)
!1321 = distinct !DILexicalBlock(scope: !1314, file: !882, line: 254, column: 3)
!1322 = !DILocation(line: 125, column: 3, scope: !551, inlinedAt: !1319)
!1323 = !DILocation(line: 255, column: 15, scope: !1320)
!1324 = !DILocation(line: 256, column: 1, scope: !1314)
!1325 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_invntt_tomont", scope: !882, file: !882, line: 267, type: !1195, scopeLine: 267, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1326 = !DILocalVariable(name: "v", arg: 1, scope: !1325, file: !882, line: 267, type: !907)
!1327 = !DILocation(line: 0, scope: !1325)
!1328 = !DILocalVariable(name: "i", scope: !1325, file: !882, line: 268, type: !55)
!1329 = !DILocation(line: 0, scope: !1107, inlinedAt: !1330)
!1330 = distinct !DILocation(line: 271, column: 5, scope: !1331)
!1331 = distinct !DILexicalBlock(scope: !1332, file: !882, line: 270, column: 3)
!1332 = distinct !DILexicalBlock(scope: !1325, file: !882, line: 270, column: 3)
!1333 = !DILocation(line: 142, column: 3, scope: !1107, inlinedAt: !1330)
!1334 = !DILocation(line: 271, column: 25, scope: !1331)
!1335 = !DILocation(line: 272, column: 1, scope: !1325)
!1336 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_pointwise_poly_montgomery", scope: !882, file: !882, line: 274, type: !1337, scopeLine: 275, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1337 = !DISubroutineType(types: !1338)
!1338 = !{null, !907, !934, !1247}
!1339 = !DILocalVariable(name: "r", arg: 1, scope: !1336, file: !882, line: 274, type: !907)
!1340 = !DILocation(line: 0, scope: !1336)
!1341 = !DILocalVariable(name: "a", arg: 2, scope: !1336, file: !882, line: 274, type: !934)
!1342 = !DILocalVariable(name: "v", arg: 3, scope: !1336, file: !882, line: 275, type: !1247)
!1343 = !DILocalVariable(name: "i", scope: !1336, file: !882, line: 276, type: !55)
!1344 = !DILocation(line: 162, column: 3, scope: !942, inlinedAt: !1345)
!1345 = distinct !DILocation(line: 279, column: 5, scope: !1346)
!1346 = distinct !DILexicalBlock(scope: !1347, file: !882, line: 278, column: 3)
!1347 = distinct !DILexicalBlock(scope: !1336, file: !882, line: 278, column: 3)
!1348 = !DILocation(line: 0, scope: !931, inlinedAt: !1345)
!1349 = !DILocation(line: 163, column: 42, scope: !944, inlinedAt: !1345)
!1350 = !DILocation(line: 163, column: 33, scope: !944, inlinedAt: !1345)
!1351 = !DILocation(line: 163, column: 52, scope: !944, inlinedAt: !1345)
!1352 = !DILocation(line: 163, column: 50, scope: !944, inlinedAt: !1345)
!1353 = !DILocation(line: 0, scope: !949, inlinedAt: !1354)
!1354 = distinct !DILocation(line: 163, column: 15, scope: !944, inlinedAt: !1345)
!1355 = !DILocation(line: 18, column: 7, scope: !949, inlinedAt: !1354)
!1356 = !DILocation(line: 19, column: 12, scope: !949, inlinedAt: !1354)
!1357 = !DILocation(line: 19, column: 22, scope: !949, inlinedAt: !1354)
!1358 = !DILocation(line: 19, column: 10, scope: !949, inlinedAt: !1354)
!1359 = !DILocation(line: 19, column: 26, scope: !949, inlinedAt: !1354)
!1360 = !DILocation(line: 19, column: 7, scope: !949, inlinedAt: !1354)
!1361 = !DILocation(line: 163, column: 5, scope: !944, inlinedAt: !1345)
!1362 = !DILocation(line: 163, column: 13, scope: !944, inlinedAt: !1345)
!1363 = !DILocation(line: 162, column: 22, scope: !944, inlinedAt: !1345)
!1364 = !DILocation(line: 162, column: 17, scope: !944, inlinedAt: !1345)
!1365 = distinct !{!1365, !1344, !1366, !152}
!1366 = !DILocation(line: 163, column: 59, scope: !942, inlinedAt: !1345)
!1367 = !DILocation(line: 280, column: 1, scope: !1336)
!1368 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_chknorm", scope: !882, file: !882, line: 294, type: !1369, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1369 = !DISubroutineType(types: !1370)
!1370 = !{!65, !1247, !77}
!1371 = !DILocalVariable(name: "v", arg: 1, scope: !1368, file: !882, line: 294, type: !1247)
!1372 = !DILocation(line: 0, scope: !1368)
!1373 = !DILocalVariable(name: "bound", arg: 2, scope: !1368, file: !882, line: 294, type: !77)
!1374 = !DILocalVariable(name: "i", scope: !1368, file: !882, line: 295, type: !55)
!1375 = !DILocation(line: 274, column: 9, scope: !1155, inlinedAt: !1376)
!1376 = distinct !DILocation(line: 298, column: 9, scope: !1377)
!1377 = distinct !DILexicalBlock(scope: !1378, file: !882, line: 298, column: 9)
!1378 = distinct !DILexicalBlock(scope: !1379, file: !882, line: 297, column: 3)
!1379 = distinct !DILexicalBlock(scope: !1368, file: !882, line: 297, column: 3)
!1380 = !DILocation(line: 280, column: 22, scope: !1164, inlinedAt: !1376)
!1381 = !DILocation(line: 0, scope: !1156, inlinedAt: !1376)
!1382 = !DILocation(line: 280, column: 17, scope: !1164, inlinedAt: !1376)
!1383 = !DILocation(line: 280, column: 3, scope: !1165, inlinedAt: !1376)
!1384 = distinct !{!1384, !1383, !1385, !152}
!1385 = !DILocation(line: 289, column: 3, scope: !1165, inlinedAt: !1376)
!1386 = !DILocation(line: 282, column: 9, scope: !1173, inlinedAt: !1376)
!1387 = !DILocation(line: 283, column: 22, scope: !1173, inlinedAt: !1376)
!1388 = !DILocation(line: 283, column: 17, scope: !1173, inlinedAt: !1376)
!1389 = !DILocation(line: 285, column: 11, scope: !1178, inlinedAt: !1376)
!1390 = !DILocation(line: 302, column: 1, scope: !1368)
!1391 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_power2round", scope: !882, file: !882, line: 318, type: !1392, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1392 = !DISubroutineType(types: !1393)
!1393 = !{null, !907, !907, !1247}
!1394 = !DILocalVariable(name: "v1", arg: 1, scope: !1391, file: !882, line: 318, type: !907)
!1395 = !DILocation(line: 0, scope: !1391)
!1396 = !DILocalVariable(name: "v0", arg: 2, scope: !1391, file: !882, line: 318, type: !907)
!1397 = !DILocalVariable(name: "v", arg: 3, scope: !1391, file: !882, line: 318, type: !1247)
!1398 = !DILocalVariable(name: "i", scope: !1391, file: !882, line: 319, type: !55)
!1399 = !DILocation(line: 184, column: 3, scope: !1400, inlinedAt: !1404)
!1400 = distinct !DILexicalBlock(scope: !1401, file: !552, line: 184, column: 3)
!1401 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_power2round", scope: !552, file: !552, line: 180, type: !1402, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1402 = !DISubroutineType(types: !1403)
!1403 = !{null, !555, !555, !934}
!1404 = distinct !DILocation(line: 322, column: 5, scope: !1405)
!1405 = distinct !DILexicalBlock(scope: !1406, file: !882, line: 321, column: 3)
!1406 = distinct !DILexicalBlock(scope: !1391, file: !882, line: 321, column: 3)
!1407 = !DILocalVariable(name: "i", scope: !1401, file: !552, line: 181, type: !55)
!1408 = !DILocation(line: 0, scope: !1401, inlinedAt: !1404)
!1409 = !DILocation(line: 185, column: 29, scope: !1410, inlinedAt: !1404)
!1410 = distinct !DILexicalBlock(scope: !1400, file: !552, line: 184, column: 3)
!1411 = !DILocation(line: 185, column: 39, scope: !1410, inlinedAt: !1404)
!1412 = !DILocalVariable(name: "a0", arg: 1, scope: !1413, file: !1414, line: 17, type: !1417)
!1413 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_power2round", scope: !1414, file: !1414, line: 17, type: !1415, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!1414 = !DIFile(filename: "../../../ref/rounding.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!1415 = !DISubroutineType(types: !1416)
!1416 = !{!77, !1417, !77}
!1417 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!1418 = !DILocation(line: 0, scope: !1413, inlinedAt: !1419)
!1419 = distinct !DILocation(line: 185, column: 16, scope: !1410, inlinedAt: !1404)
!1420 = !DILocalVariable(name: "a", arg: 2, scope: !1413, file: !1414, line: 17, type: !77)
!1421 = !DILocation(line: 20, column: 26, scope: !1413, inlinedAt: !1419)
!1422 = !DILocation(line: 20, column: 31, scope: !1413, inlinedAt: !1419)
!1423 = !DILocalVariable(name: "a1", scope: !1413, file: !1414, line: 18, type: !77)
!1424 = !DILocation(line: 21, column: 17, scope: !1413, inlinedAt: !1419)
!1425 = !DILocation(line: 21, column: 11, scope: !1413, inlinedAt: !1419)
!1426 = !DILocation(line: 21, column: 7, scope: !1413, inlinedAt: !1419)
!1427 = !DILocation(line: 185, column: 5, scope: !1410, inlinedAt: !1404)
!1428 = !DILocation(line: 185, column: 14, scope: !1410, inlinedAt: !1404)
!1429 = !DILocation(line: 184, column: 22, scope: !1410, inlinedAt: !1404)
!1430 = !DILocation(line: 184, column: 17, scope: !1410, inlinedAt: !1404)
!1431 = distinct !{!1431, !1399, !1432, !152}
!1432 = !DILocation(line: 185, column: 46, scope: !1400, inlinedAt: !1404)
!1433 = !DILocation(line: 323, column: 1, scope: !1391)
!1434 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_decompose", scope: !882, file: !882, line: 340, type: !1392, scopeLine: 340, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1435 = !DILocalVariable(name: "v1", arg: 1, scope: !1434, file: !882, line: 340, type: !907)
!1436 = !DILocation(line: 0, scope: !1434)
!1437 = !DILocalVariable(name: "v0", arg: 2, scope: !1434, file: !882, line: 340, type: !907)
!1438 = !DILocalVariable(name: "v", arg: 3, scope: !1434, file: !882, line: 340, type: !1247)
!1439 = !DILocalVariable(name: "i", scope: !1434, file: !882, line: 341, type: !55)
!1440 = !DILocation(line: 344, column: 5, scope: !1441)
!1441 = distinct !DILexicalBlock(scope: !1442, file: !882, line: 343, column: 3)
!1442 = distinct !DILexicalBlock(scope: !1434, file: !882, line: 343, column: 3)
!1443 = !DILocation(line: 344, column: 21, scope: !1441)
!1444 = !DILocation(line: 344, column: 32, scope: !1441)
!1445 = !DILocation(line: 344, column: 43, scope: !1441)
!1446 = !DILocation(line: 345, column: 1, scope: !1434)
!1447 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_make_hint", scope: !882, file: !882, line: 358, type: !1448, scopeLine: 359, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1448 = !DISubroutineType(types: !1449)
!1449 = !{!55, !907, !1247, !1247}
!1450 = !DILocalVariable(name: "h", arg: 1, scope: !1447, file: !882, line: 358, type: !907)
!1451 = !DILocation(line: 0, scope: !1447)
!1452 = !DILocalVariable(name: "v0", arg: 2, scope: !1447, file: !882, line: 358, type: !1247)
!1453 = !DILocalVariable(name: "v1", arg: 3, scope: !1447, file: !882, line: 359, type: !1247)
!1454 = !DILocalVariable(name: "s", scope: !1447, file: !882, line: 360, type: !55)
!1455 = !DILocalVariable(name: "i", scope: !1447, file: !882, line: 360, type: !55)
!1456 = !DILocation(line: 230, column: 3, scope: !1457, inlinedAt: !1461)
!1457 = distinct !DILexicalBlock(scope: !1458, file: !552, line: 230, column: 3)
!1458 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_make_hint", scope: !552, file: !552, line: 226, type: !1459, scopeLine: 226, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1459 = !DISubroutineType(types: !1460)
!1460 = !{!55, !555, !934, !934}
!1461 = distinct !DILocation(line: 363, column: 10, scope: !1462)
!1462 = distinct !DILexicalBlock(scope: !1463, file: !882, line: 362, column: 3)
!1463 = distinct !DILexicalBlock(scope: !1447, file: !882, line: 362, column: 3)
!1464 = !DILocalVariable(name: "s", scope: !1458, file: !552, line: 227, type: !55)
!1465 = !DILocation(line: 0, scope: !1458, inlinedAt: !1461)
!1466 = !DILocalVariable(name: "i", scope: !1458, file: !552, line: 227, type: !55)
!1467 = !DILocation(line: 231, column: 25, scope: !1468, inlinedAt: !1461)
!1468 = distinct !DILexicalBlock(scope: !1469, file: !552, line: 230, column: 27)
!1469 = distinct !DILexicalBlock(scope: !1457, file: !552, line: 230, column: 3)
!1470 = !DILocation(line: 231, column: 35, scope: !1468, inlinedAt: !1461)
!1471 = !DILocalVariable(name: "a0", arg: 1, scope: !1472, file: !1414, line: 67, type: !77)
!1472 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_make_hint", scope: !1414, file: !1414, line: 67, type: !1473, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!1473 = !DISubroutineType(types: !1474)
!1474 = !{!55, !77, !77}
!1475 = !DILocation(line: 0, scope: !1472, inlinedAt: !1476)
!1476 = distinct !DILocation(line: 231, column: 15, scope: !1468, inlinedAt: !1461)
!1477 = !DILocalVariable(name: "a1", arg: 2, scope: !1472, file: !1414, line: 67, type: !77)
!1478 = !DILocation(line: 68, column: 18, scope: !1479, inlinedAt: !1476)
!1479 = distinct !DILexicalBlock(scope: !1472, file: !1414, line: 68, column: 6)
!1480 = !DILocation(line: 231, column: 5, scope: !1468, inlinedAt: !1461)
!1481 = !DILocation(line: 231, column: 13, scope: !1468, inlinedAt: !1461)
!1482 = !DILocation(line: 232, column: 7, scope: !1468, inlinedAt: !1461)
!1483 = !DILocation(line: 230, column: 22, scope: !1469, inlinedAt: !1461)
!1484 = !DILocation(line: 230, column: 17, scope: !1469, inlinedAt: !1461)
!1485 = distinct !{!1485, !1456, !1486, !152}
!1486 = !DILocation(line: 233, column: 3, scope: !1457, inlinedAt: !1461)
!1487 = !DILocation(line: 363, column: 7, scope: !1462)
!1488 = !DILocation(line: 365, column: 3, scope: !1447)
!1489 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_use_hint", scope: !882, file: !882, line: 378, type: !1245, scopeLine: 378, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1490 = !DILocalVariable(name: "w", arg: 1, scope: !1489, file: !882, line: 378, type: !907)
!1491 = !DILocation(line: 0, scope: !1489)
!1492 = !DILocalVariable(name: "u", arg: 2, scope: !1489, file: !882, line: 378, type: !1247)
!1493 = !DILocalVariable(name: "h", arg: 3, scope: !1489, file: !882, line: 378, type: !1247)
!1494 = !DILocalVariable(name: "i", scope: !1489, file: !882, line: 379, type: !55)
!1495 = !DILocation(line: 252, column: 3, scope: !1496, inlinedAt: !1498)
!1496 = distinct !DILexicalBlock(scope: !1497, file: !552, line: 252, column: 3)
!1497 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_use_hint", scope: !552, file: !552, line: 248, type: !932, scopeLine: 248, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1498 = distinct !DILocation(line: 382, column: 5, scope: !1499)
!1499 = distinct !DILexicalBlock(scope: !1500, file: !882, line: 381, column: 3)
!1500 = distinct !DILexicalBlock(scope: !1489, file: !882, line: 381, column: 3)
!1501 = !DILocalVariable(name: "i", scope: !1497, file: !552, line: 249, type: !55)
!1502 = !DILocation(line: 0, scope: !1497, inlinedAt: !1498)
!1503 = !DILocation(line: 253, column: 24, scope: !1504, inlinedAt: !1498)
!1504 = distinct !DILexicalBlock(scope: !1496, file: !552, line: 252, column: 3)
!1505 = !DILocation(line: 253, column: 33, scope: !1504, inlinedAt: !1498)
!1506 = !DILocation(line: 253, column: 15, scope: !1504, inlinedAt: !1498)
!1507 = !DILocation(line: 253, column: 5, scope: !1504, inlinedAt: !1498)
!1508 = !DILocation(line: 253, column: 13, scope: !1504, inlinedAt: !1498)
!1509 = !DILocation(line: 252, column: 22, scope: !1504, inlinedAt: !1498)
!1510 = !DILocation(line: 252, column: 17, scope: !1504, inlinedAt: !1498)
!1511 = distinct !{!1511, !1495, !1512, !152}
!1512 = !DILocation(line: 253, column: 40, scope: !1496, inlinedAt: !1498)
!1513 = !DILocation(line: 383, column: 1, scope: !1489)
!1514 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyveck_pack_w1", scope: !882, file: !882, line: 385, type: !1515, scopeLine: 385, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1515 = !DISubroutineType(types: !1516)
!1516 = !{null, !47, !1247}
!1517 = !DILocalVariable(name: "r", arg: 1, scope: !1514, file: !882, line: 385, type: !47)
!1518 = !DILocation(line: 0, scope: !1514)
!1519 = !DILocalVariable(name: "w1", arg: 2, scope: !1514, file: !882, line: 385, type: !1247)
!1520 = !DILocalVariable(name: "i", scope: !1514, file: !882, line: 386, type: !55)
!1521 = !DILocalVariable(name: "r", arg: 1, scope: !1522, file: !552, line: 884, type: !47)
!1522 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyw1_pack", scope: !552, file: !552, line: 884, type: !1523, scopeLine: 884, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1523 = !DISubroutineType(types: !1524)
!1524 = !{null, !47, !934}
!1525 = !DILocation(line: 0, scope: !1522, inlinedAt: !1526)
!1526 = distinct !DILocation(line: 389, column: 5, scope: !1527)
!1527 = distinct !DILexicalBlock(scope: !1528, file: !882, line: 388, column: 3)
!1528 = distinct !DILexicalBlock(scope: !1514, file: !882, line: 388, column: 3)
!1529 = !DILocalVariable(name: "a", arg: 2, scope: !1522, file: !552, line: 884, type: !934)
!1530 = !DILocalVariable(name: "i", scope: !1522, file: !552, line: 885, type: !55)
!1531 = !DILocation(line: 898, column: 3, scope: !1532, inlinedAt: !1526)
!1532 = distinct !DILexicalBlock(scope: !1522, file: !552, line: 898, column: 3)
!1533 = !DILocation(line: 899, column: 19, scope: !1534, inlinedAt: !1526)
!1534 = distinct !DILexicalBlock(scope: !1532, file: !552, line: 898, column: 3)
!1535 = !DILocation(line: 899, column: 12, scope: !1534, inlinedAt: !1526)
!1536 = !DILocation(line: 899, column: 42, scope: !1534, inlinedAt: !1526)
!1537 = !DILocation(line: 899, column: 31, scope: !1534, inlinedAt: !1526)
!1538 = !DILocation(line: 899, column: 47, scope: !1534, inlinedAt: !1526)
!1539 = !DILocation(line: 899, column: 28, scope: !1534, inlinedAt: !1526)
!1540 = !DILocation(line: 899, column: 5, scope: !1534, inlinedAt: !1526)
!1541 = !DILocation(line: 899, column: 10, scope: !1534, inlinedAt: !1526)
!1542 = !DILocation(line: 898, column: 26, scope: !1534, inlinedAt: !1526)
!1543 = !DILocation(line: 898, column: 17, scope: !1534, inlinedAt: !1526)
!1544 = distinct !{!1544, !1531, !1545, !152}
!1545 = !DILocation(line: 899, column: 51, scope: !1532, inlinedAt: !1526)
!1546 = !DILocation(line: 389, column: 18, scope: !1527)
!1547 = !DILocation(line: 390, column: 1, scope: !1514)
!1548 = !DILocalVariable(name: "a", arg: 1, scope: !1043, file: !552, line: 28, type: !555)
!1549 = !DILocation(line: 0, scope: !1043)
!1550 = !DILocation(line: 32, column: 3, scope: !1042)
!1551 = !DILocation(line: 33, column: 24, scope: !1050)
!1552 = !DILocation(line: 0, scope: !1052, inlinedAt: !1553)
!1553 = distinct !DILocation(line: 33, column: 15, scope: !1050)
!1554 = !DILocation(line: 36, column: 10, scope: !1052, inlinedAt: !1553)
!1555 = !DILocation(line: 36, column: 23, scope: !1052, inlinedAt: !1553)
!1556 = !DILocation(line: 37, column: 12, scope: !1052, inlinedAt: !1553)
!1557 = !DILocation(line: 37, column: 9, scope: !1052, inlinedAt: !1553)
!1558 = !DILocation(line: 33, column: 13, scope: !1050)
!1559 = !DILocation(line: 32, column: 22, scope: !1050)
!1560 = !DILocation(line: 32, column: 17, scope: !1050)
!1561 = distinct !{!1561, !1550, !1562, !152}
!1562 = !DILocation(line: 33, column: 31, scope: !1042)
!1563 = !DILocation(line: 36, column: 1, scope: !1043)
!1564 = !DILocalVariable(name: "a", arg: 1, scope: !1224, file: !552, line: 46, type: !555)
!1565 = !DILocation(line: 0, scope: !1224)
!1566 = !DILocation(line: 50, column: 3, scope: !1223)
!1567 = !DILocation(line: 51, column: 21, scope: !1231)
!1568 = !DILocation(line: 0, scope: !1233, inlinedAt: !1569)
!1569 = distinct !DILocation(line: 51, column: 15, scope: !1231)
!1570 = !DILocation(line: 51, column: 18, scope: !1233, inlinedAt: !1569)
!1571 = !DILocation(line: 51, column: 5, scope: !1233, inlinedAt: !1569)
!1572 = !DILocation(line: 51, column: 13, scope: !1231)
!1573 = !DILocation(line: 50, column: 22, scope: !1231)
!1574 = !DILocation(line: 50, column: 17, scope: !1231)
!1575 = distinct !{!1575, !1566, !1576, !152}
!1576 = !DILocation(line: 51, column: 28, scope: !1223)
!1577 = !DILocation(line: 54, column: 1, scope: !1224)
!1578 = !DILocalVariable(name: "c", arg: 1, scope: !993, file: !552, line: 65, type: !555)
!1579 = !DILocation(line: 0, scope: !993)
!1580 = !DILocalVariable(name: "a", arg: 2, scope: !993, file: !552, line: 65, type: !934)
!1581 = !DILocalVariable(name: "b", arg: 3, scope: !993, file: !552, line: 65, type: !934)
!1582 = !DILocation(line: 69, column: 3, scope: !998)
!1583 = !DILocation(line: 70, column: 15, scope: !997)
!1584 = !DILocation(line: 70, column: 25, scope: !997)
!1585 = !DILocation(line: 70, column: 23, scope: !997)
!1586 = !DILocation(line: 70, column: 5, scope: !997)
!1587 = !DILocation(line: 70, column: 13, scope: !997)
!1588 = !DILocation(line: 69, column: 22, scope: !997)
!1589 = !DILocation(line: 69, column: 17, scope: !997)
!1590 = distinct !{!1590, !1582, !1591, !152}
!1591 = !DILocation(line: 70, column: 31, scope: !998)
!1592 = !DILocation(line: 73, column: 1, scope: !993)
!1593 = !DILocalVariable(name: "c", arg: 1, scope: !1277, file: !552, line: 86, type: !555)
!1594 = !DILocation(line: 0, scope: !1277)
!1595 = !DILocalVariable(name: "a", arg: 2, scope: !1277, file: !552, line: 86, type: !934)
!1596 = !DILocalVariable(name: "b", arg: 3, scope: !1277, file: !552, line: 86, type: !934)
!1597 = !DILocation(line: 90, column: 3, scope: !1276)
!1598 = !DILocation(line: 91, column: 15, scope: !1284)
!1599 = !DILocation(line: 91, column: 25, scope: !1284)
!1600 = !DILocation(line: 91, column: 23, scope: !1284)
!1601 = !DILocation(line: 91, column: 5, scope: !1284)
!1602 = !DILocation(line: 91, column: 13, scope: !1284)
!1603 = !DILocation(line: 90, column: 22, scope: !1284)
!1604 = !DILocation(line: 90, column: 17, scope: !1284)
!1605 = distinct !{!1605, !1597, !1606, !152}
!1606 = !DILocation(line: 91, column: 31, scope: !1276)
!1607 = !DILocation(line: 94, column: 1, scope: !1277)
!1608 = !DILocalVariable(name: "a", arg: 1, scope: !1300, file: !552, line: 104, type: !555)
!1609 = !DILocation(line: 0, scope: !1300)
!1610 = !DILocation(line: 108, column: 3, scope: !1299)
!1611 = !DILocation(line: 109, column: 5, scope: !1307)
!1612 = !DILocation(line: 109, column: 13, scope: !1307)
!1613 = !DILocation(line: 108, column: 22, scope: !1307)
!1614 = !DILocation(line: 108, column: 17, scope: !1307)
!1615 = distinct !{!1615, !1610, !1616, !152}
!1616 = !DILocation(line: 109, column: 17, scope: !1299)
!1617 = !DILocation(line: 112, column: 1, scope: !1300)
!1618 = !DILocation(line: 0, scope: !551)
!1619 = !DILocation(line: 125, column: 3, scope: !551)
!1620 = !DILocation(line: 128, column: 1, scope: !551)
!1621 = !DILocation(line: 0, scope: !1107)
!1622 = !DILocation(line: 142, column: 3, scope: !1107)
!1623 = !DILocation(line: 145, column: 1, scope: !1107)
!1624 = !DILocation(line: 0, scope: !931)
!1625 = !DILocation(line: 162, column: 3, scope: !942)
!1626 = !DILocation(line: 163, column: 42, scope: !944)
!1627 = !DILocation(line: 163, column: 33, scope: !944)
!1628 = !DILocation(line: 163, column: 52, scope: !944)
!1629 = !DILocation(line: 163, column: 50, scope: !944)
!1630 = !DILocation(line: 0, scope: !949, inlinedAt: !1631)
!1631 = distinct !DILocation(line: 163, column: 15, scope: !944)
!1632 = !DILocation(line: 18, column: 7, scope: !949, inlinedAt: !1631)
!1633 = !DILocation(line: 19, column: 12, scope: !949, inlinedAt: !1631)
!1634 = !DILocation(line: 19, column: 22, scope: !949, inlinedAt: !1631)
!1635 = !DILocation(line: 19, column: 10, scope: !949, inlinedAt: !1631)
!1636 = !DILocation(line: 19, column: 26, scope: !949, inlinedAt: !1631)
!1637 = !DILocation(line: 19, column: 7, scope: !949, inlinedAt: !1631)
!1638 = !DILocation(line: 163, column: 5, scope: !944)
!1639 = !DILocation(line: 163, column: 13, scope: !944)
!1640 = !DILocation(line: 162, column: 22, scope: !944)
!1641 = !DILocation(line: 162, column: 17, scope: !944)
!1642 = distinct !{!1642, !1625, !1643, !152}
!1643 = !DILocation(line: 163, column: 59, scope: !942)
!1644 = !DILocation(line: 166, column: 1, scope: !931)
!1645 = !DILocalVariable(name: "a1", arg: 1, scope: !1401, file: !552, line: 180, type: !555)
!1646 = !DILocation(line: 0, scope: !1401)
!1647 = !DILocalVariable(name: "a0", arg: 2, scope: !1401, file: !552, line: 180, type: !555)
!1648 = !DILocalVariable(name: "a", arg: 3, scope: !1401, file: !552, line: 180, type: !934)
!1649 = !DILocation(line: 184, column: 3, scope: !1400)
!1650 = !DILocation(line: 185, column: 29, scope: !1410)
!1651 = !DILocation(line: 185, column: 39, scope: !1410)
!1652 = !DILocation(line: 0, scope: !1413, inlinedAt: !1653)
!1653 = distinct !DILocation(line: 185, column: 16, scope: !1410)
!1654 = !DILocation(line: 20, column: 26, scope: !1413, inlinedAt: !1653)
!1655 = !DILocation(line: 20, column: 31, scope: !1413, inlinedAt: !1653)
!1656 = !DILocation(line: 21, column: 17, scope: !1413, inlinedAt: !1653)
!1657 = !DILocation(line: 21, column: 11, scope: !1413, inlinedAt: !1653)
!1658 = !DILocation(line: 21, column: 7, scope: !1413, inlinedAt: !1653)
!1659 = !DILocation(line: 185, column: 5, scope: !1410)
!1660 = !DILocation(line: 185, column: 14, scope: !1410)
!1661 = !DILocation(line: 184, column: 22, scope: !1410)
!1662 = !DILocation(line: 184, column: 17, scope: !1410)
!1663 = distinct !{!1663, !1649, !1664, !152}
!1664 = !DILocation(line: 185, column: 46, scope: !1400)
!1665 = !DILocation(line: 188, column: 1, scope: !1401)
!1666 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_decompose", scope: !552, file: !552, line: 203, type: !1402, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1667 = !DILocalVariable(name: "a1", arg: 1, scope: !1666, file: !552, line: 203, type: !555)
!1668 = !DILocation(line: 0, scope: !1666)
!1669 = !DILocalVariable(name: "a0", arg: 2, scope: !1666, file: !552, line: 203, type: !555)
!1670 = !DILocalVariable(name: "a", arg: 3, scope: !1666, file: !552, line: 203, type: !934)
!1671 = !DILocalVariable(name: "i", scope: !1666, file: !552, line: 204, type: !55)
!1672 = !DILocation(line: 207, column: 3, scope: !1673)
!1673 = distinct !DILexicalBlock(scope: !1666, file: !552, line: 207, column: 3)
!1674 = !DILocation(line: 208, column: 27, scope: !1675)
!1675 = distinct !DILexicalBlock(scope: !1673, file: !552, line: 207, column: 3)
!1676 = !DILocation(line: 208, column: 37, scope: !1675)
!1677 = !DILocalVariable(name: "a0", arg: 1, scope: !1678, file: !1414, line: 39, type: !1417)
!1678 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_decompose", scope: !1414, file: !1414, line: 39, type: !1415, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!1679 = !DILocation(line: 0, scope: !1678, inlinedAt: !1680)
!1680 = distinct !DILocation(line: 208, column: 16, scope: !1675)
!1681 = !DILocalVariable(name: "a", arg: 2, scope: !1678, file: !1414, line: 39, type: !77)
!1682 = !DILocation(line: 42, column: 12, scope: !1678, inlinedAt: !1680)
!1683 = !DILocation(line: 42, column: 19, scope: !1678, inlinedAt: !1680)
!1684 = !DILocalVariable(name: "a1", scope: !1678, file: !1414, line: 40, type: !77)
!1685 = !DILocation(line: 44, column: 12, scope: !1678, inlinedAt: !1680)
!1686 = !DILocation(line: 44, column: 18, scope: !1678, inlinedAt: !1680)
!1687 = !DILocation(line: 44, column: 31, scope: !1678, inlinedAt: !1680)
!1688 = !DILocation(line: 45, column: 6, scope: !1678, inlinedAt: !1680)
!1689 = !DILocation(line: 51, column: 18, scope: !1678, inlinedAt: !1680)
!1690 = !DILocation(line: 51, column: 12, scope: !1678, inlinedAt: !1680)
!1691 = !DILocation(line: 52, column: 27, scope: !1678, inlinedAt: !1680)
!1692 = !DILocation(line: 52, column: 34, scope: !1678, inlinedAt: !1680)
!1693 = !DILocation(line: 52, column: 7, scope: !1678, inlinedAt: !1680)
!1694 = !DILocation(line: 208, column: 5, scope: !1675)
!1695 = !DILocation(line: 208, column: 14, scope: !1675)
!1696 = !DILocation(line: 207, column: 22, scope: !1675)
!1697 = !DILocation(line: 207, column: 17, scope: !1675)
!1698 = distinct !{!1698, !1672, !1699, !152}
!1699 = !DILocation(line: 208, column: 44, scope: !1673)
!1700 = !DILocation(line: 211, column: 1, scope: !1666)
!1701 = !DILocalVariable(name: "h", arg: 1, scope: !1458, file: !552, line: 226, type: !555)
!1702 = !DILocation(line: 0, scope: !1458)
!1703 = !DILocalVariable(name: "a0", arg: 2, scope: !1458, file: !552, line: 226, type: !934)
!1704 = !DILocalVariable(name: "a1", arg: 3, scope: !1458, file: !552, line: 226, type: !934)
!1705 = !DILocation(line: 230, column: 3, scope: !1457)
!1706 = !DILocation(line: 231, column: 25, scope: !1468)
!1707 = !DILocation(line: 231, column: 35, scope: !1468)
!1708 = !DILocation(line: 0, scope: !1472, inlinedAt: !1709)
!1709 = distinct !DILocation(line: 231, column: 15, scope: !1468)
!1710 = !DILocation(line: 68, column: 18, scope: !1479, inlinedAt: !1709)
!1711 = !DILocation(line: 231, column: 5, scope: !1468)
!1712 = !DILocation(line: 231, column: 13, scope: !1468)
!1713 = !DILocation(line: 232, column: 7, scope: !1468)
!1714 = !DILocation(line: 230, column: 22, scope: !1469)
!1715 = !DILocation(line: 230, column: 17, scope: !1469)
!1716 = distinct !{!1716, !1705, !1717, !152}
!1717 = !DILocation(line: 233, column: 3, scope: !1457)
!1718 = !DILocation(line: 236, column: 3, scope: !1458)
!1719 = !DILocalVariable(name: "b", arg: 1, scope: !1497, file: !552, line: 248, type: !555)
!1720 = !DILocation(line: 0, scope: !1497)
!1721 = !DILocalVariable(name: "a", arg: 2, scope: !1497, file: !552, line: 248, type: !934)
!1722 = !DILocalVariable(name: "h", arg: 3, scope: !1497, file: !552, line: 248, type: !934)
!1723 = !DILocation(line: 252, column: 3, scope: !1496)
!1724 = !DILocation(line: 253, column: 24, scope: !1504)
!1725 = !DILocation(line: 253, column: 33, scope: !1504)
!1726 = !DILocation(line: 253, column: 15, scope: !1504)
!1727 = !DILocation(line: 253, column: 5, scope: !1504)
!1728 = !DILocation(line: 253, column: 13, scope: !1504)
!1729 = !DILocation(line: 252, column: 22, scope: !1504)
!1730 = !DILocation(line: 252, column: 17, scope: !1504)
!1731 = distinct !{!1731, !1723, !1732, !152}
!1732 = !DILocation(line: 253, column: 40, scope: !1496)
!1733 = !DILocation(line: 256, column: 1, scope: !1497)
!1734 = !DILocalVariable(name: "a", arg: 1, scope: !1156, file: !552, line: 269, type: !934)
!1735 = !DILocation(line: 0, scope: !1156)
!1736 = !DILocalVariable(name: "B", arg: 2, scope: !1156, file: !552, line: 269, type: !77)
!1737 = !DILocation(line: 274, column: 9, scope: !1155)
!1738 = !DILocation(line: 280, column: 22, scope: !1164)
!1739 = !DILocation(line: 280, column: 17, scope: !1164)
!1740 = !DILocation(line: 280, column: 3, scope: !1165)
!1741 = distinct !{!1741, !1740, !1742, !152}
!1742 = !DILocation(line: 289, column: 3, scope: !1165)
!1743 = !DILocation(line: 282, column: 9, scope: !1173)
!1744 = !DILocation(line: 283, column: 22, scope: !1173)
!1745 = !DILocation(line: 283, column: 17, scope: !1173)
!1746 = !DILocation(line: 285, column: 11, scope: !1178)
!1747 = !DILocation(line: 293, column: 1, scope: !1156)
!1748 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_uniform", scope: !552, file: !552, line: 343, type: !1749, scopeLine: 343, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1749 = !DISubroutineType(types: !1750)
!1750 = !{null, !555, !314, !351}
!1751 = !DILocalVariable(name: "a", arg: 1, scope: !1748, file: !552, line: 343, type: !555)
!1752 = !DILocation(line: 0, scope: !1748)
!1753 = !DILocalVariable(name: "seed", arg: 2, scope: !1748, file: !552, line: 343, type: !314)
!1754 = !DILocalVariable(name: "nonce", arg: 3, scope: !1748, file: !552, line: 343, type: !351)
!1755 = !DILocalVariable(name: "buflen", scope: !1748, file: !552, line: 345, type: !55)
!1756 = !DILocalVariable(name: "buf", scope: !1748, file: !552, line: 346, type: !1757)
!1757 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 6736, elements: !1758)
!1758 = !{!1759}
!1759 = !DISubrange(count: 842)
!1760 = !DILocation(line: 346, column: 11, scope: !1748)
!1761 = !DILocalVariable(name: "state", scope: !1748, file: !552, line: 347, type: !1762)
!1762 = !DIDerivedType(tag: DW_TAG_typedef, name: "stream128_state", file: !1763, line: 9, baseType: !375)
!1763 = !DIFile(filename: "../../../ref/symmetric.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!1764 = !DILocation(line: 347, column: 19, scope: !1748)
!1765 = !DILocation(line: 349, column: 3, scope: !1748)
!1766 = !DILocalVariable(name: "out", arg: 1, scope: !1767, file: !89, line: 580, type: !47)
!1767 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_squeezeblocks", scope: !89, file: !89, line: 580, type: !456, scopeLine: 580, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!1768 = !DILocation(line: 0, scope: !1767, inlinedAt: !1769)
!1769 = distinct !DILocation(line: 350, column: 3, scope: !1748)
!1770 = !DILocalVariable(name: "nblocks", arg: 2, scope: !1767, file: !89, line: 580, type: !53)
!1771 = !DILocalVariable(name: "state", arg: 3, scope: !1767, file: !89, line: 580, type: !395)
!1772 = !DILocation(line: 581, column: 3, scope: !1767, inlinedAt: !1769)
!1773 = !DILocation(line: 352, column: 9, scope: !1748)
!1774 = !DILocalVariable(name: "ctr", scope: !1748, file: !552, line: 344, type: !55)
!1775 = !DILocation(line: 354, column: 14, scope: !1748)
!1776 = !DILocation(line: 354, column: 3, scope: !1748)
!1777 = !DILocation(line: 355, column: 18, scope: !1778)
!1778 = distinct !DILexicalBlock(scope: !1748, file: !552, line: 354, column: 19)
!1779 = !DILocalVariable(name: "off", scope: !1748, file: !552, line: 344, type: !55)
!1780 = !DILocalVariable(name: "i", scope: !1748, file: !552, line: 344, type: !55)
!1781 = !DILocation(line: 356, column: 19, scope: !1782)
!1782 = distinct !DILexicalBlock(scope: !1783, file: !552, line: 356, column: 5)
!1783 = distinct !DILexicalBlock(scope: !1778, file: !552, line: 356, column: 5)
!1784 = !DILocation(line: 356, column: 5, scope: !1783)
!1785 = !DILocation(line: 357, column: 33, scope: !1782)
!1786 = !DILocation(line: 357, column: 16, scope: !1782)
!1787 = !DILocation(line: 357, column: 7, scope: !1782)
!1788 = !DILocation(line: 357, column: 14, scope: !1782)
!1789 = !DILocation(line: 356, column: 26, scope: !1782)
!1790 = distinct !{!1790, !1784, !1791, !152, !623}
!1791 = !DILocation(line: 357, column: 36, scope: !1783)
!1792 = !DILocation(line: 359, column: 5, scope: !1778)
!1793 = !DILocation(line: 0, scope: !1767, inlinedAt: !1794)
!1794 = distinct !DILocation(line: 359, column: 5, scope: !1778)
!1795 = !DILocation(line: 581, column: 3, scope: !1767, inlinedAt: !1794)
!1796 = !DILocation(line: 360, column: 35, scope: !1778)
!1797 = !DILocation(line: 361, column: 29, scope: !1778)
!1798 = !DILocation(line: 361, column: 38, scope: !1778)
!1799 = !DILocation(line: 361, column: 12, scope: !1778)
!1800 = !DILocation(line: 361, column: 9, scope: !1778)
!1801 = distinct !{!1801, !1776, !1802, !152}
!1802 = !DILocation(line: 362, column: 3, scope: !1748)
!1803 = !DILocation(line: 363, column: 1, scope: !1748)
!1804 = distinct !DISubprogram(name: "rej_uniform", scope: !552, file: !552, line: 309, type: !1805, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1805 = !DISubroutineType(types: !1806)
!1806 = !{!55, !1417, !55, !314, !55}
!1807 = !DILocalVariable(name: "a", arg: 1, scope: !1804, file: !552, line: 309, type: !1417)
!1808 = !DILocation(line: 0, scope: !1804)
!1809 = !DILocalVariable(name: "len", arg: 2, scope: !1804, file: !552, line: 309, type: !55)
!1810 = !DILocalVariable(name: "buf", arg: 3, scope: !1804, file: !552, line: 310, type: !314)
!1811 = !DILocalVariable(name: "buflen", arg: 4, scope: !1804, file: !552, line: 310, type: !55)
!1812 = !DILocalVariable(name: "pos", scope: !1804, file: !552, line: 311, type: !55)
!1813 = !DILocalVariable(name: "ctr", scope: !1804, file: !552, line: 311, type: !55)
!1814 = !DILocation(line: 316, column: 3, scope: !1804)
!1815 = !DILocation(line: 317, column: 9, scope: !1816)
!1816 = distinct !DILexicalBlock(scope: !1804, file: !552, line: 316, column: 42)
!1817 = !DILocalVariable(name: "t", scope: !1804, file: !552, line: 312, type: !103)
!1818 = !DILocation(line: 318, column: 20, scope: !1816)
!1819 = !DILocation(line: 318, column: 10, scope: !1816)
!1820 = !DILocation(line: 318, column: 31, scope: !1816)
!1821 = !DILocation(line: 318, column: 7, scope: !1816)
!1822 = !DILocation(line: 319, column: 20, scope: !1816)
!1823 = !DILocation(line: 319, column: 10, scope: !1816)
!1824 = !DILocation(line: 319, column: 31, scope: !1816)
!1825 = !DILocation(line: 320, column: 7, scope: !1816)
!1826 = !DILocation(line: 322, column: 11, scope: !1827)
!1827 = distinct !DILexicalBlock(scope: !1816, file: !552, line: 322, column: 9)
!1828 = !DILocation(line: 323, column: 12, scope: !1827)
!1829 = !DILocation(line: 323, column: 7, scope: !1827)
!1830 = !DILocation(line: 323, column: 16, scope: !1827)
!1831 = !DILocation(line: 316, column: 14, scope: !1804)
!1832 = !DILocation(line: 316, column: 20, scope: !1804)
!1833 = distinct !{!1833, !1814, !1834, !152}
!1834 = !DILocation(line: 324, column: 3, scope: !1804)
!1835 = !DILocation(line: 327, column: 3, scope: !1804)
!1836 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_uniform_eta", scope: !552, file: !552, line: 429, type: !1749, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1837 = !DILocalVariable(name: "a", arg: 1, scope: !1836, file: !552, line: 429, type: !555)
!1838 = !DILocation(line: 0, scope: !1836)
!1839 = !DILocalVariable(name: "seed", arg: 2, scope: !1836, file: !552, line: 429, type: !314)
!1840 = !DILocalVariable(name: "nonce", arg: 3, scope: !1836, file: !552, line: 429, type: !351)
!1841 = !DILocalVariable(name: "buflen", scope: !1836, file: !552, line: 431, type: !55)
!1842 = !DILocalVariable(name: "buf", scope: !1836, file: !552, line: 432, type: !1843)
!1843 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 2176, elements: !1844)
!1844 = !{!1845}
!1845 = !DISubrange(count: 272)
!1846 = !DILocation(line: 432, column: 11, scope: !1836)
!1847 = !DILocalVariable(name: "state", scope: !1836, file: !552, line: 433, type: !1848)
!1848 = !DIDerivedType(tag: DW_TAG_typedef, name: "stream256_state", file: !1763, line: 10, baseType: !375)
!1849 = !DILocation(line: 433, column: 19, scope: !1836)
!1850 = !DILocation(line: 435, column: 3, scope: !1836)
!1851 = !DILocalVariable(name: "out", arg: 1, scope: !1852, file: !89, line: 674, type: !47)
!1852 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_squeezeblocks", scope: !89, file: !89, line: 674, type: !456, scopeLine: 674, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!1853 = !DILocation(line: 0, scope: !1852, inlinedAt: !1854)
!1854 = distinct !DILocation(line: 436, column: 3, scope: !1836)
!1855 = !DILocalVariable(name: "nblocks", arg: 2, scope: !1852, file: !89, line: 674, type: !53)
!1856 = !DILocalVariable(name: "state", arg: 3, scope: !1852, file: !89, line: 674, type: !395)
!1857 = !DILocation(line: 675, column: 3, scope: !1852, inlinedAt: !1854)
!1858 = !DILocation(line: 438, column: 9, scope: !1836)
!1859 = !DILocalVariable(name: "ctr", scope: !1836, file: !552, line: 430, type: !55)
!1860 = !DILocation(line: 440, column: 14, scope: !1836)
!1861 = !DILocation(line: 440, column: 3, scope: !1836)
!1862 = !DILocation(line: 0, scope: !1852, inlinedAt: !1863)
!1863 = distinct !DILocation(line: 441, column: 5, scope: !1864)
!1864 = distinct !DILexicalBlock(scope: !1836, file: !552, line: 440, column: 19)
!1865 = !DILocation(line: 675, column: 3, scope: !1852, inlinedAt: !1863)
!1866 = !DILocation(line: 442, column: 25, scope: !1864)
!1867 = !DILocation(line: 442, column: 34, scope: !1864)
!1868 = !DILocation(line: 442, column: 12, scope: !1864)
!1869 = !DILocation(line: 442, column: 9, scope: !1864)
!1870 = distinct !{!1870, !1861, !1871, !152}
!1871 = !DILocation(line: 443, column: 3, scope: !1836)
!1872 = !DILocation(line: 444, column: 1, scope: !1836)
!1873 = distinct !DISubprogram(name: "rej_eta", scope: !552, file: !552, line: 379, type: !1805, scopeLine: 380, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1874 = !DILocalVariable(name: "a", arg: 1, scope: !1873, file: !552, line: 379, type: !1417)
!1875 = !DILocation(line: 0, scope: !1873)
!1876 = !DILocalVariable(name: "len", arg: 2, scope: !1873, file: !552, line: 379, type: !55)
!1877 = !DILocalVariable(name: "buf", arg: 3, scope: !1873, file: !552, line: 379, type: !314)
!1878 = !DILocalVariable(name: "buflen", arg: 4, scope: !1873, file: !552, line: 380, type: !55)
!1879 = !DILocalVariable(name: "pos", scope: !1873, file: !552, line: 381, type: !55)
!1880 = !DILocalVariable(name: "ctr", scope: !1873, file: !552, line: 381, type: !55)
!1881 = !DILocation(line: 386, column: 3, scope: !1873)
!1882 = !DILocation(line: 387, column: 10, scope: !1883)
!1883 = distinct !DILexicalBlock(scope: !1873, file: !552, line: 386, column: 37)
!1884 = !DILocation(line: 387, column: 19, scope: !1883)
!1885 = !DILocalVariable(name: "t0", scope: !1873, file: !552, line: 382, type: !103)
!1886 = !DILocation(line: 388, column: 17, scope: !1883)
!1887 = !DILocation(line: 388, column: 21, scope: !1883)
!1888 = !DILocalVariable(name: "t1", scope: !1873, file: !552, line: 382, type: !103)
!1889 = !DILocation(line: 400, column: 12, scope: !1890)
!1890 = distinct !DILexicalBlock(scope: !1883, file: !552, line: 400, column: 9)
!1891 = !DILocation(line: 401, column: 20, scope: !1890)
!1892 = !DILocation(line: 401, column: 12, scope: !1890)
!1893 = !DILocation(line: 401, column: 7, scope: !1890)
!1894 = !DILocation(line: 401, column: 16, scope: !1890)
!1895 = !DILocation(line: 402, column: 12, scope: !1896)
!1896 = distinct !DILexicalBlock(scope: !1883, file: !552, line: 402, column: 9)
!1897 = !DILocation(line: 402, column: 16, scope: !1896)
!1898 = !DILocation(line: 403, column: 20, scope: !1896)
!1899 = !DILocation(line: 403, column: 12, scope: !1896)
!1900 = !DILocation(line: 403, column: 7, scope: !1896)
!1901 = !DILocation(line: 403, column: 16, scope: !1896)
!1902 = !DILocation(line: 0, scope: !1883)
!1903 = !DILocation(line: 386, column: 14, scope: !1873)
!1904 = !DILocation(line: 386, column: 20, scope: !1873)
!1905 = distinct !{!1905, !1881, !1906, !152}
!1906 = !DILocation(line: 405, column: 3, scope: !1873)
!1907 = !DILocation(line: 408, column: 3, scope: !1873)
!1908 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_uniform_gamma1", scope: !552, file: !552, line: 459, type: !1749, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1909 = !DILocalVariable(name: "a", arg: 1, scope: !1908, file: !552, line: 459, type: !555)
!1910 = !DILocation(line: 0, scope: !1908)
!1911 = !DILocalVariable(name: "seed", arg: 2, scope: !1908, file: !552, line: 459, type: !314)
!1912 = !DILocalVariable(name: "nonce", arg: 3, scope: !1908, file: !552, line: 460, type: !351)
!1913 = !DILocalVariable(name: "buf", scope: !1908, file: !552, line: 461, type: !1914)
!1914 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 5440, elements: !1915)
!1915 = !{!1916}
!1916 = !DISubrange(count: 680)
!1917 = !DILocation(line: 461, column: 11, scope: !1908)
!1918 = !DILocalVariable(name: "state", scope: !1908, file: !552, line: 462, type: !1848)
!1919 = !DILocation(line: 462, column: 19, scope: !1908)
!1920 = !DILocation(line: 464, column: 3, scope: !1908)
!1921 = !DILocation(line: 0, scope: !1852, inlinedAt: !1922)
!1922 = distinct !DILocation(line: 465, column: 3, scope: !1908)
!1923 = !DILocation(line: 675, column: 3, scope: !1852, inlinedAt: !1922)
!1924 = !DILocation(line: 466, column: 3, scope: !1908)
!1925 = !DILocation(line: 467, column: 1, scope: !1908)
!1926 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyz_unpack", scope: !552, file: !552, line: 822, type: !1927, scopeLine: 822, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1927 = !DISubroutineType(types: !1928)
!1928 = !{null, !555, !314}
!1929 = !DILocalVariable(name: "r", arg: 1, scope: !1926, file: !552, line: 822, type: !555)
!1930 = !DILocation(line: 0, scope: !1926)
!1931 = !DILocalVariable(name: "a", arg: 2, scope: !1926, file: !552, line: 822, type: !314)
!1932 = !DILocalVariable(name: "i", scope: !1926, file: !552, line: 823, type: !55)
!1933 = !DILocation(line: 854, column: 3, scope: !1934)
!1934 = distinct !DILexicalBlock(scope: !1926, file: !552, line: 854, column: 3)
!1935 = !DILocation(line: 855, column: 27, scope: !1936)
!1936 = distinct !DILexicalBlock(scope: !1937, file: !552, line: 854, column: 31)
!1937 = distinct !DILexicalBlock(scope: !1934, file: !552, line: 854, column: 3)
!1938 = !DILocation(line: 855, column: 23, scope: !1936)
!1939 = !DILocation(line: 855, column: 12, scope: !1936)
!1940 = !DILocation(line: 855, column: 5, scope: !1936)
!1941 = !DILocation(line: 855, column: 21, scope: !1936)
!1942 = !DILocation(line: 856, column: 34, scope: !1936)
!1943 = !DILocation(line: 856, column: 24, scope: !1936)
!1944 = !DILocation(line: 856, column: 47, scope: !1936)
!1945 = !DILocation(line: 856, column: 21, scope: !1936)
!1946 = !DILocation(line: 857, column: 34, scope: !1936)
!1947 = !DILocation(line: 857, column: 24, scope: !1936)
!1948 = !DILocation(line: 857, column: 47, scope: !1936)
!1949 = !DILocation(line: 858, column: 21, scope: !1936)
!1950 = !DILocation(line: 860, column: 23, scope: !1936)
!1951 = !DILocation(line: 860, column: 36, scope: !1936)
!1952 = !DILocation(line: 860, column: 16, scope: !1936)
!1953 = !DILocation(line: 860, column: 5, scope: !1936)
!1954 = !DILocation(line: 860, column: 21, scope: !1936)
!1955 = !DILocation(line: 861, column: 34, scope: !1936)
!1956 = !DILocation(line: 861, column: 24, scope: !1936)
!1957 = !DILocation(line: 861, column: 47, scope: !1936)
!1958 = !DILocation(line: 861, column: 21, scope: !1936)
!1959 = !DILocation(line: 862, column: 34, scope: !1936)
!1960 = !DILocation(line: 862, column: 24, scope: !1936)
!1961 = !DILocation(line: 862, column: 47, scope: !1936)
!1962 = !DILocation(line: 862, column: 21, scope: !1936)
!1963 = !DILocation(line: 866, column: 30, scope: !1936)
!1964 = !DILocation(line: 866, column: 21, scope: !1936)
!1965 = !DILocation(line: 867, column: 30, scope: !1936)
!1966 = !DILocation(line: 867, column: 21, scope: !1936)
!1967 = !DILocation(line: 854, column: 26, scope: !1937)
!1968 = !DILocation(line: 854, column: 17, scope: !1937)
!1969 = distinct !{!1969, !1933, !1970, !152}
!1970 = !DILocation(line: 868, column: 3, scope: !1934)
!1971 = !DILocation(line: 872, column: 1, scope: !1926)
!1972 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_poly_challenge", scope: !552, file: !552, line: 480, type: !1927, scopeLine: 480, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1973 = !DILocalVariable(name: "c", arg: 1, scope: !1972, file: !552, line: 480, type: !555)
!1974 = !DILocation(line: 0, scope: !1972)
!1975 = !DILocalVariable(name: "seed", arg: 2, scope: !1972, file: !552, line: 480, type: !314)
!1976 = !DILocalVariable(name: "buf", scope: !1972, file: !552, line: 483, type: !1977)
!1977 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 1088, elements: !1978)
!1978 = !{!1979}
!1979 = !DISubrange(count: 136)
!1980 = !DILocation(line: 483, column: 11, scope: !1972)
!1981 = !DILocalVariable(name: "state", scope: !1972, file: !552, line: 484, type: !375)
!1982 = !DILocation(line: 484, column: 16, scope: !1972)
!1983 = !DILocation(line: 0, scope: !392, inlinedAt: !1984)
!1984 = distinct !DILocation(line: 486, column: 3, scope: !1972)
!1985 = !DILocation(line: 0, scope: !399, inlinedAt: !1986)
!1986 = distinct !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !1984)
!1987 = !DILocation(line: 343, column: 10, scope: !407, inlinedAt: !1986)
!1988 = !DILocation(line: 343, column: 5, scope: !407, inlinedAt: !1986)
!1989 = !DILocation(line: 593, column: 3, scope: !392, inlinedAt: !1984)
!1990 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !1984)
!1991 = !DILocation(line: 0, scope: !413, inlinedAt: !1992)
!1992 = distinct !DILocation(line: 487, column: 3, scope: !1972)
!1993 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !1992)
!1994 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !1992)
!1995 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !1992)
!1996 = !DILocation(line: 0, scope: !435, inlinedAt: !1997)
!1997 = distinct !DILocation(line: 488, column: 3, scope: !1972)
!1998 = !DILocation(line: 0, scope: !439, inlinedAt: !1999)
!1999 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !1997)
!2000 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !1999)
!2001 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !1999)
!2002 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !1999)
!2003 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !1999)
!2004 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !1999)
!2005 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !1999)
!2006 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !1997)
!2007 = !DILocation(line: 0, scope: !1852, inlinedAt: !2008)
!2008 = distinct !DILocation(line: 489, column: 3, scope: !1972)
!2009 = !DILocation(line: 675, column: 3, scope: !1852, inlinedAt: !2008)
!2010 = !DILocalVariable(name: "signs", scope: !1972, file: !552, line: 482, type: !85)
!2011 = !DILocalVariable(name: "i", scope: !1972, file: !552, line: 481, type: !55)
!2012 = !DILocation(line: 493, column: 24, scope: !2013)
!2013 = distinct !DILexicalBlock(scope: !2014, file: !552, line: 492, column: 3)
!2014 = distinct !DILexicalBlock(scope: !1972, file: !552, line: 492, column: 3)
!2015 = !DILocation(line: 493, column: 14, scope: !2013)
!2016 = !DILocation(line: 493, column: 31, scope: !2013)
!2017 = !DILocation(line: 496, column: 3, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !1972, file: !552, line: 496, column: 3)
!2019 = !DILocation(line: 497, column: 5, scope: !2020)
!2020 = distinct !DILexicalBlock(scope: !2018, file: !552, line: 496, column: 3)
!2021 = !DILocation(line: 497, column: 13, scope: !2020)
!2022 = !DILocation(line: 496, column: 22, scope: !2020)
!2023 = !DILocation(line: 496, column: 17, scope: !2020)
!2024 = distinct !{!2024, !2017, !2025, !152}
!2025 = !DILocation(line: 497, column: 15, scope: !2018)
!2026 = !DILocation(line: 493, column: 11, scope: !2013)
!2027 = !DILocation(line: 498, column: 3, scope: !2028)
!2028 = distinct !DILexicalBlock(scope: !1972, file: !552, line: 498, column: 3)
!2029 = !DILocalVariable(name: "pos", scope: !1972, file: !552, line: 481, type: !55)
!2030 = !DILocation(line: 499, column: 5, scope: !2031)
!2031 = distinct !DILexicalBlock(scope: !2032, file: !552, line: 498, column: 33)
!2032 = distinct !DILexicalBlock(scope: !2028, file: !552, line: 498, column: 3)
!2033 = !DILocation(line: 500, column: 15, scope: !2034)
!2034 = distinct !DILexicalBlock(scope: !2035, file: !552, line: 500, column: 11)
!2035 = distinct !DILexicalBlock(scope: !2031, file: !552, line: 499, column: 8)
!2036 = !DILocation(line: 0, scope: !1852, inlinedAt: !2037)
!2037 = distinct !DILocation(line: 501, column: 9, scope: !2038)
!2038 = distinct !DILexicalBlock(scope: !2034, file: !552, line: 500, column: 33)
!2039 = !DILocation(line: 675, column: 3, scope: !1852, inlinedAt: !2037)
!2040 = !DILocation(line: 503, column: 7, scope: !2038)
!2041 = !DILocation(line: 505, column: 18, scope: !2035)
!2042 = !DILocation(line: 505, column: 11, scope: !2035)
!2043 = !DILocalVariable(name: "b", scope: !1972, file: !552, line: 481, type: !55)
!2044 = !DILocation(line: 506, column: 16, scope: !2031)
!2045 = !DILocation(line: 506, column: 5, scope: !2035)
!2046 = distinct !{!2046, !2030, !2047, !152}
!2047 = !DILocation(line: 506, column: 19, scope: !2031)
!2048 = !DILocation(line: 508, column: 15, scope: !2031)
!2049 = !DILocation(line: 508, column: 5, scope: !2031)
!2050 = !DILocation(line: 508, column: 13, scope: !2031)
!2051 = !DILocation(line: 509, column: 15, scope: !2031)
!2052 = !DILocation(line: 509, column: 13, scope: !2031)
!2053 = !DILocation(line: 510, column: 11, scope: !2031)
!2054 = !DILocation(line: 498, column: 28, scope: !2032)
!2055 = !DILocation(line: 498, column: 23, scope: !2032)
!2056 = distinct !{!2056, !2027, !2057, !152}
!2057 = !DILocation(line: 511, column: 3, scope: !2028)
!2058 = !DILocation(line: 512, column: 1, scope: !1972)
!2059 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyeta_pack", scope: !552, file: !552, line: 523, type: !1523, scopeLine: 523, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2060 = !DILocalVariable(name: "r", arg: 1, scope: !2059, file: !552, line: 523, type: !47)
!2061 = !DILocation(line: 0, scope: !2059)
!2062 = !DILocalVariable(name: "a", arg: 2, scope: !2059, file: !552, line: 523, type: !934)
!2063 = !DILocalVariable(name: "i", scope: !2059, file: !552, line: 524, type: !55)
!2064 = !DILocation(line: 544, column: 3, scope: !2065)
!2065 = distinct !DILexicalBlock(scope: !2059, file: !552, line: 544, column: 3)
!2066 = !DILocation(line: 545, column: 25, scope: !2067)
!2067 = distinct !DILexicalBlock(scope: !2068, file: !552, line: 544, column: 31)
!2068 = distinct !DILexicalBlock(scope: !2065, file: !552, line: 544, column: 3)
!2069 = !DILocation(line: 545, column: 18, scope: !2067)
!2070 = !DILocation(line: 545, column: 12, scope: !2067)
!2071 = !DILocalVariable(name: "t", scope: !2059, file: !552, line: 525, type: !2072)
!2072 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 64, elements: !2073)
!2073 = !{!2074}
!2074 = !DISubrange(count: 8)
!2075 = !DILocation(line: 546, column: 29, scope: !2067)
!2076 = !DILocation(line: 546, column: 18, scope: !2067)
!2077 = !DILocation(line: 547, column: 25, scope: !2067)
!2078 = !DILocation(line: 547, column: 17, scope: !2067)
!2079 = !DILocation(line: 547, column: 12, scope: !2067)
!2080 = !DILocation(line: 547, column: 5, scope: !2067)
!2081 = !DILocation(line: 547, column: 10, scope: !2067)
!2082 = !DILocation(line: 544, column: 26, scope: !2068)
!2083 = !DILocation(line: 544, column: 17, scope: !2068)
!2084 = distinct !{!2084, !2064, !2085, !152}
!2085 = !DILocation(line: 548, column: 3, scope: !2065)
!2086 = !DILocation(line: 552, column: 1, scope: !2059)
!2087 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyeta_unpack", scope: !552, file: !552, line: 562, type: !1927, scopeLine: 562, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2088 = !DILocalVariable(name: "r", arg: 1, scope: !2087, file: !552, line: 562, type: !555)
!2089 = !DILocation(line: 0, scope: !2087)
!2090 = !DILocalVariable(name: "a", arg: 2, scope: !2087, file: !552, line: 562, type: !314)
!2091 = !DILocalVariable(name: "i", scope: !2087, file: !552, line: 563, type: !55)
!2092 = !DILocation(line: 587, column: 3, scope: !2093)
!2093 = distinct !DILexicalBlock(scope: !2087, file: !552, line: 587, column: 3)
!2094 = !DILocation(line: 588, column: 23, scope: !2095)
!2095 = distinct !DILexicalBlock(scope: !2096, file: !552, line: 587, column: 31)
!2096 = distinct !DILexicalBlock(scope: !2093, file: !552, line: 587, column: 3)
!2097 = !DILocation(line: 588, column: 28, scope: !2095)
!2098 = !DILocation(line: 588, column: 12, scope: !2095)
!2099 = !DILocation(line: 588, column: 5, scope: !2095)
!2100 = !DILocation(line: 588, column: 21, scope: !2095)
!2101 = !DILocation(line: 589, column: 23, scope: !2095)
!2102 = !DILocation(line: 589, column: 28, scope: !2095)
!2103 = !DILocation(line: 589, column: 16, scope: !2095)
!2104 = !DILocation(line: 589, column: 5, scope: !2095)
!2105 = !DILocation(line: 590, column: 27, scope: !2095)
!2106 = !DILocation(line: 590, column: 21, scope: !2095)
!2107 = !DILocation(line: 591, column: 27, scope: !2095)
!2108 = !DILocation(line: 591, column: 21, scope: !2095)
!2109 = !DILocation(line: 587, column: 26, scope: !2096)
!2110 = !DILocation(line: 587, column: 17, scope: !2096)
!2111 = distinct !{!2111, !2092, !2112, !152}
!2112 = !DILocation(line: 592, column: 3, scope: !2093)
!2113 = !DILocation(line: 596, column: 1, scope: !2087)
!2114 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyt1_pack", scope: !552, file: !552, line: 608, type: !1523, scopeLine: 608, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2115 = !DILocalVariable(name: "r", arg: 1, scope: !2114, file: !552, line: 608, type: !47)
!2116 = !DILocation(line: 0, scope: !2114)
!2117 = !DILocalVariable(name: "a", arg: 2, scope: !2114, file: !552, line: 608, type: !934)
!2118 = !DILocalVariable(name: "i", scope: !2114, file: !552, line: 609, type: !55)
!2119 = !DILocation(line: 612, column: 3, scope: !2120)
!2120 = distinct !DILexicalBlock(scope: !2114, file: !552, line: 612, column: 3)
!2121 = !DILocation(line: 613, column: 28, scope: !2122)
!2122 = distinct !DILexicalBlock(scope: !2123, file: !552, line: 612, column: 31)
!2123 = distinct !DILexicalBlock(scope: !2120, file: !552, line: 612, column: 3)
!2124 = !DILocation(line: 613, column: 21, scope: !2122)
!2125 = !DILocation(line: 613, column: 20, scope: !2122)
!2126 = !DILocation(line: 613, column: 9, scope: !2122)
!2127 = !DILocation(line: 613, column: 5, scope: !2122)
!2128 = !DILocation(line: 613, column: 18, scope: !2122)
!2129 = !DILocation(line: 614, column: 21, scope: !2122)
!2130 = !DILocation(line: 614, column: 37, scope: !2122)
!2131 = !DILocation(line: 614, column: 57, scope: !2122)
!2132 = !DILocation(line: 614, column: 46, scope: !2122)
!2133 = !DILocation(line: 614, column: 62, scope: !2122)
!2134 = !DILocation(line: 614, column: 43, scope: !2122)
!2135 = !DILocation(line: 614, column: 20, scope: !2122)
!2136 = !DILocation(line: 614, column: 5, scope: !2122)
!2137 = !DILocation(line: 614, column: 18, scope: !2122)
!2138 = !DILocation(line: 615, column: 21, scope: !2122)
!2139 = !DILocation(line: 615, column: 37, scope: !2122)
!2140 = !DILocation(line: 615, column: 57, scope: !2122)
!2141 = !DILocation(line: 615, column: 46, scope: !2122)
!2142 = !DILocation(line: 615, column: 62, scope: !2122)
!2143 = !DILocation(line: 615, column: 43, scope: !2122)
!2144 = !DILocation(line: 615, column: 20, scope: !2122)
!2145 = !DILocation(line: 615, column: 5, scope: !2122)
!2146 = !DILocation(line: 615, column: 18, scope: !2122)
!2147 = !DILocation(line: 616, column: 21, scope: !2122)
!2148 = !DILocation(line: 616, column: 37, scope: !2122)
!2149 = !DILocation(line: 616, column: 57, scope: !2122)
!2150 = !DILocation(line: 616, column: 46, scope: !2122)
!2151 = !DILocation(line: 616, column: 62, scope: !2122)
!2152 = !DILocation(line: 616, column: 43, scope: !2122)
!2153 = !DILocation(line: 616, column: 20, scope: !2122)
!2154 = !DILocation(line: 616, column: 5, scope: !2122)
!2155 = !DILocation(line: 616, column: 18, scope: !2122)
!2156 = !DILocation(line: 617, column: 21, scope: !2122)
!2157 = !DILocation(line: 617, column: 37, scope: !2122)
!2158 = !DILocation(line: 617, column: 20, scope: !2122)
!2159 = !DILocation(line: 617, column: 5, scope: !2122)
!2160 = !DILocation(line: 617, column: 18, scope: !2122)
!2161 = !DILocation(line: 612, column: 26, scope: !2123)
!2162 = !DILocation(line: 612, column: 17, scope: !2123)
!2163 = distinct !{!2163, !2119, !2164, !152}
!2164 = !DILocation(line: 618, column: 3, scope: !2120)
!2165 = !DILocation(line: 621, column: 1, scope: !2114)
!2166 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyt1_unpack", scope: !552, file: !552, line: 632, type: !1927, scopeLine: 632, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2167 = !DILocalVariable(name: "r", arg: 1, scope: !2166, file: !552, line: 632, type: !555)
!2168 = !DILocation(line: 0, scope: !2166)
!2169 = !DILocalVariable(name: "a", arg: 2, scope: !2166, file: !552, line: 632, type: !314)
!2170 = !DILocalVariable(name: "i", scope: !2166, file: !552, line: 633, type: !55)
!2171 = !DILocation(line: 636, column: 3, scope: !2172)
!2172 = distinct !DILexicalBlock(scope: !2166, file: !552, line: 636, column: 3)
!2173 = !DILocation(line: 638, column: 15, scope: !2174)
!2174 = distinct !DILexicalBlock(scope: !2175, file: !552, line: 636, column: 31)
!2175 = distinct !DILexicalBlock(scope: !2172, file: !552, line: 636, column: 3)
!2176 = !DILocation(line: 638, column: 11, scope: !2174)
!2177 = !DILocation(line: 638, column: 43, scope: !2174)
!2178 = !DILocation(line: 638, column: 33, scope: !2174)
!2179 = !DILocation(line: 638, column: 56, scope: !2174)
!2180 = !DILocation(line: 638, column: 63, scope: !2174)
!2181 = !DILocation(line: 637, column: 12, scope: !2174)
!2182 = !DILocation(line: 637, column: 5, scope: !2174)
!2183 = !DILocation(line: 637, column: 21, scope: !2174)
!2184 = !DILocation(line: 640, column: 11, scope: !2174)
!2185 = !DILocation(line: 640, column: 24, scope: !2174)
!2186 = !DILocation(line: 640, column: 43, scope: !2174)
!2187 = !DILocation(line: 640, column: 33, scope: !2174)
!2188 = !DILocation(line: 640, column: 56, scope: !2174)
!2189 = !DILocation(line: 640, column: 63, scope: !2174)
!2190 = !DILocation(line: 639, column: 16, scope: !2174)
!2191 = !DILocation(line: 639, column: 5, scope: !2174)
!2192 = !DILocation(line: 639, column: 21, scope: !2174)
!2193 = !DILocation(line: 642, column: 11, scope: !2174)
!2194 = !DILocation(line: 642, column: 24, scope: !2174)
!2195 = !DILocation(line: 642, column: 43, scope: !2174)
!2196 = !DILocation(line: 642, column: 33, scope: !2174)
!2197 = !DILocation(line: 642, column: 56, scope: !2174)
!2198 = !DILocation(line: 642, column: 63, scope: !2174)
!2199 = !DILocation(line: 641, column: 16, scope: !2174)
!2200 = !DILocation(line: 641, column: 5, scope: !2174)
!2201 = !DILocation(line: 641, column: 21, scope: !2174)
!2202 = !DILocation(line: 644, column: 11, scope: !2174)
!2203 = !DILocation(line: 644, column: 24, scope: !2174)
!2204 = !DILocation(line: 644, column: 43, scope: !2174)
!2205 = !DILocation(line: 644, column: 33, scope: !2174)
!2206 = !DILocation(line: 644, column: 56, scope: !2174)
!2207 = !DILocation(line: 644, column: 30, scope: !2174)
!2208 = !DILocation(line: 643, column: 16, scope: !2174)
!2209 = !DILocation(line: 643, column: 5, scope: !2174)
!2210 = !DILocation(line: 643, column: 21, scope: !2174)
!2211 = !DILocation(line: 636, column: 26, scope: !2175)
!2212 = !DILocation(line: 636, column: 17, scope: !2175)
!2213 = distinct !{!2213, !2171, !2214, !152}
!2214 = !DILocation(line: 645, column: 3, scope: !2172)
!2215 = !DILocation(line: 648, column: 1, scope: !2166)
!2216 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyt0_pack", scope: !552, file: !552, line: 659, type: !1523, scopeLine: 659, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2217 = !DILocalVariable(name: "r", arg: 1, scope: !2216, file: !552, line: 659, type: !47)
!2218 = !DILocation(line: 0, scope: !2216)
!2219 = !DILocalVariable(name: "a", arg: 2, scope: !2216, file: !552, line: 659, type: !934)
!2220 = !DILocalVariable(name: "i", scope: !2216, file: !552, line: 660, type: !55)
!2221 = !DILocation(line: 664, column: 3, scope: !2222)
!2222 = distinct !DILexicalBlock(scope: !2216, file: !552, line: 664, column: 3)
!2223 = !DILocation(line: 665, column: 36, scope: !2224)
!2224 = distinct !DILexicalBlock(scope: !2225, file: !552, line: 664, column: 31)
!2225 = distinct !DILexicalBlock(scope: !2222, file: !552, line: 664, column: 3)
!2226 = !DILocation(line: 665, column: 29, scope: !2224)
!2227 = !DILocation(line: 665, column: 27, scope: !2224)
!2228 = !DILocalVariable(name: "t", scope: !2216, file: !552, line: 661, type: !2229)
!2229 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 256, elements: !2073)
!2230 = !DILocation(line: 666, column: 40, scope: !2224)
!2231 = !DILocation(line: 666, column: 29, scope: !2224)
!2232 = !DILocation(line: 666, column: 27, scope: !2224)
!2233 = !DILocation(line: 667, column: 40, scope: !2224)
!2234 = !DILocation(line: 667, column: 29, scope: !2224)
!2235 = !DILocation(line: 667, column: 27, scope: !2224)
!2236 = !DILocation(line: 668, column: 40, scope: !2224)
!2237 = !DILocation(line: 668, column: 29, scope: !2224)
!2238 = !DILocation(line: 668, column: 27, scope: !2224)
!2239 = !DILocation(line: 669, column: 40, scope: !2224)
!2240 = !DILocation(line: 669, column: 29, scope: !2224)
!2241 = !DILocation(line: 669, column: 27, scope: !2224)
!2242 = !DILocation(line: 670, column: 40, scope: !2224)
!2243 = !DILocation(line: 670, column: 29, scope: !2224)
!2244 = !DILocation(line: 670, column: 27, scope: !2224)
!2245 = !DILocation(line: 671, column: 40, scope: !2224)
!2246 = !DILocation(line: 671, column: 29, scope: !2224)
!2247 = !DILocation(line: 671, column: 27, scope: !2224)
!2248 = !DILocation(line: 672, column: 40, scope: !2224)
!2249 = !DILocation(line: 672, column: 29, scope: !2224)
!2250 = !DILocation(line: 672, column: 27, scope: !2224)
!2251 = !DILocation(line: 674, column: 21, scope: !2224)
!2252 = !DILocation(line: 674, column: 10, scope: !2224)
!2253 = !DILocation(line: 674, column: 5, scope: !2224)
!2254 = !DILocation(line: 674, column: 19, scope: !2224)
!2255 = !DILocation(line: 675, column: 26, scope: !2224)
!2256 = !DILocation(line: 675, column: 5, scope: !2224)
!2257 = !DILocation(line: 676, column: 27, scope: !2224)
!2258 = !DILocation(line: 676, column: 19, scope: !2224)
!2259 = !DILocation(line: 677, column: 26, scope: !2224)
!2260 = !DILocation(line: 677, column: 21, scope: !2224)
!2261 = !DILocation(line: 677, column: 5, scope: !2224)
!2262 = !DILocation(line: 677, column: 19, scope: !2224)
!2263 = !DILocation(line: 678, column: 26, scope: !2224)
!2264 = !DILocation(line: 678, column: 5, scope: !2224)
!2265 = !DILocation(line: 679, column: 27, scope: !2224)
!2266 = !DILocation(line: 679, column: 19, scope: !2224)
!2267 = !DILocation(line: 680, column: 26, scope: !2224)
!2268 = !DILocation(line: 680, column: 5, scope: !2224)
!2269 = !DILocation(line: 681, column: 27, scope: !2224)
!2270 = !DILocation(line: 681, column: 19, scope: !2224)
!2271 = !DILocation(line: 682, column: 26, scope: !2224)
!2272 = !DILocation(line: 682, column: 21, scope: !2224)
!2273 = !DILocation(line: 682, column: 5, scope: !2224)
!2274 = !DILocation(line: 682, column: 19, scope: !2224)
!2275 = !DILocation(line: 683, column: 26, scope: !2224)
!2276 = !DILocation(line: 683, column: 5, scope: !2224)
!2277 = !DILocation(line: 684, column: 27, scope: !2224)
!2278 = !DILocation(line: 684, column: 19, scope: !2224)
!2279 = !DILocation(line: 685, column: 26, scope: !2224)
!2280 = !DILocation(line: 685, column: 21, scope: !2224)
!2281 = !DILocation(line: 685, column: 5, scope: !2224)
!2282 = !DILocation(line: 685, column: 19, scope: !2224)
!2283 = !DILocation(line: 686, column: 26, scope: !2224)
!2284 = !DILocation(line: 686, column: 5, scope: !2224)
!2285 = !DILocation(line: 687, column: 27, scope: !2224)
!2286 = !DILocation(line: 687, column: 19, scope: !2224)
!2287 = !DILocation(line: 688, column: 26, scope: !2224)
!2288 = !DILocation(line: 688, column: 5, scope: !2224)
!2289 = !DILocation(line: 689, column: 27, scope: !2224)
!2290 = !DILocation(line: 689, column: 19, scope: !2224)
!2291 = !DILocation(line: 690, column: 27, scope: !2224)
!2292 = !DILocation(line: 690, column: 22, scope: !2224)
!2293 = !DILocation(line: 690, column: 5, scope: !2224)
!2294 = !DILocation(line: 690, column: 20, scope: !2224)
!2295 = !DILocation(line: 691, column: 27, scope: !2224)
!2296 = !DILocation(line: 691, column: 5, scope: !2224)
!2297 = !DILocation(line: 692, column: 28, scope: !2224)
!2298 = !DILocation(line: 692, column: 20, scope: !2224)
!2299 = !DILocation(line: 693, column: 27, scope: !2224)
!2300 = !DILocation(line: 693, column: 22, scope: !2224)
!2301 = !DILocation(line: 693, column: 5, scope: !2224)
!2302 = !DILocation(line: 693, column: 20, scope: !2224)
!2303 = !DILocation(line: 664, column: 26, scope: !2225)
!2304 = !DILocation(line: 664, column: 17, scope: !2225)
!2305 = distinct !{!2305, !2221, !2306, !152}
!2306 = !DILocation(line: 694, column: 3, scope: !2222)
!2307 = !DILocation(line: 697, column: 1, scope: !2216)
!2308 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyt0_unpack", scope: !552, file: !552, line: 707, type: !1927, scopeLine: 707, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2309 = !DILocalVariable(name: "r", arg: 1, scope: !2308, file: !552, line: 707, type: !555)
!2310 = !DILocation(line: 0, scope: !2308)
!2311 = !DILocalVariable(name: "a", arg: 2, scope: !2308, file: !552, line: 707, type: !314)
!2312 = !DILocalVariable(name: "i", scope: !2308, file: !552, line: 708, type: !55)
!2313 = !DILocation(line: 711, column: 3, scope: !2314)
!2314 = distinct !DILexicalBlock(scope: !2308, file: !552, line: 711, column: 3)
!2315 = !DILocation(line: 712, column: 28, scope: !2316)
!2316 = distinct !DILexicalBlock(scope: !2317, file: !552, line: 711, column: 31)
!2317 = distinct !DILexicalBlock(scope: !2314, file: !552, line: 711, column: 3)
!2318 = !DILocation(line: 712, column: 23, scope: !2316)
!2319 = !DILocation(line: 712, column: 12, scope: !2316)
!2320 = !DILocation(line: 712, column: 5, scope: !2316)
!2321 = !DILocation(line: 712, column: 21, scope: !2316)
!2322 = !DILocation(line: 713, column: 34, scope: !2316)
!2323 = !DILocation(line: 713, column: 24, scope: !2316)
!2324 = !DILocation(line: 713, column: 48, scope: !2316)
!2325 = !DILocation(line: 714, column: 21, scope: !2316)
!2326 = !DILocation(line: 716, column: 23, scope: !2316)
!2327 = !DILocation(line: 716, column: 37, scope: !2316)
!2328 = !DILocation(line: 716, column: 16, scope: !2316)
!2329 = !DILocation(line: 716, column: 5, scope: !2316)
!2330 = !DILocation(line: 716, column: 21, scope: !2316)
!2331 = !DILocation(line: 717, column: 34, scope: !2316)
!2332 = !DILocation(line: 717, column: 24, scope: !2316)
!2333 = !DILocation(line: 717, column: 48, scope: !2316)
!2334 = !DILocation(line: 717, column: 21, scope: !2316)
!2335 = !DILocation(line: 718, column: 34, scope: !2316)
!2336 = !DILocation(line: 718, column: 24, scope: !2316)
!2337 = !DILocation(line: 718, column: 48, scope: !2316)
!2338 = !DILocation(line: 719, column: 21, scope: !2316)
!2339 = !DILocation(line: 721, column: 23, scope: !2316)
!2340 = !DILocation(line: 721, column: 37, scope: !2316)
!2341 = !DILocation(line: 721, column: 16, scope: !2316)
!2342 = !DILocation(line: 721, column: 5, scope: !2316)
!2343 = !DILocation(line: 721, column: 21, scope: !2316)
!2344 = !DILocation(line: 722, column: 34, scope: !2316)
!2345 = !DILocation(line: 722, column: 24, scope: !2316)
!2346 = !DILocation(line: 722, column: 48, scope: !2316)
!2347 = !DILocation(line: 723, column: 21, scope: !2316)
!2348 = !DILocation(line: 725, column: 23, scope: !2316)
!2349 = !DILocation(line: 725, column: 37, scope: !2316)
!2350 = !DILocation(line: 725, column: 16, scope: !2316)
!2351 = !DILocation(line: 725, column: 5, scope: !2316)
!2352 = !DILocation(line: 725, column: 21, scope: !2316)
!2353 = !DILocation(line: 726, column: 34, scope: !2316)
!2354 = !DILocation(line: 726, column: 24, scope: !2316)
!2355 = !DILocation(line: 726, column: 48, scope: !2316)
!2356 = !DILocation(line: 726, column: 21, scope: !2316)
!2357 = !DILocation(line: 727, column: 34, scope: !2316)
!2358 = !DILocation(line: 727, column: 24, scope: !2316)
!2359 = !DILocation(line: 727, column: 48, scope: !2316)
!2360 = !DILocation(line: 728, column: 21, scope: !2316)
!2361 = !DILocation(line: 730, column: 23, scope: !2316)
!2362 = !DILocation(line: 730, column: 37, scope: !2316)
!2363 = !DILocation(line: 730, column: 16, scope: !2316)
!2364 = !DILocation(line: 730, column: 5, scope: !2316)
!2365 = !DILocation(line: 730, column: 21, scope: !2316)
!2366 = !DILocation(line: 731, column: 34, scope: !2316)
!2367 = !DILocation(line: 731, column: 24, scope: !2316)
!2368 = !DILocation(line: 731, column: 48, scope: !2316)
!2369 = !DILocation(line: 731, column: 21, scope: !2316)
!2370 = !DILocation(line: 732, column: 34, scope: !2316)
!2371 = !DILocation(line: 732, column: 24, scope: !2316)
!2372 = !DILocation(line: 732, column: 48, scope: !2316)
!2373 = !DILocation(line: 733, column: 21, scope: !2316)
!2374 = !DILocation(line: 735, column: 23, scope: !2316)
!2375 = !DILocation(line: 735, column: 37, scope: !2316)
!2376 = !DILocation(line: 735, column: 16, scope: !2316)
!2377 = !DILocation(line: 735, column: 5, scope: !2316)
!2378 = !DILocation(line: 735, column: 21, scope: !2316)
!2379 = !DILocation(line: 736, column: 34, scope: !2316)
!2380 = !DILocation(line: 736, column: 24, scope: !2316)
!2381 = !DILocation(line: 736, column: 48, scope: !2316)
!2382 = !DILocation(line: 737, column: 21, scope: !2316)
!2383 = !DILocation(line: 739, column: 23, scope: !2316)
!2384 = !DILocation(line: 739, column: 37, scope: !2316)
!2385 = !DILocation(line: 739, column: 16, scope: !2316)
!2386 = !DILocation(line: 739, column: 5, scope: !2316)
!2387 = !DILocation(line: 739, column: 21, scope: !2316)
!2388 = !DILocation(line: 740, column: 34, scope: !2316)
!2389 = !DILocation(line: 740, column: 24, scope: !2316)
!2390 = !DILocation(line: 740, column: 49, scope: !2316)
!2391 = !DILocation(line: 740, column: 21, scope: !2316)
!2392 = !DILocation(line: 741, column: 34, scope: !2316)
!2393 = !DILocation(line: 741, column: 24, scope: !2316)
!2394 = !DILocation(line: 741, column: 49, scope: !2316)
!2395 = !DILocation(line: 742, column: 21, scope: !2316)
!2396 = !DILocation(line: 744, column: 23, scope: !2316)
!2397 = !DILocation(line: 744, column: 38, scope: !2316)
!2398 = !DILocation(line: 744, column: 16, scope: !2316)
!2399 = !DILocation(line: 744, column: 5, scope: !2316)
!2400 = !DILocation(line: 744, column: 21, scope: !2316)
!2401 = !DILocation(line: 745, column: 34, scope: !2316)
!2402 = !DILocation(line: 745, column: 24, scope: !2316)
!2403 = !DILocation(line: 745, column: 49, scope: !2316)
!2404 = !DILocation(line: 745, column: 21, scope: !2316)
!2405 = !DILocation(line: 748, column: 38, scope: !2316)
!2406 = !DILocation(line: 748, column: 21, scope: !2316)
!2407 = !DILocation(line: 749, column: 38, scope: !2316)
!2408 = !DILocation(line: 749, column: 21, scope: !2316)
!2409 = !DILocation(line: 750, column: 38, scope: !2316)
!2410 = !DILocation(line: 750, column: 21, scope: !2316)
!2411 = !DILocation(line: 751, column: 38, scope: !2316)
!2412 = !DILocation(line: 751, column: 21, scope: !2316)
!2413 = !DILocation(line: 752, column: 38, scope: !2316)
!2414 = !DILocation(line: 752, column: 21, scope: !2316)
!2415 = !DILocation(line: 753, column: 38, scope: !2316)
!2416 = !DILocation(line: 753, column: 21, scope: !2316)
!2417 = !DILocation(line: 754, column: 38, scope: !2316)
!2418 = !DILocation(line: 754, column: 21, scope: !2316)
!2419 = !DILocation(line: 755, column: 38, scope: !2316)
!2420 = !DILocation(line: 755, column: 21, scope: !2316)
!2421 = !DILocation(line: 711, column: 26, scope: !2317)
!2422 = !DILocation(line: 711, column: 17, scope: !2317)
!2423 = distinct !{!2423, !2313, !2424, !152}
!2424 = !DILocation(line: 756, column: 3, scope: !2314)
!2425 = !DILocation(line: 759, column: 1, scope: !2308)
!2426 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_polyz_pack", scope: !552, file: !552, line: 771, type: !1523, scopeLine: 771, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2427 = !DILocalVariable(name: "r", arg: 1, scope: !2426, file: !552, line: 771, type: !47)
!2428 = !DILocation(line: 0, scope: !2426)
!2429 = !DILocalVariable(name: "a", arg: 2, scope: !2426, file: !552, line: 771, type: !934)
!2430 = !DILocalVariable(name: "i", scope: !2426, file: !552, line: 772, type: !55)
!2431 = !DILocation(line: 797, column: 3, scope: !2432)
!2432 = distinct !DILexicalBlock(scope: !2426, file: !552, line: 797, column: 3)
!2433 = !DILocation(line: 798, column: 28, scope: !2434)
!2434 = distinct !DILexicalBlock(scope: !2435, file: !552, line: 797, column: 31)
!2435 = distinct !DILexicalBlock(scope: !2432, file: !552, line: 797, column: 3)
!2436 = !DILocation(line: 798, column: 21, scope: !2434)
!2437 = !DILocation(line: 798, column: 19, scope: !2434)
!2438 = !DILocalVariable(name: "t", scope: !2426, file: !552, line: 773, type: !2439)
!2439 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 128, elements: !2440)
!2440 = !{!2441}
!2441 = !DISubrange(count: 4)
!2442 = !DILocation(line: 799, column: 32, scope: !2434)
!2443 = !DILocation(line: 799, column: 21, scope: !2434)
!2444 = !DILocation(line: 799, column: 19, scope: !2434)
!2445 = !DILocation(line: 801, column: 20, scope: !2434)
!2446 = !DILocation(line: 801, column: 9, scope: !2434)
!2447 = !DILocation(line: 801, column: 5, scope: !2434)
!2448 = !DILocation(line: 801, column: 18, scope: !2434)
!2449 = !DILocation(line: 802, column: 25, scope: !2434)
!2450 = !DILocation(line: 802, column: 20, scope: !2434)
!2451 = !DILocation(line: 802, column: 5, scope: !2434)
!2452 = !DILocation(line: 802, column: 18, scope: !2434)
!2453 = !DILocation(line: 803, column: 25, scope: !2434)
!2454 = !DILocation(line: 803, column: 5, scope: !2434)
!2455 = !DILocation(line: 804, column: 26, scope: !2434)
!2456 = !DILocation(line: 804, column: 18, scope: !2434)
!2457 = !DILocation(line: 805, column: 25, scope: !2434)
!2458 = !DILocation(line: 805, column: 20, scope: !2434)
!2459 = !DILocation(line: 805, column: 5, scope: !2434)
!2460 = !DILocation(line: 805, column: 18, scope: !2434)
!2461 = !DILocation(line: 806, column: 25, scope: !2434)
!2462 = !DILocation(line: 806, column: 20, scope: !2434)
!2463 = !DILocation(line: 806, column: 5, scope: !2434)
!2464 = !DILocation(line: 806, column: 18, scope: !2434)
!2465 = !DILocation(line: 797, column: 26, scope: !2435)
!2466 = !DILocation(line: 797, column: 17, scope: !2435)
!2467 = distinct !{!2467, !2431, !2468, !152}
!2468 = !DILocation(line: 807, column: 3, scope: !2432)
!2469 = !DILocation(line: 811, column: 1, scope: !2426)
!2470 = !DILocation(line: 0, scope: !1522)
!2471 = !DILocation(line: 898, column: 3, scope: !1532)
!2472 = !DILocation(line: 899, column: 19, scope: !1534)
!2473 = !DILocation(line: 899, column: 12, scope: !1534)
!2474 = !DILocation(line: 899, column: 42, scope: !1534)
!2475 = !DILocation(line: 899, column: 31, scope: !1534)
!2476 = !DILocation(line: 899, column: 47, scope: !1534)
!2477 = !DILocation(line: 899, column: 28, scope: !1534)
!2478 = !DILocation(line: 899, column: 5, scope: !1534)
!2479 = !DILocation(line: 899, column: 10, scope: !1534)
!2480 = !DILocation(line: 898, column: 26, scope: !1534)
!2481 = !DILocation(line: 898, column: 17, scope: !1534)
!2482 = distinct !{!2482, !2471, !2483, !152}
!2483 = !DILocation(line: 899, column: 51, scope: !1532)
!2484 = !DILocation(line: 903, column: 1, scope: !1522)
!2485 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_ntt", scope: !74, file: !74, line: 49, type: !2486, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !68, retainedNodes: !64)
!2486 = !DISubroutineType(types: !2487)
!2487 = !{null, !1417}
!2488 = !DILocalVariable(name: "a", arg: 1, scope: !2485, file: !74, line: 49, type: !1417)
!2489 = !DILocation(line: 0, scope: !2485)
!2490 = !DILocalVariable(name: "k", scope: !2485, file: !74, line: 50, type: !55)
!2491 = !DILocalVariable(name: "len", scope: !2485, file: !74, line: 50, type: !55)
!2492 = !DILocation(line: 54, column: 3, scope: !2493)
!2493 = distinct !DILexicalBlock(scope: !2485, file: !74, line: 54, column: 3)
!2494 = !DILocalVariable(name: "start", scope: !2485, file: !74, line: 50, type: !55)
!2495 = !DILocation(line: 55, column: 5, scope: !2496)
!2496 = distinct !DILexicalBlock(scope: !2497, file: !74, line: 55, column: 5)
!2497 = distinct !DILexicalBlock(scope: !2498, file: !74, line: 54, column: 38)
!2498 = distinct !DILexicalBlock(scope: !2493, file: !74, line: 54, column: 3)
!2499 = !DILocation(line: 56, column: 20, scope: !2500)
!2500 = distinct !DILexicalBlock(scope: !2501, file: !74, line: 55, column: 48)
!2501 = distinct !DILexicalBlock(scope: !2496, file: !74, line: 55, column: 5)
!2502 = !DILocation(line: 56, column: 14, scope: !2500)
!2503 = !DILocalVariable(name: "zeta", scope: !2485, file: !74, line: 51, type: !77)
!2504 = !DILocalVariable(name: "j", scope: !2485, file: !74, line: 50, type: !55)
!2505 = !DILocation(line: 57, column: 7, scope: !2506)
!2506 = distinct !DILexicalBlock(scope: !2500, file: !74, line: 57, column: 7)
!2507 = !DILocation(line: 58, column: 47, scope: !2508)
!2508 = distinct !DILexicalBlock(scope: !2509, file: !74, line: 57, column: 44)
!2509 = distinct !DILexicalBlock(scope: !2506, file: !74, line: 57, column: 7)
!2510 = !DILocation(line: 58, column: 45, scope: !2508)
!2511 = !DILocation(line: 0, scope: !949, inlinedAt: !2512)
!2512 = distinct !DILocation(line: 58, column: 13, scope: !2508)
!2513 = !DILocation(line: 18, column: 7, scope: !949, inlinedAt: !2512)
!2514 = !DILocation(line: 19, column: 12, scope: !949, inlinedAt: !2512)
!2515 = !DILocation(line: 19, column: 22, scope: !949, inlinedAt: !2512)
!2516 = !DILocation(line: 19, column: 10, scope: !949, inlinedAt: !2512)
!2517 = !DILocation(line: 19, column: 26, scope: !949, inlinedAt: !2512)
!2518 = !DILocation(line: 19, column: 7, scope: !949, inlinedAt: !2512)
!2519 = !DILocalVariable(name: "t", scope: !2485, file: !74, line: 51, type: !77)
!2520 = !DILocation(line: 59, column: 22, scope: !2508)
!2521 = !DILocation(line: 59, column: 27, scope: !2508)
!2522 = !DILocation(line: 59, column: 20, scope: !2508)
!2523 = !DILocation(line: 60, column: 16, scope: !2508)
!2524 = !DILocation(line: 60, column: 21, scope: !2508)
!2525 = !DILocation(line: 60, column: 14, scope: !2508)
!2526 = !DILocation(line: 57, column: 39, scope: !2509)
!2527 = !DILocation(line: 57, column: 24, scope: !2509)
!2528 = distinct !{!2528, !2505, !2529, !152}
!2529 = !DILocation(line: 61, column: 7, scope: !2506)
!2530 = !DILocation(line: 55, column: 41, scope: !2501)
!2531 = !DILocation(line: 55, column: 26, scope: !2501)
!2532 = distinct !{!2532, !2495, !2533, !152}
!2533 = !DILocation(line: 62, column: 5, scope: !2496)
!2534 = !DILocation(line: 54, column: 31, scope: !2498)
!2535 = !DILocation(line: 54, column: 22, scope: !2498)
!2536 = distinct !{!2536, !2492, !2537, !152}
!2537 = !DILocation(line: 63, column: 3, scope: !2493)
!2538 = !DILocation(line: 64, column: 1, scope: !2485)
!2539 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_invntt_tomont", scope: !74, file: !74, line: 77, type: !2486, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !68, retainedNodes: !64)
!2540 = !DILocalVariable(name: "a", arg: 1, scope: !2539, file: !74, line: 77, type: !1417)
!2541 = !DILocation(line: 0, scope: !2539)
!2542 = !DILocalVariable(name: "f", scope: !2539, file: !74, line: 80, type: !76)
!2543 = !DILocalVariable(name: "k", scope: !2539, file: !74, line: 78, type: !55)
!2544 = !DILocalVariable(name: "len", scope: !2539, file: !74, line: 78, type: !55)
!2545 = !DILocation(line: 83, column: 3, scope: !2546)
!2546 = distinct !DILexicalBlock(scope: !2539, file: !74, line: 83, column: 3)
!2547 = !DILocalVariable(name: "start", scope: !2539, file: !74, line: 78, type: !55)
!2548 = !DILocation(line: 84, column: 5, scope: !2549)
!2549 = distinct !DILexicalBlock(scope: !2550, file: !74, line: 84, column: 5)
!2550 = distinct !DILexicalBlock(scope: !2551, file: !74, line: 83, column: 36)
!2551 = distinct !DILexicalBlock(scope: !2546, file: !74, line: 83, column: 3)
!2552 = !DILocation(line: 85, column: 21, scope: !2553)
!2553 = distinct !DILexicalBlock(scope: !2554, file: !74, line: 84, column: 48)
!2554 = distinct !DILexicalBlock(scope: !2549, file: !74, line: 84, column: 5)
!2555 = !DILocation(line: 85, column: 15, scope: !2553)
!2556 = !DILocation(line: 85, column: 14, scope: !2553)
!2557 = !DILocalVariable(name: "zeta", scope: !2539, file: !74, line: 79, type: !77)
!2558 = !DILocalVariable(name: "j", scope: !2539, file: !74, line: 78, type: !55)
!2559 = !DILocation(line: 86, column: 7, scope: !2560)
!2560 = distinct !DILexicalBlock(scope: !2553, file: !74, line: 86, column: 7)
!2561 = !DILocation(line: 87, column: 13, scope: !2562)
!2562 = distinct !DILexicalBlock(scope: !2563, file: !74, line: 86, column: 44)
!2563 = distinct !DILexicalBlock(scope: !2560, file: !74, line: 86, column: 7)
!2564 = !DILocalVariable(name: "t", scope: !2539, file: !74, line: 79, type: !77)
!2565 = !DILocation(line: 88, column: 20, scope: !2562)
!2566 = !DILocation(line: 88, column: 18, scope: !2562)
!2567 = !DILocation(line: 88, column: 14, scope: !2562)
!2568 = !DILocation(line: 89, column: 24, scope: !2562)
!2569 = !DILocation(line: 90, column: 56, scope: !2562)
!2570 = !DILocation(line: 90, column: 54, scope: !2562)
!2571 = !DILocation(line: 0, scope: !949, inlinedAt: !2572)
!2572 = distinct !DILocation(line: 90, column: 22, scope: !2562)
!2573 = !DILocation(line: 18, column: 7, scope: !949, inlinedAt: !2572)
!2574 = !DILocation(line: 19, column: 12, scope: !949, inlinedAt: !2572)
!2575 = !DILocation(line: 19, column: 22, scope: !949, inlinedAt: !2572)
!2576 = !DILocation(line: 19, column: 10, scope: !949, inlinedAt: !2572)
!2577 = !DILocation(line: 19, column: 26, scope: !949, inlinedAt: !2572)
!2578 = !DILocation(line: 19, column: 7, scope: !949, inlinedAt: !2572)
!2579 = !DILocation(line: 90, column: 20, scope: !2562)
!2580 = !DILocation(line: 86, column: 39, scope: !2563)
!2581 = !DILocation(line: 86, column: 24, scope: !2563)
!2582 = distinct !{!2582, !2559, !2583, !152}
!2583 = !DILocation(line: 91, column: 7, scope: !2560)
!2584 = !DILocation(line: 84, column: 41, scope: !2554)
!2585 = !DILocation(line: 84, column: 26, scope: !2554)
!2586 = distinct !{!2586, !2548, !2587, !152}
!2587 = !DILocation(line: 92, column: 5, scope: !2549)
!2588 = !DILocation(line: 83, column: 29, scope: !2551)
!2589 = !DILocation(line: 83, column: 20, scope: !2551)
!2590 = distinct !{!2590, !2545, !2591, !152}
!2591 = !DILocation(line: 93, column: 3, scope: !2546)
!2592 = !DILocation(line: 96, column: 43, scope: !2593)
!2593 = distinct !DILexicalBlock(scope: !2594, file: !74, line: 95, column: 26)
!2594 = distinct !DILexicalBlock(scope: !2595, file: !74, line: 95, column: 3)
!2595 = distinct !DILexicalBlock(scope: !2539, file: !74, line: 95, column: 3)
!2596 = !DILocation(line: 96, column: 41, scope: !2593)
!2597 = !DILocation(line: 0, scope: !949, inlinedAt: !2598)
!2598 = distinct !DILocation(line: 96, column: 12, scope: !2593)
!2599 = !DILocation(line: 18, column: 7, scope: !949, inlinedAt: !2598)
!2600 = !DILocation(line: 19, column: 12, scope: !949, inlinedAt: !2598)
!2601 = !DILocation(line: 19, column: 22, scope: !949, inlinedAt: !2598)
!2602 = !DILocation(line: 19, column: 10, scope: !949, inlinedAt: !2598)
!2603 = !DILocation(line: 19, column: 26, scope: !949, inlinedAt: !2598)
!2604 = !DILocation(line: 19, column: 7, scope: !949, inlinedAt: !2598)
!2605 = !DILocation(line: 96, column: 10, scope: !2593)
!2606 = !DILocation(line: 95, column: 21, scope: !2594)
!2607 = !DILocation(line: 95, column: 16, scope: !2594)
!2608 = !DILocation(line: 95, column: 3, scope: !2595)
!2609 = distinct !{!2609, !2608, !2610, !152}
!2610 = !DILocation(line: 97, column: 3, scope: !2595)
!2611 = !DILocation(line: 98, column: 1, scope: !2539)
!2612 = !DILocation(line: 0, scope: !949)
!2613 = !DILocation(line: 18, column: 7, scope: !949)
!2614 = !DILocation(line: 19, column: 12, scope: !949)
!2615 = !DILocation(line: 19, column: 22, scope: !949)
!2616 = !DILocation(line: 19, column: 10, scope: !949)
!2617 = !DILocation(line: 19, column: 26, scope: !949)
!2618 = !DILocation(line: 19, column: 7, scope: !949)
!2619 = !DILocation(line: 20, column: 3, scope: !949)
!2620 = !DILocation(line: 0, scope: !1052)
!2621 = !DILocation(line: 36, column: 10, scope: !1052)
!2622 = !DILocation(line: 36, column: 23, scope: !1052)
!2623 = !DILocation(line: 37, column: 12, scope: !1052)
!2624 = !DILocation(line: 37, column: 9, scope: !1052)
!2625 = !DILocation(line: 38, column: 3, scope: !1052)
!2626 = !DILocation(line: 0, scope: !1233)
!2627 = !DILocation(line: 51, column: 18, scope: !1233)
!2628 = !DILocation(line: 51, column: 5, scope: !1233)
!2629 = !DILocation(line: 52, column: 3, scope: !1233)
!2630 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_freeze", scope: !950, file: !950, line: 65, type: !1053, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!2631 = !DILocalVariable(name: "a", arg: 1, scope: !2630, file: !950, line: 65, type: !77)
!2632 = !DILocation(line: 0, scope: !2630)
!2633 = !DILocation(line: 0, scope: !1052, inlinedAt: !2634)
!2634 = distinct !DILocation(line: 66, column: 7, scope: !2630)
!2635 = !DILocation(line: 36, column: 10, scope: !1052, inlinedAt: !2634)
!2636 = !DILocation(line: 36, column: 23, scope: !1052, inlinedAt: !2634)
!2637 = !DILocation(line: 37, column: 12, scope: !1052, inlinedAt: !2634)
!2638 = !DILocation(line: 37, column: 9, scope: !1052, inlinedAt: !2634)
!2639 = !DILocation(line: 0, scope: !1233, inlinedAt: !2640)
!2640 = distinct !DILocation(line: 67, column: 7, scope: !2630)
!2641 = !DILocation(line: 51, column: 18, scope: !1233, inlinedAt: !2640)
!2642 = !DILocation(line: 51, column: 5, scope: !1233, inlinedAt: !2640)
!2643 = !DILocation(line: 68, column: 3, scope: !2630)
!2644 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_init", scope: !89, file: !89, line: 497, type: !393, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2645 = !DILocalVariable(name: "state", arg: 1, scope: !2644, file: !89, line: 497, type: !395)
!2646 = !DILocation(line: 0, scope: !2644)
!2647 = !DILocation(line: 498, column: 3, scope: !2644)
!2648 = !DILocation(line: 499, column: 3, scope: !2644)
!2649 = !DILocation(line: 499, column: 29, scope: !2644)
!2650 = !DILocation(line: 500, column: 1, scope: !2644)
!2651 = !DILocation(line: 0, scope: !399)
!2652 = !DILocation(line: 343, column: 10, scope: !407)
!2653 = !DILocation(line: 343, column: 5, scope: !407)
!2654 = !DILocation(line: 344, column: 1, scope: !399)
!2655 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_absorb", scope: !89, file: !89, line: 512, type: !414, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2656 = !DILocalVariable(name: "state", arg: 1, scope: !2655, file: !89, line: 512, type: !395)
!2657 = !DILocation(line: 0, scope: !2655)
!2658 = !DILocalVariable(name: "in", arg: 2, scope: !2655, file: !89, line: 512, type: !314)
!2659 = !DILocalVariable(name: "inlen", arg: 3, scope: !2655, file: !89, line: 512, type: !53)
!2660 = !DILocation(line: 514, column: 43, scope: !2655)
!2661 = !DILocation(line: 514, column: 29, scope: !2655)
!2662 = !DILocation(line: 514, column: 7, scope: !2655)
!2663 = !DILocalVariable(name: "pos", scope: !2655, file: !89, line: 513, type: !55)
!2664 = !DILocation(line: 516, column: 31, scope: !2655)
!2665 = !DILocation(line: 516, column: 29, scope: !2655)
!2666 = !DILocation(line: 517, column: 1, scope: !2655)
!2667 = distinct !DISubprogram(name: "keccak_absorb", scope: !89, file: !89, line: 359, type: !2668, scopeLine: 361, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2668 = !DISubroutineType(types: !2669)
!2669 = !{!55, !402, !55, !55, !314, !53}
!2670 = !DILocalVariable(name: "s", arg: 1, scope: !2667, file: !89, line: 359, type: !402)
!2671 = !DILocation(line: 0, scope: !2667)
!2672 = !DILocalVariable(name: "pos", arg: 2, scope: !2667, file: !89, line: 359, type: !55)
!2673 = !DILocalVariable(name: "r", arg: 3, scope: !2667, file: !89, line: 360, type: !55)
!2674 = !DILocalVariable(name: "in", arg: 4, scope: !2667, file: !89, line: 360, type: !314)
!2675 = !DILocalVariable(name: "inlen", arg: 5, scope: !2667, file: !89, line: 361, type: !53)
!2676 = !DILocation(line: 364, column: 14, scope: !2667)
!2677 = !DILocation(line: 364, column: 22, scope: !2667)
!2678 = !DILocation(line: 364, column: 3, scope: !2667)
!2679 = !DILocalVariable(name: "i", scope: !2667, file: !89, line: 362, type: !55)
!2680 = !DILocation(line: 365, column: 21, scope: !2681)
!2681 = distinct !DILexicalBlock(scope: !2682, file: !89, line: 365, column: 5)
!2682 = distinct !DILexicalBlock(scope: !2683, file: !89, line: 365, column: 5)
!2683 = distinct !DILexicalBlock(scope: !2667, file: !89, line: 364, column: 28)
!2684 = !DILocation(line: 365, column: 5, scope: !2682)
!2685 = !DILocation(line: 372, column: 19, scope: !2686)
!2686 = distinct !DILexicalBlock(scope: !2687, file: !89, line: 372, column: 3)
!2687 = distinct !DILexicalBlock(scope: !2667, file: !89, line: 372, column: 3)
!2688 = !DILocation(line: 372, column: 3, scope: !2687)
!2689 = !DILocation(line: 366, column: 32, scope: !2681)
!2690 = !DILocation(line: 366, column: 29, scope: !2681)
!2691 = !DILocation(line: 366, column: 19, scope: !2681)
!2692 = !DILocation(line: 366, column: 40, scope: !2681)
!2693 = !DILocation(line: 366, column: 35, scope: !2681)
!2694 = !DILocation(line: 366, column: 11, scope: !2681)
!2695 = !DILocation(line: 366, column: 7, scope: !2681)
!2696 = !DILocation(line: 366, column: 16, scope: !2681)
!2697 = !DILocation(line: 365, column: 27, scope: !2681)
!2698 = distinct !{!2698, !2684, !2699, !152}
!2699 = !DILocation(line: 366, column: 48, scope: !2682)
!2700 = !DILocation(line: 367, column: 16, scope: !2683)
!2701 = !DILocation(line: 367, column: 11, scope: !2683)
!2702 = !DILocation(line: 368, column: 5, scope: !2683)
!2703 = distinct !{!2703, !2678, !2704, !152}
!2704 = !DILocation(line: 370, column: 3, scope: !2667)
!2705 = !DILocation(line: 373, column: 30, scope: !2686)
!2706 = !DILocation(line: 373, column: 27, scope: !2686)
!2707 = !DILocation(line: 373, column: 17, scope: !2686)
!2708 = !DILocation(line: 373, column: 38, scope: !2686)
!2709 = !DILocation(line: 373, column: 33, scope: !2686)
!2710 = !DILocation(line: 373, column: 9, scope: !2686)
!2711 = !DILocation(line: 373, column: 5, scope: !2686)
!2712 = !DILocation(line: 373, column: 14, scope: !2686)
!2713 = !DILocation(line: 372, column: 35, scope: !2686)
!2714 = distinct !{!2714, !2688, !2715, !152}
!2715 = !DILocation(line: 373, column: 46, scope: !2687)
!2716 = !DILocation(line: 372, scope: !2687)
!2717 = !DILocation(line: 375, column: 3, scope: !2667)
!2718 = distinct !DISubprogram(name: "KeccakF1600_StatePermute", scope: !89, file: !89, line: 70, type: !400, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2719 = !DILocalVariable(name: "state", arg: 1, scope: !2718, file: !89, line: 70, type: !402)
!2720 = !DILocation(line: 0, scope: !2718)
!2721 = !DILocation(line: 87, column: 9, scope: !2718)
!2722 = !DILocalVariable(name: "Aba", scope: !2718, file: !89, line: 73, type: !85)
!2723 = !DILocation(line: 88, column: 9, scope: !2718)
!2724 = !DILocalVariable(name: "Abe", scope: !2718, file: !89, line: 73, type: !85)
!2725 = !DILocation(line: 89, column: 9, scope: !2718)
!2726 = !DILocalVariable(name: "Abi", scope: !2718, file: !89, line: 73, type: !85)
!2727 = !DILocation(line: 90, column: 9, scope: !2718)
!2728 = !DILocalVariable(name: "Abo", scope: !2718, file: !89, line: 73, type: !85)
!2729 = !DILocation(line: 91, column: 9, scope: !2718)
!2730 = !DILocalVariable(name: "Abu", scope: !2718, file: !89, line: 73, type: !85)
!2731 = !DILocation(line: 92, column: 9, scope: !2718)
!2732 = !DILocalVariable(name: "Aga", scope: !2718, file: !89, line: 74, type: !85)
!2733 = !DILocation(line: 93, column: 9, scope: !2718)
!2734 = !DILocalVariable(name: "Age", scope: !2718, file: !89, line: 74, type: !85)
!2735 = !DILocation(line: 94, column: 9, scope: !2718)
!2736 = !DILocalVariable(name: "Agi", scope: !2718, file: !89, line: 74, type: !85)
!2737 = !DILocation(line: 95, column: 9, scope: !2718)
!2738 = !DILocalVariable(name: "Ago", scope: !2718, file: !89, line: 74, type: !85)
!2739 = !DILocation(line: 96, column: 9, scope: !2718)
!2740 = !DILocalVariable(name: "Agu", scope: !2718, file: !89, line: 74, type: !85)
!2741 = !DILocation(line: 97, column: 9, scope: !2718)
!2742 = !DILocalVariable(name: "Aka", scope: !2718, file: !89, line: 75, type: !85)
!2743 = !DILocation(line: 98, column: 9, scope: !2718)
!2744 = !DILocalVariable(name: "Ake", scope: !2718, file: !89, line: 75, type: !85)
!2745 = !DILocation(line: 99, column: 9, scope: !2718)
!2746 = !DILocalVariable(name: "Aki", scope: !2718, file: !89, line: 75, type: !85)
!2747 = !DILocation(line: 100, column: 9, scope: !2718)
!2748 = !DILocalVariable(name: "Ako", scope: !2718, file: !89, line: 75, type: !85)
!2749 = !DILocation(line: 101, column: 9, scope: !2718)
!2750 = !DILocalVariable(name: "Aku", scope: !2718, file: !89, line: 75, type: !85)
!2751 = !DILocation(line: 102, column: 9, scope: !2718)
!2752 = !DILocalVariable(name: "Ama", scope: !2718, file: !89, line: 76, type: !85)
!2753 = !DILocation(line: 103, column: 9, scope: !2718)
!2754 = !DILocalVariable(name: "Ame", scope: !2718, file: !89, line: 76, type: !85)
!2755 = !DILocation(line: 104, column: 9, scope: !2718)
!2756 = !DILocalVariable(name: "Ami", scope: !2718, file: !89, line: 76, type: !85)
!2757 = !DILocation(line: 105, column: 9, scope: !2718)
!2758 = !DILocalVariable(name: "Amo", scope: !2718, file: !89, line: 76, type: !85)
!2759 = !DILocation(line: 106, column: 9, scope: !2718)
!2760 = !DILocalVariable(name: "Amu", scope: !2718, file: !89, line: 76, type: !85)
!2761 = !DILocation(line: 107, column: 9, scope: !2718)
!2762 = !DILocalVariable(name: "Asa", scope: !2718, file: !89, line: 77, type: !85)
!2763 = !DILocation(line: 108, column: 9, scope: !2718)
!2764 = !DILocalVariable(name: "Ase", scope: !2718, file: !89, line: 77, type: !85)
!2765 = !DILocation(line: 109, column: 9, scope: !2718)
!2766 = !DILocalVariable(name: "Asi", scope: !2718, file: !89, line: 77, type: !85)
!2767 = !DILocation(line: 110, column: 9, scope: !2718)
!2768 = !DILocalVariable(name: "Aso", scope: !2718, file: !89, line: 77, type: !85)
!2769 = !DILocation(line: 111, column: 9, scope: !2718)
!2770 = !DILocalVariable(name: "Asu", scope: !2718, file: !89, line: 77, type: !85)
!2771 = !DILocalVariable(name: "round", scope: !2718, file: !89, line: 71, type: !65)
!2772 = !DILocation(line: 113, column: 3, scope: !2773)
!2773 = distinct !DILexicalBlock(scope: !2718, file: !89, line: 113, column: 3)
!2774 = !DILocation(line: 115, column: 15, scope: !2775)
!2775 = distinct !DILexicalBlock(scope: !2776, file: !89, line: 113, column: 48)
!2776 = distinct !DILexicalBlock(scope: !2773, file: !89, line: 113, column: 3)
!2777 = !DILocation(line: 115, column: 21, scope: !2775)
!2778 = !DILocation(line: 115, column: 27, scope: !2775)
!2779 = !DILocation(line: 115, column: 33, scope: !2775)
!2780 = !DILocalVariable(name: "BCa", scope: !2718, file: !89, line: 78, type: !85)
!2781 = !DILocation(line: 116, column: 15, scope: !2775)
!2782 = !DILocation(line: 116, column: 21, scope: !2775)
!2783 = !DILocation(line: 116, column: 27, scope: !2775)
!2784 = !DILocation(line: 116, column: 33, scope: !2775)
!2785 = !DILocalVariable(name: "BCe", scope: !2718, file: !89, line: 78, type: !85)
!2786 = !DILocation(line: 117, column: 15, scope: !2775)
!2787 = !DILocation(line: 117, column: 21, scope: !2775)
!2788 = !DILocation(line: 117, column: 27, scope: !2775)
!2789 = !DILocation(line: 117, column: 33, scope: !2775)
!2790 = !DILocalVariable(name: "BCi", scope: !2718, file: !89, line: 78, type: !85)
!2791 = !DILocation(line: 118, column: 15, scope: !2775)
!2792 = !DILocation(line: 118, column: 21, scope: !2775)
!2793 = !DILocation(line: 118, column: 27, scope: !2775)
!2794 = !DILocation(line: 118, column: 33, scope: !2775)
!2795 = !DILocalVariable(name: "BCo", scope: !2718, file: !89, line: 78, type: !85)
!2796 = !DILocation(line: 119, column: 15, scope: !2775)
!2797 = !DILocation(line: 119, column: 21, scope: !2775)
!2798 = !DILocation(line: 119, column: 27, scope: !2775)
!2799 = !DILocation(line: 119, column: 33, scope: !2775)
!2800 = !DILocalVariable(name: "BCu", scope: !2718, file: !89, line: 78, type: !85)
!2801 = !DILocation(line: 122, column: 16, scope: !2775)
!2802 = !DILocation(line: 122, column: 14, scope: !2775)
!2803 = !DILocalVariable(name: "Da", scope: !2718, file: !89, line: 79, type: !85)
!2804 = !DILocation(line: 123, column: 16, scope: !2775)
!2805 = !DILocation(line: 123, column: 14, scope: !2775)
!2806 = !DILocalVariable(name: "De", scope: !2718, file: !89, line: 79, type: !85)
!2807 = !DILocation(line: 124, column: 16, scope: !2775)
!2808 = !DILocation(line: 124, column: 14, scope: !2775)
!2809 = !DILocalVariable(name: "Di", scope: !2718, file: !89, line: 79, type: !85)
!2810 = !DILocation(line: 125, column: 16, scope: !2775)
!2811 = !DILocation(line: 125, column: 14, scope: !2775)
!2812 = !DILocalVariable(name: "Do", scope: !2718, file: !89, line: 79, type: !85)
!2813 = !DILocation(line: 126, column: 16, scope: !2775)
!2814 = !DILocation(line: 126, column: 14, scope: !2775)
!2815 = !DILocalVariable(name: "Du", scope: !2718, file: !89, line: 79, type: !85)
!2816 = !DILocation(line: 128, column: 9, scope: !2775)
!2817 = !DILocation(line: 130, column: 9, scope: !2775)
!2818 = !DILocation(line: 131, column: 11, scope: !2775)
!2819 = !DILocation(line: 132, column: 9, scope: !2775)
!2820 = !DILocation(line: 133, column: 11, scope: !2775)
!2821 = !DILocation(line: 134, column: 9, scope: !2775)
!2822 = !DILocation(line: 135, column: 11, scope: !2775)
!2823 = !DILocation(line: 136, column: 9, scope: !2775)
!2824 = !DILocation(line: 137, column: 11, scope: !2775)
!2825 = !DILocation(line: 138, column: 19, scope: !2775)
!2826 = !DILocation(line: 138, column: 25, scope: !2775)
!2827 = !DILocalVariable(name: "Eba", scope: !2718, file: !89, line: 80, type: !85)
!2828 = !DILocation(line: 139, column: 22, scope: !2775)
!2829 = !DILocation(line: 139, column: 9, scope: !2775)
!2830 = !DILocation(line: 140, column: 19, scope: !2775)
!2831 = !DILocation(line: 140, column: 25, scope: !2775)
!2832 = !DILocation(line: 140, column: 15, scope: !2775)
!2833 = !DILocalVariable(name: "Ebe", scope: !2718, file: !89, line: 80, type: !85)
!2834 = !DILocation(line: 141, column: 19, scope: !2775)
!2835 = !DILocation(line: 141, column: 25, scope: !2775)
!2836 = !DILocation(line: 141, column: 15, scope: !2775)
!2837 = !DILocalVariable(name: "Ebi", scope: !2718, file: !89, line: 80, type: !85)
!2838 = !DILocation(line: 142, column: 19, scope: !2775)
!2839 = !DILocation(line: 142, column: 25, scope: !2775)
!2840 = !DILocation(line: 142, column: 15, scope: !2775)
!2841 = !DILocalVariable(name: "Ebo", scope: !2718, file: !89, line: 80, type: !85)
!2842 = !DILocation(line: 143, column: 19, scope: !2775)
!2843 = !DILocation(line: 143, column: 25, scope: !2775)
!2844 = !DILocation(line: 143, column: 15, scope: !2775)
!2845 = !DILocalVariable(name: "Ebu", scope: !2718, file: !89, line: 80, type: !85)
!2846 = !DILocation(line: 145, column: 9, scope: !2775)
!2847 = !DILocation(line: 146, column: 11, scope: !2775)
!2848 = !DILocation(line: 147, column: 9, scope: !2775)
!2849 = !DILocation(line: 148, column: 11, scope: !2775)
!2850 = !DILocation(line: 149, column: 9, scope: !2775)
!2851 = !DILocation(line: 150, column: 11, scope: !2775)
!2852 = !DILocation(line: 151, column: 9, scope: !2775)
!2853 = !DILocation(line: 152, column: 11, scope: !2775)
!2854 = !DILocation(line: 153, column: 9, scope: !2775)
!2855 = !DILocation(line: 154, column: 11, scope: !2775)
!2856 = !DILocation(line: 155, column: 19, scope: !2775)
!2857 = !DILocation(line: 155, column: 25, scope: !2775)
!2858 = !DILocation(line: 155, column: 15, scope: !2775)
!2859 = !DILocalVariable(name: "Ega", scope: !2718, file: !89, line: 81, type: !85)
!2860 = !DILocation(line: 156, column: 19, scope: !2775)
!2861 = !DILocation(line: 156, column: 25, scope: !2775)
!2862 = !DILocation(line: 156, column: 15, scope: !2775)
!2863 = !DILocalVariable(name: "Ege", scope: !2718, file: !89, line: 81, type: !85)
!2864 = !DILocation(line: 157, column: 19, scope: !2775)
!2865 = !DILocation(line: 157, column: 25, scope: !2775)
!2866 = !DILocation(line: 157, column: 15, scope: !2775)
!2867 = !DILocalVariable(name: "Egi", scope: !2718, file: !89, line: 81, type: !85)
!2868 = !DILocation(line: 158, column: 19, scope: !2775)
!2869 = !DILocation(line: 158, column: 25, scope: !2775)
!2870 = !DILocation(line: 158, column: 15, scope: !2775)
!2871 = !DILocalVariable(name: "Ego", scope: !2718, file: !89, line: 81, type: !85)
!2872 = !DILocation(line: 159, column: 19, scope: !2775)
!2873 = !DILocation(line: 159, column: 25, scope: !2775)
!2874 = !DILocation(line: 159, column: 15, scope: !2775)
!2875 = !DILocalVariable(name: "Egu", scope: !2718, file: !89, line: 81, type: !85)
!2876 = !DILocation(line: 161, column: 9, scope: !2775)
!2877 = !DILocation(line: 162, column: 11, scope: !2775)
!2878 = !DILocation(line: 163, column: 9, scope: !2775)
!2879 = !DILocation(line: 164, column: 11, scope: !2775)
!2880 = !DILocation(line: 165, column: 9, scope: !2775)
!2881 = !DILocation(line: 166, column: 11, scope: !2775)
!2882 = !DILocation(line: 167, column: 9, scope: !2775)
!2883 = !DILocation(line: 168, column: 11, scope: !2775)
!2884 = !DILocation(line: 169, column: 9, scope: !2775)
!2885 = !DILocation(line: 170, column: 11, scope: !2775)
!2886 = !DILocation(line: 171, column: 19, scope: !2775)
!2887 = !DILocation(line: 171, column: 25, scope: !2775)
!2888 = !DILocation(line: 171, column: 15, scope: !2775)
!2889 = !DILocalVariable(name: "Eka", scope: !2718, file: !89, line: 82, type: !85)
!2890 = !DILocation(line: 172, column: 19, scope: !2775)
!2891 = !DILocation(line: 172, column: 25, scope: !2775)
!2892 = !DILocation(line: 172, column: 15, scope: !2775)
!2893 = !DILocalVariable(name: "Eke", scope: !2718, file: !89, line: 82, type: !85)
!2894 = !DILocation(line: 173, column: 19, scope: !2775)
!2895 = !DILocation(line: 173, column: 25, scope: !2775)
!2896 = !DILocation(line: 173, column: 15, scope: !2775)
!2897 = !DILocalVariable(name: "Eki", scope: !2718, file: !89, line: 82, type: !85)
!2898 = !DILocation(line: 174, column: 19, scope: !2775)
!2899 = !DILocation(line: 174, column: 25, scope: !2775)
!2900 = !DILocation(line: 174, column: 15, scope: !2775)
!2901 = !DILocalVariable(name: "Eko", scope: !2718, file: !89, line: 82, type: !85)
!2902 = !DILocation(line: 175, column: 19, scope: !2775)
!2903 = !DILocation(line: 175, column: 25, scope: !2775)
!2904 = !DILocation(line: 175, column: 15, scope: !2775)
!2905 = !DILocalVariable(name: "Eku", scope: !2718, file: !89, line: 82, type: !85)
!2906 = !DILocation(line: 177, column: 9, scope: !2775)
!2907 = !DILocation(line: 178, column: 11, scope: !2775)
!2908 = !DILocation(line: 179, column: 9, scope: !2775)
!2909 = !DILocation(line: 180, column: 11, scope: !2775)
!2910 = !DILocation(line: 181, column: 9, scope: !2775)
!2911 = !DILocation(line: 182, column: 11, scope: !2775)
!2912 = !DILocation(line: 183, column: 9, scope: !2775)
!2913 = !DILocation(line: 184, column: 11, scope: !2775)
!2914 = !DILocation(line: 185, column: 9, scope: !2775)
!2915 = !DILocation(line: 186, column: 11, scope: !2775)
!2916 = !DILocation(line: 187, column: 19, scope: !2775)
!2917 = !DILocation(line: 187, column: 25, scope: !2775)
!2918 = !DILocation(line: 187, column: 15, scope: !2775)
!2919 = !DILocalVariable(name: "Ema", scope: !2718, file: !89, line: 83, type: !85)
!2920 = !DILocation(line: 188, column: 19, scope: !2775)
!2921 = !DILocation(line: 188, column: 25, scope: !2775)
!2922 = !DILocation(line: 188, column: 15, scope: !2775)
!2923 = !DILocalVariable(name: "Eme", scope: !2718, file: !89, line: 83, type: !85)
!2924 = !DILocation(line: 189, column: 19, scope: !2775)
!2925 = !DILocation(line: 189, column: 25, scope: !2775)
!2926 = !DILocation(line: 189, column: 15, scope: !2775)
!2927 = !DILocalVariable(name: "Emi", scope: !2718, file: !89, line: 83, type: !85)
!2928 = !DILocation(line: 190, column: 19, scope: !2775)
!2929 = !DILocation(line: 190, column: 25, scope: !2775)
!2930 = !DILocation(line: 190, column: 15, scope: !2775)
!2931 = !DILocalVariable(name: "Emo", scope: !2718, file: !89, line: 83, type: !85)
!2932 = !DILocation(line: 191, column: 19, scope: !2775)
!2933 = !DILocation(line: 191, column: 25, scope: !2775)
!2934 = !DILocation(line: 191, column: 15, scope: !2775)
!2935 = !DILocalVariable(name: "Emu", scope: !2718, file: !89, line: 83, type: !85)
!2936 = !DILocation(line: 193, column: 9, scope: !2775)
!2937 = !DILocation(line: 194, column: 11, scope: !2775)
!2938 = !DILocation(line: 195, column: 9, scope: !2775)
!2939 = !DILocation(line: 196, column: 11, scope: !2775)
!2940 = !DILocation(line: 197, column: 9, scope: !2775)
!2941 = !DILocation(line: 198, column: 11, scope: !2775)
!2942 = !DILocation(line: 199, column: 9, scope: !2775)
!2943 = !DILocation(line: 200, column: 11, scope: !2775)
!2944 = !DILocation(line: 201, column: 9, scope: !2775)
!2945 = !DILocation(line: 202, column: 11, scope: !2775)
!2946 = !DILocation(line: 203, column: 19, scope: !2775)
!2947 = !DILocation(line: 203, column: 25, scope: !2775)
!2948 = !DILocation(line: 203, column: 15, scope: !2775)
!2949 = !DILocalVariable(name: "Esa", scope: !2718, file: !89, line: 84, type: !85)
!2950 = !DILocation(line: 204, column: 19, scope: !2775)
!2951 = !DILocation(line: 204, column: 25, scope: !2775)
!2952 = !DILocation(line: 204, column: 15, scope: !2775)
!2953 = !DILocalVariable(name: "Ese", scope: !2718, file: !89, line: 84, type: !85)
!2954 = !DILocation(line: 205, column: 19, scope: !2775)
!2955 = !DILocation(line: 205, column: 25, scope: !2775)
!2956 = !DILocation(line: 205, column: 15, scope: !2775)
!2957 = !DILocalVariable(name: "Esi", scope: !2718, file: !89, line: 84, type: !85)
!2958 = !DILocation(line: 206, column: 19, scope: !2775)
!2959 = !DILocation(line: 206, column: 25, scope: !2775)
!2960 = !DILocation(line: 206, column: 15, scope: !2775)
!2961 = !DILocalVariable(name: "Eso", scope: !2718, file: !89, line: 84, type: !85)
!2962 = !DILocation(line: 207, column: 19, scope: !2775)
!2963 = !DILocation(line: 207, column: 25, scope: !2775)
!2964 = !DILocation(line: 207, column: 15, scope: !2775)
!2965 = !DILocalVariable(name: "Esu", scope: !2718, file: !89, line: 84, type: !85)
!2966 = !DILocation(line: 210, column: 15, scope: !2775)
!2967 = !DILocation(line: 210, column: 21, scope: !2775)
!2968 = !DILocation(line: 210, column: 27, scope: !2775)
!2969 = !DILocation(line: 210, column: 33, scope: !2775)
!2970 = !DILocation(line: 211, column: 15, scope: !2775)
!2971 = !DILocation(line: 211, column: 21, scope: !2775)
!2972 = !DILocation(line: 211, column: 27, scope: !2775)
!2973 = !DILocation(line: 211, column: 33, scope: !2775)
!2974 = !DILocation(line: 212, column: 15, scope: !2775)
!2975 = !DILocation(line: 212, column: 21, scope: !2775)
!2976 = !DILocation(line: 212, column: 27, scope: !2775)
!2977 = !DILocation(line: 212, column: 33, scope: !2775)
!2978 = !DILocation(line: 213, column: 15, scope: !2775)
!2979 = !DILocation(line: 213, column: 21, scope: !2775)
!2980 = !DILocation(line: 213, column: 27, scope: !2775)
!2981 = !DILocation(line: 213, column: 33, scope: !2775)
!2982 = !DILocation(line: 214, column: 15, scope: !2775)
!2983 = !DILocation(line: 214, column: 21, scope: !2775)
!2984 = !DILocation(line: 214, column: 27, scope: !2775)
!2985 = !DILocation(line: 214, column: 33, scope: !2775)
!2986 = !DILocation(line: 217, column: 16, scope: !2775)
!2987 = !DILocation(line: 217, column: 14, scope: !2775)
!2988 = !DILocation(line: 218, column: 16, scope: !2775)
!2989 = !DILocation(line: 218, column: 14, scope: !2775)
!2990 = !DILocation(line: 219, column: 16, scope: !2775)
!2991 = !DILocation(line: 219, column: 14, scope: !2775)
!2992 = !DILocation(line: 220, column: 16, scope: !2775)
!2993 = !DILocation(line: 220, column: 14, scope: !2775)
!2994 = !DILocation(line: 221, column: 16, scope: !2775)
!2995 = !DILocation(line: 221, column: 14, scope: !2775)
!2996 = !DILocation(line: 223, column: 9, scope: !2775)
!2997 = !DILocation(line: 225, column: 9, scope: !2775)
!2998 = !DILocation(line: 226, column: 11, scope: !2775)
!2999 = !DILocation(line: 227, column: 9, scope: !2775)
!3000 = !DILocation(line: 228, column: 11, scope: !2775)
!3001 = !DILocation(line: 229, column: 9, scope: !2775)
!3002 = !DILocation(line: 230, column: 11, scope: !2775)
!3003 = !DILocation(line: 231, column: 9, scope: !2775)
!3004 = !DILocation(line: 232, column: 11, scope: !2775)
!3005 = !DILocation(line: 233, column: 19, scope: !2775)
!3006 = !DILocation(line: 233, column: 25, scope: !2775)
!3007 = !DILocation(line: 234, column: 51, scope: !2775)
!3008 = !DILocation(line: 234, column: 22, scope: !2775)
!3009 = !DILocation(line: 234, column: 9, scope: !2775)
!3010 = !DILocation(line: 235, column: 19, scope: !2775)
!3011 = !DILocation(line: 235, column: 25, scope: !2775)
!3012 = !DILocation(line: 235, column: 15, scope: !2775)
!3013 = !DILocation(line: 236, column: 19, scope: !2775)
!3014 = !DILocation(line: 236, column: 25, scope: !2775)
!3015 = !DILocation(line: 236, column: 15, scope: !2775)
!3016 = !DILocation(line: 237, column: 19, scope: !2775)
!3017 = !DILocation(line: 237, column: 25, scope: !2775)
!3018 = !DILocation(line: 237, column: 15, scope: !2775)
!3019 = !DILocation(line: 238, column: 19, scope: !2775)
!3020 = !DILocation(line: 238, column: 25, scope: !2775)
!3021 = !DILocation(line: 238, column: 15, scope: !2775)
!3022 = !DILocation(line: 240, column: 9, scope: !2775)
!3023 = !DILocation(line: 241, column: 11, scope: !2775)
!3024 = !DILocation(line: 242, column: 9, scope: !2775)
!3025 = !DILocation(line: 243, column: 11, scope: !2775)
!3026 = !DILocation(line: 244, column: 9, scope: !2775)
!3027 = !DILocation(line: 245, column: 11, scope: !2775)
!3028 = !DILocation(line: 246, column: 9, scope: !2775)
!3029 = !DILocation(line: 247, column: 11, scope: !2775)
!3030 = !DILocation(line: 248, column: 9, scope: !2775)
!3031 = !DILocation(line: 249, column: 11, scope: !2775)
!3032 = !DILocation(line: 250, column: 19, scope: !2775)
!3033 = !DILocation(line: 250, column: 25, scope: !2775)
!3034 = !DILocation(line: 250, column: 15, scope: !2775)
!3035 = !DILocation(line: 251, column: 19, scope: !2775)
!3036 = !DILocation(line: 251, column: 25, scope: !2775)
!3037 = !DILocation(line: 251, column: 15, scope: !2775)
!3038 = !DILocation(line: 252, column: 19, scope: !2775)
!3039 = !DILocation(line: 252, column: 25, scope: !2775)
!3040 = !DILocation(line: 252, column: 15, scope: !2775)
!3041 = !DILocation(line: 253, column: 19, scope: !2775)
!3042 = !DILocation(line: 253, column: 25, scope: !2775)
!3043 = !DILocation(line: 253, column: 15, scope: !2775)
!3044 = !DILocation(line: 254, column: 19, scope: !2775)
!3045 = !DILocation(line: 254, column: 25, scope: !2775)
!3046 = !DILocation(line: 254, column: 15, scope: !2775)
!3047 = !DILocation(line: 256, column: 9, scope: !2775)
!3048 = !DILocation(line: 257, column: 11, scope: !2775)
!3049 = !DILocation(line: 258, column: 9, scope: !2775)
!3050 = !DILocation(line: 259, column: 11, scope: !2775)
!3051 = !DILocation(line: 260, column: 9, scope: !2775)
!3052 = !DILocation(line: 261, column: 11, scope: !2775)
!3053 = !DILocation(line: 262, column: 9, scope: !2775)
!3054 = !DILocation(line: 263, column: 11, scope: !2775)
!3055 = !DILocation(line: 264, column: 9, scope: !2775)
!3056 = !DILocation(line: 265, column: 11, scope: !2775)
!3057 = !DILocation(line: 266, column: 19, scope: !2775)
!3058 = !DILocation(line: 266, column: 25, scope: !2775)
!3059 = !DILocation(line: 266, column: 15, scope: !2775)
!3060 = !DILocation(line: 267, column: 19, scope: !2775)
!3061 = !DILocation(line: 267, column: 25, scope: !2775)
!3062 = !DILocation(line: 267, column: 15, scope: !2775)
!3063 = !DILocation(line: 268, column: 19, scope: !2775)
!3064 = !DILocation(line: 268, column: 25, scope: !2775)
!3065 = !DILocation(line: 268, column: 15, scope: !2775)
!3066 = !DILocation(line: 269, column: 19, scope: !2775)
!3067 = !DILocation(line: 269, column: 25, scope: !2775)
!3068 = !DILocation(line: 269, column: 15, scope: !2775)
!3069 = !DILocation(line: 270, column: 19, scope: !2775)
!3070 = !DILocation(line: 270, column: 25, scope: !2775)
!3071 = !DILocation(line: 270, column: 15, scope: !2775)
!3072 = !DILocation(line: 272, column: 9, scope: !2775)
!3073 = !DILocation(line: 273, column: 11, scope: !2775)
!3074 = !DILocation(line: 274, column: 9, scope: !2775)
!3075 = !DILocation(line: 275, column: 11, scope: !2775)
!3076 = !DILocation(line: 276, column: 9, scope: !2775)
!3077 = !DILocation(line: 277, column: 11, scope: !2775)
!3078 = !DILocation(line: 278, column: 9, scope: !2775)
!3079 = !DILocation(line: 279, column: 11, scope: !2775)
!3080 = !DILocation(line: 280, column: 9, scope: !2775)
!3081 = !DILocation(line: 281, column: 11, scope: !2775)
!3082 = !DILocation(line: 282, column: 19, scope: !2775)
!3083 = !DILocation(line: 282, column: 25, scope: !2775)
!3084 = !DILocation(line: 282, column: 15, scope: !2775)
!3085 = !DILocation(line: 283, column: 19, scope: !2775)
!3086 = !DILocation(line: 283, column: 25, scope: !2775)
!3087 = !DILocation(line: 283, column: 15, scope: !2775)
!3088 = !DILocation(line: 284, column: 19, scope: !2775)
!3089 = !DILocation(line: 284, column: 25, scope: !2775)
!3090 = !DILocation(line: 284, column: 15, scope: !2775)
!3091 = !DILocation(line: 285, column: 19, scope: !2775)
!3092 = !DILocation(line: 285, column: 25, scope: !2775)
!3093 = !DILocation(line: 285, column: 15, scope: !2775)
!3094 = !DILocation(line: 286, column: 19, scope: !2775)
!3095 = !DILocation(line: 286, column: 25, scope: !2775)
!3096 = !DILocation(line: 286, column: 15, scope: !2775)
!3097 = !DILocation(line: 288, column: 9, scope: !2775)
!3098 = !DILocation(line: 289, column: 11, scope: !2775)
!3099 = !DILocation(line: 290, column: 9, scope: !2775)
!3100 = !DILocation(line: 291, column: 11, scope: !2775)
!3101 = !DILocation(line: 292, column: 9, scope: !2775)
!3102 = !DILocation(line: 293, column: 11, scope: !2775)
!3103 = !DILocation(line: 294, column: 9, scope: !2775)
!3104 = !DILocation(line: 295, column: 11, scope: !2775)
!3105 = !DILocation(line: 296, column: 9, scope: !2775)
!3106 = !DILocation(line: 297, column: 11, scope: !2775)
!3107 = !DILocation(line: 298, column: 19, scope: !2775)
!3108 = !DILocation(line: 298, column: 25, scope: !2775)
!3109 = !DILocation(line: 298, column: 15, scope: !2775)
!3110 = !DILocation(line: 299, column: 19, scope: !2775)
!3111 = !DILocation(line: 299, column: 25, scope: !2775)
!3112 = !DILocation(line: 299, column: 15, scope: !2775)
!3113 = !DILocation(line: 300, column: 19, scope: !2775)
!3114 = !DILocation(line: 300, column: 25, scope: !2775)
!3115 = !DILocation(line: 300, column: 15, scope: !2775)
!3116 = !DILocation(line: 301, column: 19, scope: !2775)
!3117 = !DILocation(line: 301, column: 25, scope: !2775)
!3118 = !DILocation(line: 301, column: 15, scope: !2775)
!3119 = !DILocation(line: 302, column: 19, scope: !2775)
!3120 = !DILocation(line: 302, column: 25, scope: !2775)
!3121 = !DILocation(line: 302, column: 15, scope: !2775)
!3122 = !DILocation(line: 113, column: 42, scope: !2776)
!3123 = !DILocation(line: 113, column: 25, scope: !2776)
!3124 = distinct !{!3124, !2772, !3125, !152}
!3125 = !DILocation(line: 303, column: 3, scope: !2773)
!3126 = !DILocation(line: 306, column: 12, scope: !2718)
!3127 = !DILocation(line: 307, column: 12, scope: !2718)
!3128 = !DILocation(line: 308, column: 12, scope: !2718)
!3129 = !DILocation(line: 309, column: 12, scope: !2718)
!3130 = !DILocation(line: 310, column: 12, scope: !2718)
!3131 = !DILocation(line: 311, column: 12, scope: !2718)
!3132 = !DILocation(line: 312, column: 12, scope: !2718)
!3133 = !DILocation(line: 313, column: 12, scope: !2718)
!3134 = !DILocation(line: 314, column: 12, scope: !2718)
!3135 = !DILocation(line: 315, column: 12, scope: !2718)
!3136 = !DILocation(line: 316, column: 13, scope: !2718)
!3137 = !DILocation(line: 317, column: 13, scope: !2718)
!3138 = !DILocation(line: 318, column: 13, scope: !2718)
!3139 = !DILocation(line: 319, column: 13, scope: !2718)
!3140 = !DILocation(line: 320, column: 13, scope: !2718)
!3141 = !DILocation(line: 321, column: 13, scope: !2718)
!3142 = !DILocation(line: 322, column: 13, scope: !2718)
!3143 = !DILocation(line: 323, column: 13, scope: !2718)
!3144 = !DILocation(line: 324, column: 13, scope: !2718)
!3145 = !DILocation(line: 325, column: 13, scope: !2718)
!3146 = !DILocation(line: 326, column: 13, scope: !2718)
!3147 = !DILocation(line: 327, column: 13, scope: !2718)
!3148 = !DILocation(line: 328, column: 13, scope: !2718)
!3149 = !DILocation(line: 329, column: 13, scope: !2718)
!3150 = !DILocation(line: 330, column: 13, scope: !2718)
!3151 = !DILocation(line: 331, column: 1, scope: !2718)
!3152 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_finalize", scope: !89, file: !89, line: 526, type: !393, scopeLine: 526, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3153 = !DILocalVariable(name: "state", arg: 1, scope: !3152, file: !89, line: 526, type: !395)
!3154 = !DILocation(line: 0, scope: !3152)
!3155 = !DILocation(line: 527, column: 41, scope: !3152)
!3156 = !DILocation(line: 527, column: 27, scope: !3152)
!3157 = !DILocation(line: 0, scope: !439, inlinedAt: !3158)
!3158 = distinct !DILocation(line: 527, column: 3, scope: !3152)
!3159 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !3158)
!3160 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !3158)
!3161 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !3158)
!3162 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !3158)
!3163 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !3158)
!3164 = !DILocation(line: 391, column: 3, scope: !439, inlinedAt: !3158)
!3165 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !3158)
!3166 = !DILocation(line: 529, column: 29, scope: !3152)
!3167 = !DILocation(line: 530, column: 1, scope: !3152)
!3168 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_squeeze", scope: !89, file: !89, line: 543, type: !456, scopeLine: 543, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3169 = !DILocalVariable(name: "out", arg: 1, scope: !3168, file: !89, line: 543, type: !47)
!3170 = !DILocation(line: 0, scope: !3168)
!3171 = !DILocalVariable(name: "outlen", arg: 2, scope: !3168, file: !89, line: 543, type: !53)
!3172 = !DILocalVariable(name: "state", arg: 3, scope: !3168, file: !89, line: 543, type: !395)
!3173 = !DILocation(line: 546, column: 36, scope: !3168)
!3174 = !DILocation(line: 546, column: 22, scope: !3168)
!3175 = !DILocation(line: 545, column: 7, scope: !3168)
!3176 = !DILocalVariable(name: "pos", scope: !3168, file: !89, line: 544, type: !55)
!3177 = !DILocation(line: 547, column: 31, scope: !3168)
!3178 = !DILocation(line: 547, column: 29, scope: !3168)
!3179 = !DILocation(line: 548, column: 1, scope: !3168)
!3180 = distinct !DISubprogram(name: "keccak_squeeze", scope: !89, file: !89, line: 410, type: !3181, scopeLine: 411, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3181 = !DISubroutineType(types: !3182)
!3182 = !{!55, !47, !53, !402, !55, !55}
!3183 = !DILocalVariable(name: "out", arg: 1, scope: !3180, file: !89, line: 410, type: !47)
!3184 = !DILocation(line: 0, scope: !3180)
!3185 = !DILocalVariable(name: "outlen", arg: 2, scope: !3180, file: !89, line: 410, type: !53)
!3186 = !DILocalVariable(name: "s", arg: 3, scope: !3180, file: !89, line: 410, type: !402)
!3187 = !DILocalVariable(name: "pos", arg: 4, scope: !3180, file: !89, line: 411, type: !55)
!3188 = !DILocalVariable(name: "r", arg: 5, scope: !3180, file: !89, line: 411, type: !55)
!3189 = !DILocation(line: 414, column: 3, scope: !3180)
!3190 = !DILocation(line: 415, column: 13, scope: !3191)
!3191 = distinct !DILexicalBlock(scope: !3192, file: !89, line: 415, column: 9)
!3192 = distinct !DILexicalBlock(scope: !3180, file: !89, line: 414, column: 18)
!3193 = !DILocation(line: 416, column: 7, scope: !3194)
!3194 = distinct !DILexicalBlock(scope: !3191, file: !89, line: 415, column: 19)
!3195 = !DILocation(line: 418, column: 5, scope: !3194)
!3196 = !DILocalVariable(name: "i", scope: !3180, file: !89, line: 412, type: !55)
!3197 = !DILocation(line: 419, column: 10, scope: !3198)
!3198 = distinct !DILexicalBlock(scope: !3192, file: !89, line: 419, column: 5)
!3199 = !DILocation(line: 419, column: 25, scope: !3200)
!3200 = distinct !DILexicalBlock(scope: !3198, file: !89, line: 419, column: 5)
!3201 = !DILocation(line: 420, column: 20, scope: !3200)
!3202 = !DILocation(line: 420, column: 16, scope: !3200)
!3203 = !DILocation(line: 420, column: 30, scope: !3200)
!3204 = !DILocation(line: 420, column: 25, scope: !3200)
!3205 = !DILocation(line: 420, column: 11, scope: !3200)
!3206 = !DILocation(line: 420, column: 14, scope: !3200)
!3207 = !DILocation(line: 419, column: 47, scope: !3200)
!3208 = distinct !{!3208, !3209, !3210, !152}
!3209 = !DILocation(line: 419, column: 5, scope: !3198)
!3210 = !DILocation(line: 420, column: 38, scope: !3198)
!3211 = !DILocation(line: 419, scope: !3198)
!3212 = !DILocation(line: 421, column: 12, scope: !3192)
!3213 = distinct !{!3213, !3189, !3214, !152}
!3214 = !DILocation(line: 423, column: 3, scope: !3180)
!3215 = !DILocation(line: 425, column: 3, scope: !3180)
!3216 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_absorb_once", scope: !89, file: !89, line: 561, type: !414, scopeLine: 562, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3217 = !DILocalVariable(name: "state", arg: 1, scope: !3216, file: !89, line: 561, type: !395)
!3218 = !DILocation(line: 0, scope: !3216)
!3219 = !DILocalVariable(name: "in", arg: 2, scope: !3216, file: !89, line: 561, type: !314)
!3220 = !DILocalVariable(name: "inlen", arg: 3, scope: !3216, file: !89, line: 562, type: !53)
!3221 = !DILocation(line: 563, column: 3, scope: !3216)
!3222 = !DILocation(line: 564, column: 3, scope: !3216)
!3223 = !DILocation(line: 564, column: 29, scope: !3216)
!3224 = !DILocation(line: 565, column: 1, scope: !3216)
!3225 = distinct !DISubprogram(name: "keccak_absorb_once", scope: !89, file: !89, line: 441, type: !3226, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3226 = !DISubroutineType(types: !3227)
!3227 = !{null, !402, !55, !314, !53, !48}
!3228 = !DILocalVariable(name: "s", arg: 1, scope: !3225, file: !89, line: 441, type: !402)
!3229 = !DILocation(line: 0, scope: !3225)
!3230 = !DILocalVariable(name: "r", arg: 2, scope: !3225, file: !89, line: 441, type: !55)
!3231 = !DILocalVariable(name: "in", arg: 3, scope: !3225, file: !89, line: 442, type: !314)
!3232 = !DILocalVariable(name: "inlen", arg: 4, scope: !3225, file: !89, line: 442, type: !53)
!3233 = !DILocalVariable(name: "p", arg: 5, scope: !3225, file: !89, line: 442, type: !48)
!3234 = !DILocalVariable(name: "i", scope: !3225, file: !89, line: 443, type: !55)
!3235 = !DILocation(line: 446, column: 10, scope: !3236)
!3236 = distinct !DILexicalBlock(scope: !3237, file: !89, line: 445, column: 3)
!3237 = distinct !DILexicalBlock(scope: !3225, file: !89, line: 445, column: 3)
!3238 = !DILocation(line: 446, column: 5, scope: !3236)
!3239 = !DILocation(line: 448, column: 16, scope: !3225)
!3240 = !DILocation(line: 448, column: 3, scope: !3225)
!3241 = !DILocation(line: 449, column: 5, scope: !3242)
!3242 = distinct !DILexicalBlock(scope: !3243, file: !89, line: 449, column: 5)
!3243 = distinct !DILexicalBlock(scope: !3225, file: !89, line: 448, column: 22)
!3244 = !DILocation(line: 456, column: 17, scope: !3245)
!3245 = distinct !DILexicalBlock(scope: !3246, file: !89, line: 456, column: 3)
!3246 = distinct !DILexicalBlock(scope: !3225, file: !89, line: 456, column: 3)
!3247 = !DILocation(line: 456, column: 3, scope: !3246)
!3248 = !DILocation(line: 450, column: 29, scope: !3249)
!3249 = distinct !DILexicalBlock(scope: !3242, file: !89, line: 449, column: 5)
!3250 = !DILocation(line: 450, column: 25, scope: !3249)
!3251 = !DILocalVariable(name: "x", arg: 1, scope: !3252, file: !89, line: 22, type: !314)
!3252 = distinct !DISubprogram(name: "load64", scope: !89, file: !89, line: 22, type: !3253, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3253 = !DISubroutineType(types: !3254)
!3254 = !{!85, !314}
!3255 = !DILocation(line: 0, scope: !3252, inlinedAt: !3256)
!3256 = distinct !DILocation(line: 450, column: 15, scope: !3249)
!3257 = !DILocalVariable(name: "r", scope: !3252, file: !89, line: 24, type: !85)
!3258 = !DILocalVariable(name: "i", scope: !3252, file: !89, line: 23, type: !55)
!3259 = !DILocation(line: 27, column: 20, scope: !3260, inlinedAt: !3256)
!3260 = distinct !DILexicalBlock(scope: !3261, file: !89, line: 26, column: 3)
!3261 = distinct !DILexicalBlock(scope: !3252, file: !89, line: 26, column: 3)
!3262 = !DILocation(line: 27, column: 10, scope: !3260, inlinedAt: !3256)
!3263 = !DILocation(line: 27, column: 25, scope: !3260, inlinedAt: !3256)
!3264 = !DILocation(line: 27, column: 7, scope: !3260, inlinedAt: !3256)
!3265 = !DILocation(line: 450, column: 7, scope: !3249)
!3266 = !DILocation(line: 450, column: 12, scope: !3249)
!3267 = !DILocation(line: 449, column: 29, scope: !3249)
!3268 = !DILocation(line: 449, column: 19, scope: !3249)
!3269 = distinct !{!3269, !3241, !3270, !152}
!3270 = !DILocation(line: 450, column: 32, scope: !3242)
!3271 = !DILocation(line: 451, column: 8, scope: !3243)
!3272 = !DILocation(line: 452, column: 11, scope: !3243)
!3273 = !DILocation(line: 453, column: 5, scope: !3243)
!3274 = distinct !{!3274, !3240, !3275, !152}
!3275 = !DILocation(line: 454, column: 3, scope: !3225)
!3276 = !DILocation(line: 457, column: 27, scope: !3245)
!3277 = !DILocation(line: 457, column: 17, scope: !3245)
!3278 = !DILocation(line: 457, column: 38, scope: !3245)
!3279 = !DILocation(line: 457, column: 33, scope: !3245)
!3280 = !DILocation(line: 457, column: 9, scope: !3245)
!3281 = !DILocation(line: 457, column: 5, scope: !3245)
!3282 = !DILocation(line: 457, column: 14, scope: !3245)
!3283 = !DILocation(line: 456, column: 27, scope: !3245)
!3284 = distinct !{!3284, !3247, !3285, !152}
!3285 = !DILocation(line: 457, column: 46, scope: !3246)
!3286 = !DILocation(line: 459, column: 15, scope: !3225)
!3287 = !DILocation(line: 459, column: 32, scope: !3225)
!3288 = !DILocation(line: 459, column: 27, scope: !3225)
!3289 = !DILocation(line: 459, column: 7, scope: !3225)
!3290 = !DILocation(line: 459, column: 3, scope: !3225)
!3291 = !DILocation(line: 459, column: 12, scope: !3225)
!3292 = !DILocation(line: 460, column: 8, scope: !3225)
!3293 = !DILocation(line: 460, column: 13, scope: !3225)
!3294 = !DILocation(line: 460, column: 3, scope: !3225)
!3295 = !DILocation(line: 460, column: 18, scope: !3225)
!3296 = !DILocation(line: 461, column: 1, scope: !3225)
!3297 = !DILocation(line: 0, scope: !1767)
!3298 = !DILocation(line: 581, column: 3, scope: !1767)
!3299 = !DILocation(line: 582, column: 1, scope: !1767)
!3300 = distinct !DISubprogram(name: "keccak_squeezeblocks", scope: !89, file: !89, line: 477, type: !3301, scopeLine: 478, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3301 = !DISubroutineType(types: !3302)
!3302 = !{null, !47, !53, !402, !55}
!3303 = !DILocalVariable(name: "out", arg: 1, scope: !3300, file: !89, line: 477, type: !47)
!3304 = !DILocation(line: 0, scope: !3300)
!3305 = !DILocalVariable(name: "nblocks", arg: 2, scope: !3300, file: !89, line: 477, type: !53)
!3306 = !DILocalVariable(name: "s", arg: 3, scope: !3300, file: !89, line: 477, type: !402)
!3307 = !DILocalVariable(name: "r", arg: 4, scope: !3300, file: !89, line: 478, type: !55)
!3308 = !DILocation(line: 481, column: 3, scope: !3300)
!3309 = !DILocation(line: 482, column: 5, scope: !3310)
!3310 = distinct !DILexicalBlock(scope: !3300, file: !89, line: 481, column: 19)
!3311 = !DILocalVariable(name: "i", scope: !3300, file: !89, line: 479, type: !55)
!3312 = !DILocation(line: 483, column: 5, scope: !3313)
!3313 = distinct !DILexicalBlock(scope: !3310, file: !89, line: 483, column: 5)
!3314 = !DILocation(line: 484, column: 23, scope: !3315)
!3315 = distinct !DILexicalBlock(scope: !3313, file: !89, line: 483, column: 5)
!3316 = !DILocation(line: 484, column: 19, scope: !3315)
!3317 = !DILocation(line: 484, column: 28, scope: !3315)
!3318 = !DILocation(line: 484, column: 7, scope: !3315)
!3319 = !DILocation(line: 483, column: 29, scope: !3315)
!3320 = !DILocation(line: 483, column: 19, scope: !3315)
!3321 = distinct !{!3321, !3312, !3322, !152}
!3322 = !DILocation(line: 484, column: 32, scope: !3313)
!3323 = !DILocation(line: 485, column: 9, scope: !3310)
!3324 = !DILocation(line: 486, column: 13, scope: !3310)
!3325 = distinct !{!3325, !3308, !3326, !152}
!3326 = !DILocation(line: 487, column: 3, scope: !3300)
!3327 = !DILocation(line: 488, column: 1, scope: !3300)
!3328 = distinct !DISubprogram(name: "store64", scope: !89, file: !89, line: 41, type: !3329, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3329 = !DISubroutineType(types: !3330)
!3330 = !{null, !47, !85}
!3331 = !DILocalVariable(name: "x", arg: 1, scope: !3328, file: !89, line: 41, type: !47)
!3332 = !DILocation(line: 0, scope: !3328)
!3333 = !DILocalVariable(name: "u", arg: 2, scope: !3328, file: !89, line: 41, type: !85)
!3334 = !DILocalVariable(name: "i", scope: !3328, file: !89, line: 42, type: !55)
!3335 = !DILocation(line: 45, column: 12, scope: !3336)
!3336 = distinct !DILexicalBlock(scope: !3337, file: !89, line: 44, column: 3)
!3337 = distinct !DILexicalBlock(scope: !3328, file: !89, line: 44, column: 3)
!3338 = !DILocation(line: 45, column: 10, scope: !3336)
!3339 = !DILocation(line: 45, column: 14, scope: !3336)
!3340 = !DILocation(line: 45, column: 5, scope: !3336)
!3341 = !DILocation(line: 46, column: 1, scope: !3328)
!3342 = !DILocation(line: 0, scope: !392)
!3343 = !DILocation(line: 592, column: 3, scope: !392)
!3344 = !DILocation(line: 593, column: 3, scope: !392)
!3345 = !DILocation(line: 593, column: 29, scope: !392)
!3346 = !DILocation(line: 594, column: 1, scope: !392)
!3347 = !DILocation(line: 0, scope: !413)
!3348 = !DILocation(line: 608, column: 43, scope: !413)
!3349 = !DILocation(line: 608, column: 29, scope: !413)
!3350 = !DILocation(line: 608, column: 7, scope: !413)
!3351 = !DILocation(line: 610, column: 31, scope: !413)
!3352 = !DILocation(line: 610, column: 29, scope: !413)
!3353 = !DILocation(line: 611, column: 1, scope: !413)
!3354 = !DILocation(line: 0, scope: !435)
!3355 = !DILocation(line: 621, column: 41, scope: !435)
!3356 = !DILocation(line: 621, column: 27, scope: !435)
!3357 = !DILocation(line: 0, scope: !439, inlinedAt: !3358)
!3358 = distinct !DILocation(line: 621, column: 3, scope: !435)
!3359 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !3358)
!3360 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !3358)
!3361 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !3358)
!3362 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !3358)
!3363 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !3358)
!3364 = !DILocation(line: 391, column: 3, scope: !439, inlinedAt: !3358)
!3365 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !3358)
!3366 = !DILocation(line: 623, column: 29, scope: !435)
!3367 = !DILocation(line: 624, column: 1, scope: !435)
!3368 = !DILocation(line: 0, scope: !455)
!3369 = !DILocation(line: 640, column: 36, scope: !455)
!3370 = !DILocation(line: 640, column: 22, scope: !455)
!3371 = !DILocation(line: 639, column: 7, scope: !455)
!3372 = !DILocation(line: 641, column: 31, scope: !455)
!3373 = !DILocation(line: 641, column: 29, scope: !455)
!3374 = !DILocation(line: 642, column: 1, scope: !455)
!3375 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_absorb_once", scope: !89, file: !89, line: 655, type: !414, scopeLine: 656, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3376 = !DILocalVariable(name: "state", arg: 1, scope: !3375, file: !89, line: 655, type: !395)
!3377 = !DILocation(line: 0, scope: !3375)
!3378 = !DILocalVariable(name: "in", arg: 2, scope: !3375, file: !89, line: 655, type: !314)
!3379 = !DILocalVariable(name: "inlen", arg: 3, scope: !3375, file: !89, line: 656, type: !53)
!3380 = !DILocation(line: 657, column: 3, scope: !3375)
!3381 = !DILocation(line: 658, column: 3, scope: !3375)
!3382 = !DILocation(line: 658, column: 29, scope: !3375)
!3383 = !DILocation(line: 659, column: 1, scope: !3375)
!3384 = !DILocation(line: 0, scope: !1852)
!3385 = !DILocation(line: 675, column: 3, scope: !1852)
!3386 = !DILocation(line: 676, column: 1, scope: !1852)
!3387 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128", scope: !89, file: !89, line: 688, type: !3388, scopeLine: 688, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3388 = !DISubroutineType(types: !3389)
!3389 = !{null, !47, !53, !314, !53}
!3390 = !DILocalVariable(name: "out", arg: 1, scope: !3387, file: !89, line: 688, type: !47)
!3391 = !DILocation(line: 0, scope: !3387)
!3392 = !DILocalVariable(name: "outlen", arg: 2, scope: !3387, file: !89, line: 688, type: !53)
!3393 = !DILocalVariable(name: "in", arg: 3, scope: !3387, file: !89, line: 688, type: !314)
!3394 = !DILocalVariable(name: "inlen", arg: 4, scope: !3387, file: !89, line: 688, type: !53)
!3395 = !DILocalVariable(name: "state", scope: !3387, file: !89, line: 690, type: !375)
!3396 = !DILocation(line: 690, column: 16, scope: !3387)
!3397 = !DILocation(line: 0, scope: !3216, inlinedAt: !3398)
!3398 = distinct !DILocation(line: 692, column: 3, scope: !3387)
!3399 = !DILocation(line: 563, column: 3, scope: !3216, inlinedAt: !3398)
!3400 = !DILocation(line: 564, column: 3, scope: !3216, inlinedAt: !3398)
!3401 = !DILocation(line: 564, column: 29, scope: !3216, inlinedAt: !3398)
!3402 = !DILocation(line: 693, column: 20, scope: !3387)
!3403 = !DILocalVariable(name: "nblocks", scope: !3387, file: !89, line: 689, type: !53)
!3404 = !DILocation(line: 0, scope: !1767, inlinedAt: !3405)
!3405 = distinct !DILocation(line: 694, column: 3, scope: !3387)
!3406 = !DILocation(line: 581, column: 3, scope: !1767, inlinedAt: !3405)
!3407 = !DILocation(line: 695, column: 21, scope: !3387)
!3408 = !DILocation(line: 695, column: 10, scope: !3387)
!3409 = !DILocation(line: 696, column: 7, scope: !3387)
!3410 = !DILocation(line: 0, scope: !3168, inlinedAt: !3411)
!3411 = distinct !DILocation(line: 697, column: 3, scope: !3387)
!3412 = !DILocation(line: 546, column: 36, scope: !3168, inlinedAt: !3411)
!3413 = !DILocation(line: 546, column: 22, scope: !3168, inlinedAt: !3411)
!3414 = !DILocation(line: 545, column: 7, scope: !3168, inlinedAt: !3411)
!3415 = !DILocation(line: 698, column: 1, scope: !3387)
!3416 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256", scope: !89, file: !89, line: 710, type: !3388, scopeLine: 710, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3417 = !DILocalVariable(name: "out", arg: 1, scope: !3416, file: !89, line: 710, type: !47)
!3418 = !DILocation(line: 0, scope: !3416)
!3419 = !DILocalVariable(name: "outlen", arg: 2, scope: !3416, file: !89, line: 710, type: !53)
!3420 = !DILocalVariable(name: "in", arg: 3, scope: !3416, file: !89, line: 710, type: !314)
!3421 = !DILocalVariable(name: "inlen", arg: 4, scope: !3416, file: !89, line: 710, type: !53)
!3422 = !DILocalVariable(name: "state", scope: !3416, file: !89, line: 712, type: !375)
!3423 = !DILocation(line: 712, column: 16, scope: !3416)
!3424 = !DILocation(line: 0, scope: !3375, inlinedAt: !3425)
!3425 = distinct !DILocation(line: 714, column: 3, scope: !3416)
!3426 = !DILocation(line: 657, column: 3, scope: !3375, inlinedAt: !3425)
!3427 = !DILocation(line: 658, column: 3, scope: !3375, inlinedAt: !3425)
!3428 = !DILocation(line: 658, column: 29, scope: !3375, inlinedAt: !3425)
!3429 = !DILocation(line: 715, column: 20, scope: !3416)
!3430 = !DILocalVariable(name: "nblocks", scope: !3416, file: !89, line: 711, type: !53)
!3431 = !DILocation(line: 0, scope: !1852, inlinedAt: !3432)
!3432 = distinct !DILocation(line: 716, column: 3, scope: !3416)
!3433 = !DILocation(line: 675, column: 3, scope: !1852, inlinedAt: !3432)
!3434 = !DILocation(line: 717, column: 21, scope: !3416)
!3435 = !DILocation(line: 717, column: 10, scope: !3416)
!3436 = !DILocation(line: 718, column: 7, scope: !3416)
!3437 = !DILocation(line: 0, scope: !455, inlinedAt: !3438)
!3438 = distinct !DILocation(line: 719, column: 3, scope: !3416)
!3439 = !DILocation(line: 640, column: 36, scope: !455, inlinedAt: !3438)
!3440 = !DILocation(line: 640, column: 22, scope: !455, inlinedAt: !3438)
!3441 = !DILocation(line: 639, column: 7, scope: !455, inlinedAt: !3438)
!3442 = !DILocation(line: 720, column: 1, scope: !3416)
!3443 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_sha3_256", scope: !89, file: !89, line: 731, type: !3444, scopeLine: 731, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3444 = !DISubroutineType(types: !3445)
!3445 = !{null, !47, !314, !53}
!3446 = !DILocalVariable(name: "h", arg: 1, scope: !3443, file: !89, line: 731, type: !47)
!3447 = !DILocation(line: 0, scope: !3443)
!3448 = !DILocalVariable(name: "in", arg: 2, scope: !3443, file: !89, line: 731, type: !314)
!3449 = !DILocalVariable(name: "inlen", arg: 3, scope: !3443, file: !89, line: 731, type: !53)
!3450 = !DILocalVariable(name: "s", scope: !3443, file: !89, line: 733, type: !3451)
!3451 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 1600, elements: !3452)
!3452 = !{!3453}
!3453 = !DISubrange(count: 25)
!3454 = !DILocation(line: 733, column: 12, scope: !3443)
!3455 = !DILocation(line: 735, column: 3, scope: !3443)
!3456 = !DILocation(line: 736, column: 3, scope: !3443)
!3457 = !DILocalVariable(name: "i", scope: !3443, file: !89, line: 732, type: !55)
!3458 = !DILocation(line: 738, column: 24, scope: !3459)
!3459 = distinct !DILexicalBlock(scope: !3460, file: !89, line: 737, column: 3)
!3460 = distinct !DILexicalBlock(scope: !3443, file: !89, line: 737, column: 3)
!3461 = !DILocation(line: 738, column: 5, scope: !3459)
!3462 = !DILocation(line: 738, column: 15, scope: !3459)
!3463 = !DILocation(line: 739, column: 1, scope: !3443)
!3464 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_sha3_512", scope: !89, file: !89, line: 750, type: !3444, scopeLine: 750, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3465 = !DILocalVariable(name: "h", arg: 1, scope: !3464, file: !89, line: 750, type: !47)
!3466 = !DILocation(line: 0, scope: !3464)
!3467 = !DILocalVariable(name: "in", arg: 2, scope: !3464, file: !89, line: 750, type: !314)
!3468 = !DILocalVariable(name: "inlen", arg: 3, scope: !3464, file: !89, line: 750, type: !53)
!3469 = !DILocalVariable(name: "s", scope: !3464, file: !89, line: 752, type: !3451)
!3470 = !DILocation(line: 752, column: 12, scope: !3464)
!3471 = !DILocation(line: 754, column: 3, scope: !3464)
!3472 = !DILocation(line: 755, column: 3, scope: !3464)
!3473 = !DILocalVariable(name: "i", scope: !3464, file: !89, line: 751, type: !55)
!3474 = !DILocation(line: 757, column: 24, scope: !3475)
!3475 = distinct !DILexicalBlock(scope: !3476, file: !89, line: 756, column: 3)
!3476 = distinct !DILexicalBlock(scope: !3464, file: !89, line: 756, column: 3)
!3477 = !DILocation(line: 757, column: 5, scope: !3475)
!3478 = !DILocation(line: 757, column: 15, scope: !3475)
!3479 = !DILocation(line: 758, column: 1, scope: !3464)
!3480 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_dilithium_shake128_stream_init", scope: !3481, file: !3481, line: 6, type: !3482, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !107, retainedNodes: !64)
!3481 = !DIFile(filename: "../../../ref/symmetric-shake.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!3482 = !DISubroutineType(types: !3483)
!3483 = !{null, !395, !314, !351}
!3484 = !DILocalVariable(name: "state", arg: 1, scope: !3480, file: !3481, line: 6, type: !395)
!3485 = !DILocation(line: 0, scope: !3480)
!3486 = !DILocalVariable(name: "seed", arg: 2, scope: !3480, file: !3481, line: 6, type: !314)
!3487 = !DILocalVariable(name: "nonce", arg: 3, scope: !3480, file: !3481, line: 6, type: !351)
!3488 = !DILocalVariable(name: "t", scope: !3480, file: !3481, line: 8, type: !3489)
!3489 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 16, elements: !3490)
!3490 = !{!3491}
!3491 = !DISubrange(count: 2)
!3492 = !DILocation(line: 8, column: 11, scope: !3480)
!3493 = !DILocation(line: 9, column: 10, scope: !3480)
!3494 = !DILocation(line: 9, column: 8, scope: !3480)
!3495 = !DILocation(line: 10, column: 16, scope: !3480)
!3496 = !DILocation(line: 10, column: 10, scope: !3480)
!3497 = !DILocation(line: 10, column: 3, scope: !3480)
!3498 = !DILocation(line: 10, column: 8, scope: !3480)
!3499 = !DILocation(line: 0, scope: !2644, inlinedAt: !3500)
!3500 = distinct !DILocation(line: 12, column: 3, scope: !3480)
!3501 = !DILocation(line: 498, column: 3, scope: !2644, inlinedAt: !3500)
!3502 = !DILocation(line: 499, column: 3, scope: !2644, inlinedAt: !3500)
!3503 = !DILocation(line: 499, column: 29, scope: !2644, inlinedAt: !3500)
!3504 = !DILocation(line: 0, scope: !2655, inlinedAt: !3505)
!3505 = distinct !DILocation(line: 13, column: 3, scope: !3480)
!3506 = !DILocation(line: 514, column: 7, scope: !2655, inlinedAt: !3505)
!3507 = !DILocation(line: 516, column: 31, scope: !2655, inlinedAt: !3505)
!3508 = !DILocation(line: 516, column: 29, scope: !2655, inlinedAt: !3505)
!3509 = !DILocation(line: 0, scope: !2655, inlinedAt: !3510)
!3510 = distinct !DILocation(line: 14, column: 3, scope: !3480)
!3511 = !DILocation(line: 514, column: 7, scope: !2655, inlinedAt: !3510)
!3512 = !DILocation(line: 516, column: 31, scope: !2655, inlinedAt: !3510)
!3513 = !DILocation(line: 516, column: 29, scope: !2655, inlinedAt: !3510)
!3514 = !DILocation(line: 0, scope: !3152, inlinedAt: !3515)
!3515 = distinct !DILocation(line: 15, column: 3, scope: !3480)
!3516 = !DILocation(line: 0, scope: !439, inlinedAt: !3517)
!3517 = distinct !DILocation(line: 527, column: 3, scope: !3152, inlinedAt: !3515)
!3518 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !3517)
!3519 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !3517)
!3520 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !3517)
!3521 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !3517)
!3522 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !3517)
!3523 = !DILocation(line: 391, column: 3, scope: !439, inlinedAt: !3517)
!3524 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !3517)
!3525 = !DILocation(line: 529, column: 29, scope: !3152, inlinedAt: !3515)
!3526 = !DILocation(line: 16, column: 1, scope: !3480)
!3527 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_dilithium_shake256_stream_init", scope: !3481, file: !3481, line: 18, type: !3482, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !107, retainedNodes: !64)
!3528 = !DILocalVariable(name: "state", arg: 1, scope: !3527, file: !3481, line: 18, type: !395)
!3529 = !DILocation(line: 0, scope: !3527)
!3530 = !DILocalVariable(name: "seed", arg: 2, scope: !3527, file: !3481, line: 18, type: !314)
!3531 = !DILocalVariable(name: "nonce", arg: 3, scope: !3527, file: !3481, line: 18, type: !351)
!3532 = !DILocalVariable(name: "t", scope: !3527, file: !3481, line: 20, type: !3489)
!3533 = !DILocation(line: 20, column: 11, scope: !3527)
!3534 = !DILocation(line: 21, column: 10, scope: !3527)
!3535 = !DILocation(line: 21, column: 8, scope: !3527)
!3536 = !DILocation(line: 22, column: 16, scope: !3527)
!3537 = !DILocation(line: 22, column: 10, scope: !3527)
!3538 = !DILocation(line: 22, column: 3, scope: !3527)
!3539 = !DILocation(line: 22, column: 8, scope: !3527)
!3540 = !DILocation(line: 0, scope: !392, inlinedAt: !3541)
!3541 = distinct !DILocation(line: 24, column: 3, scope: !3527)
!3542 = !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !3541)
!3543 = !DILocation(line: 593, column: 3, scope: !392, inlinedAt: !3541)
!3544 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !3541)
!3545 = !DILocation(line: 0, scope: !413, inlinedAt: !3546)
!3546 = distinct !DILocation(line: 25, column: 3, scope: !3527)
!3547 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !3546)
!3548 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !3546)
!3549 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !3546)
!3550 = !DILocation(line: 0, scope: !413, inlinedAt: !3551)
!3551 = distinct !DILocation(line: 26, column: 3, scope: !3527)
!3552 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !3551)
!3553 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !3551)
!3554 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !3551)
!3555 = !DILocation(line: 0, scope: !435, inlinedAt: !3556)
!3556 = distinct !DILocation(line: 27, column: 3, scope: !3527)
!3557 = !DILocation(line: 0, scope: !439, inlinedAt: !3558)
!3558 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !3556)
!3559 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !3558)
!3560 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !3558)
!3561 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !3558)
!3562 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !3558)
!3563 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !3558)
!3564 = !DILocation(line: 391, column: 3, scope: !439, inlinedAt: !3558)
!3565 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !3558)
!3566 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !3556)
!3567 = !DILocation(line: 28, column: 1, scope: !3527)
!3568 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_pack_pk", scope: !3569, file: !3569, line: 15, type: !3570, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3569 = !DIFile(filename: "../../../ref/packing.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!3570 = !DISubroutineType(types: !3571)
!3571 = !{null, !47, !314, !1247}
!3572 = !DILocalVariable(name: "pk", arg: 1, scope: !3568, file: !3569, line: 15, type: !47)
!3573 = !DILocation(line: 0, scope: !3568)
!3574 = !DILocalVariable(name: "rho", arg: 2, scope: !3568, file: !3569, line: 15, type: !314)
!3575 = !DILocalVariable(name: "t1", arg: 3, scope: !3568, file: !3569, line: 16, type: !1247)
!3576 = !DILocalVariable(name: "i", scope: !3568, file: !3569, line: 17, type: !55)
!3577 = !DILocation(line: 20, column: 13, scope: !3578)
!3578 = distinct !DILexicalBlock(scope: !3579, file: !3569, line: 19, column: 3)
!3579 = distinct !DILexicalBlock(scope: !3568, file: !3569, line: 19, column: 3)
!3580 = !DILocation(line: 20, column: 11, scope: !3578)
!3581 = !DILocation(line: 20, column: 5, scope: !3578)
!3582 = !DILocation(line: 21, column: 6, scope: !3568)
!3583 = !DILocation(line: 24, column: 5, scope: !3584)
!3584 = distinct !DILexicalBlock(scope: !3585, file: !3569, line: 23, column: 3)
!3585 = distinct !DILexicalBlock(scope: !3568, file: !3569, line: 23, column: 3)
!3586 = !DILocation(line: 24, column: 20, scope: !3584)
!3587 = !DILocation(line: 24, column: 47, scope: !3584)
!3588 = !DILocation(line: 25, column: 1, scope: !3568)
!3589 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_unpack_pk", scope: !3569, file: !3569, line: 36, type: !3590, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3590 = !DISubroutineType(types: !3591)
!3591 = !{null, !47, !907, !314}
!3592 = !DILocalVariable(name: "rho", arg: 1, scope: !3589, file: !3569, line: 36, type: !47)
!3593 = !DILocation(line: 0, scope: !3589)
!3594 = !DILocalVariable(name: "t1", arg: 2, scope: !3589, file: !3569, line: 36, type: !907)
!3595 = !DILocalVariable(name: "pk", arg: 3, scope: !3589, file: !3569, line: 37, type: !314)
!3596 = !DILocalVariable(name: "i", scope: !3589, file: !3569, line: 38, type: !55)
!3597 = !DILocation(line: 41, column: 14, scope: !3598)
!3598 = distinct !DILexicalBlock(scope: !3599, file: !3569, line: 40, column: 3)
!3599 = distinct !DILexicalBlock(scope: !3589, file: !3569, line: 40, column: 3)
!3600 = !DILocation(line: 41, column: 12, scope: !3598)
!3601 = !DILocation(line: 41, column: 5, scope: !3598)
!3602 = !DILocation(line: 42, column: 6, scope: !3589)
!3603 = !DILocation(line: 45, column: 5, scope: !3604)
!3604 = distinct !DILexicalBlock(scope: !3605, file: !3569, line: 44, column: 3)
!3605 = distinct !DILexicalBlock(scope: !3589, file: !3569, line: 44, column: 3)
!3606 = !DILocation(line: 45, column: 20, scope: !3604)
!3607 = !DILocation(line: 45, column: 33, scope: !3604)
!3608 = !DILocation(line: 46, column: 1, scope: !3589)
!3609 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_pack_sk", scope: !3569, file: !3569, line: 61, type: !3610, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3610 = !DISubroutineType(types: !3611)
!3611 = !{null, !47, !314, !314, !314, !1247, !908, !1247}
!3612 = !DILocalVariable(name: "sk", arg: 1, scope: !3609, file: !3569, line: 61, type: !47)
!3613 = !DILocation(line: 0, scope: !3609)
!3614 = !DILocalVariable(name: "rho", arg: 2, scope: !3609, file: !3569, line: 61, type: !314)
!3615 = !DILocalVariable(name: "tr", arg: 3, scope: !3609, file: !3569, line: 62, type: !314)
!3616 = !DILocalVariable(name: "key", arg: 4, scope: !3609, file: !3569, line: 62, type: !314)
!3617 = !DILocalVariable(name: "t0", arg: 5, scope: !3609, file: !3569, line: 63, type: !1247)
!3618 = !DILocalVariable(name: "s1", arg: 6, scope: !3609, file: !3569, line: 63, type: !908)
!3619 = !DILocalVariable(name: "s2", arg: 7, scope: !3609, file: !3569, line: 63, type: !1247)
!3620 = !DILocalVariable(name: "i", scope: !3609, file: !3569, line: 64, type: !55)
!3621 = !DILocation(line: 67, column: 13, scope: !3622)
!3622 = distinct !DILexicalBlock(scope: !3623, file: !3569, line: 66, column: 3)
!3623 = distinct !DILexicalBlock(scope: !3609, file: !3569, line: 66, column: 3)
!3624 = !DILocation(line: 67, column: 11, scope: !3622)
!3625 = !DILocation(line: 67, column: 5, scope: !3622)
!3626 = !DILocation(line: 68, column: 6, scope: !3609)
!3627 = !DILocation(line: 71, column: 13, scope: !3628)
!3628 = distinct !DILexicalBlock(scope: !3629, file: !3569, line: 70, column: 3)
!3629 = distinct !DILexicalBlock(scope: !3609, file: !3569, line: 70, column: 3)
!3630 = !DILocation(line: 71, column: 11, scope: !3628)
!3631 = !DILocation(line: 71, column: 5, scope: !3628)
!3632 = !DILocation(line: 72, column: 6, scope: !3609)
!3633 = !DILocation(line: 74, column: 3, scope: !3634)
!3634 = distinct !DILexicalBlock(scope: !3609, file: !3569, line: 74, column: 3)
!3635 = !DILocation(line: 75, column: 13, scope: !3636)
!3636 = distinct !DILexicalBlock(scope: !3634, file: !3569, line: 74, column: 3)
!3637 = !DILocation(line: 75, column: 11, scope: !3636)
!3638 = !DILocation(line: 75, column: 5, scope: !3636)
!3639 = !DILocation(line: 76, column: 6, scope: !3609)
!3640 = !DILocation(line: 74, column: 28, scope: !3636)
!3641 = !DILocation(line: 74, column: 17, scope: !3636)
!3642 = distinct !{!3642, !3633, !3643, !152, !623}
!3643 = !DILocation(line: 75, column: 17, scope: !3634)
!3644 = !DILocation(line: 0, scope: !2059, inlinedAt: !3645)
!3645 = distinct !DILocation(line: 79, column: 5, scope: !3646)
!3646 = distinct !DILexicalBlock(scope: !3647, file: !3569, line: 78, column: 3)
!3647 = distinct !DILexicalBlock(scope: !3609, file: !3569, line: 78, column: 3)
!3648 = !DILocation(line: 544, column: 3, scope: !2065, inlinedAt: !3645)
!3649 = !DILocation(line: 545, column: 25, scope: !2067, inlinedAt: !3645)
!3650 = !DILocation(line: 545, column: 18, scope: !2067, inlinedAt: !3645)
!3651 = !DILocation(line: 545, column: 12, scope: !2067, inlinedAt: !3645)
!3652 = !DILocation(line: 546, column: 29, scope: !2067, inlinedAt: !3645)
!3653 = !DILocation(line: 546, column: 18, scope: !2067, inlinedAt: !3645)
!3654 = !DILocation(line: 547, column: 25, scope: !2067, inlinedAt: !3645)
!3655 = !DILocation(line: 547, column: 17, scope: !2067, inlinedAt: !3645)
!3656 = !DILocation(line: 547, column: 12, scope: !2067, inlinedAt: !3645)
!3657 = !DILocation(line: 547, column: 5, scope: !2067, inlinedAt: !3645)
!3658 = !DILocation(line: 547, column: 10, scope: !2067, inlinedAt: !3645)
!3659 = !DILocation(line: 544, column: 26, scope: !2068, inlinedAt: !3645)
!3660 = !DILocation(line: 544, column: 17, scope: !2068, inlinedAt: !3645)
!3661 = distinct !{!3661, !3648, !3662, !152}
!3662 = !DILocation(line: 548, column: 3, scope: !2065, inlinedAt: !3645)
!3663 = !DILocation(line: 79, column: 21, scope: !3646)
!3664 = !DILocation(line: 80, column: 6, scope: !3609)
!3665 = !DILocation(line: 0, scope: !2059, inlinedAt: !3666)
!3666 = distinct !DILocation(line: 83, column: 5, scope: !3667)
!3667 = distinct !DILexicalBlock(scope: !3668, file: !3569, line: 82, column: 3)
!3668 = distinct !DILexicalBlock(scope: !3609, file: !3569, line: 82, column: 3)
!3669 = !DILocation(line: 544, column: 3, scope: !2065, inlinedAt: !3666)
!3670 = !DILocation(line: 545, column: 25, scope: !2067, inlinedAt: !3666)
!3671 = !DILocation(line: 545, column: 18, scope: !2067, inlinedAt: !3666)
!3672 = !DILocation(line: 545, column: 12, scope: !2067, inlinedAt: !3666)
!3673 = !DILocation(line: 546, column: 29, scope: !2067, inlinedAt: !3666)
!3674 = !DILocation(line: 546, column: 18, scope: !2067, inlinedAt: !3666)
!3675 = !DILocation(line: 547, column: 25, scope: !2067, inlinedAt: !3666)
!3676 = !DILocation(line: 547, column: 17, scope: !2067, inlinedAt: !3666)
!3677 = !DILocation(line: 547, column: 12, scope: !2067, inlinedAt: !3666)
!3678 = !DILocation(line: 547, column: 5, scope: !2067, inlinedAt: !3666)
!3679 = !DILocation(line: 547, column: 10, scope: !2067, inlinedAt: !3666)
!3680 = !DILocation(line: 544, column: 26, scope: !2068, inlinedAt: !3666)
!3681 = !DILocation(line: 544, column: 17, scope: !2068, inlinedAt: !3666)
!3682 = distinct !{!3682, !3669, !3683, !152}
!3683 = !DILocation(line: 548, column: 3, scope: !2065, inlinedAt: !3666)
!3684 = !DILocation(line: 83, column: 21, scope: !3667)
!3685 = !DILocation(line: 84, column: 6, scope: !3609)
!3686 = !DILocation(line: 87, column: 5, scope: !3687)
!3687 = distinct !DILexicalBlock(scope: !3688, file: !3569, line: 86, column: 3)
!3688 = distinct !DILexicalBlock(scope: !3609, file: !3569, line: 86, column: 3)
!3689 = !DILocation(line: 87, column: 20, scope: !3687)
!3690 = !DILocation(line: 87, column: 47, scope: !3687)
!3691 = !DILocation(line: 88, column: 1, scope: !3609)
!3692 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_unpack_sk", scope: !3569, file: !3569, line: 103, type: !3693, scopeLine: 105, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3693 = !DISubroutineType(types: !3694)
!3694 = !{null, !47, !47, !47, !907, !885, !907, !314}
!3695 = !DILocalVariable(name: "rho", arg: 1, scope: !3692, file: !3569, line: 103, type: !47)
!3696 = !DILocation(line: 0, scope: !3692)
!3697 = !DILocalVariable(name: "tr", arg: 2, scope: !3692, file: !3569, line: 103, type: !47)
!3698 = !DILocalVariable(name: "key", arg: 3, scope: !3692, file: !3569, line: 104, type: !47)
!3699 = !DILocalVariable(name: "t0", arg: 4, scope: !3692, file: !3569, line: 104, type: !907)
!3700 = !DILocalVariable(name: "s1", arg: 5, scope: !3692, file: !3569, line: 104, type: !885)
!3701 = !DILocalVariable(name: "s2", arg: 6, scope: !3692, file: !3569, line: 104, type: !907)
!3702 = !DILocalVariable(name: "sk", arg: 7, scope: !3692, file: !3569, line: 105, type: !314)
!3703 = !DILocalVariable(name: "i", scope: !3692, file: !3569, line: 106, type: !55)
!3704 = !DILocation(line: 109, column: 14, scope: !3705)
!3705 = distinct !DILexicalBlock(scope: !3706, file: !3569, line: 108, column: 3)
!3706 = distinct !DILexicalBlock(scope: !3692, file: !3569, line: 108, column: 3)
!3707 = !DILocation(line: 109, column: 12, scope: !3705)
!3708 = !DILocation(line: 109, column: 5, scope: !3705)
!3709 = !DILocation(line: 110, column: 6, scope: !3692)
!3710 = !DILocation(line: 113, column: 14, scope: !3711)
!3711 = distinct !DILexicalBlock(scope: !3712, file: !3569, line: 112, column: 3)
!3712 = distinct !DILexicalBlock(scope: !3692, file: !3569, line: 112, column: 3)
!3713 = !DILocation(line: 113, column: 12, scope: !3711)
!3714 = !DILocation(line: 113, column: 5, scope: !3711)
!3715 = !DILocation(line: 114, column: 6, scope: !3692)
!3716 = !DILocation(line: 116, column: 3, scope: !3717)
!3717 = distinct !DILexicalBlock(scope: !3692, file: !3569, line: 116, column: 3)
!3718 = !DILocation(line: 117, column: 13, scope: !3719)
!3719 = distinct !DILexicalBlock(scope: !3717, file: !3569, line: 116, column: 3)
!3720 = !DILocation(line: 117, column: 11, scope: !3719)
!3721 = !DILocation(line: 117, column: 5, scope: !3719)
!3722 = !DILocation(line: 118, column: 6, scope: !3692)
!3723 = !DILocation(line: 116, column: 28, scope: !3719)
!3724 = !DILocation(line: 116, column: 17, scope: !3719)
!3725 = distinct !{!3725, !3716, !3726, !152, !623}
!3726 = !DILocation(line: 117, column: 17, scope: !3717)
!3727 = !DILocation(line: 121, column: 5, scope: !3728)
!3728 = distinct !DILexicalBlock(scope: !3729, file: !3569, line: 120, column: 3)
!3729 = distinct !DILexicalBlock(scope: !3692, file: !3569, line: 120, column: 3)
!3730 = !DILocation(line: 121, column: 21, scope: !3728)
!3731 = !DILocation(line: 121, column: 34, scope: !3728)
!3732 = !DILocation(line: 122, column: 6, scope: !3692)
!3733 = !DILocation(line: 125, column: 5, scope: !3734)
!3734 = distinct !DILexicalBlock(scope: !3735, file: !3569, line: 124, column: 3)
!3735 = distinct !DILexicalBlock(scope: !3692, file: !3569, line: 124, column: 3)
!3736 = !DILocation(line: 125, column: 21, scope: !3734)
!3737 = !DILocation(line: 125, column: 34, scope: !3734)
!3738 = !DILocation(line: 126, column: 6, scope: !3692)
!3739 = !DILocation(line: 129, column: 5, scope: !3740)
!3740 = distinct !DILexicalBlock(scope: !3741, file: !3569, line: 128, column: 3)
!3741 = distinct !DILexicalBlock(scope: !3692, file: !3569, line: 128, column: 3)
!3742 = !DILocation(line: 129, column: 20, scope: !3740)
!3743 = !DILocation(line: 129, column: 33, scope: !3740)
!3744 = !DILocation(line: 130, column: 1, scope: !3692)
!3745 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_pack_sig", scope: !3569, file: !3569, line: 142, type: !3746, scopeLine: 143, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3746 = !DISubroutineType(types: !3747)
!3747 = !{null, !47, !314, !908, !1247}
!3748 = !DILocalVariable(name: "sig", arg: 1, scope: !3745, file: !3569, line: 142, type: !47)
!3749 = !DILocation(line: 0, scope: !3745)
!3750 = !DILocalVariable(name: "c", arg: 2, scope: !3745, file: !3569, line: 142, type: !314)
!3751 = !DILocalVariable(name: "z", arg: 3, scope: !3745, file: !3569, line: 143, type: !908)
!3752 = !DILocalVariable(name: "h", arg: 4, scope: !3745, file: !3569, line: 143, type: !1247)
!3753 = !DILocalVariable(name: "i", scope: !3745, file: !3569, line: 144, type: !55)
!3754 = !DILocation(line: 147, column: 14, scope: !3755)
!3755 = distinct !DILexicalBlock(scope: !3756, file: !3569, line: 146, column: 3)
!3756 = distinct !DILexicalBlock(scope: !3745, file: !3569, line: 146, column: 3)
!3757 = !DILocation(line: 147, column: 12, scope: !3755)
!3758 = !DILocation(line: 147, column: 5, scope: !3755)
!3759 = !DILocation(line: 148, column: 7, scope: !3745)
!3760 = !DILocation(line: 151, column: 5, scope: !3761)
!3761 = distinct !DILexicalBlock(scope: !3762, file: !3569, line: 150, column: 3)
!3762 = distinct !DILexicalBlock(scope: !3745, file: !3569, line: 150, column: 3)
!3763 = !DILocation(line: 151, column: 20, scope: !3761)
!3764 = !DILocation(line: 151, column: 46, scope: !3761)
!3765 = !DILocation(line: 152, column: 7, scope: !3745)
!3766 = !DILocation(line: 156, column: 12, scope: !3767)
!3767 = distinct !DILexicalBlock(scope: !3768, file: !3569, line: 155, column: 3)
!3768 = distinct !DILexicalBlock(scope: !3745, file: !3569, line: 155, column: 3)
!3769 = !DILocation(line: 156, column: 5, scope: !3767)
!3770 = !DILocation(line: 159, column: 3, scope: !3771)
!3771 = distinct !DILexicalBlock(scope: !3745, file: !3569, line: 159, column: 3)
!3772 = !DILocalVariable(name: "k", scope: !3745, file: !3569, line: 144, type: !55)
!3773 = !DILocalVariable(name: "j", scope: !3745, file: !3569, line: 144, type: !55)
!3774 = !DILocation(line: 160, column: 5, scope: !3775)
!3775 = distinct !DILexicalBlock(scope: !3776, file: !3569, line: 160, column: 5)
!3776 = distinct !DILexicalBlock(scope: !3777, file: !3569, line: 159, column: 27)
!3777 = distinct !DILexicalBlock(scope: !3771, file: !3569, line: 159, column: 3)
!3778 = !DILocation(line: 161, column: 11, scope: !3779)
!3779 = distinct !DILexicalBlock(scope: !3780, file: !3569, line: 161, column: 11)
!3780 = distinct !DILexicalBlock(scope: !3775, file: !3569, line: 160, column: 5)
!3781 = !DILocation(line: 161, column: 22, scope: !3779)
!3782 = !DILocation(line: 162, column: 20, scope: !3779)
!3783 = !DILocation(line: 162, column: 14, scope: !3779)
!3784 = !DILocation(line: 162, column: 9, scope: !3779)
!3785 = !DILocation(line: 162, column: 18, scope: !3779)
!3786 = !DILocation(line: 160, column: 24, scope: !3780)
!3787 = !DILocation(line: 160, column: 19, scope: !3780)
!3788 = distinct !{!3788, !3774, !3789, !152}
!3789 = !DILocation(line: 162, column: 20, scope: !3775)
!3790 = !DILocation(line: 164, column: 22, scope: !3776)
!3791 = !DILocation(line: 164, column: 20, scope: !3776)
!3792 = !DILocation(line: 164, column: 5, scope: !3776)
!3793 = !DILocation(line: 166, column: 1, scope: !3745)
!3794 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_unpack_sig", scope: !3569, file: !3569, line: 181, type: !3795, scopeLine: 182, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3795 = !DISubroutineType(types: !3796)
!3796 = !{!65, !47, !885, !907, !314}
!3797 = !DILocalVariable(name: "c", arg: 1, scope: !3794, file: !3569, line: 181, type: !47)
!3798 = !DILocation(line: 0, scope: !3794)
!3799 = !DILocalVariable(name: "z", arg: 2, scope: !3794, file: !3569, line: 181, type: !885)
!3800 = !DILocalVariable(name: "h", arg: 3, scope: !3794, file: !3569, line: 181, type: !907)
!3801 = !DILocalVariable(name: "sig", arg: 4, scope: !3794, file: !3569, line: 182, type: !314)
!3802 = !DILocalVariable(name: "i", scope: !3794, file: !3569, line: 183, type: !55)
!3803 = !DILocation(line: 186, column: 12, scope: !3804)
!3804 = distinct !DILexicalBlock(scope: !3805, file: !3569, line: 185, column: 3)
!3805 = distinct !DILexicalBlock(scope: !3794, file: !3569, line: 185, column: 3)
!3806 = !DILocation(line: 186, column: 10, scope: !3804)
!3807 = !DILocation(line: 186, column: 5, scope: !3804)
!3808 = !DILocation(line: 187, column: 7, scope: !3794)
!3809 = !DILocation(line: 190, column: 5, scope: !3810)
!3810 = distinct !DILexicalBlock(scope: !3811, file: !3569, line: 189, column: 3)
!3811 = distinct !DILexicalBlock(scope: !3794, file: !3569, line: 189, column: 3)
!3812 = !DILocation(line: 190, column: 19, scope: !3810)
!3813 = !DILocation(line: 190, column: 32, scope: !3810)
!3814 = !DILocation(line: 191, column: 7, scope: !3794)
!3815 = !DILocalVariable(name: "k", scope: !3794, file: !3569, line: 183, type: !55)
!3816 = !DILocation(line: 195, column: 8, scope: !3817)
!3817 = distinct !DILexicalBlock(scope: !3794, file: !3569, line: 195, column: 3)
!3818 = !DILocation(line: 195, column: 3, scope: !3817)
!3819 = !DILocalVariable(name: "j", scope: !3794, file: !3569, line: 183, type: !55)
!3820 = !DILocation(line: 196, column: 5, scope: !3821)
!3821 = distinct !DILexicalBlock(scope: !3822, file: !3569, line: 196, column: 5)
!3822 = distinct !DILexicalBlock(scope: !3823, file: !3569, line: 195, column: 27)
!3823 = distinct !DILexicalBlock(scope: !3817, file: !3569, line: 195, column: 3)
!3824 = !DILocation(line: 213, column: 17, scope: !3825)
!3825 = distinct !DILexicalBlock(scope: !3826, file: !3569, line: 213, column: 3)
!3826 = distinct !DILexicalBlock(scope: !3794, file: !3569, line: 213, column: 3)
!3827 = !DILocation(line: 213, column: 3, scope: !3826)
!3828 = !DILocation(line: 197, column: 7, scope: !3829)
!3829 = distinct !DILexicalBlock(scope: !3821, file: !3569, line: 196, column: 5)
!3830 = !DILocation(line: 197, column: 18, scope: !3829)
!3831 = !DILocation(line: 196, column: 24, scope: !3829)
!3832 = !DILocation(line: 196, column: 19, scope: !3829)
!3833 = distinct !{!3833, !3820, !3834, !152}
!3834 = !DILocation(line: 197, column: 20, scope: !3821)
!3835 = !DILocation(line: 199, column: 9, scope: !3836)
!3836 = distinct !DILexicalBlock(scope: !3822, file: !3569, line: 199, column: 9)
!3837 = !DILocation(line: 199, column: 24, scope: !3836)
!3838 = !DILocation(line: 199, column: 28, scope: !3836)
!3839 = !DILocation(line: 202, column: 19, scope: !3840)
!3840 = distinct !DILexicalBlock(scope: !3841, file: !3569, line: 202, column: 5)
!3841 = distinct !DILexicalBlock(scope: !3822, file: !3569, line: 202, column: 5)
!3842 = !DILocation(line: 202, column: 5, scope: !3841)
!3843 = !DILocation(line: 206, column: 15, scope: !3844)
!3844 = distinct !DILexicalBlock(scope: !3840, file: !3569, line: 202, column: 42)
!3845 = !DILocation(line: 206, column: 7, scope: !3844)
!3846 = !DILocation(line: 206, column: 23, scope: !3844)
!3847 = !DILocation(line: 202, column: 37, scope: !3840)
!3848 = !DILocation(line: 202, column: 21, scope: !3840)
!3849 = !DILocation(line: 204, column: 13, scope: !3850)
!3850 = distinct !DILexicalBlock(scope: !3844, file: !3569, line: 204, column: 11)
!3851 = !DILocation(line: 0, scope: !3844)
!3852 = !DILocation(line: 204, column: 17, scope: !3850)
!3853 = !DILocation(line: 204, column: 30, scope: !3850)
!3854 = !DILocation(line: 204, column: 27, scope: !3850)
!3855 = distinct !{!3855, !3842, !3856, !152, !3857}
!3856 = !DILocation(line: 207, column: 5, scope: !3841)
!3857 = !{!"llvm.loop.peeled.count", i32 1}
!3858 = !DILocation(line: 195, column: 22, scope: !3823)
!3859 = !DILocation(line: 195, column: 17, scope: !3823)
!3860 = distinct !{!3860, !3818, !3861, !152}
!3861 = !DILocation(line: 210, column: 3, scope: !3817)
!3862 = !DILocation(line: 213, column: 26, scope: !3825)
!3863 = distinct !{!3863, !3827, !3864, !152}
!3864 = !DILocation(line: 215, column: 14, scope: !3826)
!3865 = !DILocation(line: 214, column: 9, scope: !3866)
!3866 = distinct !DILexicalBlock(scope: !3825, file: !3569, line: 214, column: 9)
!3867 = !DILocation(line: 218, column: 1, scope: !3794)
!3868 = !DILocation(line: 0, scope: !1413)
!3869 = !DILocation(line: 20, column: 26, scope: !1413)
!3870 = !DILocation(line: 20, column: 31, scope: !1413)
!3871 = !DILocation(line: 21, column: 17, scope: !1413)
!3872 = !DILocation(line: 21, column: 11, scope: !1413)
!3873 = !DILocation(line: 21, column: 7, scope: !1413)
!3874 = !DILocation(line: 22, column: 3, scope: !1413)
!3875 = !DILocation(line: 0, scope: !1678)
!3876 = !DILocation(line: 42, column: 12, scope: !1678)
!3877 = !DILocation(line: 42, column: 19, scope: !1678)
!3878 = !DILocation(line: 44, column: 12, scope: !1678)
!3879 = !DILocation(line: 44, column: 18, scope: !1678)
!3880 = !DILocation(line: 44, column: 31, scope: !1678)
!3881 = !DILocation(line: 45, column: 6, scope: !1678)
!3882 = !DILocation(line: 51, column: 18, scope: !1678)
!3883 = !DILocation(line: 51, column: 12, scope: !1678)
!3884 = !DILocation(line: 52, column: 27, scope: !1678)
!3885 = !DILocation(line: 52, column: 34, scope: !1678)
!3886 = !DILocation(line: 52, column: 7, scope: !1678)
!3887 = !DILocation(line: 53, column: 3, scope: !1678)
!3888 = !DILocation(line: 0, scope: !1472)
!3889 = !DILocation(line: 68, column: 18, scope: !1479)
!3890 = !DILocation(line: 72, column: 1, scope: !1472)
!3891 = distinct !DISubprogram(name: "pqcrystals_dilithium3_ref_use_hint", scope: !1414, file: !1414, line: 84, type: !3892, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!3892 = !DISubroutineType(types: !3893)
!3893 = !{!77, !77, !55}
!3894 = !DILocalVariable(name: "a", arg: 1, scope: !3891, file: !1414, line: 84, type: !77)
!3895 = !DILocation(line: 0, scope: !3891)
!3896 = !DILocalVariable(name: "hint", arg: 2, scope: !3891, file: !1414, line: 84, type: !55)
!3897 = !DILocation(line: 0, scope: !1678, inlinedAt: !3898)
!3898 = distinct !DILocation(line: 87, column: 8, scope: !3891)
!3899 = !DILocation(line: 42, column: 12, scope: !1678, inlinedAt: !3898)
!3900 = !DILocation(line: 42, column: 19, scope: !1678, inlinedAt: !3898)
!3901 = !DILocation(line: 44, column: 12, scope: !1678, inlinedAt: !3898)
!3902 = !DILocation(line: 44, column: 18, scope: !1678, inlinedAt: !3898)
!3903 = !DILocation(line: 44, column: 31, scope: !1678, inlinedAt: !3898)
!3904 = !DILocation(line: 45, column: 6, scope: !1678, inlinedAt: !3898)
!3905 = !DILocalVariable(name: "a0", scope: !3891, file: !1414, line: 85, type: !77)
!3906 = !DILocalVariable(name: "a1", scope: !3891, file: !1414, line: 85, type: !77)
!3907 = !DILocation(line: 88, column: 11, scope: !3908)
!3908 = distinct !DILexicalBlock(scope: !3891, file: !1414, line: 88, column: 6)
!3909 = !DILocation(line: 51, column: 18, scope: !1678, inlinedAt: !3898)
!3910 = !DILocation(line: 51, column: 12, scope: !1678, inlinedAt: !3898)
!3911 = !DILocation(line: 52, column: 27, scope: !1678, inlinedAt: !3898)
!3912 = !DILocation(line: 52, column: 34, scope: !1678, inlinedAt: !3898)
!3913 = !DILocation(line: 52, column: 7, scope: !1678, inlinedAt: !3898)
!3914 = !DILocation(line: 92, column: 9, scope: !3915)
!3915 = distinct !DILexicalBlock(scope: !3891, file: !1414, line: 92, column: 6)
!3916 = !DILocation(line: 93, column: 16, scope: !3915)
!3917 = !DILocation(line: 93, column: 21, scope: !3915)
!3918 = !DILocation(line: 93, column: 5, scope: !3915)
!3919 = !DILocation(line: 95, column: 16, scope: !3915)
!3920 = !DILocation(line: 95, column: 21, scope: !3915)
!3921 = !DILocation(line: 95, column: 5, scope: !3915)
!3922 = !DILocation(line: 102, column: 1, scope: !3891)
!3923 = distinct !DISubprogram(name: "dilithium_memset", scope: !3924, file: !3924, line: 3, type: !3925, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !110, retainedNodes: !64)
!3924 = !DIFile(filename: "../mem.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!3925 = !DISubroutineType(types: !3926)
!3926 = !{null, !3927, !48, !103}
!3927 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!3928 = !DILocalVariable(name: "dst", arg: 1, scope: !3923, file: !3924, line: 3, type: !3927)
!3929 = !DILocation(line: 0, scope: !3923)
!3930 = !DILocalVariable(name: "val", arg: 2, scope: !3923, file: !3924, line: 3, type: !48)
!3931 = !DILocalVariable(name: "len", arg: 3, scope: !3923, file: !3924, line: 3, type: !103)
!3932 = !DILocalVariable(name: "d", scope: !3923, file: !3924, line: 5, type: !47)
!3933 = !DILocalVariable(name: "i", scope: !3934, file: !3924, line: 7, type: !103)
!3934 = distinct !DILexicalBlock(scope: !3923, file: !3924, line: 7, column: 5)
!3935 = !DILocation(line: 0, scope: !3934)
!3936 = !DILocation(line: 7, column: 28, scope: !3937)
!3937 = distinct !DILexicalBlock(scope: !3934, file: !3924, line: 7, column: 5)
!3938 = !DILocation(line: 7, column: 5, scope: !3934)
!3939 = !DILocation(line: 7, column: 36, scope: !3937)
!3940 = !DILocation(line: 8, column: 9, scope: !3937)
!3941 = !DILocation(line: 8, column: 14, scope: !3937)
!3942 = distinct !{!3942, !3938, !3943, !152, !623, !624}
!3943 = !DILocation(line: 8, column: 16, scope: !3934)
!3944 = distinct !{!3944, !3938, !3943, !152, !624, !623}
!3945 = !DILocation(line: 9, column: 1, scope: !3923)
!3946 = distinct !DISubprogram(name: "dilithium_memcpy", scope: !3924, file: !3924, line: 11, type: !3947, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !110, retainedNodes: !64)
!3947 = !DISubroutineType(types: !3948)
!3948 = !{null, !3927, !3949, !103}
!3949 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3950, size: 32)
!3950 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!3951 = !DILocalVariable(name: "dst", arg: 1, scope: !3946, file: !3924, line: 11, type: !3927)
!3952 = !DILocation(line: 0, scope: !3946)
!3953 = !DILocalVariable(name: "src", arg: 2, scope: !3946, file: !3924, line: 11, type: !3949)
!3954 = !DILocalVariable(name: "len", arg: 3, scope: !3946, file: !3924, line: 11, type: !103)
!3955 = !DILocalVariable(name: "d", scope: !3946, file: !3924, line: 13, type: !47)
!3956 = !DILocalVariable(name: "s", scope: !3946, file: !3924, line: 14, type: !314)
!3957 = !DILocalVariable(name: "i", scope: !3958, file: !3924, line: 16, type: !103)
!3958 = distinct !DILexicalBlock(scope: !3946, file: !3924, line: 16, column: 5)
!3959 = !DILocation(line: 0, scope: !3958)
!3960 = !DILocation(line: 16, column: 28, scope: !3961)
!3961 = distinct !DILexicalBlock(scope: !3958, file: !3924, line: 16, column: 5)
!3962 = !DILocation(line: 16, column: 5, scope: !3958)
!3963 = !DILocation(line: 16, column: 36, scope: !3961)
!3964 = !DILocation(line: 17, column: 16, scope: !3961)
!3965 = !DILocation(line: 17, column: 9, scope: !3961)
!3966 = !DILocation(line: 17, column: 14, scope: !3961)
!3967 = distinct !{!3967, !3962, !3968, !152, !623, !624}
!3968 = !DILocation(line: 17, column: 19, scope: !3958)
!3969 = distinct !{!3969, !3962, !3968, !152, !623}
!3970 = !DILocation(line: 18, column: 1, scope: !3946)

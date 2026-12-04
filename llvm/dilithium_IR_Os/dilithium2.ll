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
  %m = alloca [2479 x i8], align 1
  %m2 = alloca [2479 x i8], align 1
  %sm = alloca [2479 x i8], align 1
  %pk = alloca [1312 x i8], align 1
  %sk = alloca [2560 x i8], align 1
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
  %call4 = call i32 @pqcrystals_dilithium2_ref_keypair(ptr noundef nonnull %pk, ptr noundef nonnull %sk) #10, !dbg !155
    #dbg_value(ptr %smlen, !156, !DIExpression(DW_OP_deref), !144)
  %call9 = call i32 @pqcrystals_dilithium2_ref(ptr noundef nonnull %sm, ptr noundef nonnull %smlen, ptr noundef nonnull %m, i32 noundef 59, ptr noundef nonnull %ctx, i32 noundef 14, ptr noundef nonnull %sk) #10, !dbg !157
  %0 = load i32, ptr %smlen, align 4, !dbg !158
    #dbg_value(i32 %0, !156, !DIExpression(), !144)
    #dbg_value(ptr %mlen, !159, !DIExpression(DW_OP_deref), !144)
  %call14 = call i32 @pqcrystals_dilithium2_ref_open(ptr noundef nonnull %m2, ptr noundef nonnull %mlen, ptr noundef nonnull %sm, i32 noundef %0, ptr noundef nonnull %ctx, i32 noundef 14, ptr noundef nonnull %pk) #10, !dbg !160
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
  %cmp16.not = icmp eq i32 %0, 2479, !dbg !168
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
  %arrayidx = getelementptr inbounds nuw [2479 x i8], ptr %m2, i32 0, i32 %storemerge4, !dbg !182
  %8 = load i8, ptr %arrayidx, align 1, !dbg !182
  %arrayidx29 = getelementptr inbounds nuw [2479 x i8], ptr %m, i32 0, i32 %storemerge4, !dbg !187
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
  %rem = urem i32 %13, 2479, !dbg !210
  %arrayidx39 = getelementptr inbounds nuw [2479 x i8], ptr %sm, i32 0, i32 %rem, !dbg !211
  %14 = load i8, ptr %arrayidx39, align 1, !dbg !212
  %add = add i8 %14, %12, !dbg !212
  store i8 %add, ptr %arrayidx39, align 1, !dbg !212
    #dbg_value(i32 %0, !156, !DIExpression(), !144)
    #dbg_value(ptr %mlen, !159, !DIExpression(DW_OP_deref), !144)
  %call46 = call i32 @pqcrystals_dilithium2_ref_open(ptr noundef nonnull %m2, ptr noundef nonnull %mlen, ptr noundef nonnull %sm, i32 noundef 2479, ptr noundef nonnull %ctx, i32 noundef 14, ptr noundef nonnull %pk) #10, !dbg !213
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
  %call55 = call i32 (ptr, ...) @printf(ptr noundef nonnull @.str.6, i32 noundef 1312) #9, !dbg !221
  %call56 = call i32 (ptr, ...) @printf(ptr noundef nonnull @.str.7, i32 noundef 2560) #9, !dbg !222
  %call57 = call i32 (ptr, ...) @printf(ptr noundef nonnull @.str.8, i32 noundef 2420) #9, !dbg !223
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
define dso_local noundef i32 @pqcrystals_dilithium2_ref_keypair(ptr nocapture noundef initializes((0, 32)) %pk, ptr nocapture noundef writeonly initializes((0, 64)) %sk) local_unnamed_addr #0 !dbg !265 {
entry:
  %seedbuf = alloca [128 x i8], align 1
  %tr = alloca [64 x i8], align 1
  %mat = alloca [4 x [4 x [256 x i32]]], align 4
  %s1 = alloca [4 x [256 x i32]], align 4
  %s1hat = alloca [4 x [256 x i32]], align 4
  %s2 = alloca [4 x [256 x i32]], align 4
  %t1 = alloca [4 x [256 x i32]], align 4
  %t0 = alloca [4 x [256 x i32]], align 4
    #dbg_value(ptr %pk, !269, !DIExpression(), !270)
    #dbg_value(ptr %sk, !271, !DIExpression(), !270)
    #dbg_declare(ptr %seedbuf, !272, !DIExpression(), !276)
    #dbg_declare(ptr %tr, !277, !DIExpression(), !281)
    #dbg_declare(ptr %mat, !282, !DIExpression(), !292)
    #dbg_declare(ptr %s1, !293, !DIExpression(), !294)
    #dbg_declare(ptr %s1hat, !295, !DIExpression(), !296)
    #dbg_declare(ptr %s2, !297, !DIExpression(), !299)
    #dbg_declare(ptr %t1, !300, !DIExpression(), !301)
    #dbg_declare(ptr %t0, !302, !DIExpression(), !303)
  call void @randombytes(ptr noundef nonnull %seedbuf, i32 noundef 32) #10, !dbg !304
  %arrayidx = getelementptr inbounds nuw i8, ptr %seedbuf, i32 32, !dbg !305
  store i8 4, ptr %arrayidx, align 1, !dbg !306
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 33, !dbg !307
  store i8 4, ptr %arrayidx1, align 1, !dbg !308
  call void @pqcrystals_dilithium_fips202_ref_shake256(ptr noundef nonnull %seedbuf, i32 noundef 128, ptr noundef nonnull %seedbuf, i32 noundef 34) #10, !dbg !309
    #dbg_value(ptr %seedbuf, !310, !DIExpression(), !270)
    #dbg_value(ptr %arrayidx, !313, !DIExpression(), !270)
  %add.ptr5 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 96, !dbg !314
    #dbg_value(ptr %add.ptr5, !315, !DIExpression(), !270)
  call void @pqcrystals_dilithium2_ref_polyvec_matrix_expand(ptr noundef nonnull %mat, ptr noundef nonnull %seedbuf) #10, !dbg !316
  call void @pqcrystals_dilithium2_ref_polyvecl_uniform_eta(ptr noundef nonnull %s1, ptr noundef nonnull %arrayidx, i16 noundef zeroext 0) #10, !dbg !317
  call void @pqcrystals_dilithium2_ref_polyveck_uniform_eta(ptr noundef nonnull %s2, ptr noundef nonnull %arrayidx, i16 noundef zeroext 4) #10, !dbg !318
  %call = call ptr @memcpy(ptr noundef nonnull %s1hat, ptr noundef nonnull %s1, i32 noundef 4096) #9, !dbg !319
  call void @pqcrystals_dilithium2_ref_polyvecl_ntt(ptr noundef nonnull %s1hat) #10, !dbg !320
  call void @pqcrystals_dilithium2_ref_polyvec_matrix_pointwise_montgomery(ptr noundef nonnull %t1, ptr noundef nonnull %mat, ptr noundef nonnull %s1hat) #10, !dbg !321
  call void @pqcrystals_dilithium2_ref_polyveck_reduce(ptr noundef nonnull %t1) #10, !dbg !322
  call void @pqcrystals_dilithium2_ref_polyveck_invntt_tomont(ptr noundef nonnull %t1) #10, !dbg !323
  call void @pqcrystals_dilithium2_ref_polyveck_add(ptr noundef nonnull %t1, ptr noundef nonnull %t1, ptr noundef nonnull %s2) #10, !dbg !324
  call void @pqcrystals_dilithium2_ref_polyveck_caddq(ptr noundef nonnull %t1) #10, !dbg !325
  call void @pqcrystals_dilithium2_ref_polyveck_power2round(ptr noundef nonnull %t1, ptr noundef nonnull %t0, ptr noundef nonnull %t1) #10, !dbg !326
  call void @pqcrystals_dilithium2_ref_pack_pk(ptr noundef %pk, ptr noundef nonnull %seedbuf, ptr noundef nonnull %t1) #10, !dbg !327
  call void @pqcrystals_dilithium_fips202_ref_shake256(ptr noundef nonnull %tr, i32 noundef 64, ptr noundef %pk, i32 noundef 1312) #10, !dbg !328
  call void @pqcrystals_dilithium2_ref_pack_sk(ptr noundef %sk, ptr noundef nonnull %seedbuf, ptr noundef nonnull %tr, ptr noundef nonnull %add.ptr5, ptr noundef nonnull %t0, ptr noundef nonnull %s1, ptr noundef nonnull %s2) #10, !dbg !329
  ret i32 0, !dbg !330
}

declare dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nounwind
define dso_local noundef i32 @pqcrystals_dilithium2_ref_signature_internal(ptr nocapture noundef %sig, ptr nocapture noundef writeonly %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %pre, i32 noundef %prelen, ptr nocapture noundef readonly %rnd, ptr nocapture noundef readonly %sk) local_unnamed_addr #0 !dbg !331 {
entry:
  %seedbuf = alloca [256 x i8], align 1
  %mat = alloca [4 x [4 x [256 x i32]]], align 4
  %s1 = alloca [4 x [256 x i32]], align 4
  %y = alloca [4 x [256 x i32]], align 4
  %z = alloca [4 x [256 x i32]], align 4
  %t0 = alloca [4 x [256 x i32]], align 4
  %s2 = alloca [4 x [256 x i32]], align 4
  %w1 = alloca [4 x [256 x i32]], align 4
  %w0 = alloca [4 x [256 x i32]], align 4
  %h = alloca [4 x [256 x i32]], align 4
  %cp = alloca [256 x i32], align 4
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %sig, !335, !DIExpression(), !336)
    #dbg_value(ptr %siglen, !337, !DIExpression(), !336)
    #dbg_value(ptr %m, !338, !DIExpression(), !336)
    #dbg_value(i32 %mlen, !339, !DIExpression(), !336)
    #dbg_value(ptr %pre, !340, !DIExpression(), !336)
    #dbg_value(i32 %prelen, !341, !DIExpression(), !336)
    #dbg_value(ptr %rnd, !342, !DIExpression(), !336)
    #dbg_value(ptr %sk, !343, !DIExpression(), !336)
    #dbg_declare(ptr %seedbuf, !344, !DIExpression(), !346)
    #dbg_value(i16 0, !347, !DIExpression(), !336)
    #dbg_declare(ptr %mat, !351, !DIExpression(), !352)
    #dbg_declare(ptr %s1, !353, !DIExpression(), !354)
    #dbg_declare(ptr %y, !355, !DIExpression(), !356)
    #dbg_declare(ptr %z, !357, !DIExpression(), !358)
    #dbg_declare(ptr %t0, !359, !DIExpression(), !360)
    #dbg_declare(ptr %s2, !361, !DIExpression(), !362)
    #dbg_declare(ptr %w1, !363, !DIExpression(), !364)
    #dbg_declare(ptr %w0, !365, !DIExpression(), !366)
    #dbg_declare(ptr %h, !367, !DIExpression(), !368)
    #dbg_declare(ptr %cp, !369, !DIExpression(), !370)
    #dbg_declare(ptr %state, !371, !DIExpression(), !377)
    #dbg_value(ptr %seedbuf, !378, !DIExpression(), !336)
  %add.ptr = getelementptr inbounds nuw i8, ptr %seedbuf, i32 32, !dbg !379
    #dbg_value(ptr %add.ptr, !380, !DIExpression(), !336)
  %add.ptr1 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 96, !dbg !381
    #dbg_value(ptr %add.ptr1, !382, !DIExpression(), !336)
  %add.ptr2 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 128, !dbg !383
    #dbg_value(ptr %add.ptr2, !384, !DIExpression(), !336)
  %add.ptr3 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 192, !dbg !385
    #dbg_value(ptr %add.ptr3, !386, !DIExpression(), !336)
  call void @pqcrystals_dilithium2_ref_unpack_sk(ptr noundef nonnull %seedbuf, ptr noundef nonnull %add.ptr, ptr noundef nonnull %add.ptr1, ptr noundef nonnull %t0, ptr noundef nonnull %s1, ptr noundef nonnull %s2, ptr noundef %sk) #10, !dbg !387
    #dbg_value(ptr %state, !388, !DIExpression(), !393)
    #dbg_value(ptr %state, !395, !DIExpression(), !400)
    #dbg_value(i32 0, !402, !DIExpression(), !400)
    #dbg_value(i32 0, !402, !DIExpression(), !400)
  store i64 0, ptr %state, align 8, !dbg !403
    #dbg_value(i32 1, !402, !DIExpression(), !400)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !406
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !403
    #dbg_value(i32 2, !402, !DIExpression(), !400)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !406
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !403
    #dbg_value(i32 3, !402, !DIExpression(), !400)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !406
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !403
    #dbg_value(i32 4, !402, !DIExpression(), !400)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !406
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !403
    #dbg_value(i32 5, !402, !DIExpression(), !400)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !406
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !403
    #dbg_value(i32 6, !402, !DIExpression(), !400)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !406
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !403
    #dbg_value(i32 7, !402, !DIExpression(), !400)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !406
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !403
    #dbg_value(i32 8, !402, !DIExpression(), !400)
  %arrayidx.8.i = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !406
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !403
    #dbg_value(i32 9, !402, !DIExpression(), !400)
  %arrayidx.9.i = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !406
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !403
    #dbg_value(i32 10, !402, !DIExpression(), !400)
  %arrayidx.10.i = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !406
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !403
    #dbg_value(i32 11, !402, !DIExpression(), !400)
  %arrayidx.11.i = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !406
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !403
    #dbg_value(i32 12, !402, !DIExpression(), !400)
  %arrayidx.12.i = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !406
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !403
    #dbg_value(i32 13, !402, !DIExpression(), !400)
  %arrayidx.13.i = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !406
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !403
    #dbg_value(i32 14, !402, !DIExpression(), !400)
  %arrayidx.14.i = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !406
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !403
    #dbg_value(i32 15, !402, !DIExpression(), !400)
  %arrayidx.15.i = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !406
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !403
    #dbg_value(i32 16, !402, !DIExpression(), !400)
  %arrayidx.16.i = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !406
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !403
    #dbg_value(i32 17, !402, !DIExpression(), !400)
  %arrayidx.17.i = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !406
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !403
    #dbg_value(i32 18, !402, !DIExpression(), !400)
  %arrayidx.18.i = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !406
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !403
    #dbg_value(i32 19, !402, !DIExpression(), !400)
  %arrayidx.19.i = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !406
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !403
    #dbg_value(i32 20, !402, !DIExpression(), !400)
  %arrayidx.20.i = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !406
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !403
    #dbg_value(i32 21, !402, !DIExpression(), !400)
  %arrayidx.21.i = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !406
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !403
    #dbg_value(i32 22, !402, !DIExpression(), !400)
  %arrayidx.22.i = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !406
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !403
    #dbg_value(i32 23, !402, !DIExpression(), !400)
  %arrayidx.23.i = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !406
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !403
    #dbg_value(i32 24, !402, !DIExpression(), !400)
  %arrayidx.24.i = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !406
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !403
    #dbg_value(i32 25, !402, !DIExpression(), !400)
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !407
  store i64 0, ptr %arrayidx.i, align 8, !dbg !408
    #dbg_value(ptr %state, !409, !DIExpression(), !413)
    #dbg_value(ptr %add.ptr, !415, !DIExpression(), !413)
    #dbg_value(i32 64, !416, !DIExpression(), !413)
  %call.i = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %add.ptr, i32 noundef 64) #10, !dbg !417
    #dbg_value(i32 %call.i, !418, !DIExpression(), !413)
  %conv1.i = zext i32 %call.i to i64, !dbg !419
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !420
    #dbg_value(ptr %state, !409, !DIExpression(), !421)
    #dbg_value(ptr %pre, !415, !DIExpression(), !421)
    #dbg_value(i32 %prelen, !416, !DIExpression(), !421)
  %call.i19 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i, i32 noundef 136, ptr noundef readonly %pre, i32 noundef %prelen) #10, !dbg !423
    #dbg_value(i32 %call.i19, !418, !DIExpression(), !421)
  %conv1.i20 = zext i32 %call.i19 to i64, !dbg !424
  store i64 %conv1.i20, ptr %arrayidx.i, align 8, !dbg !425
    #dbg_value(ptr %state, !409, !DIExpression(), !426)
    #dbg_value(ptr %m, !415, !DIExpression(), !426)
    #dbg_value(i32 %mlen, !416, !DIExpression(), !426)
  %call.i23 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i19, i32 noundef 136, ptr noundef readonly %m, i32 noundef %mlen) #10, !dbg !428
    #dbg_value(i32 %call.i23, !418, !DIExpression(), !426)
  %conv1.i24 = zext i32 %call.i23 to i64, !dbg !429
  store i64 %conv1.i24, ptr %arrayidx.i, align 8, !dbg !430
    #dbg_value(ptr %state, !431, !DIExpression(), !433)
    #dbg_value(ptr %state, !435, !DIExpression(), !439)
    #dbg_value(i32 %call.i23, !441, !DIExpression(), !439)
    #dbg_value(i32 136, !442, !DIExpression(), !439)
    #dbg_value(i8 31, !443, !DIExpression(), !439)
  %rem.i.i = shl i32 %call.i23, 3, !dbg !444
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !444
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !445
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !445
  %div3.i.i = lshr i32 %call.i23, 3, !dbg !446
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !447
  %0 = load i64, ptr %arrayidx.i.i, align 8, !dbg !448
  %xor.i.i = xor i64 %shl.i.i, %0, !dbg !448
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !448
  %1 = load i64, ptr %arrayidx.16.i, align 8, !dbg !449
  %xor3.i.i = xor i64 %1, -9223372036854775808, !dbg !449
  store i64 %xor3.i.i, ptr %arrayidx.16.i, align 8, !dbg !449
  store i64 136, ptr %arrayidx.i, align 8, !dbg !450
    #dbg_value(ptr %add.ptr2, !451, !DIExpression(), !455)
    #dbg_value(i32 64, !457, !DIExpression(), !455)
    #dbg_value(ptr %state, !458, !DIExpression(), !455)
  %call.i29 = call fastcc i32 @keccak_squeeze(ptr noundef nonnull %add.ptr2, i32 noundef 64, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !459
    #dbg_value(i32 %call.i29, !460, !DIExpression(), !455)
    #dbg_value(ptr %state, !388, !DIExpression(), !461)
    #dbg_value(ptr %state, !395, !DIExpression(), !463)
    #dbg_value(i32 0, !402, !DIExpression(), !463)
    #dbg_value(i32 0, !402, !DIExpression(), !463)
  store i64 0, ptr %state, align 8, !dbg !465
    #dbg_value(i32 1, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !465
    #dbg_value(i32 2, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !465
    #dbg_value(i32 3, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !465
    #dbg_value(i32 4, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !465
    #dbg_value(i32 5, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !465
    #dbg_value(i32 6, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !465
    #dbg_value(i32 7, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !465
    #dbg_value(i32 8, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !465
    #dbg_value(i32 9, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !465
    #dbg_value(i32 10, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !465
    #dbg_value(i32 11, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !465
    #dbg_value(i32 12, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !465
    #dbg_value(i32 13, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !465
    #dbg_value(i32 14, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !465
    #dbg_value(i32 15, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !465
    #dbg_value(i32 16, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !465
    #dbg_value(i32 17, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !465
    #dbg_value(i32 18, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !465
    #dbg_value(i32 19, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !465
    #dbg_value(i32 20, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !465
    #dbg_value(i32 21, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !465
    #dbg_value(i32 22, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !465
    #dbg_value(i32 23, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !465
    #dbg_value(i32 24, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !465
    #dbg_value(i32 25, !402, !DIExpression(), !463)
  store i64 0, ptr %arrayidx.i, align 8, !dbg !466
    #dbg_value(ptr %state, !409, !DIExpression(), !467)
    #dbg_value(ptr %add.ptr1, !415, !DIExpression(), !467)
    #dbg_value(i32 32, !416, !DIExpression(), !467)
  %call.i34 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %add.ptr1, i32 noundef 32) #10, !dbg !469
    #dbg_value(i32 %call.i34, !418, !DIExpression(), !467)
  %conv1.i35 = zext i32 %call.i34 to i64, !dbg !470
  store i64 %conv1.i35, ptr %arrayidx.i, align 8, !dbg !471
    #dbg_value(ptr %state, !409, !DIExpression(), !472)
    #dbg_value(ptr %rnd, !415, !DIExpression(), !472)
    #dbg_value(i32 32, !416, !DIExpression(), !472)
  %call.i38 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i34, i32 noundef 136, ptr noundef readonly %rnd, i32 noundef 32) #10, !dbg !474
    #dbg_value(i32 %call.i38, !418, !DIExpression(), !472)
  %conv1.i39 = zext i32 %call.i38 to i64, !dbg !475
  store i64 %conv1.i39, ptr %arrayidx.i, align 8, !dbg !476
    #dbg_value(ptr %state, !409, !DIExpression(), !477)
    #dbg_value(ptr %add.ptr2, !415, !DIExpression(), !477)
    #dbg_value(i32 64, !416, !DIExpression(), !477)
  %call.i42 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i38, i32 noundef 136, ptr noundef nonnull readonly %add.ptr2, i32 noundef 64) #10, !dbg !479
    #dbg_value(i32 %call.i42, !418, !DIExpression(), !477)
  %conv1.i43 = zext i32 %call.i42 to i64, !dbg !480
  store i64 %conv1.i43, ptr %arrayidx.i, align 8, !dbg !481
    #dbg_value(ptr %state, !431, !DIExpression(), !482)
    #dbg_value(ptr %state, !435, !DIExpression(), !484)
    #dbg_value(i32 %call.i42, !441, !DIExpression(), !484)
    #dbg_value(i32 136, !442, !DIExpression(), !484)
    #dbg_value(i8 31, !443, !DIExpression(), !484)
  %rem.i.i46 = shl i32 %call.i42, 3, !dbg !486
  %mul.i.i47 = and i32 %rem.i.i46, 56, !dbg !486
  %sh_prom.i.i48 = zext nneg i32 %mul.i.i47 to i64, !dbg !487
  %shl.i.i49 = shl nuw nsw i64 31, %sh_prom.i.i48, !dbg !487
  %div3.i.i50 = lshr i32 %call.i42, 3, !dbg !488
  %arrayidx.i.i51 = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i50, !dbg !489
  %2 = load i64, ptr %arrayidx.i.i51, align 8, !dbg !490
  %xor.i.i52 = xor i64 %shl.i.i49, %2, !dbg !490
  store i64 %xor.i.i52, ptr %arrayidx.i.i51, align 8, !dbg !490
  %3 = load i64, ptr %arrayidx.16.i, align 8, !dbg !491
  %xor3.i.i54 = xor i64 %3, -9223372036854775808, !dbg !491
  store i64 %xor3.i.i54, ptr %arrayidx.16.i, align 8, !dbg !491
  store i64 136, ptr %arrayidx.i, align 8, !dbg !492
    #dbg_value(ptr %add.ptr3, !451, !DIExpression(), !493)
    #dbg_value(i32 64, !457, !DIExpression(), !493)
    #dbg_value(ptr %state, !458, !DIExpression(), !493)
  %call.i57 = call fastcc i32 @keccak_squeeze(ptr noundef nonnull %add.ptr3, i32 noundef 64, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !495
    #dbg_value(i32 %call.i57, !460, !DIExpression(), !493)
  %conv1.i58 = zext i32 %call.i57 to i64, !dbg !496
  store i64 %conv1.i58, ptr %arrayidx.i, align 8, !dbg !497
  call void @pqcrystals_dilithium2_ref_polyvec_matrix_expand(ptr noundef nonnull %mat, ptr noundef nonnull %seedbuf) #10, !dbg !498
  call void @pqcrystals_dilithium2_ref_polyvecl_ntt(ptr noundef nonnull %s1) #10, !dbg !499
  call void @pqcrystals_dilithium2_ref_polyveck_ntt(ptr noundef nonnull %s2) #10, !dbg !500
  call void @pqcrystals_dilithium2_ref_polyveck_ntt(ptr noundef nonnull %t0) #10, !dbg !501
  br label %rej, !dbg !501

rej:                                              ; preds = %rej.backedge, %entry
  %nonce.0 = phi i16 [ 0, %entry ], [ %inc, %rej.backedge ], !dbg !336
    #dbg_value(i16 %nonce.0, !347, !DIExpression(), !336)
    #dbg_label(!502, !503)
  %inc = add i16 %nonce.0, 1, !dbg !504
    #dbg_value(i16 %inc, !347, !DIExpression(), !336)
  call void @pqcrystals_dilithium2_ref_polyvecl_uniform_gamma1(ptr noundef nonnull %y, ptr noundef nonnull %add.ptr3, i16 noundef zeroext %nonce.0) #10, !dbg !505
  %call = call ptr @memcpy(ptr noundef nonnull %z, ptr noundef nonnull %y, i32 noundef 4096) #9, !dbg !506
  call void @pqcrystals_dilithium2_ref_polyvecl_ntt(ptr noundef nonnull %z) #10, !dbg !507
  call void @pqcrystals_dilithium2_ref_polyvec_matrix_pointwise_montgomery(ptr noundef nonnull %w1, ptr noundef nonnull %mat, ptr noundef nonnull %z) #10, !dbg !508
  call void @pqcrystals_dilithium2_ref_polyveck_reduce(ptr noundef nonnull %w1) #10, !dbg !509
  call void @pqcrystals_dilithium2_ref_polyveck_invntt_tomont(ptr noundef nonnull %w1) #10, !dbg !510
  call void @pqcrystals_dilithium2_ref_polyveck_caddq(ptr noundef nonnull %w1) #10, !dbg !511
  call void @pqcrystals_dilithium2_ref_polyveck_decompose(ptr noundef nonnull %w1, ptr noundef nonnull %w0, ptr noundef nonnull %w1) #10, !dbg !512
  call void @pqcrystals_dilithium2_ref_polyveck_pack_w1(ptr noundef %sig, ptr noundef nonnull %w1) #10, !dbg !513
    #dbg_value(ptr %state, !388, !DIExpression(), !514)
    #dbg_value(ptr %state, !395, !DIExpression(), !516)
    #dbg_value(i32 0, !402, !DIExpression(), !516)
    #dbg_value(i32 0, !402, !DIExpression(), !516)
  store i64 0, ptr %state, align 8, !dbg !518
    #dbg_value(i32 1, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !518
    #dbg_value(i32 2, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !518
    #dbg_value(i32 3, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !518
    #dbg_value(i32 4, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !518
    #dbg_value(i32 5, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !518
    #dbg_value(i32 6, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !518
    #dbg_value(i32 7, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !518
    #dbg_value(i32 8, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !518
    #dbg_value(i32 9, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !518
    #dbg_value(i32 10, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !518
    #dbg_value(i32 11, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !518
    #dbg_value(i32 12, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !518
    #dbg_value(i32 13, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !518
    #dbg_value(i32 14, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !518
    #dbg_value(i32 15, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !518
    #dbg_value(i32 16, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !518
    #dbg_value(i32 17, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !518
    #dbg_value(i32 18, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !518
    #dbg_value(i32 19, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !518
    #dbg_value(i32 20, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !518
    #dbg_value(i32 21, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !518
    #dbg_value(i32 22, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !518
    #dbg_value(i32 23, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !518
    #dbg_value(i32 24, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !518
    #dbg_value(i32 25, !402, !DIExpression(), !516)
  store i64 0, ptr %arrayidx.i, align 8, !dbg !519
    #dbg_value(ptr %state, !409, !DIExpression(), !520)
    #dbg_value(ptr %add.ptr2, !415, !DIExpression(), !520)
    #dbg_value(i32 64, !416, !DIExpression(), !520)
  %call.i62 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %add.ptr2, i32 noundef 64) #10, !dbg !522
    #dbg_value(i32 %call.i62, !418, !DIExpression(), !520)
  %conv1.i63 = zext i32 %call.i62 to i64, !dbg !523
  store i64 %conv1.i63, ptr %arrayidx.i, align 8, !dbg !524
    #dbg_value(ptr %state, !409, !DIExpression(), !525)
    #dbg_value(ptr %sig, !415, !DIExpression(), !525)
    #dbg_value(i32 768, !416, !DIExpression(), !525)
  %call.i66 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i62, i32 noundef 136, ptr noundef readonly %sig, i32 noundef 768) #10, !dbg !527
    #dbg_value(i32 %call.i66, !418, !DIExpression(), !525)
  %conv1.i67 = zext i32 %call.i66 to i64, !dbg !528
  store i64 %conv1.i67, ptr %arrayidx.i, align 8, !dbg !529
    #dbg_value(ptr %state, !431, !DIExpression(), !530)
    #dbg_value(ptr %state, !435, !DIExpression(), !532)
    #dbg_value(i32 %call.i66, !441, !DIExpression(), !532)
    #dbg_value(i32 136, !442, !DIExpression(), !532)
    #dbg_value(i8 31, !443, !DIExpression(), !532)
  %rem.i.i70 = shl i32 %call.i66, 3, !dbg !534
  %mul.i.i71 = and i32 %rem.i.i70, 56, !dbg !534
  %sh_prom.i.i72 = zext nneg i32 %mul.i.i71 to i64, !dbg !535
  %shl.i.i73 = shl nuw nsw i64 31, %sh_prom.i.i72, !dbg !535
  %div3.i.i74 = lshr i32 %call.i66, 3, !dbg !536
  %arrayidx.i.i75 = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i74, !dbg !537
  %4 = load i64, ptr %arrayidx.i.i75, align 8, !dbg !538
  %xor.i.i76 = xor i64 %shl.i.i73, %4, !dbg !538
  store i64 %xor.i.i76, ptr %arrayidx.i.i75, align 8, !dbg !538
  %5 = load i64, ptr %arrayidx.16.i, align 8, !dbg !539
  %xor3.i.i78 = xor i64 %5, -9223372036854775808, !dbg !539
  store i64 %xor3.i.i78, ptr %arrayidx.16.i, align 8, !dbg !539
  store i64 136, ptr %arrayidx.i, align 8, !dbg !540
    #dbg_value(ptr %sig, !451, !DIExpression(), !541)
    #dbg_value(i32 32, !457, !DIExpression(), !541)
    #dbg_value(ptr %state, !458, !DIExpression(), !541)
  %call.i81 = call fastcc i32 @keccak_squeeze(ptr noundef %sig, i32 noundef 32, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !543
    #dbg_value(i32 %call.i81, !460, !DIExpression(), !541)
  %conv1.i82 = zext i32 %call.i81 to i64, !dbg !544
  store i64 %conv1.i82, ptr %arrayidx.i, align 8, !dbg !545
  call void @pqcrystals_dilithium2_ref_poly_challenge(ptr noundef nonnull %cp, ptr noundef %sig) #10, !dbg !546
    #dbg_value(ptr %cp, !547, !DIExpression(), !553)
  call void @pqcrystals_dilithium2_ref_ntt(ptr noundef nonnull %cp) #10, !dbg !555
  call void @pqcrystals_dilithium2_ref_polyvecl_pointwise_poly_montgomery(ptr noundef nonnull %z, ptr noundef nonnull %cp, ptr noundef nonnull %s1) #10, !dbg !556
  call void @pqcrystals_dilithium2_ref_polyvecl_invntt_tomont(ptr noundef nonnull %z) #10, !dbg !557
  call void @pqcrystals_dilithium2_ref_polyvecl_add(ptr noundef nonnull %z, ptr noundef nonnull %z, ptr noundef nonnull %y) #10, !dbg !558
  call void @pqcrystals_dilithium2_ref_polyvecl_reduce(ptr noundef nonnull %z) #10, !dbg !559
  %call8 = call i32 @pqcrystals_dilithium2_ref_polyvecl_chknorm(ptr noundef nonnull %z, i32 noundef 130994) #10, !dbg !560
  %tobool.not = icmp eq i32 %call8, 0, !dbg !560
  br i1 %tobool.not, label %if.end, label %rej.backedge, !dbg !560

rej.backedge:                                     ; preds = %rej, %if.end, %if.end12, %if.end16
  br label %rej, !dbg !504

if.end:                                           ; preds = %rej
  call void @pqcrystals_dilithium2_ref_polyveck_pointwise_poly_montgomery(ptr noundef nonnull %h, ptr noundef nonnull %cp, ptr noundef nonnull %s2) #10, !dbg !562
  call void @pqcrystals_dilithium2_ref_polyveck_invntt_tomont(ptr noundef nonnull %h) #10, !dbg !563
  call void @pqcrystals_dilithium2_ref_polyveck_sub(ptr noundef nonnull %w0, ptr noundef nonnull %w0, ptr noundef nonnull %h) #10, !dbg !564
  call void @pqcrystals_dilithium2_ref_polyveck_reduce(ptr noundef nonnull %w0) #10, !dbg !565
  %call9 = call i32 @pqcrystals_dilithium2_ref_polyveck_chknorm(ptr noundef nonnull %w0, i32 noundef 95154) #10, !dbg !566
  %tobool10.not = icmp eq i32 %call9, 0, !dbg !566
  br i1 %tobool10.not, label %if.end12, label %rej.backedge, !dbg !566

if.end12:                                         ; preds = %if.end
  call void @pqcrystals_dilithium2_ref_polyveck_pointwise_poly_montgomery(ptr noundef nonnull %h, ptr noundef nonnull %cp, ptr noundef nonnull %t0) #10, !dbg !568
  call void @pqcrystals_dilithium2_ref_polyveck_invntt_tomont(ptr noundef nonnull %h) #10, !dbg !569
  call void @pqcrystals_dilithium2_ref_polyveck_reduce(ptr noundef nonnull %h) #10, !dbg !570
  %call13 = call i32 @pqcrystals_dilithium2_ref_polyveck_chknorm(ptr noundef nonnull %h, i32 noundef 95232) #10, !dbg !571
  %tobool14.not = icmp eq i32 %call13, 0, !dbg !571
  br i1 %tobool14.not, label %if.end16, label %rej.backedge, !dbg !571

if.end16:                                         ; preds = %if.end12
  call void @pqcrystals_dilithium2_ref_polyveck_add(ptr noundef nonnull %w0, ptr noundef nonnull %w0, ptr noundef nonnull %h) #10, !dbg !573
  %call17 = call i32 @pqcrystals_dilithium2_ref_polyveck_make_hint(ptr noundef nonnull %h, ptr noundef nonnull %w0, ptr noundef nonnull %w1) #10, !dbg !574
    #dbg_value(i32 %call17, !575, !DIExpression(), !336)
  %cmp = icmp ugt i32 %call17, 80, !dbg !576
  br i1 %cmp, label %rej.backedge, label %if.end19, !dbg !576

if.end19:                                         ; preds = %if.end16
  call void @pqcrystals_dilithium2_ref_pack_sig(ptr noundef %sig, ptr noundef %sig, ptr noundef nonnull %z, ptr noundef nonnull %h) #10, !dbg !578
  store i32 2420, ptr %siglen, align 4, !dbg !579
  ret i32 0, !dbg !580
}

; Function Attrs: nounwind
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium2_ref_signature(ptr nocapture noundef %sig, ptr nocapture noundef writeonly %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %sk) local_unnamed_addr #0 !dbg !581 {
entry:
  %pre = alloca [257 x i8], align 1
  %rnd = alloca [32 x i8], align 1
    #dbg_value(ptr %sig, !584, !DIExpression(), !585)
    #dbg_value(ptr %siglen, !586, !DIExpression(), !585)
    #dbg_value(ptr %m, !587, !DIExpression(), !585)
    #dbg_value(i32 %mlen, !588, !DIExpression(), !585)
    #dbg_value(ptr %ctx, !589, !DIExpression(), !585)
    #dbg_value(i32 %ctxlen, !590, !DIExpression(), !585)
    #dbg_value(ptr %sk, !591, !DIExpression(), !585)
    #dbg_declare(ptr %pre, !592, !DIExpression(), !596)
    #dbg_declare(ptr %rnd, !597, !DIExpression(), !601)
  %cmp = icmp ugt i32 %ctxlen, 255, !dbg !602
  br i1 %cmp, label %return, label %if.end, !dbg !602

if.end:                                           ; preds = %entry
  store i8 0, ptr %pre, align 1, !dbg !604
  %conv = trunc nuw i32 %ctxlen to i8, !dbg !605
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %pre, i32 1, !dbg !606
  store i8 %conv, ptr %arrayidx1, align 1, !dbg !607
    #dbg_value(i32 0, !608, !DIExpression(), !585)
  %cmp27.not = icmp eq i32 %ctxlen, 0, !dbg !609
  br i1 %cmp27.not, label %for.end, label %for.body.preheader, !dbg !612

for.body.preheader:                               ; preds = %if.end
  %min.iters.check = icmp ult i32 %ctxlen, 4, !dbg !612
  br i1 %min.iters.check, label %for.body.preheader9, label %vector.ph, !dbg !612

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %ctxlen, 252, !dbg !612
  br label %vector.body, !dbg !612

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !613
  %0 = getelementptr inbounds nuw i8, ptr %ctx, i32 %index, !dbg !614
  %wide.load = load <4 x i8>, ptr %0, align 1, !dbg !614
  %1 = or disjoint i32 %index, 2, !dbg !615
  %2 = getelementptr inbounds nuw [257 x i8], ptr %pre, i32 0, i32 %1, !dbg !616
  store <4 x i8> %wide.load, ptr %2, align 1, !dbg !617
  %index.next = add nuw i32 %index, 4, !dbg !613
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !613
  br i1 %3, label %middle.block, label %vector.body, !dbg !613, !llvm.loop !618

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %ctxlen, %n.vec, !dbg !612
  br i1 %cmp.n, label %for.end, label %for.body.preheader9, !dbg !612

for.body.preheader9:                              ; preds = %for.body.preheader, %middle.block
  %i.08.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !612

for.body:                                         ; preds = %for.body.preheader9, %for.body
  %i.08 = phi i32 [ %inc, %for.body ], [ %i.08.ph, %for.body.preheader9 ]
    #dbg_value(i32 %i.08, !608, !DIExpression(), !585)
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %ctx, i32 %i.08, !dbg !614
  %4 = load i8, ptr %arrayidx4, align 1, !dbg !614
  %add = add nuw nsw i32 %i.08, 2, !dbg !615
  %arrayidx5 = getelementptr inbounds nuw [257 x i8], ptr %pre, i32 0, i32 %add, !dbg !616
  store i8 %4, ptr %arrayidx5, align 1, !dbg !617
  %inc = add nuw nsw i32 %i.08, 1, !dbg !613
    #dbg_value(i32 %inc, !608, !DIExpression(), !585)
  %exitcond.not = icmp eq i32 %inc, %ctxlen, !dbg !609
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !612, !llvm.loop !622

for.end:                                          ; preds = %for.body, %middle.block, %if.end
  call void @randombytes(ptr noundef nonnull %rnd, i32 noundef 32) #10, !dbg !623
  %add7 = add nuw nsw i32 %ctxlen, 2, !dbg !624
  %call = call i32 @pqcrystals_dilithium2_ref_signature_internal(ptr noundef %sig, ptr noundef %siglen, ptr noundef %m, i32 noundef %mlen, ptr noundef nonnull %pre, i32 noundef %add7, ptr noundef nonnull %rnd, ptr noundef %sk) #10, !dbg !625
  br label %return, !dbg !626

return:                                           ; preds = %entry, %for.end
  %retval.0 = phi i32 [ 0, %for.end ], [ -1, %entry ], !dbg !585
  ret i32 %retval.0, !dbg !627
}

; Function Attrs: nounwind
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium2_ref(ptr nocapture noundef %sm, ptr nocapture noundef %smlen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %sk) local_unnamed_addr #0 !dbg !628 {
entry:
    #dbg_value(ptr %sm, !629, !DIExpression(), !630)
    #dbg_value(ptr %smlen, !631, !DIExpression(), !630)
    #dbg_value(ptr %m, !632, !DIExpression(), !630)
    #dbg_value(i32 %mlen, !633, !DIExpression(), !630)
    #dbg_value(ptr %ctx, !634, !DIExpression(), !630)
    #dbg_value(i32 %ctxlen, !635, !DIExpression(), !630)
    #dbg_value(ptr %sk, !636, !DIExpression(), !630)
    #dbg_value(i32 0, !637, !DIExpression(), !630)
  %sm14 = ptrtoint ptr %sm to i32, !dbg !638
  %m13 = ptrtoint ptr %m to i32, !dbg !638
  %cmp11.not = icmp eq i32 %mlen, 0, !dbg !638
  br i1 %cmp11.not, label %for.end, label %for.body.lr.ph, !dbg !641

for.body.lr.ph:                                   ; preds = %entry
  %0 = getelementptr i8, ptr %m, i32 %mlen
  %sub2 = add i32 %mlen, 2419
  %min.iters.check = icmp ult i32 %mlen, 4, !dbg !641
  br i1 %min.iters.check, label %for.body.preheader, label %vector.memcheck, !dbg !641

vector.memcheck:                                  ; preds = %for.body.lr.ph
  %1 = add i32 %m13, -2420, !dbg !641
  %2 = sub i32 %1, %sm14, !dbg !641
  %diff.check = icmp ult i32 %2, 4, !dbg !641
  br i1 %diff.check, label %for.body.preheader, label %vector.ph, !dbg !641

vector.ph:                                        ; preds = %vector.memcheck
  %n.vec = and i32 %mlen, -4, !dbg !641
  %invariant.gep = getelementptr i8, ptr %0, i32 -3, !dbg !641
  %invariant.gep16 = getelementptr i8, ptr %sm, i32 -3, !dbg !641
  br label %vector.body, !dbg !641

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !642
  %3 = xor i32 %index, -1, !dbg !643
  %gep = getelementptr i8, ptr %invariant.gep, i32 %3, !dbg !644
  %wide.load = load <4 x i8>, ptr %gep, align 1, !dbg !644
  %4 = sub i32 %sub2, %index, !dbg !645
  %gep17 = getelementptr i8, ptr %invariant.gep16, i32 %4, !dbg !646
  store <4 x i8> %wide.load, ptr %gep17, align 1, !dbg !646
  %index.next = add nuw i32 %index, 4, !dbg !642
  %5 = icmp eq i32 %index.next, %n.vec, !dbg !642
  br i1 %5, label %middle.block, label %vector.body, !dbg !642, !llvm.loop !647

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %mlen, %n.vec, !dbg !641
  br i1 %cmp.n, label %for.end, label %for.body.preheader, !dbg !641

for.body.preheader:                               ; preds = %vector.memcheck, %for.body.lr.ph, %middle.block
  %i.012.ph = phi i32 [ 0, %for.body.lr.ph ], [ 0, %vector.memcheck ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !641

for.body:                                         ; preds = %for.body.preheader, %for.body
  %i.012 = phi i32 [ %inc, %for.body ], [ %i.012.ph, %for.body.preheader ]
    #dbg_value(i32 %i.012, !637, !DIExpression(), !630)
  %6 = xor i32 %i.012, -1, !dbg !643
  %arrayidx = getelementptr i8, ptr %0, i32 %6, !dbg !644
  %7 = load i8, ptr %arrayidx, align 1, !dbg !644
  %sub3 = sub i32 %sub2, %i.012, !dbg !645
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %sm, i32 %sub3, !dbg !649
  store i8 %7, ptr %arrayidx4, align 1, !dbg !646
  %inc = add nuw i32 %i.012, 1, !dbg !642
    #dbg_value(i32 %inc, !637, !DIExpression(), !630)
  %exitcond.not = icmp eq i32 %inc, %mlen, !dbg !638
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !641, !llvm.loop !650

for.end:                                          ; preds = %for.body, %middle.block, %entry
  %add.ptr = getelementptr inbounds nuw i8, ptr %sm, i32 2420, !dbg !651
  %call = tail call i32 @pqcrystals_dilithium2_ref_signature(ptr noundef %sm, ptr noundef %smlen, ptr noundef nonnull %add.ptr, i32 noundef %mlen, ptr noundef %ctx, i32 noundef %ctxlen, ptr noundef %sk) #10, !dbg !652
    #dbg_value(i32 %call, !653, !DIExpression(), !630)
  %8 = load i32, ptr %smlen, align 4, !dbg !654
  %add5 = add i32 %8, %mlen, !dbg !654
  store i32 %add5, ptr %smlen, align 4, !dbg !654
  ret i32 %call, !dbg !655
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium2_ref_verify_internal(ptr nocapture noundef readonly %sig, i32 noundef %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %pre, i32 noundef %prelen, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !656 {
entry:
  %buf = alloca [768 x i8], align 1
  %rho = alloca [32 x i8], align 1
  %mu = alloca [64 x i8], align 1
  %c = alloca [32 x i8], align 1
  %c2 = alloca [32 x i8], align 1
  %cp = alloca [256 x i32], align 4
  %mat = alloca [4 x [4 x [256 x i32]]], align 4
  %z = alloca [4 x [256 x i32]], align 4
  %t1 = alloca [4 x [256 x i32]], align 4
  %w1 = alloca [4 x [256 x i32]], align 4
  %h = alloca [4 x [256 x i32]], align 4
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %sig, !659, !DIExpression(), !660)
    #dbg_value(i32 %siglen, !661, !DIExpression(), !660)
    #dbg_value(ptr %m, !662, !DIExpression(), !660)
    #dbg_value(i32 %mlen, !663, !DIExpression(), !660)
    #dbg_value(ptr %pre, !664, !DIExpression(), !660)
    #dbg_value(i32 %prelen, !665, !DIExpression(), !660)
    #dbg_value(ptr %pk, !666, !DIExpression(), !660)
    #dbg_declare(ptr %buf, !667, !DIExpression(), !671)
    #dbg_declare(ptr %rho, !672, !DIExpression(), !673)
    #dbg_declare(ptr %mu, !674, !DIExpression(), !675)
    #dbg_declare(ptr %c, !676, !DIExpression(), !677)
    #dbg_declare(ptr %c2, !678, !DIExpression(), !679)
    #dbg_declare(ptr %cp, !680, !DIExpression(), !681)
    #dbg_declare(ptr %mat, !682, !DIExpression(), !683)
    #dbg_declare(ptr %z, !684, !DIExpression(), !685)
    #dbg_declare(ptr %t1, !686, !DIExpression(), !687)
    #dbg_declare(ptr %w1, !688, !DIExpression(), !689)
    #dbg_declare(ptr %h, !690, !DIExpression(), !691)
    #dbg_declare(ptr %state, !692, !DIExpression(), !693)
  %cmp.not = icmp eq i32 %siglen, 2420, !dbg !694
  br i1 %cmp.not, label %if.end, label %return, !dbg !694

if.end:                                           ; preds = %entry
  call void @pqcrystals_dilithium2_ref_unpack_pk(ptr noundef nonnull %rho, ptr noundef nonnull %t1, ptr noundef %pk) #10, !dbg !696
  %call = call i32 @pqcrystals_dilithium2_ref_unpack_sig(ptr noundef nonnull %c, ptr noundef nonnull %z, ptr noundef nonnull %h, ptr noundef %sig) #10, !dbg !697
  %tobool.not = icmp eq i32 %call, 0, !dbg !697
  br i1 %tobool.not, label %if.end3, label %return, !dbg !697

if.end3:                                          ; preds = %if.end
  %call4 = call i32 @pqcrystals_dilithium2_ref_polyvecl_chknorm(ptr noundef nonnull %z, i32 noundef 130994) #10, !dbg !699
  %tobool5.not = icmp eq i32 %call4, 0, !dbg !699
  br i1 %tobool5.not, label %if.end7, label %return, !dbg !699

if.end7:                                          ; preds = %if.end3
  call void @pqcrystals_dilithium_fips202_ref_shake256(ptr noundef nonnull %mu, i32 noundef 64, ptr noundef %pk, i32 noundef 1312) #10, !dbg !701
    #dbg_value(ptr %state, !388, !DIExpression(), !702)
    #dbg_value(ptr %state, !395, !DIExpression(), !704)
    #dbg_value(i32 0, !402, !DIExpression(), !704)
  store i64 0, ptr %state, align 8, !dbg !706
    #dbg_value(i32 1, !402, !DIExpression(), !704)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !707
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !706
    #dbg_value(i32 2, !402, !DIExpression(), !704)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !707
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !706
    #dbg_value(i32 3, !402, !DIExpression(), !704)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !707
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !706
    #dbg_value(i32 4, !402, !DIExpression(), !704)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !707
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !706
    #dbg_value(i32 5, !402, !DIExpression(), !704)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !707
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !706
    #dbg_value(i32 6, !402, !DIExpression(), !704)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !707
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !706
    #dbg_value(i32 7, !402, !DIExpression(), !704)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !707
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !706
    #dbg_value(i32 8, !402, !DIExpression(), !704)
  %arrayidx.8.i = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !707
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !706
    #dbg_value(i32 9, !402, !DIExpression(), !704)
  %arrayidx.9.i = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !707
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !706
    #dbg_value(i32 10, !402, !DIExpression(), !704)
  %arrayidx.10.i = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !707
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !706
    #dbg_value(i32 11, !402, !DIExpression(), !704)
  %arrayidx.11.i = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !707
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !706
    #dbg_value(i32 12, !402, !DIExpression(), !704)
  %arrayidx.12.i = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !707
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !706
    #dbg_value(i32 13, !402, !DIExpression(), !704)
  %arrayidx.13.i = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !707
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !706
    #dbg_value(i32 14, !402, !DIExpression(), !704)
  %arrayidx.14.i = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !707
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !706
    #dbg_value(i32 15, !402, !DIExpression(), !704)
  %arrayidx.15.i = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !707
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !706
    #dbg_value(i32 16, !402, !DIExpression(), !704)
  %arrayidx.16.i = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !707
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !706
    #dbg_value(i32 17, !402, !DIExpression(), !704)
  %arrayidx.17.i = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !707
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !706
    #dbg_value(i32 18, !402, !DIExpression(), !704)
  %arrayidx.18.i = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !707
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !706
    #dbg_value(i32 19, !402, !DIExpression(), !704)
  %arrayidx.19.i = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !707
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !706
    #dbg_value(i32 20, !402, !DIExpression(), !704)
  %arrayidx.20.i = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !707
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !706
    #dbg_value(i32 21, !402, !DIExpression(), !704)
  %arrayidx.21.i = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !707
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !706
    #dbg_value(i32 22, !402, !DIExpression(), !704)
  %arrayidx.22.i = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !707
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !706
    #dbg_value(i32 23, !402, !DIExpression(), !704)
  %arrayidx.23.i = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !707
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !706
    #dbg_value(i32 24, !402, !DIExpression(), !704)
  %arrayidx.24.i = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !707
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !706
    #dbg_value(i32 25, !402, !DIExpression(), !704)
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !708
  store i64 0, ptr %arrayidx.i, align 8, !dbg !709
    #dbg_value(ptr %state, !409, !DIExpression(), !710)
    #dbg_value(ptr %mu, !415, !DIExpression(), !710)
    #dbg_value(i32 64, !416, !DIExpression(), !710)
  %call.i = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %mu, i32 noundef 64) #10, !dbg !712
    #dbg_value(i32 %call.i, !418, !DIExpression(), !710)
  %conv1.i = zext i32 %call.i to i64, !dbg !713
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !714
    #dbg_value(ptr %state, !409, !DIExpression(), !715)
    #dbg_value(ptr %pre, !415, !DIExpression(), !715)
    #dbg_value(i32 %prelen, !416, !DIExpression(), !715)
  %call.i8 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i, i32 noundef 136, ptr noundef readonly %pre, i32 noundef %prelen) #10, !dbg !717
    #dbg_value(i32 %call.i8, !418, !DIExpression(), !715)
  %conv1.i9 = zext i32 %call.i8 to i64, !dbg !718
  store i64 %conv1.i9, ptr %arrayidx.i, align 8, !dbg !719
    #dbg_value(ptr %state, !409, !DIExpression(), !720)
    #dbg_value(ptr %m, !415, !DIExpression(), !720)
    #dbg_value(i32 %mlen, !416, !DIExpression(), !720)
  %call.i12 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i8, i32 noundef 136, ptr noundef readonly %m, i32 noundef %mlen) #10, !dbg !722
    #dbg_value(i32 %call.i12, !418, !DIExpression(), !720)
  %conv1.i13 = zext i32 %call.i12 to i64, !dbg !723
  store i64 %conv1.i13, ptr %arrayidx.i, align 8, !dbg !724
    #dbg_value(ptr %state, !431, !DIExpression(), !725)
    #dbg_value(ptr %state, !435, !DIExpression(), !727)
    #dbg_value(i32 %call.i12, !441, !DIExpression(), !727)
    #dbg_value(i32 136, !442, !DIExpression(), !727)
    #dbg_value(i8 31, !443, !DIExpression(), !727)
  %rem.i.i = shl i32 %call.i12, 3, !dbg !729
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !729
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !730
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !730
  %div3.i.i = lshr i32 %call.i12, 3, !dbg !731
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !732
  %0 = load i64, ptr %arrayidx.i.i, align 8, !dbg !733
  %xor.i.i = xor i64 %shl.i.i, %0, !dbg !733
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !733
  %1 = load i64, ptr %arrayidx.16.i, align 8, !dbg !734
  %xor3.i.i = xor i64 %1, -9223372036854775808, !dbg !734
  store i64 %xor3.i.i, ptr %arrayidx.16.i, align 8, !dbg !734
  store i64 136, ptr %arrayidx.i, align 8, !dbg !735
    #dbg_value(ptr %mu, !451, !DIExpression(), !736)
    #dbg_value(i32 64, !457, !DIExpression(), !736)
    #dbg_value(ptr %state, !458, !DIExpression(), !736)
  %call.i18 = call fastcc i32 @keccak_squeeze(ptr noundef nonnull %mu, i32 noundef 64, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !738
    #dbg_value(i32 %call.i18, !460, !DIExpression(), !736)
  call void @pqcrystals_dilithium2_ref_poly_challenge(ptr noundef nonnull %cp, ptr noundef nonnull %c) #10, !dbg !739
  call void @pqcrystals_dilithium2_ref_polyvec_matrix_expand(ptr noundef nonnull %mat, ptr noundef nonnull %rho) #10, !dbg !740
  call void @pqcrystals_dilithium2_ref_polyvecl_ntt(ptr noundef nonnull %z) #10, !dbg !741
  call void @pqcrystals_dilithium2_ref_polyvec_matrix_pointwise_montgomery(ptr noundef nonnull %w1, ptr noundef nonnull %mat, ptr noundef nonnull %z) #10, !dbg !742
    #dbg_value(ptr %cp, !547, !DIExpression(), !743)
  call void @pqcrystals_dilithium2_ref_ntt(ptr noundef nonnull %cp) #10, !dbg !745
  call void @pqcrystals_dilithium2_ref_polyveck_shiftl(ptr noundef nonnull %t1) #10, !dbg !746
  call void @pqcrystals_dilithium2_ref_polyveck_ntt(ptr noundef nonnull %t1) #10, !dbg !747
  call void @pqcrystals_dilithium2_ref_polyveck_pointwise_poly_montgomery(ptr noundef nonnull %t1, ptr noundef nonnull %cp, ptr noundef nonnull %t1) #10, !dbg !748
  call void @pqcrystals_dilithium2_ref_polyveck_sub(ptr noundef nonnull %w1, ptr noundef nonnull %w1, ptr noundef nonnull %t1) #10, !dbg !749
  call void @pqcrystals_dilithium2_ref_polyveck_reduce(ptr noundef nonnull %w1) #10, !dbg !750
  call void @pqcrystals_dilithium2_ref_polyveck_invntt_tomont(ptr noundef nonnull %w1) #10, !dbg !751
  call void @pqcrystals_dilithium2_ref_polyveck_caddq(ptr noundef nonnull %w1) #10, !dbg !752
  call void @pqcrystals_dilithium2_ref_polyveck_use_hint(ptr noundef nonnull %w1, ptr noundef nonnull %w1, ptr noundef nonnull %h) #10, !dbg !753
  call void @pqcrystals_dilithium2_ref_polyveck_pack_w1(ptr noundef nonnull %buf, ptr noundef nonnull %w1) #10, !dbg !754
    #dbg_value(ptr %state, !388, !DIExpression(), !755)
    #dbg_value(ptr %state, !395, !DIExpression(), !757)
    #dbg_value(i32 0, !402, !DIExpression(), !757)
  store i64 0, ptr %state, align 8, !dbg !759
    #dbg_value(i32 1, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !759
    #dbg_value(i32 2, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !759
    #dbg_value(i32 3, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !759
    #dbg_value(i32 4, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !759
    #dbg_value(i32 5, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !759
    #dbg_value(i32 6, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !759
    #dbg_value(i32 7, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !759
    #dbg_value(i32 8, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !759
    #dbg_value(i32 9, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !759
    #dbg_value(i32 10, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !759
    #dbg_value(i32 11, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !759
    #dbg_value(i32 12, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !759
    #dbg_value(i32 13, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !759
    #dbg_value(i32 14, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !759
    #dbg_value(i32 15, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !759
    #dbg_value(i32 16, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !759
    #dbg_value(i32 17, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !759
    #dbg_value(i32 18, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !759
    #dbg_value(i32 19, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !759
    #dbg_value(i32 20, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !759
    #dbg_value(i32 21, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !759
    #dbg_value(i32 22, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !759
    #dbg_value(i32 23, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !759
    #dbg_value(i32 24, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !759
    #dbg_value(i32 25, !402, !DIExpression(), !757)
  store i64 0, ptr %arrayidx.i, align 8, !dbg !760
    #dbg_value(ptr %state, !409, !DIExpression(), !761)
    #dbg_value(ptr %mu, !415, !DIExpression(), !761)
    #dbg_value(i32 64, !416, !DIExpression(), !761)
  %call.i23 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %mu, i32 noundef 64) #10, !dbg !763
    #dbg_value(i32 %call.i23, !418, !DIExpression(), !761)
  %conv1.i24 = zext i32 %call.i23 to i64, !dbg !764
  store i64 %conv1.i24, ptr %arrayidx.i, align 8, !dbg !765
    #dbg_value(ptr %state, !409, !DIExpression(), !766)
    #dbg_value(ptr %buf, !415, !DIExpression(), !766)
    #dbg_value(i32 768, !416, !DIExpression(), !766)
  %call.i27 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i23, i32 noundef 136, ptr noundef nonnull readonly %buf, i32 noundef 768) #10, !dbg !768
    #dbg_value(i32 %call.i27, !418, !DIExpression(), !766)
  %conv1.i28 = zext i32 %call.i27 to i64, !dbg !769
  store i64 %conv1.i28, ptr %arrayidx.i, align 8, !dbg !770
    #dbg_value(ptr %state, !431, !DIExpression(), !771)
    #dbg_value(ptr %state, !435, !DIExpression(), !773)
    #dbg_value(i32 %call.i27, !441, !DIExpression(), !773)
    #dbg_value(i32 136, !442, !DIExpression(), !773)
    #dbg_value(i8 31, !443, !DIExpression(), !773)
  %rem.i.i31 = shl i32 %call.i27, 3, !dbg !775
  %mul.i.i32 = and i32 %rem.i.i31, 56, !dbg !775
  %sh_prom.i.i33 = zext nneg i32 %mul.i.i32 to i64, !dbg !776
  %shl.i.i34 = shl nuw nsw i64 31, %sh_prom.i.i33, !dbg !776
  %div3.i.i35 = lshr i32 %call.i27, 3, !dbg !777
  %arrayidx.i.i36 = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i35, !dbg !778
  %2 = load i64, ptr %arrayidx.i.i36, align 8, !dbg !779
  %xor.i.i37 = xor i64 %shl.i.i34, %2, !dbg !779
  store i64 %xor.i.i37, ptr %arrayidx.i.i36, align 8, !dbg !779
  %3 = load i64, ptr %arrayidx.16.i, align 8, !dbg !780
  %xor3.i.i39 = xor i64 %3, -9223372036854775808, !dbg !780
  store i64 %xor3.i.i39, ptr %arrayidx.16.i, align 8, !dbg !780
  store i64 136, ptr %arrayidx.i, align 8, !dbg !781
    #dbg_value(ptr %c2, !451, !DIExpression(), !782)
    #dbg_value(i32 32, !457, !DIExpression(), !782)
    #dbg_value(ptr %state, !458, !DIExpression(), !782)
  %call.i42 = call fastcc i32 @keccak_squeeze(ptr noundef nonnull %c2, i32 noundef 32, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !784
    #dbg_value(i32 %call.i42, !460, !DIExpression(), !782)
    #dbg_value(i32 0, !785, !DIExpression(), !660)
  br label %for.body, !dbg !786

for.cond:                                         ; preds = %for.body
  %inc = add nuw nsw i32 %i.068, 1, !dbg !788
    #dbg_value(i32 %inc, !785, !DIExpression(), !660)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !790
  br i1 %exitcond.not, label %return, label %for.body, !dbg !786, !llvm.loop !791

for.body:                                         ; preds = %if.end7, %for.cond
  %i.068 = phi i32 [ 0, %if.end7 ], [ %inc, %for.cond ]
    #dbg_value(i32 %i.068, !785, !DIExpression(), !660)
  %arrayidx = getelementptr inbounds nuw [32 x i8], ptr %c, i32 0, i32 %i.068, !dbg !793
  %4 = load i8, ptr %arrayidx, align 1, !dbg !793
  %arrayidx20 = getelementptr inbounds nuw [32 x i8], ptr %c2, i32 0, i32 %i.068, !dbg !795
  %5 = load i8, ptr %arrayidx20, align 1, !dbg !795
  %cmp22.not = icmp eq i8 %4, %5, !dbg !796
    #dbg_value(i32 %i.068, !785, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !660)
  br i1 %cmp22.not, label %for.cond, label %return, !dbg !796

return:                                           ; preds = %for.cond, %for.body, %if.end3, %if.end, %entry
  %retval.0 = phi i32 [ -1, %entry ], [ -1, %if.end ], [ -1, %if.end3 ], [ 0, %for.cond ], [ -1, %for.body ], !dbg !660
  ret i32 %retval.0, !dbg !797
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium2_ref_verify(ptr nocapture noundef readonly %sig, i32 noundef %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !798 {
entry:
  %pre = alloca [257 x i8], align 1
    #dbg_value(ptr %sig, !799, !DIExpression(), !800)
    #dbg_value(i32 %siglen, !801, !DIExpression(), !800)
    #dbg_value(ptr %m, !802, !DIExpression(), !800)
    #dbg_value(i32 %mlen, !803, !DIExpression(), !800)
    #dbg_value(ptr %ctx, !804, !DIExpression(), !800)
    #dbg_value(i32 %ctxlen, !805, !DIExpression(), !800)
    #dbg_value(ptr %pk, !806, !DIExpression(), !800)
    #dbg_declare(ptr %pre, !807, !DIExpression(), !808)
  %cmp = icmp ugt i32 %ctxlen, 255, !dbg !809
  br i1 %cmp, label %return, label %if.end, !dbg !809

if.end:                                           ; preds = %entry
  store i8 0, ptr %pre, align 1, !dbg !811
  %conv = trunc nuw i32 %ctxlen to i8, !dbg !812
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %pre, i32 1, !dbg !813
  store i8 %conv, ptr %arrayidx1, align 1, !dbg !814
    #dbg_value(i32 0, !815, !DIExpression(), !800)
  %cmp27.not = icmp eq i32 %ctxlen, 0, !dbg !816
  br i1 %cmp27.not, label %for.end, label %for.body.preheader, !dbg !819

for.body.preheader:                               ; preds = %if.end
  %min.iters.check = icmp ult i32 %ctxlen, 4, !dbg !819
  br i1 %min.iters.check, label %for.body.preheader9, label %vector.ph, !dbg !819

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %ctxlen, 252, !dbg !819
  br label %vector.body, !dbg !819

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !820
  %0 = getelementptr inbounds nuw i8, ptr %ctx, i32 %index, !dbg !821
  %wide.load = load <4 x i8>, ptr %0, align 1, !dbg !821
  %1 = or disjoint i32 %index, 2, !dbg !822
  %2 = getelementptr inbounds nuw [257 x i8], ptr %pre, i32 0, i32 %1, !dbg !823
  store <4 x i8> %wide.load, ptr %2, align 1, !dbg !824
  %index.next = add nuw i32 %index, 4, !dbg !820
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !820
  br i1 %3, label %middle.block, label %vector.body, !dbg !820, !llvm.loop !825

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %ctxlen, %n.vec, !dbg !819
  br i1 %cmp.n, label %for.end, label %for.body.preheader9, !dbg !819

for.body.preheader9:                              ; preds = %for.body.preheader, %middle.block
  %i.08.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !819

for.body:                                         ; preds = %for.body.preheader9, %for.body
  %i.08 = phi i32 [ %inc, %for.body ], [ %i.08.ph, %for.body.preheader9 ]
    #dbg_value(i32 %i.08, !815, !DIExpression(), !800)
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %ctx, i32 %i.08, !dbg !821
  %4 = load i8, ptr %arrayidx4, align 1, !dbg !821
  %add = add nuw nsw i32 %i.08, 2, !dbg !822
  %arrayidx5 = getelementptr inbounds nuw [257 x i8], ptr %pre, i32 0, i32 %add, !dbg !823
  store i8 %4, ptr %arrayidx5, align 1, !dbg !824
  %inc = add nuw nsw i32 %i.08, 1, !dbg !820
    #dbg_value(i32 %inc, !815, !DIExpression(), !800)
  %exitcond.not = icmp eq i32 %inc, %ctxlen, !dbg !816
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !819, !llvm.loop !827

for.end:                                          ; preds = %for.body, %middle.block, %if.end
  %add6 = add nuw nsw i32 %ctxlen, 2, !dbg !828
  %call = call i32 @pqcrystals_dilithium2_ref_verify_internal(ptr noundef %sig, i32 noundef %siglen, ptr noundef %m, i32 noundef %mlen, ptr noundef nonnull %pre, i32 noundef %add6, ptr noundef %pk) #10, !dbg !829
  br label %return, !dbg !830

return:                                           ; preds = %entry, %for.end
  %retval.0 = phi i32 [ %call, %for.end ], [ -1, %entry ], !dbg !800
  ret i32 %retval.0, !dbg !831
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium2_ref_open(ptr nocapture noundef writeonly %m, ptr nocapture noundef initializes((0, 4)) %mlen, ptr nocapture noundef readonly %sm, i32 noundef %smlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !832 {
entry:
    #dbg_value(ptr %m, !833, !DIExpression(), !834)
    #dbg_value(ptr %mlen, !835, !DIExpression(), !834)
    #dbg_value(ptr %sm, !836, !DIExpression(), !834)
    #dbg_value(i32 %smlen, !837, !DIExpression(), !834)
    #dbg_value(ptr %ctx, !838, !DIExpression(), !834)
    #dbg_value(i32 %ctxlen, !839, !DIExpression(), !834)
    #dbg_value(ptr %pk, !840, !DIExpression(), !834)
  %cmp = icmp ult i32 %smlen, 2420, !dbg !841
  br i1 %cmp, label %badsig, label %if.end, !dbg !841

if.end:                                           ; preds = %entry
  %sub = add i32 %smlen, -2420, !dbg !843
  store i32 %sub, ptr %mlen, align 4, !dbg !844
  %add.ptr = getelementptr i8, ptr %sm, i32 2420, !dbg !845
  %call = tail call i32 @pqcrystals_dilithium2_ref_verify(ptr noundef %sm, i32 noundef 2420, ptr noundef nonnull %add.ptr, i32 noundef %sub, ptr noundef %ctx, i32 noundef %ctxlen, ptr noundef %pk) #10, !dbg !847
  %tobool.not = icmp eq i32 %call, 0, !dbg !847
  br i1 %tobool.not, label %for.cond.preheader, label %badsig.thread, !dbg !847

badsig.thread:                                    ; preds = %if.end
    #dbg_label(!848, !849)
  store i32 0, ptr %mlen, align 4, !dbg !850
    #dbg_value(i32 0, !851, !DIExpression(), !834)
  br label %for.body6.preheader, !dbg !852

for.cond.preheader:                               ; preds = %if.end
    #dbg_value(i32 0, !851, !DIExpression(), !834)
  %cmp216.not = icmp eq i32 %sub, 0, !dbg !854
  br i1 %cmp216.not, label %return, label %for.body, !dbg !858

for.body:                                         ; preds = %for.cond.preheader, %for.body
  %i.017 = phi i32 [ %inc, %for.body ], [ 0, %for.cond.preheader ]
    #dbg_value(i32 %i.017, !851, !DIExpression(), !834)
  %gep = getelementptr i8, ptr %add.ptr, i32 %i.017, !dbg !859
  %0 = load i8, ptr %gep, align 1, !dbg !859
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %m, i32 %i.017, !dbg !860
  store i8 %0, ptr %arrayidx3, align 1, !dbg !861
  %inc = add nuw i32 %i.017, 1, !dbg !862
    #dbg_value(i32 %inc, !851, !DIExpression(), !834)
  %1 = load i32, ptr %mlen, align 4, !dbg !863
  %cmp2 = icmp ult i32 %inc, %1, !dbg !854
  br i1 %cmp2, label %for.body, label %return, !dbg !858, !llvm.loop !864

badsig:                                           ; preds = %entry
    #dbg_label(!848, !849)
  store i32 0, ptr %mlen, align 4, !dbg !850
    #dbg_value(i32 0, !851, !DIExpression(), !834)
  %cmp518.not = icmp eq i32 %smlen, 0, !dbg !866
  br i1 %cmp518.not, label %return, label %for.body6.preheader, !dbg !852

for.body6.preheader:                              ; preds = %badsig.thread, %badsig
  %min.iters.check = icmp ult i32 %smlen, 4, !dbg !852
  br i1 %min.iters.check, label %for.body6.preheader24, label %vector.ph, !dbg !852

vector.ph:                                        ; preds = %for.body6.preheader
  %n.vec = and i32 %smlen, -4, !dbg !852
  br label %vector.body, !dbg !852

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !868
  %2 = getelementptr inbounds nuw i8, ptr %m, i32 %index, !dbg !869
  store <4 x i8> zeroinitializer, ptr %2, align 1, !dbg !870
  %index.next = add nuw i32 %index, 4, !dbg !868
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !868
  br i1 %3, label %middle.block, label %vector.body, !dbg !868, !llvm.loop !871

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %smlen, %n.vec, !dbg !852
  br i1 %cmp.n, label %return, label %for.body6.preheader24, !dbg !852

for.body6.preheader24:                            ; preds = %for.body6.preheader, %middle.block
  %i.119.ph = phi i32 [ 0, %for.body6.preheader ], [ %n.vec, %middle.block ]
  br label %for.body6, !dbg !852

for.body6:                                        ; preds = %for.body6.preheader24, %for.body6
  %i.119 = phi i32 [ %inc9, %for.body6 ], [ %i.119.ph, %for.body6.preheader24 ]
    #dbg_value(i32 %i.119, !851, !DIExpression(), !834)
  %arrayidx7 = getelementptr inbounds nuw i8, ptr %m, i32 %i.119, !dbg !869
  store i8 0, ptr %arrayidx7, align 1, !dbg !870
  %inc9 = add nuw i32 %i.119, 1, !dbg !868
    #dbg_value(i32 %inc9, !851, !DIExpression(), !834)
  %exitcond.not = icmp eq i32 %inc9, %smlen, !dbg !866
  br i1 %exitcond.not, label %return, label %for.body6, !dbg !852, !llvm.loop !873

return:                                           ; preds = %for.body, %for.body6, %middle.block, %for.cond.preheader, %badsig
  %retval.0 = phi i32 [ -1, %badsig ], [ 0, %for.cond.preheader ], [ -1, %middle.block ], [ -1, %for.body6 ], [ 0, %for.body ], !dbg !834
  ret i32 %retval.0, !dbg !874
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyvec_matrix_expand(ptr nocapture noundef writeonly %mat, ptr nocapture noundef readonly %rho) local_unnamed_addr #2 !dbg !875 {
entry:
    #dbg_value(ptr %mat, !880, !DIExpression(), !881)
    #dbg_value(ptr %rho, !882, !DIExpression(), !881)
    #dbg_value(i32 0, !883, !DIExpression(), !881)
    #dbg_value(i32 0, !883, !DIExpression(), !881)
    #dbg_value(i32 0, !884, !DIExpression(), !881)
    #dbg_value(i32 0, !884, !DIExpression(), !881)
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef %mat, ptr noundef %rho, i16 noundef zeroext 0) #10, !dbg !885
    #dbg_value(i32 1, !884, !DIExpression(), !881)
  %arrayidx4.1 = getelementptr inbounds nuw i8, ptr %mat, i32 1024, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.1, ptr noundef %rho, i16 noundef zeroext 1) #10, !dbg !885
    #dbg_value(i32 2, !884, !DIExpression(), !881)
  %arrayidx4.2 = getelementptr inbounds nuw i8, ptr %mat, i32 2048, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.2, ptr noundef %rho, i16 noundef zeroext 2) #10, !dbg !885
    #dbg_value(i32 3, !884, !DIExpression(), !881)
  %arrayidx4.3 = getelementptr inbounds nuw i8, ptr %mat, i32 3072, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.3, ptr noundef %rho, i16 noundef zeroext 3) #10, !dbg !885
    #dbg_value(i32 4, !884, !DIExpression(), !881)
    #dbg_value(i32 1, !883, !DIExpression(), !881)
    #dbg_value(i32 0, !884, !DIExpression(), !881)
    #dbg_value(i32 0, !884, !DIExpression(), !881)
  %arrayidx4.19 = getelementptr inbounds nuw i8, ptr %mat, i32 4096, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.19, ptr noundef %rho, i16 noundef zeroext 256) #10, !dbg !885
    #dbg_value(i32 1, !884, !DIExpression(), !881)
  %arrayidx4.1.1 = getelementptr inbounds nuw i8, ptr %mat, i32 5120, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.1.1, ptr noundef %rho, i16 noundef zeroext 257) #10, !dbg !885
    #dbg_value(i32 2, !884, !DIExpression(), !881)
  %arrayidx4.2.1 = getelementptr inbounds nuw i8, ptr %mat, i32 6144, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.2.1, ptr noundef %rho, i16 noundef zeroext 258) #10, !dbg !885
    #dbg_value(i32 3, !884, !DIExpression(), !881)
  %arrayidx4.3.1 = getelementptr inbounds nuw i8, ptr %mat, i32 7168, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.3.1, ptr noundef %rho, i16 noundef zeroext 259) #10, !dbg !885
    #dbg_value(i32 4, !884, !DIExpression(), !881)
    #dbg_value(i32 2, !883, !DIExpression(), !881)
    #dbg_value(i32 0, !884, !DIExpression(), !881)
    #dbg_value(i32 0, !884, !DIExpression(), !881)
  %arrayidx4.211 = getelementptr inbounds nuw i8, ptr %mat, i32 8192, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.211, ptr noundef %rho, i16 noundef zeroext 512) #10, !dbg !885
    #dbg_value(i32 1, !884, !DIExpression(), !881)
  %arrayidx4.1.2 = getelementptr inbounds nuw i8, ptr %mat, i32 9216, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.1.2, ptr noundef %rho, i16 noundef zeroext 513) #10, !dbg !885
    #dbg_value(i32 2, !884, !DIExpression(), !881)
  %arrayidx4.2.2 = getelementptr inbounds nuw i8, ptr %mat, i32 10240, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.2.2, ptr noundef %rho, i16 noundef zeroext 514) #10, !dbg !885
    #dbg_value(i32 3, !884, !DIExpression(), !881)
  %arrayidx4.3.2 = getelementptr inbounds nuw i8, ptr %mat, i32 11264, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.3.2, ptr noundef %rho, i16 noundef zeroext 515) #10, !dbg !885
    #dbg_value(i32 4, !884, !DIExpression(), !881)
    #dbg_value(i32 3, !883, !DIExpression(), !881)
    #dbg_value(i32 0, !884, !DIExpression(), !881)
    #dbg_value(i32 0, !884, !DIExpression(), !881)
  %arrayidx4.313 = getelementptr inbounds nuw i8, ptr %mat, i32 12288, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.313, ptr noundef %rho, i16 noundef zeroext 768) #10, !dbg !885
    #dbg_value(i32 1, !884, !DIExpression(), !881)
  %arrayidx4.1.3 = getelementptr inbounds nuw i8, ptr %mat, i32 13312, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.1.3, ptr noundef %rho, i16 noundef zeroext 769) #10, !dbg !885
    #dbg_value(i32 2, !884, !DIExpression(), !881)
  %arrayidx4.2.3 = getelementptr inbounds nuw i8, ptr %mat, i32 14336, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.2.3, ptr noundef %rho, i16 noundef zeroext 770) #10, !dbg !885
    #dbg_value(i32 3, !884, !DIExpression(), !881)
  %arrayidx4.3.3 = getelementptr inbounds nuw i8, ptr %mat, i32 15360, !dbg !890
  tail call void @pqcrystals_dilithium2_ref_poly_uniform(ptr noundef nonnull %arrayidx4.3.3, ptr noundef %rho, i16 noundef zeroext 771) #10, !dbg !885
    #dbg_value(i32 4, !884, !DIExpression(), !881)
    #dbg_value(i32 4, !883, !DIExpression(), !881)
  ret void, !dbg !891
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyvec_matrix_pointwise_montgomery(ptr nocapture noundef %t, ptr nocapture noundef readonly %mat, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !892 {
entry:
    #dbg_value(ptr %t, !898, !DIExpression(), !899)
    #dbg_value(ptr %mat, !900, !DIExpression(), !899)
    #dbg_value(ptr %v, !901, !DIExpression(), !899)
    #dbg_value(i32 0, !902, !DIExpression(), !899)
    #dbg_value(i32 0, !902, !DIExpression(), !899)
  tail call void @pqcrystals_dilithium2_ref_polyvecl_pointwise_acc_montgomery(ptr noundef %t, ptr noundef %mat, ptr noundef %v) #10, !dbg !903
    #dbg_value(i32 1, !902, !DIExpression(), !899)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %t, i32 1024, !dbg !906
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %mat, i32 4096, !dbg !907
  tail call void @pqcrystals_dilithium2_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.1, ptr noundef nonnull %arrayidx1.1, ptr noundef %v) #10, !dbg !903
    #dbg_value(i32 2, !902, !DIExpression(), !899)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %t, i32 2048, !dbg !906
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %mat, i32 8192, !dbg !907
  tail call void @pqcrystals_dilithium2_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.2, ptr noundef nonnull %arrayidx1.2, ptr noundef %v) #10, !dbg !903
    #dbg_value(i32 3, !902, !DIExpression(), !899)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %t, i32 3072, !dbg !906
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %mat, i32 12288, !dbg !907
  tail call void @pqcrystals_dilithium2_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.3, ptr noundef nonnull %arrayidx1.3, ptr noundef %v) #10, !dbg !903
    #dbg_value(i32 4, !902, !DIExpression(), !899)
  ret void, !dbg !908
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyvecl_pointwise_acc_montgomery(ptr nocapture noundef %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !909 {
entry:
  %t = alloca [256 x i32], align 4
    #dbg_value(ptr %w, !912, !DIExpression(), !913)
    #dbg_value(ptr %u, !914, !DIExpression(), !913)
    #dbg_value(ptr %v, !915, !DIExpression(), !913)
    #dbg_declare(ptr %t, !916, !DIExpression(), !917)
    #dbg_value(ptr %w, !918, !DIExpression(), !924)
    #dbg_value(ptr %u, !926, !DIExpression(), !924)
    #dbg_value(ptr %v, !927, !DIExpression(), !924)
    #dbg_value(i32 0, !928, !DIExpression(), !924)
  br label %for.body.i, !dbg !929

for.body.i:                                       ; preds = %for.body.i, %entry
  %i.05.i = phi i32 [ 0, %entry ], [ %inc.i, %for.body.i ]
    #dbg_value(i32 %i.05.i, !928, !DIExpression(), !924)
  %arrayidx.i = getelementptr inbounds nuw [256 x i32], ptr %u, i32 0, i32 %i.05.i, !dbg !931
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !931
  %conv.i = sext i32 %0 to i64, !dbg !933
  %arrayidx1.i = getelementptr inbounds nuw [256 x i32], ptr %v, i32 0, i32 %i.05.i, !dbg !934
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !934
  %conv2.i = sext i32 %1 to i64, !dbg !934
  %mul.i = mul nsw i64 %conv2.i, %conv.i, !dbg !935
    #dbg_value(i64 %mul.i, !936, !DIExpression(), !941)
  %2 = trunc i64 %mul.i to i32, !dbg !943
  %conv2.i.i = mul i32 %2, 58728449, !dbg !943
    #dbg_value(i32 %conv2.i.i, !944, !DIExpression(), !941)
  %conv3.i.i = sext i32 %conv2.i.i to i64, !dbg !945
  %mul4.neg.i.i = mul nsw i64 %conv3.i.i, -8380417, !dbg !946
  %sub.i.i = add nsw i64 %mul4.neg.i.i, %mul.i, !dbg !947
  %shr.i.i = lshr i64 %sub.i.i, 32, !dbg !948
  %conv5.i.i = trunc nuw i64 %shr.i.i to i32, !dbg !949
    #dbg_value(i32 %conv5.i.i, !944, !DIExpression(), !941)
  %arrayidx3.i = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i, !dbg !950
  store i32 %conv5.i.i, ptr %arrayidx3.i, align 4, !dbg !951
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !952
    #dbg_value(i32 %inc.i, !928, !DIExpression(), !924)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !953
  br i1 %exitcond.not.i, label %for.body.i8, label %for.body.i, !dbg !929, !llvm.loop !954

for.body.i8:                                      ; preds = %for.body.i, %for.body.i8
  %i.05.i9 = phi i32 [ %inc.i22, %for.body.i8 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i9, !928, !DIExpression(), !956)
  %arrayidx.i10 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i9, !dbg !961
  %3 = load i32, ptr %arrayidx.i10, align 4, !dbg !961
  %conv.i11 = sext i32 %3 to i64, !dbg !962
  %arrayidx1.i12 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i9, !dbg !963
  %4 = load i32, ptr %arrayidx1.i12, align 4, !dbg !963
  %conv2.i13 = sext i32 %4 to i64, !dbg !963
  %mul.i14 = mul nsw i64 %conv2.i13, %conv.i11, !dbg !964
    #dbg_value(i64 %mul.i14, !936, !DIExpression(), !965)
  %5 = trunc i64 %mul.i14 to i32, !dbg !967
  %conv2.i.i15 = mul i32 %5, 58728449, !dbg !967
    #dbg_value(i32 %conv2.i.i15, !944, !DIExpression(), !965)
  %conv3.i.i16 = sext i32 %conv2.i.i15 to i64, !dbg !968
  %mul4.neg.i.i17 = mul nsw i64 %conv3.i.i16, -8380417, !dbg !969
  %sub.i.i18 = add nsw i64 %mul4.neg.i.i17, %mul.i14, !dbg !970
  %shr.i.i19 = lshr i64 %sub.i.i18, 32, !dbg !971
  %conv5.i.i20 = trunc nuw i64 %shr.i.i19 to i32, !dbg !972
    #dbg_value(i32 %conv5.i.i20, !944, !DIExpression(), !965)
  %arrayidx3.i21 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i9, !dbg !973
  store i32 %conv5.i.i20, ptr %arrayidx3.i21, align 4, !dbg !974
  %inc.i22 = add nuw nsw i32 %i.05.i9, 1, !dbg !975
    #dbg_value(i32 %inc.i22, !928, !DIExpression(), !956)
  %exitcond.not.i23 = icmp eq i32 %inc.i22, 256, !dbg !976
  br i1 %exitcond.not.i23, label %for.body.i25, label %for.body.i8, !dbg !977, !llvm.loop !978

for.body.i25:                                     ; preds = %for.body.i8, %for.body.i25
  %i.05.i26 = phi i32 [ %inc.i29, %for.body.i25 ], [ 0, %for.body.i8 ]
    #dbg_value(i32 %i.05.i26, !980, !DIExpression(), !982)
  %arrayidx.i27 = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i26, !dbg !984
  %6 = load i32, ptr %arrayidx.i27, align 4, !dbg !984
  %arrayidx1.i28 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i26, !dbg !987
  %7 = load i32, ptr %arrayidx1.i28, align 4, !dbg !987
  %add.i = add nsw i32 %7, %6, !dbg !988
  store i32 %add.i, ptr %arrayidx.i27, align 4, !dbg !989
  %inc.i29 = add nuw nsw i32 %i.05.i26, 1, !dbg !990
    #dbg_value(i32 %inc.i29, !980, !DIExpression(), !982)
  %exitcond.not.i30 = icmp eq i32 %inc.i29, 256, !dbg !991
  br i1 %exitcond.not.i30, label %for.body.i8.1, label %for.body.i25, !dbg !992, !llvm.loop !993

for.body.i8.1:                                    ; preds = %for.body.i25, %for.body.i8.1
  %i.05.i9.1 = phi i32 [ %inc.i22.1, %for.body.i8.1 ], [ 0, %for.body.i25 ]
    #dbg_value(i32 %i.05.i9.1, !928, !DIExpression(), !956)
  %arrayidx.i10.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i9.1, !dbg !961
  %8 = load i32, ptr %arrayidx.i10.1, align 4, !dbg !961
  %conv.i11.1 = sext i32 %8 to i64, !dbg !962
  %arrayidx1.i12.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i9.1, !dbg !963
  %9 = load i32, ptr %arrayidx1.i12.1, align 4, !dbg !963
  %conv2.i13.1 = sext i32 %9 to i64, !dbg !963
  %mul.i14.1 = mul nsw i64 %conv2.i13.1, %conv.i11.1, !dbg !964
    #dbg_value(i64 %mul.i14.1, !936, !DIExpression(), !965)
  %10 = trunc i64 %mul.i14.1 to i32, !dbg !967
  %conv2.i.i15.1 = mul i32 %10, 58728449, !dbg !967
    #dbg_value(i32 %conv2.i.i15.1, !944, !DIExpression(), !965)
  %conv3.i.i16.1 = sext i32 %conv2.i.i15.1 to i64, !dbg !968
  %mul4.neg.i.i17.1 = mul nsw i64 %conv3.i.i16.1, -8380417, !dbg !969
  %sub.i.i18.1 = add nsw i64 %mul4.neg.i.i17.1, %mul.i14.1, !dbg !970
  %shr.i.i19.1 = lshr i64 %sub.i.i18.1, 32, !dbg !971
  %conv5.i.i20.1 = trunc nuw i64 %shr.i.i19.1 to i32, !dbg !972
    #dbg_value(i32 %conv5.i.i20.1, !944, !DIExpression(), !965)
  %arrayidx3.i21.1 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i9.1, !dbg !973
  store i32 %conv5.i.i20.1, ptr %arrayidx3.i21.1, align 4, !dbg !974
  %inc.i22.1 = add nuw nsw i32 %i.05.i9.1, 1, !dbg !975
    #dbg_value(i32 %inc.i22.1, !928, !DIExpression(), !956)
  %exitcond.not.i23.1 = icmp eq i32 %inc.i22.1, 256, !dbg !976
  br i1 %exitcond.not.i23.1, label %for.body.i25.1, label %for.body.i8.1, !dbg !977, !llvm.loop !978

for.body.i25.1:                                   ; preds = %for.body.i8.1, %for.body.i25.1
  %i.05.i26.1 = phi i32 [ %inc.i29.1, %for.body.i25.1 ], [ 0, %for.body.i8.1 ]
    #dbg_value(i32 %i.05.i26.1, !980, !DIExpression(), !982)
  %arrayidx.i27.1 = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i26.1, !dbg !984
  %11 = load i32, ptr %arrayidx.i27.1, align 4, !dbg !984
  %arrayidx1.i28.1 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i26.1, !dbg !987
  %12 = load i32, ptr %arrayidx1.i28.1, align 4, !dbg !987
  %add.i.1 = add nsw i32 %12, %11, !dbg !988
  store i32 %add.i.1, ptr %arrayidx.i27.1, align 4, !dbg !989
  %inc.i29.1 = add nuw nsw i32 %i.05.i26.1, 1, !dbg !990
    #dbg_value(i32 %inc.i29.1, !980, !DIExpression(), !982)
  %exitcond.not.i30.1 = icmp eq i32 %inc.i29.1, 256, !dbg !991
  br i1 %exitcond.not.i30.1, label %for.body.i8.2, label %for.body.i25.1, !dbg !992, !llvm.loop !993

for.body.i8.2:                                    ; preds = %for.body.i25.1, %for.body.i8.2
  %i.05.i9.2 = phi i32 [ %inc.i22.2, %for.body.i8.2 ], [ 0, %for.body.i25.1 ]
    #dbg_value(i32 %i.05.i9.2, !928, !DIExpression(), !956)
  %arrayidx.i10.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i9.2, !dbg !961
  %13 = load i32, ptr %arrayidx.i10.2, align 4, !dbg !961
  %conv.i11.2 = sext i32 %13 to i64, !dbg !962
  %arrayidx1.i12.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i9.2, !dbg !963
  %14 = load i32, ptr %arrayidx1.i12.2, align 4, !dbg !963
  %conv2.i13.2 = sext i32 %14 to i64, !dbg !963
  %mul.i14.2 = mul nsw i64 %conv2.i13.2, %conv.i11.2, !dbg !964
    #dbg_value(i64 %mul.i14.2, !936, !DIExpression(), !965)
  %15 = trunc i64 %mul.i14.2 to i32, !dbg !967
  %conv2.i.i15.2 = mul i32 %15, 58728449, !dbg !967
    #dbg_value(i32 %conv2.i.i15.2, !944, !DIExpression(), !965)
  %conv3.i.i16.2 = sext i32 %conv2.i.i15.2 to i64, !dbg !968
  %mul4.neg.i.i17.2 = mul nsw i64 %conv3.i.i16.2, -8380417, !dbg !969
  %sub.i.i18.2 = add nsw i64 %mul4.neg.i.i17.2, %mul.i14.2, !dbg !970
  %shr.i.i19.2 = lshr i64 %sub.i.i18.2, 32, !dbg !971
  %conv5.i.i20.2 = trunc nuw i64 %shr.i.i19.2 to i32, !dbg !972
    #dbg_value(i32 %conv5.i.i20.2, !944, !DIExpression(), !965)
  %arrayidx3.i21.2 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i9.2, !dbg !973
  store i32 %conv5.i.i20.2, ptr %arrayidx3.i21.2, align 4, !dbg !974
  %inc.i22.2 = add nuw nsw i32 %i.05.i9.2, 1, !dbg !975
    #dbg_value(i32 %inc.i22.2, !928, !DIExpression(), !956)
  %exitcond.not.i23.2 = icmp eq i32 %inc.i22.2, 256, !dbg !976
  br i1 %exitcond.not.i23.2, label %for.body.i25.2, label %for.body.i8.2, !dbg !977, !llvm.loop !978

for.body.i25.2:                                   ; preds = %for.body.i8.2, %for.body.i25.2
  %i.05.i26.2 = phi i32 [ %inc.i29.2, %for.body.i25.2 ], [ 0, %for.body.i8.2 ]
    #dbg_value(i32 %i.05.i26.2, !980, !DIExpression(), !982)
  %arrayidx.i27.2 = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i26.2, !dbg !984
  %16 = load i32, ptr %arrayidx.i27.2, align 4, !dbg !984
  %arrayidx1.i28.2 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i26.2, !dbg !987
  %17 = load i32, ptr %arrayidx1.i28.2, align 4, !dbg !987
  %add.i.2 = add nsw i32 %17, %16, !dbg !988
  store i32 %add.i.2, ptr %arrayidx.i27.2, align 4, !dbg !989
  %inc.i29.2 = add nuw nsw i32 %i.05.i26.2, 1, !dbg !990
    #dbg_value(i32 %inc.i29.2, !980, !DIExpression(), !982)
  %exitcond.not.i30.2 = icmp eq i32 %inc.i29.2, 256, !dbg !991
  br i1 %exitcond.not.i30.2, label %pqcrystals_dilithium2_ref_poly_add.exit.2, label %for.body.i25.2, !dbg !992, !llvm.loop !993

pqcrystals_dilithium2_ref_poly_add.exit.2:        ; preds = %for.body.i25.2
    #dbg_value(i32 4, !995, !DIExpression(), !913)
  ret void, !dbg !996
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyvecl_uniform_eta(ptr nocapture noundef writeonly %v, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !997 {
entry:
    #dbg_value(ptr %v, !1000, !DIExpression(), !1001)
    #dbg_value(ptr %seed, !1002, !DIExpression(), !1001)
    #dbg_value(i16 %nonce, !1003, !DIExpression(), !1001)
    #dbg_value(i32 0, !1004, !DIExpression(), !1001)
    #dbg_value(i32 0, !1004, !DIExpression(), !1001)
    #dbg_value(i16 %nonce, !1003, !DIExpression(), !1001)
  %inc = add i16 %nonce, 1, !dbg !1005
    #dbg_value(i16 %inc, !1003, !DIExpression(), !1001)
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_eta(ptr noundef %v, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1008
    #dbg_value(i32 1, !1004, !DIExpression(), !1001)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1009
  %inc.1 = add i16 %nonce, 2, !dbg !1005
    #dbg_value(i16 %inc.1, !1003, !DIExpression(), !1001)
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.1, ptr noundef %seed, i16 noundef zeroext %inc) #10, !dbg !1008
    #dbg_value(i32 2, !1004, !DIExpression(), !1001)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1009
  %inc.2 = add i16 %nonce, 3, !dbg !1005
    #dbg_value(i16 %inc.2, !1003, !DIExpression(), !1001)
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.2, ptr noundef %seed, i16 noundef zeroext %inc.1) #10, !dbg !1008
    #dbg_value(i32 3, !1004, !DIExpression(), !1001)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1009
    #dbg_value(i16 %nonce, !1003, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1001)
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.3, ptr noundef %seed, i16 noundef zeroext %inc.2) #10, !dbg !1008
    #dbg_value(i32 4, !1004, !DIExpression(), !1001)
  ret void, !dbg !1010
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyvecl_uniform_gamma1(ptr nocapture noundef writeonly %v, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1011 {
entry:
    #dbg_value(ptr %v, !1012, !DIExpression(), !1013)
    #dbg_value(ptr %seed, !1014, !DIExpression(), !1013)
    #dbg_value(i16 %nonce, !1015, !DIExpression(), !1013)
    #dbg_value(i32 0, !1016, !DIExpression(), !1013)
  %conv = zext i16 %nonce to i32
  %mul = shl nuw nsw i32 %conv, 2
    #dbg_value(i32 0, !1016, !DIExpression(), !1013)
    #dbg_value(i32 0, !1016, !DIExpression(), !1013)
  %conv1 = trunc i32 %mul to i16, !dbg !1017
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_gamma1(ptr noundef %v, ptr noundef %seed, i16 noundef zeroext %conv1) #10, !dbg !1020
    #dbg_value(i32 1, !1016, !DIExpression(), !1013)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1021
  %0 = trunc i32 %mul to i16, !dbg !1017
  %conv1.1 = or disjoint i16 %0, 1, !dbg !1017
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.1, ptr noundef %seed, i16 noundef zeroext %conv1.1) #10, !dbg !1020
    #dbg_value(i32 2, !1016, !DIExpression(), !1013)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1021
  %1 = trunc i32 %mul to i16, !dbg !1017
  %conv1.2 = or disjoint i16 %1, 2, !dbg !1017
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.2, ptr noundef %seed, i16 noundef zeroext %conv1.2) #10, !dbg !1020
    #dbg_value(i32 3, !1016, !DIExpression(), !1013)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1021
  %2 = trunc i32 %mul to i16, !dbg !1017
  %conv1.3 = or disjoint i16 %2, 3, !dbg !1017
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.3, ptr noundef %seed, i16 noundef zeroext %conv1.3) #10, !dbg !1020
    #dbg_value(i32 4, !1016, !DIExpression(), !1013)
  ret void, !dbg !1022
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyvecl_reduce(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1023 {
entry:
    #dbg_value(ptr %v, !1026, !DIExpression(), !1027)
    #dbg_value(i32 0, !1028, !DIExpression(), !1027)
    #dbg_value(i32 0, !1028, !DIExpression(), !1027)
  br label %for.body.i, !dbg !1029

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1035, !DIExpression(), !1036)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1037
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1037
    #dbg_value(i32 %0, !1039, !DIExpression(), !1043)
  %add.i.i = add nsw i32 %0, 4194304, !dbg !1045
  %shr.i.i = ashr i32 %add.i.i, 23, !dbg !1046
    #dbg_value(i32 %shr.i.i, !1047, !DIExpression(), !1043)
  %mul.neg.i.i = mul nsw i32 %shr.i.i, -8380417, !dbg !1048
  %sub.i.i = add i32 %mul.neg.i.i, %0, !dbg !1049
    #dbg_value(i32 %sub.i.i, !1047, !DIExpression(), !1043)
  store i32 %sub.i.i, ptr %arrayidx.i, align 4, !dbg !1050
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1051
    #dbg_value(i32 %inc.i, !1035, !DIExpression(), !1036)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1052
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1029, !llvm.loop !1053

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1035, !DIExpression(), !1036)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1037
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1037
    #dbg_value(i32 %1, !1039, !DIExpression(), !1043)
  %add.i.i.1 = add nsw i32 %1, 4194304, !dbg !1045
  %shr.i.i.1 = ashr i32 %add.i.i.1, 23, !dbg !1046
    #dbg_value(i32 %shr.i.i.1, !1047, !DIExpression(), !1043)
  %mul.neg.i.i.1 = mul nsw i32 %shr.i.i.1, -8380417, !dbg !1048
  %sub.i.i.1 = add i32 %mul.neg.i.i.1, %1, !dbg !1049
    #dbg_value(i32 %sub.i.i.1, !1047, !DIExpression(), !1043)
  store i32 %sub.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1050
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1051
    #dbg_value(i32 %inc.i.1, !1035, !DIExpression(), !1036)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1052
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1029, !llvm.loop !1053

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1035, !DIExpression(), !1036)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1037
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1037
    #dbg_value(i32 %2, !1039, !DIExpression(), !1043)
  %add.i.i.2 = add nsw i32 %2, 4194304, !dbg !1045
  %shr.i.i.2 = ashr i32 %add.i.i.2, 23, !dbg !1046
    #dbg_value(i32 %shr.i.i.2, !1047, !DIExpression(), !1043)
  %mul.neg.i.i.2 = mul nsw i32 %shr.i.i.2, -8380417, !dbg !1048
  %sub.i.i.2 = add i32 %mul.neg.i.i.2, %2, !dbg !1049
    #dbg_value(i32 %sub.i.i.2, !1047, !DIExpression(), !1043)
  store i32 %sub.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1050
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1051
    #dbg_value(i32 %inc.i.2, !1035, !DIExpression(), !1036)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1052
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1029, !llvm.loop !1053

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1035, !DIExpression(), !1036)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1037
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1037
    #dbg_value(i32 %3, !1039, !DIExpression(), !1043)
  %add.i.i.3 = add nsw i32 %3, 4194304, !dbg !1045
  %shr.i.i.3 = ashr i32 %add.i.i.3, 23, !dbg !1046
    #dbg_value(i32 %shr.i.i.3, !1047, !DIExpression(), !1043)
  %mul.neg.i.i.3 = mul nsw i32 %shr.i.i.3, -8380417, !dbg !1048
  %sub.i.i.3 = add i32 %mul.neg.i.i.3, %3, !dbg !1049
    #dbg_value(i32 %sub.i.i.3, !1047, !DIExpression(), !1043)
  store i32 %sub.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1050
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1051
    #dbg_value(i32 %inc.i.3, !1035, !DIExpression(), !1036)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1052
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_reduce.exit.3, label %for.body.i.3, !dbg !1029, !llvm.loop !1053

pqcrystals_dilithium2_ref_poly_reduce.exit.3:     ; preds = %for.body.i.3
    #dbg_value(i32 4, !1028, !DIExpression(), !1027)
  ret void, !dbg !1055
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyvecl_add(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1056 {
entry:
    #dbg_value(ptr %w, !1059, !DIExpression(), !1060)
    #dbg_value(ptr %u, !1061, !DIExpression(), !1060)
    #dbg_value(ptr %v, !1062, !DIExpression(), !1060)
    #dbg_value(i32 0, !1063, !DIExpression(), !1060)
    #dbg_value(i32 0, !1063, !DIExpression(), !1060)
  br label %for.body.i, !dbg !1064

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !980, !DIExpression(), !1068)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1069
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1069
  %arrayidx1.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1070
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1070
  %add.i = add nsw i32 %1, %0, !dbg !1071
  %arrayidx2.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1072
  store i32 %add.i, ptr %arrayidx2.i, align 4, !dbg !1073
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1074
    #dbg_value(i32 %inc.i, !980, !DIExpression(), !1068)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1075
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1064, !llvm.loop !1076

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !980, !DIExpression(), !1068)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1069
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1069
  %arrayidx1.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1070
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1070
  %add.i.1 = add nsw i32 %3, %2, !dbg !1071
  %arrayidx2.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1072
  store i32 %add.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1073
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1074
    #dbg_value(i32 %inc.i.1, !980, !DIExpression(), !1068)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1075
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1064, !llvm.loop !1076

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !980, !DIExpression(), !1068)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1069
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1069
  %arrayidx1.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1070
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1070
  %add.i.2 = add nsw i32 %5, %4, !dbg !1071
  %arrayidx2.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1072
  store i32 %add.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1073
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1074
    #dbg_value(i32 %inc.i.2, !980, !DIExpression(), !1068)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1075
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1064, !llvm.loop !1076

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !980, !DIExpression(), !1068)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1069
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1069
  %arrayidx1.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1070
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1070
  %add.i.3 = add nsw i32 %7, %6, !dbg !1071
  %arrayidx2.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1072
  store i32 %add.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1073
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1074
    #dbg_value(i32 %inc.i.3, !980, !DIExpression(), !1068)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1075
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_add.exit.3, label %for.body.i.3, !dbg !1064, !llvm.loop !1076

pqcrystals_dilithium2_ref_poly_add.exit.3:        ; preds = %for.body.i.3
    #dbg_value(i32 4, !1063, !DIExpression(), !1060)
  ret void, !dbg !1078
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyvecl_ntt(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1079 {
entry:
    #dbg_value(ptr %v, !1080, !DIExpression(), !1081)
    #dbg_value(i32 0, !1082, !DIExpression(), !1081)
    #dbg_value(i32 0, !1082, !DIExpression(), !1081)
    #dbg_value(ptr %v, !547, !DIExpression(), !1083)
  tail call void @pqcrystals_dilithium2_ref_ntt(ptr noundef %v) #10, !dbg !1087
    #dbg_value(i32 1, !1082, !DIExpression(), !1081)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1088
    #dbg_value(ptr %arrayidx.1, !547, !DIExpression(), !1083)
  tail call void @pqcrystals_dilithium2_ref_ntt(ptr noundef nonnull %arrayidx.1) #10, !dbg !1087
    #dbg_value(i32 2, !1082, !DIExpression(), !1081)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1088
    #dbg_value(ptr %arrayidx.2, !547, !DIExpression(), !1083)
  tail call void @pqcrystals_dilithium2_ref_ntt(ptr noundef nonnull %arrayidx.2) #10, !dbg !1087
    #dbg_value(i32 3, !1082, !DIExpression(), !1081)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1088
    #dbg_value(ptr %arrayidx.3, !547, !DIExpression(), !1083)
  tail call void @pqcrystals_dilithium2_ref_ntt(ptr noundef nonnull %arrayidx.3) #10, !dbg !1087
    #dbg_value(i32 4, !1082, !DIExpression(), !1081)
  ret void, !dbg !1089
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyvecl_invntt_tomont(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1090 {
entry:
    #dbg_value(ptr %v, !1091, !DIExpression(), !1092)
    #dbg_value(i32 0, !1093, !DIExpression(), !1092)
    #dbg_value(i32 0, !1093, !DIExpression(), !1092)
    #dbg_value(ptr %v, !1094, !DIExpression(), !1096)
  tail call void @pqcrystals_dilithium2_ref_invntt_tomont(ptr noundef %v) #10, !dbg !1100
    #dbg_value(i32 1, !1093, !DIExpression(), !1092)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1101
    #dbg_value(ptr %arrayidx.1, !1094, !DIExpression(), !1096)
  tail call void @pqcrystals_dilithium2_ref_invntt_tomont(ptr noundef nonnull %arrayidx.1) #10, !dbg !1100
    #dbg_value(i32 2, !1093, !DIExpression(), !1092)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1101
    #dbg_value(ptr %arrayidx.2, !1094, !DIExpression(), !1096)
  tail call void @pqcrystals_dilithium2_ref_invntt_tomont(ptr noundef nonnull %arrayidx.2) #10, !dbg !1100
    #dbg_value(i32 3, !1093, !DIExpression(), !1092)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1101
    #dbg_value(ptr %arrayidx.3, !1094, !DIExpression(), !1096)
  tail call void @pqcrystals_dilithium2_ref_invntt_tomont(ptr noundef nonnull %arrayidx.3) #10, !dbg !1100
    #dbg_value(i32 4, !1093, !DIExpression(), !1092)
  ret void, !dbg !1102
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyvecl_pointwise_poly_montgomery(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1103 {
entry:
    #dbg_value(ptr %r, !1106, !DIExpression(), !1107)
    #dbg_value(ptr %a, !1108, !DIExpression(), !1107)
    #dbg_value(ptr %v, !1109, !DIExpression(), !1107)
    #dbg_value(i32 0, !1110, !DIExpression(), !1107)
    #dbg_value(i32 0, !1110, !DIExpression(), !1107)
  br label %for.body.i, !dbg !1111

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !928, !DIExpression(), !1115)
  %arrayidx.i = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i, !dbg !1116
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1116
  %conv.i = sext i32 %0 to i64, !dbg !1117
  %arrayidx1.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1118
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1118
  %conv2.i = sext i32 %1 to i64, !dbg !1118
  %mul.i = mul nsw i64 %conv2.i, %conv.i, !dbg !1119
    #dbg_value(i64 %mul.i, !936, !DIExpression(), !1120)
  %2 = trunc i64 %mul.i to i32, !dbg !1122
  %conv2.i.i = mul i32 %2, 58728449, !dbg !1122
    #dbg_value(i32 %conv2.i.i, !944, !DIExpression(), !1120)
  %conv3.i.i = sext i32 %conv2.i.i to i64, !dbg !1123
  %mul4.neg.i.i = mul nsw i64 %conv3.i.i, -8380417, !dbg !1124
  %sub.i.i = add nsw i64 %mul4.neg.i.i, %mul.i, !dbg !1125
  %shr.i.i = lshr i64 %sub.i.i, 32, !dbg !1126
  %conv5.i.i = trunc nuw i64 %shr.i.i to i32, !dbg !1127
    #dbg_value(i32 %conv5.i.i, !944, !DIExpression(), !1120)
  %arrayidx3.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %r, i32 0, i32 0, i32 %i.05.i, !dbg !1128
  store i32 %conv5.i.i, ptr %arrayidx3.i, align 4, !dbg !1129
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1130
    #dbg_value(i32 %inc.i, !928, !DIExpression(), !1115)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1131
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1111, !llvm.loop !1132

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !928, !DIExpression(), !1115)
  %arrayidx.i.1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.1, !dbg !1116
  %3 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1116
  %conv.i.1 = sext i32 %3 to i64, !dbg !1117
  %arrayidx1.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1118
  %4 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1118
  %conv2.i.1 = sext i32 %4 to i64, !dbg !1118
  %mul.i.1 = mul nsw i64 %conv2.i.1, %conv.i.1, !dbg !1119
    #dbg_value(i64 %mul.i.1, !936, !DIExpression(), !1120)
  %5 = trunc i64 %mul.i.1 to i32, !dbg !1122
  %conv2.i.i.1 = mul i32 %5, 58728449, !dbg !1122
    #dbg_value(i32 %conv2.i.i.1, !944, !DIExpression(), !1120)
  %conv3.i.i.1 = sext i32 %conv2.i.i.1 to i64, !dbg !1123
  %mul4.neg.i.i.1 = mul nsw i64 %conv3.i.i.1, -8380417, !dbg !1124
  %sub.i.i.1 = add nsw i64 %mul4.neg.i.i.1, %mul.i.1, !dbg !1125
  %shr.i.i.1 = lshr i64 %sub.i.i.1, 32, !dbg !1126
  %conv5.i.i.1 = trunc nuw i64 %shr.i.i.1 to i32, !dbg !1127
    #dbg_value(i32 %conv5.i.i.1, !944, !DIExpression(), !1120)
  %arrayidx3.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %r, i32 0, i32 1, i32 %i.05.i.1, !dbg !1128
  store i32 %conv5.i.i.1, ptr %arrayidx3.i.1, align 4, !dbg !1129
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1130
    #dbg_value(i32 %inc.i.1, !928, !DIExpression(), !1115)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1131
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1111, !llvm.loop !1132

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !928, !DIExpression(), !1115)
  %arrayidx.i.2 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.2, !dbg !1116
  %6 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1116
  %conv.i.2 = sext i32 %6 to i64, !dbg !1117
  %arrayidx1.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1118
  %7 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1118
  %conv2.i.2 = sext i32 %7 to i64, !dbg !1118
  %mul.i.2 = mul nsw i64 %conv2.i.2, %conv.i.2, !dbg !1119
    #dbg_value(i64 %mul.i.2, !936, !DIExpression(), !1120)
  %8 = trunc i64 %mul.i.2 to i32, !dbg !1122
  %conv2.i.i.2 = mul i32 %8, 58728449, !dbg !1122
    #dbg_value(i32 %conv2.i.i.2, !944, !DIExpression(), !1120)
  %conv3.i.i.2 = sext i32 %conv2.i.i.2 to i64, !dbg !1123
  %mul4.neg.i.i.2 = mul nsw i64 %conv3.i.i.2, -8380417, !dbg !1124
  %sub.i.i.2 = add nsw i64 %mul4.neg.i.i.2, %mul.i.2, !dbg !1125
  %shr.i.i.2 = lshr i64 %sub.i.i.2, 32, !dbg !1126
  %conv5.i.i.2 = trunc nuw i64 %shr.i.i.2 to i32, !dbg !1127
    #dbg_value(i32 %conv5.i.i.2, !944, !DIExpression(), !1120)
  %arrayidx3.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %r, i32 0, i32 2, i32 %i.05.i.2, !dbg !1128
  store i32 %conv5.i.i.2, ptr %arrayidx3.i.2, align 4, !dbg !1129
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1130
    #dbg_value(i32 %inc.i.2, !928, !DIExpression(), !1115)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1131
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1111, !llvm.loop !1132

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !928, !DIExpression(), !1115)
  %arrayidx.i.3 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.3, !dbg !1116
  %9 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1116
  %conv.i.3 = sext i32 %9 to i64, !dbg !1117
  %arrayidx1.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1118
  %10 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1118
  %conv2.i.3 = sext i32 %10 to i64, !dbg !1118
  %mul.i.3 = mul nsw i64 %conv2.i.3, %conv.i.3, !dbg !1119
    #dbg_value(i64 %mul.i.3, !936, !DIExpression(), !1120)
  %11 = trunc i64 %mul.i.3 to i32, !dbg !1122
  %conv2.i.i.3 = mul i32 %11, 58728449, !dbg !1122
    #dbg_value(i32 %conv2.i.i.3, !944, !DIExpression(), !1120)
  %conv3.i.i.3 = sext i32 %conv2.i.i.3 to i64, !dbg !1123
  %mul4.neg.i.i.3 = mul nsw i64 %conv3.i.i.3, -8380417, !dbg !1124
  %sub.i.i.3 = add nsw i64 %mul4.neg.i.i.3, %mul.i.3, !dbg !1125
  %shr.i.i.3 = lshr i64 %sub.i.i.3, 32, !dbg !1126
  %conv5.i.i.3 = trunc nuw i64 %shr.i.i.3 to i32, !dbg !1127
    #dbg_value(i32 %conv5.i.i.3, !944, !DIExpression(), !1120)
  %arrayidx3.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %r, i32 0, i32 3, i32 %i.05.i.3, !dbg !1128
  store i32 %conv5.i.i.3, ptr %arrayidx3.i.3, align 4, !dbg !1129
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1130
    #dbg_value(i32 %inc.i.3, !928, !DIExpression(), !1115)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1131
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_pointwise_montgomery.exit.3, label %for.body.i.3, !dbg !1111, !llvm.loop !1132

pqcrystals_dilithium2_ref_poly_pointwise_montgomery.exit.3: ; preds = %for.body.i.3
    #dbg_value(i32 4, !1110, !DIExpression(), !1107)
  ret void, !dbg !1134
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium2_ref_polyvecl_chknorm(ptr nocapture noundef readonly %v, i32 noundef %bound) local_unnamed_addr #3 !dbg !1135 {
entry:
    #dbg_value(ptr %v, !1138, !DIExpression(), !1139)
    #dbg_value(i32 %bound, !1140, !DIExpression(), !1139)
    #dbg_value(i32 0, !1141, !DIExpression(), !1139)
  %cmp.i = icmp sgt i32 %bound, 1047552
  br i1 %cmp.i, label %return, label %for.body.i, !dbg !1142

for.cond.i:                                       ; preds = %for.body.i
  %inc.i = add nuw nsw i32 %i.09.i, 1, !dbg !1151
    #dbg_value(i32 %inc.i, !1154, !DIExpression(), !1155)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1156
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1157, !llvm.loop !1158

for.body.i:                                       ; preds = %entry, %for.cond.i
  %i.09.i = phi i32 [ %inc.i, %for.cond.i ], [ 0, %entry ]
    #dbg_value(i32 %i.09.i, !1154, !DIExpression(), !1155)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.09.i, !dbg !1160
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1160
    #dbg_value(i32 %0, !1162, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1155)
  %1 = tail call i32 @llvm.smin.i32(i32 %0, i32 0), !dbg !1163
  %and.i = shl i32 %1, 1, !dbg !1163
  %sub.i = sub nsw i32 %0, %and.i, !dbg !1164
    #dbg_value(i32 %sub.i, !1162, !DIExpression(), !1155)
  %cmp4.not.i = icmp slt i32 %sub.i, %bound, !dbg !1165
    #dbg_value(i32 %i.09.i, !1154, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1155)
  br i1 %cmp4.not.i, label %for.cond.i, label %return, !dbg !1165

for.body.i.1:                                     ; preds = %for.cond.i, %for.cond.i.1
  %i.09.i.1 = phi i32 [ %inc.i.1, %for.cond.i.1 ], [ 0, %for.cond.i ]
    #dbg_value(i32 %i.09.i.1, !1154, !DIExpression(), !1155)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.09.i.1, !dbg !1160
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1160
    #dbg_value(i32 %2, !1162, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1155)
  %3 = tail call i32 @llvm.smin.i32(i32 %2, i32 0), !dbg !1163
  %and.i.1 = shl i32 %3, 1, !dbg !1163
  %sub.i.1 = sub nsw i32 %2, %and.i.1, !dbg !1164
    #dbg_value(i32 %sub.i.1, !1162, !DIExpression(), !1155)
  %cmp4.not.i.1 = icmp slt i32 %sub.i.1, %bound, !dbg !1165
    #dbg_value(i32 %i.09.i.1, !1154, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1155)
  br i1 %cmp4.not.i.1, label %for.cond.i.1, label %return, !dbg !1165

for.cond.i.1:                                     ; preds = %for.body.i.1
  %inc.i.1 = add nuw nsw i32 %i.09.i.1, 1, !dbg !1151
    #dbg_value(i32 %inc.i.1, !1154, !DIExpression(), !1155)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1156
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1157, !llvm.loop !1158

for.body.i.2:                                     ; preds = %for.cond.i.1, %for.cond.i.2
  %i.09.i.2 = phi i32 [ %inc.i.2, %for.cond.i.2 ], [ 0, %for.cond.i.1 ]
    #dbg_value(i32 %i.09.i.2, !1154, !DIExpression(), !1155)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.09.i.2, !dbg !1160
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1160
    #dbg_value(i32 %4, !1162, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1155)
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 0), !dbg !1163
  %and.i.2 = shl i32 %5, 1, !dbg !1163
  %sub.i.2 = sub nsw i32 %4, %and.i.2, !dbg !1164
    #dbg_value(i32 %sub.i.2, !1162, !DIExpression(), !1155)
  %cmp4.not.i.2 = icmp slt i32 %sub.i.2, %bound, !dbg !1165
    #dbg_value(i32 %i.09.i.2, !1154, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1155)
  br i1 %cmp4.not.i.2, label %for.cond.i.2, label %return, !dbg !1165

for.cond.i.2:                                     ; preds = %for.body.i.2
  %inc.i.2 = add nuw nsw i32 %i.09.i.2, 1, !dbg !1151
    #dbg_value(i32 %inc.i.2, !1154, !DIExpression(), !1155)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1156
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1157, !llvm.loop !1158

for.body.i.3:                                     ; preds = %for.cond.i.2, %for.cond.i.3
  %i.09.i.3 = phi i32 [ %inc.i.3, %for.cond.i.3 ], [ 0, %for.cond.i.2 ]
    #dbg_value(i32 %i.09.i.3, !1154, !DIExpression(), !1155)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.09.i.3, !dbg !1160
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1160
    #dbg_value(i32 %6, !1162, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1155)
  %7 = tail call i32 @llvm.smin.i32(i32 %6, i32 0), !dbg !1163
  %and.i.3 = shl i32 %7, 1, !dbg !1163
  %sub.i.3 = sub nsw i32 %6, %and.i.3, !dbg !1164
    #dbg_value(i32 %sub.i.3, !1162, !DIExpression(), !1155)
  %cmp4.not.i.3 = icmp slt i32 %sub.i.3, %bound, !dbg !1165
    #dbg_value(i32 %i.09.i.3, !1154, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1155)
  br i1 %cmp4.not.i.3, label %for.cond.i.3, label %return, !dbg !1165

for.cond.i.3:                                     ; preds = %for.body.i.3
  %inc.i.3 = add nuw nsw i32 %i.09.i.3, 1, !dbg !1151
    #dbg_value(i32 %inc.i.3, !1154, !DIExpression(), !1155)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1156
  br i1 %exitcond.not.i.3, label %return, label %for.body.i.3, !dbg !1157, !llvm.loop !1158

return:                                           ; preds = %for.body.i, %for.body.i.1, %for.body.i.2, %for.body.i.3, %for.cond.i.3, %entry
  %retval.0 = phi i32 [ 1, %entry ], [ 1, %for.body.i.3 ], [ 0, %for.cond.i.3 ], [ 1, %for.body.i.2 ], [ 1, %for.body.i.1 ], [ 1, %for.body.i ], !dbg !1139
  ret i32 %retval.0, !dbg !1167
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_uniform_eta(ptr nocapture noundef writeonly %v, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1168 {
entry:
    #dbg_value(ptr %v, !1171, !DIExpression(), !1172)
    #dbg_value(ptr %seed, !1173, !DIExpression(), !1172)
    #dbg_value(i16 %nonce, !1174, !DIExpression(), !1172)
    #dbg_value(i32 0, !1175, !DIExpression(), !1172)
    #dbg_value(i32 0, !1175, !DIExpression(), !1172)
    #dbg_value(i16 %nonce, !1174, !DIExpression(), !1172)
  %inc = add i16 %nonce, 1, !dbg !1176
    #dbg_value(i16 %inc, !1174, !DIExpression(), !1172)
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_eta(ptr noundef %v, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1179
    #dbg_value(i32 1, !1175, !DIExpression(), !1172)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1180
  %inc.1 = add i16 %nonce, 2, !dbg !1176
    #dbg_value(i16 %inc.1, !1174, !DIExpression(), !1172)
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.1, ptr noundef %seed, i16 noundef zeroext %inc) #10, !dbg !1179
    #dbg_value(i32 2, !1175, !DIExpression(), !1172)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1180
  %inc.2 = add i16 %nonce, 3, !dbg !1176
    #dbg_value(i16 %inc.2, !1174, !DIExpression(), !1172)
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.2, ptr noundef %seed, i16 noundef zeroext %inc.1) #10, !dbg !1179
    #dbg_value(i32 3, !1175, !DIExpression(), !1172)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1180
    #dbg_value(i16 %nonce, !1174, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1172)
  tail call void @pqcrystals_dilithium2_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.3, ptr noundef %seed, i16 noundef zeroext %inc.2) #10, !dbg !1179
    #dbg_value(i32 4, !1175, !DIExpression(), !1172)
  ret void, !dbg !1181
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_reduce(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1182 {
entry:
    #dbg_value(ptr %v, !1185, !DIExpression(), !1186)
    #dbg_value(i32 0, !1187, !DIExpression(), !1186)
    #dbg_value(i32 0, !1187, !DIExpression(), !1186)
  br label %for.body.i, !dbg !1188

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1035, !DIExpression(), !1192)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1193
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1193
    #dbg_value(i32 %0, !1039, !DIExpression(), !1194)
  %add.i.i = add nsw i32 %0, 4194304, !dbg !1196
  %shr.i.i = ashr i32 %add.i.i, 23, !dbg !1197
    #dbg_value(i32 %shr.i.i, !1047, !DIExpression(), !1194)
  %mul.neg.i.i = mul nsw i32 %shr.i.i, -8380417, !dbg !1198
  %sub.i.i = add i32 %mul.neg.i.i, %0, !dbg !1199
    #dbg_value(i32 %sub.i.i, !1047, !DIExpression(), !1194)
  store i32 %sub.i.i, ptr %arrayidx.i, align 4, !dbg !1200
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1201
    #dbg_value(i32 %inc.i, !1035, !DIExpression(), !1192)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1202
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1188, !llvm.loop !1203

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1035, !DIExpression(), !1192)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1193
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1193
    #dbg_value(i32 %1, !1039, !DIExpression(), !1194)
  %add.i.i.1 = add nsw i32 %1, 4194304, !dbg !1196
  %shr.i.i.1 = ashr i32 %add.i.i.1, 23, !dbg !1197
    #dbg_value(i32 %shr.i.i.1, !1047, !DIExpression(), !1194)
  %mul.neg.i.i.1 = mul nsw i32 %shr.i.i.1, -8380417, !dbg !1198
  %sub.i.i.1 = add i32 %mul.neg.i.i.1, %1, !dbg !1199
    #dbg_value(i32 %sub.i.i.1, !1047, !DIExpression(), !1194)
  store i32 %sub.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1200
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1201
    #dbg_value(i32 %inc.i.1, !1035, !DIExpression(), !1192)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1202
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1188, !llvm.loop !1203

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1035, !DIExpression(), !1192)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1193
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1193
    #dbg_value(i32 %2, !1039, !DIExpression(), !1194)
  %add.i.i.2 = add nsw i32 %2, 4194304, !dbg !1196
  %shr.i.i.2 = ashr i32 %add.i.i.2, 23, !dbg !1197
    #dbg_value(i32 %shr.i.i.2, !1047, !DIExpression(), !1194)
  %mul.neg.i.i.2 = mul nsw i32 %shr.i.i.2, -8380417, !dbg !1198
  %sub.i.i.2 = add i32 %mul.neg.i.i.2, %2, !dbg !1199
    #dbg_value(i32 %sub.i.i.2, !1047, !DIExpression(), !1194)
  store i32 %sub.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1200
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1201
    #dbg_value(i32 %inc.i.2, !1035, !DIExpression(), !1192)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1202
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1188, !llvm.loop !1203

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1035, !DIExpression(), !1192)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1193
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1193
    #dbg_value(i32 %3, !1039, !DIExpression(), !1194)
  %add.i.i.3 = add nsw i32 %3, 4194304, !dbg !1196
  %shr.i.i.3 = ashr i32 %add.i.i.3, 23, !dbg !1197
    #dbg_value(i32 %shr.i.i.3, !1047, !DIExpression(), !1194)
  %mul.neg.i.i.3 = mul nsw i32 %shr.i.i.3, -8380417, !dbg !1198
  %sub.i.i.3 = add i32 %mul.neg.i.i.3, %3, !dbg !1199
    #dbg_value(i32 %sub.i.i.3, !1047, !DIExpression(), !1194)
  store i32 %sub.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1200
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1201
    #dbg_value(i32 %inc.i.3, !1035, !DIExpression(), !1192)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1202
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_reduce.exit.3, label %for.body.i.3, !dbg !1188, !llvm.loop !1203

pqcrystals_dilithium2_ref_poly_reduce.exit.3:     ; preds = %for.body.i.3
    #dbg_value(i32 4, !1187, !DIExpression(), !1186)
  ret void, !dbg !1205
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_caddq(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1206 {
entry:
    #dbg_value(ptr %v, !1207, !DIExpression(), !1208)
    #dbg_value(i32 0, !1209, !DIExpression(), !1208)
    #dbg_value(i32 0, !1209, !DIExpression(), !1208)
  br label %for.body.i, !dbg !1210

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1216, !DIExpression(), !1217)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1218
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1218
    #dbg_value(i32 %0, !1220, !DIExpression(), !1222)
  %isneg.i.i = icmp slt i32 %0, 0, !dbg !1224
  %and.i.i = select i1 %isneg.i.i, i32 8380417, i32 0, !dbg !1224
  %add.i.i = add nsw i32 %and.i.i, %0, !dbg !1225
    #dbg_value(i32 %add.i.i, !1220, !DIExpression(), !1222)
  store i32 %add.i.i, ptr %arrayidx.i, align 4, !dbg !1226
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1227
    #dbg_value(i32 %inc.i, !1216, !DIExpression(), !1217)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1228
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1210, !llvm.loop !1229

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1216, !DIExpression(), !1217)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1218
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1218
    #dbg_value(i32 %1, !1220, !DIExpression(), !1222)
  %isneg.i.i.1 = icmp slt i32 %1, 0, !dbg !1224
  %and.i.i.1 = select i1 %isneg.i.i.1, i32 8380417, i32 0, !dbg !1224
  %add.i.i.1 = add nsw i32 %and.i.i.1, %1, !dbg !1225
    #dbg_value(i32 %add.i.i.1, !1220, !DIExpression(), !1222)
  store i32 %add.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1226
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1227
    #dbg_value(i32 %inc.i.1, !1216, !DIExpression(), !1217)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1228
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1210, !llvm.loop !1229

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1216, !DIExpression(), !1217)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1218
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1218
    #dbg_value(i32 %2, !1220, !DIExpression(), !1222)
  %isneg.i.i.2 = icmp slt i32 %2, 0, !dbg !1224
  %and.i.i.2 = select i1 %isneg.i.i.2, i32 8380417, i32 0, !dbg !1224
  %add.i.i.2 = add nsw i32 %and.i.i.2, %2, !dbg !1225
    #dbg_value(i32 %add.i.i.2, !1220, !DIExpression(), !1222)
  store i32 %add.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1226
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1227
    #dbg_value(i32 %inc.i.2, !1216, !DIExpression(), !1217)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1228
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1210, !llvm.loop !1229

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1216, !DIExpression(), !1217)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1218
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1218
    #dbg_value(i32 %3, !1220, !DIExpression(), !1222)
  %isneg.i.i.3 = icmp slt i32 %3, 0, !dbg !1224
  %and.i.i.3 = select i1 %isneg.i.i.3, i32 8380417, i32 0, !dbg !1224
  %add.i.i.3 = add nsw i32 %and.i.i.3, %3, !dbg !1225
    #dbg_value(i32 %add.i.i.3, !1220, !DIExpression(), !1222)
  store i32 %add.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1226
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1227
    #dbg_value(i32 %inc.i.3, !1216, !DIExpression(), !1217)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1228
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_caddq.exit.3, label %for.body.i.3, !dbg !1210, !llvm.loop !1229

pqcrystals_dilithium2_ref_poly_caddq.exit.3:      ; preds = %for.body.i.3
    #dbg_value(i32 4, !1209, !DIExpression(), !1208)
  ret void, !dbg !1231
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_add(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1232 {
entry:
    #dbg_value(ptr %w, !1237, !DIExpression(), !1238)
    #dbg_value(ptr %u, !1239, !DIExpression(), !1238)
    #dbg_value(ptr %v, !1240, !DIExpression(), !1238)
    #dbg_value(i32 0, !1241, !DIExpression(), !1238)
    #dbg_value(i32 0, !1241, !DIExpression(), !1238)
  br label %for.body.i, !dbg !1242

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !980, !DIExpression(), !1246)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1247
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1247
  %arrayidx1.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1248
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1248
  %add.i = add nsw i32 %1, %0, !dbg !1249
  %arrayidx2.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1250
  store i32 %add.i, ptr %arrayidx2.i, align 4, !dbg !1251
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1252
    #dbg_value(i32 %inc.i, !980, !DIExpression(), !1246)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1253
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1242, !llvm.loop !1254

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !980, !DIExpression(), !1246)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1247
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1247
  %arrayidx1.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1248
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1248
  %add.i.1 = add nsw i32 %3, %2, !dbg !1249
  %arrayidx2.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1250
  store i32 %add.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1251
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1252
    #dbg_value(i32 %inc.i.1, !980, !DIExpression(), !1246)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1253
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1242, !llvm.loop !1254

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !980, !DIExpression(), !1246)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1247
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1247
  %arrayidx1.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1248
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1248
  %add.i.2 = add nsw i32 %5, %4, !dbg !1249
  %arrayidx2.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1250
  store i32 %add.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1251
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1252
    #dbg_value(i32 %inc.i.2, !980, !DIExpression(), !1246)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1253
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1242, !llvm.loop !1254

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !980, !DIExpression(), !1246)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1247
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1247
  %arrayidx1.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1248
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1248
  %add.i.3 = add nsw i32 %7, %6, !dbg !1249
  %arrayidx2.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1250
  store i32 %add.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1251
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1252
    #dbg_value(i32 %inc.i.3, !980, !DIExpression(), !1246)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1253
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_add.exit.3, label %for.body.i.3, !dbg !1242, !llvm.loop !1254

pqcrystals_dilithium2_ref_poly_add.exit.3:        ; preds = %for.body.i.3
    #dbg_value(i32 4, !1241, !DIExpression(), !1238)
  ret void, !dbg !1256
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_sub(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1257 {
entry:
    #dbg_value(ptr %w, !1258, !DIExpression(), !1259)
    #dbg_value(ptr %u, !1260, !DIExpression(), !1259)
    #dbg_value(ptr %v, !1261, !DIExpression(), !1259)
    #dbg_value(i32 0, !1262, !DIExpression(), !1259)
    #dbg_value(i32 0, !1262, !DIExpression(), !1259)
  br label %for.body.i, !dbg !1263

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1269, !DIExpression(), !1270)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1271
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1271
  %arrayidx1.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1273
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1273
  %sub.i = sub nsw i32 %0, %1, !dbg !1274
  %arrayidx2.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1275
  store i32 %sub.i, ptr %arrayidx2.i, align 4, !dbg !1276
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1277
    #dbg_value(i32 %inc.i, !1269, !DIExpression(), !1270)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1278
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1263, !llvm.loop !1279

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1269, !DIExpression(), !1270)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1271
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1271
  %arrayidx1.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1273
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1273
  %sub.i.1 = sub nsw i32 %2, %3, !dbg !1274
  %arrayidx2.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1275
  store i32 %sub.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1276
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1277
    #dbg_value(i32 %inc.i.1, !1269, !DIExpression(), !1270)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1278
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1263, !llvm.loop !1279

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1269, !DIExpression(), !1270)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1271
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1271
  %arrayidx1.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1273
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1273
  %sub.i.2 = sub nsw i32 %4, %5, !dbg !1274
  %arrayidx2.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1275
  store i32 %sub.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1276
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1277
    #dbg_value(i32 %inc.i.2, !1269, !DIExpression(), !1270)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1278
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1263, !llvm.loop !1279

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1269, !DIExpression(), !1270)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1271
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1271
  %arrayidx1.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1273
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1273
  %sub.i.3 = sub nsw i32 %6, %7, !dbg !1274
  %arrayidx2.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1275
  store i32 %sub.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1276
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1277
    #dbg_value(i32 %inc.i.3, !1269, !DIExpression(), !1270)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1278
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_sub.exit.3, label %for.body.i.3, !dbg !1263, !llvm.loop !1279

pqcrystals_dilithium2_ref_poly_sub.exit.3:        ; preds = %for.body.i.3
    #dbg_value(i32 4, !1262, !DIExpression(), !1259)
  ret void, !dbg !1281
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_shiftl(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1282 {
entry:
    #dbg_value(ptr %v, !1283, !DIExpression(), !1284)
    #dbg_value(i32 0, !1285, !DIExpression(), !1284)
    #dbg_value(i32 0, !1285, !DIExpression(), !1284)
  br label %for.body.i, !dbg !1286

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.03.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.03.i, !1292, !DIExpression(), !1293)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.03.i, !dbg !1294
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1296
  %shl.i = shl i32 %0, 13, !dbg !1296
  store i32 %shl.i, ptr %arrayidx.i, align 4, !dbg !1296
  %inc.i = add nuw nsw i32 %i.03.i, 1, !dbg !1297
    #dbg_value(i32 %inc.i, !1292, !DIExpression(), !1293)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1298
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1286, !llvm.loop !1299

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.03.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.03.i.1, !1292, !DIExpression(), !1293)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.03.i.1, !dbg !1294
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1296
  %shl.i.1 = shl i32 %1, 13, !dbg !1296
  store i32 %shl.i.1, ptr %arrayidx.i.1, align 4, !dbg !1296
  %inc.i.1 = add nuw nsw i32 %i.03.i.1, 1, !dbg !1297
    #dbg_value(i32 %inc.i.1, !1292, !DIExpression(), !1293)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1298
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1286, !llvm.loop !1299

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.03.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.03.i.2, !1292, !DIExpression(), !1293)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.03.i.2, !dbg !1294
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1296
  %shl.i.2 = shl i32 %2, 13, !dbg !1296
  store i32 %shl.i.2, ptr %arrayidx.i.2, align 4, !dbg !1296
  %inc.i.2 = add nuw nsw i32 %i.03.i.2, 1, !dbg !1297
    #dbg_value(i32 %inc.i.2, !1292, !DIExpression(), !1293)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1298
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1286, !llvm.loop !1299

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.03.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.03.i.3, !1292, !DIExpression(), !1293)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.03.i.3, !dbg !1294
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1296
  %shl.i.3 = shl i32 %3, 13, !dbg !1296
  store i32 %shl.i.3, ptr %arrayidx.i.3, align 4, !dbg !1296
  %inc.i.3 = add nuw nsw i32 %i.03.i.3, 1, !dbg !1297
    #dbg_value(i32 %inc.i.3, !1292, !DIExpression(), !1293)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1298
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_shiftl.exit.3, label %for.body.i.3, !dbg !1286, !llvm.loop !1299

pqcrystals_dilithium2_ref_poly_shiftl.exit.3:     ; preds = %for.body.i.3
    #dbg_value(i32 4, !1285, !DIExpression(), !1284)
  ret void, !dbg !1301
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_ntt(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1302 {
entry:
    #dbg_value(ptr %v, !1303, !DIExpression(), !1304)
    #dbg_value(i32 0, !1305, !DIExpression(), !1304)
    #dbg_value(i32 0, !1305, !DIExpression(), !1304)
    #dbg_value(ptr %v, !547, !DIExpression(), !1306)
  tail call void @pqcrystals_dilithium2_ref_ntt(ptr noundef %v) #10, !dbg !1310
    #dbg_value(i32 1, !1305, !DIExpression(), !1304)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1311
    #dbg_value(ptr %arrayidx.1, !547, !DIExpression(), !1306)
  tail call void @pqcrystals_dilithium2_ref_ntt(ptr noundef nonnull %arrayidx.1) #10, !dbg !1310
    #dbg_value(i32 2, !1305, !DIExpression(), !1304)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1311
    #dbg_value(ptr %arrayidx.2, !547, !DIExpression(), !1306)
  tail call void @pqcrystals_dilithium2_ref_ntt(ptr noundef nonnull %arrayidx.2) #10, !dbg !1310
    #dbg_value(i32 3, !1305, !DIExpression(), !1304)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1311
    #dbg_value(ptr %arrayidx.3, !547, !DIExpression(), !1306)
  tail call void @pqcrystals_dilithium2_ref_ntt(ptr noundef nonnull %arrayidx.3) #10, !dbg !1310
    #dbg_value(i32 4, !1305, !DIExpression(), !1304)
  ret void, !dbg !1312
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_invntt_tomont(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1313 {
entry:
    #dbg_value(ptr %v, !1314, !DIExpression(), !1315)
    #dbg_value(i32 0, !1316, !DIExpression(), !1315)
    #dbg_value(i32 0, !1316, !DIExpression(), !1315)
    #dbg_value(ptr %v, !1094, !DIExpression(), !1317)
  tail call void @pqcrystals_dilithium2_ref_invntt_tomont(ptr noundef %v) #10, !dbg !1321
    #dbg_value(i32 1, !1316, !DIExpression(), !1315)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1322
    #dbg_value(ptr %arrayidx.1, !1094, !DIExpression(), !1317)
  tail call void @pqcrystals_dilithium2_ref_invntt_tomont(ptr noundef nonnull %arrayidx.1) #10, !dbg !1321
    #dbg_value(i32 2, !1316, !DIExpression(), !1315)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1322
    #dbg_value(ptr %arrayidx.2, !1094, !DIExpression(), !1317)
  tail call void @pqcrystals_dilithium2_ref_invntt_tomont(ptr noundef nonnull %arrayidx.2) #10, !dbg !1321
    #dbg_value(i32 3, !1316, !DIExpression(), !1315)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1322
    #dbg_value(ptr %arrayidx.3, !1094, !DIExpression(), !1317)
  tail call void @pqcrystals_dilithium2_ref_invntt_tomont(ptr noundef nonnull %arrayidx.3) #10, !dbg !1321
    #dbg_value(i32 4, !1316, !DIExpression(), !1315)
  ret void, !dbg !1323
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_pointwise_poly_montgomery(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1324 {
entry:
    #dbg_value(ptr %r, !1327, !DIExpression(), !1328)
    #dbg_value(ptr %a, !1329, !DIExpression(), !1328)
    #dbg_value(ptr %v, !1330, !DIExpression(), !1328)
    #dbg_value(i32 0, !1331, !DIExpression(), !1328)
    #dbg_value(i32 0, !1331, !DIExpression(), !1328)
  br label %for.body.i, !dbg !1332

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !928, !DIExpression(), !1336)
  %arrayidx.i = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i, !dbg !1337
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1337
  %conv.i = sext i32 %0 to i64, !dbg !1338
  %arrayidx1.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1339
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1339
  %conv2.i = sext i32 %1 to i64, !dbg !1339
  %mul.i = mul nsw i64 %conv2.i, %conv.i, !dbg !1340
    #dbg_value(i64 %mul.i, !936, !DIExpression(), !1341)
  %2 = trunc i64 %mul.i to i32, !dbg !1343
  %conv2.i.i = mul i32 %2, 58728449, !dbg !1343
    #dbg_value(i32 %conv2.i.i, !944, !DIExpression(), !1341)
  %conv3.i.i = sext i32 %conv2.i.i to i64, !dbg !1344
  %mul4.neg.i.i = mul nsw i64 %conv3.i.i, -8380417, !dbg !1345
  %sub.i.i = add nsw i64 %mul4.neg.i.i, %mul.i, !dbg !1346
  %shr.i.i = lshr i64 %sub.i.i, 32, !dbg !1347
  %conv5.i.i = trunc nuw i64 %shr.i.i to i32, !dbg !1348
    #dbg_value(i32 %conv5.i.i, !944, !DIExpression(), !1341)
  %arrayidx3.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %r, i32 0, i32 0, i32 %i.05.i, !dbg !1349
  store i32 %conv5.i.i, ptr %arrayidx3.i, align 4, !dbg !1350
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1351
    #dbg_value(i32 %inc.i, !928, !DIExpression(), !1336)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1352
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1332, !llvm.loop !1353

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !928, !DIExpression(), !1336)
  %arrayidx.i.1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.1, !dbg !1337
  %3 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1337
  %conv.i.1 = sext i32 %3 to i64, !dbg !1338
  %arrayidx1.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1339
  %4 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1339
  %conv2.i.1 = sext i32 %4 to i64, !dbg !1339
  %mul.i.1 = mul nsw i64 %conv2.i.1, %conv.i.1, !dbg !1340
    #dbg_value(i64 %mul.i.1, !936, !DIExpression(), !1341)
  %5 = trunc i64 %mul.i.1 to i32, !dbg !1343
  %conv2.i.i.1 = mul i32 %5, 58728449, !dbg !1343
    #dbg_value(i32 %conv2.i.i.1, !944, !DIExpression(), !1341)
  %conv3.i.i.1 = sext i32 %conv2.i.i.1 to i64, !dbg !1344
  %mul4.neg.i.i.1 = mul nsw i64 %conv3.i.i.1, -8380417, !dbg !1345
  %sub.i.i.1 = add nsw i64 %mul4.neg.i.i.1, %mul.i.1, !dbg !1346
  %shr.i.i.1 = lshr i64 %sub.i.i.1, 32, !dbg !1347
  %conv5.i.i.1 = trunc nuw i64 %shr.i.i.1 to i32, !dbg !1348
    #dbg_value(i32 %conv5.i.i.1, !944, !DIExpression(), !1341)
  %arrayidx3.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %r, i32 0, i32 1, i32 %i.05.i.1, !dbg !1349
  store i32 %conv5.i.i.1, ptr %arrayidx3.i.1, align 4, !dbg !1350
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1351
    #dbg_value(i32 %inc.i.1, !928, !DIExpression(), !1336)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1352
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1332, !llvm.loop !1353

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !928, !DIExpression(), !1336)
  %arrayidx.i.2 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.2, !dbg !1337
  %6 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1337
  %conv.i.2 = sext i32 %6 to i64, !dbg !1338
  %arrayidx1.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1339
  %7 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1339
  %conv2.i.2 = sext i32 %7 to i64, !dbg !1339
  %mul.i.2 = mul nsw i64 %conv2.i.2, %conv.i.2, !dbg !1340
    #dbg_value(i64 %mul.i.2, !936, !DIExpression(), !1341)
  %8 = trunc i64 %mul.i.2 to i32, !dbg !1343
  %conv2.i.i.2 = mul i32 %8, 58728449, !dbg !1343
    #dbg_value(i32 %conv2.i.i.2, !944, !DIExpression(), !1341)
  %conv3.i.i.2 = sext i32 %conv2.i.i.2 to i64, !dbg !1344
  %mul4.neg.i.i.2 = mul nsw i64 %conv3.i.i.2, -8380417, !dbg !1345
  %sub.i.i.2 = add nsw i64 %mul4.neg.i.i.2, %mul.i.2, !dbg !1346
  %shr.i.i.2 = lshr i64 %sub.i.i.2, 32, !dbg !1347
  %conv5.i.i.2 = trunc nuw i64 %shr.i.i.2 to i32, !dbg !1348
    #dbg_value(i32 %conv5.i.i.2, !944, !DIExpression(), !1341)
  %arrayidx3.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %r, i32 0, i32 2, i32 %i.05.i.2, !dbg !1349
  store i32 %conv5.i.i.2, ptr %arrayidx3.i.2, align 4, !dbg !1350
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1351
    #dbg_value(i32 %inc.i.2, !928, !DIExpression(), !1336)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1352
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1332, !llvm.loop !1353

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !928, !DIExpression(), !1336)
  %arrayidx.i.3 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.3, !dbg !1337
  %9 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1337
  %conv.i.3 = sext i32 %9 to i64, !dbg !1338
  %arrayidx1.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1339
  %10 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1339
  %conv2.i.3 = sext i32 %10 to i64, !dbg !1339
  %mul.i.3 = mul nsw i64 %conv2.i.3, %conv.i.3, !dbg !1340
    #dbg_value(i64 %mul.i.3, !936, !DIExpression(), !1341)
  %11 = trunc i64 %mul.i.3 to i32, !dbg !1343
  %conv2.i.i.3 = mul i32 %11, 58728449, !dbg !1343
    #dbg_value(i32 %conv2.i.i.3, !944, !DIExpression(), !1341)
  %conv3.i.i.3 = sext i32 %conv2.i.i.3 to i64, !dbg !1344
  %mul4.neg.i.i.3 = mul nsw i64 %conv3.i.i.3, -8380417, !dbg !1345
  %sub.i.i.3 = add nsw i64 %mul4.neg.i.i.3, %mul.i.3, !dbg !1346
  %shr.i.i.3 = lshr i64 %sub.i.i.3, 32, !dbg !1347
  %conv5.i.i.3 = trunc nuw i64 %shr.i.i.3 to i32, !dbg !1348
    #dbg_value(i32 %conv5.i.i.3, !944, !DIExpression(), !1341)
  %arrayidx3.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %r, i32 0, i32 3, i32 %i.05.i.3, !dbg !1349
  store i32 %conv5.i.i.3, ptr %arrayidx3.i.3, align 4, !dbg !1350
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1351
    #dbg_value(i32 %inc.i.3, !928, !DIExpression(), !1336)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1352
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_pointwise_montgomery.exit.3, label %for.body.i.3, !dbg !1332, !llvm.loop !1353

pqcrystals_dilithium2_ref_poly_pointwise_montgomery.exit.3: ; preds = %for.body.i.3
    #dbg_value(i32 4, !1331, !DIExpression(), !1328)
  ret void, !dbg !1355
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium2_ref_polyveck_chknorm(ptr nocapture noundef readonly %v, i32 noundef %bound) local_unnamed_addr #3 !dbg !1356 {
entry:
    #dbg_value(ptr %v, !1359, !DIExpression(), !1360)
    #dbg_value(i32 %bound, !1361, !DIExpression(), !1360)
    #dbg_value(i32 0, !1362, !DIExpression(), !1360)
  %cmp.i = icmp sgt i32 %bound, 1047552
  br i1 %cmp.i, label %return, label %for.body.i, !dbg !1363

for.cond.i:                                       ; preds = %for.body.i
  %inc.i = add nuw nsw i32 %i.09.i, 1, !dbg !1368
    #dbg_value(i32 %inc.i, !1154, !DIExpression(), !1369)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1370
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1371, !llvm.loop !1372

for.body.i:                                       ; preds = %entry, %for.cond.i
  %i.09.i = phi i32 [ %inc.i, %for.cond.i ], [ 0, %entry ]
    #dbg_value(i32 %i.09.i, !1154, !DIExpression(), !1369)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.09.i, !dbg !1374
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1374
    #dbg_value(i32 %0, !1162, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1369)
  %1 = tail call i32 @llvm.smin.i32(i32 %0, i32 0), !dbg !1375
  %and.i = shl i32 %1, 1, !dbg !1375
  %sub.i = sub nsw i32 %0, %and.i, !dbg !1376
    #dbg_value(i32 %sub.i, !1162, !DIExpression(), !1369)
  %cmp4.not.i = icmp slt i32 %sub.i, %bound, !dbg !1377
    #dbg_value(i32 %i.09.i, !1154, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1369)
  br i1 %cmp4.not.i, label %for.cond.i, label %return, !dbg !1377

for.body.i.1:                                     ; preds = %for.cond.i, %for.cond.i.1
  %i.09.i.1 = phi i32 [ %inc.i.1, %for.cond.i.1 ], [ 0, %for.cond.i ]
    #dbg_value(i32 %i.09.i.1, !1154, !DIExpression(), !1369)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.09.i.1, !dbg !1374
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1374
    #dbg_value(i32 %2, !1162, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1369)
  %3 = tail call i32 @llvm.smin.i32(i32 %2, i32 0), !dbg !1375
  %and.i.1 = shl i32 %3, 1, !dbg !1375
  %sub.i.1 = sub nsw i32 %2, %and.i.1, !dbg !1376
    #dbg_value(i32 %sub.i.1, !1162, !DIExpression(), !1369)
  %cmp4.not.i.1 = icmp slt i32 %sub.i.1, %bound, !dbg !1377
    #dbg_value(i32 %i.09.i.1, !1154, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1369)
  br i1 %cmp4.not.i.1, label %for.cond.i.1, label %return, !dbg !1377

for.cond.i.1:                                     ; preds = %for.body.i.1
  %inc.i.1 = add nuw nsw i32 %i.09.i.1, 1, !dbg !1368
    #dbg_value(i32 %inc.i.1, !1154, !DIExpression(), !1369)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1370
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1371, !llvm.loop !1372

for.body.i.2:                                     ; preds = %for.cond.i.1, %for.cond.i.2
  %i.09.i.2 = phi i32 [ %inc.i.2, %for.cond.i.2 ], [ 0, %for.cond.i.1 ]
    #dbg_value(i32 %i.09.i.2, !1154, !DIExpression(), !1369)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.09.i.2, !dbg !1374
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1374
    #dbg_value(i32 %4, !1162, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1369)
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 0), !dbg !1375
  %and.i.2 = shl i32 %5, 1, !dbg !1375
  %sub.i.2 = sub nsw i32 %4, %and.i.2, !dbg !1376
    #dbg_value(i32 %sub.i.2, !1162, !DIExpression(), !1369)
  %cmp4.not.i.2 = icmp slt i32 %sub.i.2, %bound, !dbg !1377
    #dbg_value(i32 %i.09.i.2, !1154, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1369)
  br i1 %cmp4.not.i.2, label %for.cond.i.2, label %return, !dbg !1377

for.cond.i.2:                                     ; preds = %for.body.i.2
  %inc.i.2 = add nuw nsw i32 %i.09.i.2, 1, !dbg !1368
    #dbg_value(i32 %inc.i.2, !1154, !DIExpression(), !1369)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1370
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1371, !llvm.loop !1372

for.body.i.3:                                     ; preds = %for.cond.i.2, %for.cond.i.3
  %i.09.i.3 = phi i32 [ %inc.i.3, %for.cond.i.3 ], [ 0, %for.cond.i.2 ]
    #dbg_value(i32 %i.09.i.3, !1154, !DIExpression(), !1369)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.09.i.3, !dbg !1374
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1374
    #dbg_value(i32 %6, !1162, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1369)
  %7 = tail call i32 @llvm.smin.i32(i32 %6, i32 0), !dbg !1375
  %and.i.3 = shl i32 %7, 1, !dbg !1375
  %sub.i.3 = sub nsw i32 %6, %and.i.3, !dbg !1376
    #dbg_value(i32 %sub.i.3, !1162, !DIExpression(), !1369)
  %cmp4.not.i.3 = icmp slt i32 %sub.i.3, %bound, !dbg !1377
    #dbg_value(i32 %i.09.i.3, !1154, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1369)
  br i1 %cmp4.not.i.3, label %for.cond.i.3, label %return, !dbg !1377

for.cond.i.3:                                     ; preds = %for.body.i.3
  %inc.i.3 = add nuw nsw i32 %i.09.i.3, 1, !dbg !1368
    #dbg_value(i32 %inc.i.3, !1154, !DIExpression(), !1369)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1370
  br i1 %exitcond.not.i.3, label %return, label %for.body.i.3, !dbg !1371, !llvm.loop !1372

return:                                           ; preds = %for.body.i, %for.body.i.1, %for.body.i.2, %for.body.i.3, %for.cond.i.3, %entry
  %retval.0 = phi i32 [ 1, %entry ], [ 1, %for.body.i.3 ], [ 0, %for.cond.i.3 ], [ 1, %for.body.i.2 ], [ 1, %for.body.i.1 ], [ 1, %for.body.i ], !dbg !1360
  ret i32 %retval.0, !dbg !1378
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_power2round(ptr nocapture noundef writeonly %v1, ptr nocapture noundef writeonly %v0, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1379 {
entry:
    #dbg_value(ptr %v1, !1382, !DIExpression(), !1383)
    #dbg_value(ptr %v0, !1384, !DIExpression(), !1383)
    #dbg_value(ptr %v, !1385, !DIExpression(), !1383)
    #dbg_value(i32 0, !1386, !DIExpression(), !1383)
    #dbg_value(i32 0, !1386, !DIExpression(), !1383)
  br label %for.body.i, !dbg !1387

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1395, !DIExpression(), !1396)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v0, i32 0, i32 0, i32 %i.05.i, !dbg !1397
  %arrayidx1.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1399
  %0 = load i32, ptr %arrayidx1.i, align 4, !dbg !1399
    #dbg_value(ptr %arrayidx.i, !1400, !DIExpression(), !1406)
    #dbg_value(i32 %0, !1408, !DIExpression(), !1406)
  %sub.i.i = add nsw i32 %0, 4095, !dbg !1409
  %shr.i.i = ashr i32 %sub.i.i, 13, !dbg !1410
    #dbg_value(i32 %shr.i.i, !1411, !DIExpression(), !1406)
  %shl.i.i = and i32 %sub.i.i, -8192, !dbg !1412
  %sub1.i.i = sub nsw i32 %0, %shl.i.i, !dbg !1413
  store i32 %sub1.i.i, ptr %arrayidx.i, align 4, !dbg !1414
  %arrayidx2.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v1, i32 0, i32 0, i32 %i.05.i, !dbg !1415
  store i32 %shr.i.i, ptr %arrayidx2.i, align 4, !dbg !1416
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1417
    #dbg_value(i32 %inc.i, !1395, !DIExpression(), !1396)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1418
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1387, !llvm.loop !1419

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1395, !DIExpression(), !1396)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v0, i32 0, i32 1, i32 %i.05.i.1, !dbg !1397
  %arrayidx1.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1399
  %1 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1399
    #dbg_value(ptr %arrayidx.i.1, !1400, !DIExpression(), !1406)
    #dbg_value(i32 %1, !1408, !DIExpression(), !1406)
  %sub.i.i.1 = add nsw i32 %1, 4095, !dbg !1409
  %shr.i.i.1 = ashr i32 %sub.i.i.1, 13, !dbg !1410
    #dbg_value(i32 %shr.i.i.1, !1411, !DIExpression(), !1406)
  %shl.i.i.1 = and i32 %sub.i.i.1, -8192, !dbg !1412
  %sub1.i.i.1 = sub nsw i32 %1, %shl.i.i.1, !dbg !1413
  store i32 %sub1.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1414
  %arrayidx2.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v1, i32 0, i32 1, i32 %i.05.i.1, !dbg !1415
  store i32 %shr.i.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1416
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1417
    #dbg_value(i32 %inc.i.1, !1395, !DIExpression(), !1396)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1418
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1387, !llvm.loop !1419

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1395, !DIExpression(), !1396)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v0, i32 0, i32 2, i32 %i.05.i.2, !dbg !1397
  %arrayidx1.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1399
  %2 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1399
    #dbg_value(ptr %arrayidx.i.2, !1400, !DIExpression(), !1406)
    #dbg_value(i32 %2, !1408, !DIExpression(), !1406)
  %sub.i.i.2 = add nsw i32 %2, 4095, !dbg !1409
  %shr.i.i.2 = ashr i32 %sub.i.i.2, 13, !dbg !1410
    #dbg_value(i32 %shr.i.i.2, !1411, !DIExpression(), !1406)
  %shl.i.i.2 = and i32 %sub.i.i.2, -8192, !dbg !1412
  %sub1.i.i.2 = sub nsw i32 %2, %shl.i.i.2, !dbg !1413
  store i32 %sub1.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1414
  %arrayidx2.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v1, i32 0, i32 2, i32 %i.05.i.2, !dbg !1415
  store i32 %shr.i.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1416
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1417
    #dbg_value(i32 %inc.i.2, !1395, !DIExpression(), !1396)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1418
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1387, !llvm.loop !1419

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1395, !DIExpression(), !1396)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v0, i32 0, i32 3, i32 %i.05.i.3, !dbg !1397
  %arrayidx1.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1399
  %3 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1399
    #dbg_value(ptr %arrayidx.i.3, !1400, !DIExpression(), !1406)
    #dbg_value(i32 %3, !1408, !DIExpression(), !1406)
  %sub.i.i.3 = add nsw i32 %3, 4095, !dbg !1409
  %shr.i.i.3 = ashr i32 %sub.i.i.3, 13, !dbg !1410
    #dbg_value(i32 %shr.i.i.3, !1411, !DIExpression(), !1406)
  %shl.i.i.3 = and i32 %sub.i.i.3, -8192, !dbg !1412
  %sub1.i.i.3 = sub nsw i32 %3, %shl.i.i.3, !dbg !1413
  store i32 %sub1.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1414
  %arrayidx2.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v1, i32 0, i32 3, i32 %i.05.i.3, !dbg !1415
  store i32 %shr.i.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1416
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1417
    #dbg_value(i32 %inc.i.3, !1395, !DIExpression(), !1396)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1418
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_power2round.exit.3, label %for.body.i.3, !dbg !1387, !llvm.loop !1419

pqcrystals_dilithium2_ref_poly_power2round.exit.3: ; preds = %for.body.i.3
    #dbg_value(i32 4, !1386, !DIExpression(), !1383)
  ret void, !dbg !1421
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_decompose(ptr nocapture noundef writeonly %v1, ptr nocapture noundef writeonly %v0, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1422 {
entry:
    #dbg_value(ptr %v1, !1423, !DIExpression(), !1424)
    #dbg_value(ptr %v0, !1425, !DIExpression(), !1424)
    #dbg_value(ptr %v, !1426, !DIExpression(), !1424)
    #dbg_value(i32 0, !1427, !DIExpression(), !1424)
    #dbg_value(i32 0, !1427, !DIExpression(), !1424)
  tail call void @pqcrystals_dilithium2_ref_poly_decompose(ptr noundef %v1, ptr noundef %v0, ptr noundef %v) #10, !dbg !1428
    #dbg_value(i32 1, !1427, !DIExpression(), !1424)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v1, i32 1024, !dbg !1431
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %v0, i32 1024, !dbg !1432
  %arrayidx2.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1433
  tail call void @pqcrystals_dilithium2_ref_poly_decompose(ptr noundef nonnull %arrayidx.1, ptr noundef nonnull %arrayidx1.1, ptr noundef nonnull %arrayidx2.1) #10, !dbg !1428
    #dbg_value(i32 2, !1427, !DIExpression(), !1424)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v1, i32 2048, !dbg !1431
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %v0, i32 2048, !dbg !1432
  %arrayidx2.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1433
  tail call void @pqcrystals_dilithium2_ref_poly_decompose(ptr noundef nonnull %arrayidx.2, ptr noundef nonnull %arrayidx1.2, ptr noundef nonnull %arrayidx2.2) #10, !dbg !1428
    #dbg_value(i32 3, !1427, !DIExpression(), !1424)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v1, i32 3072, !dbg !1431
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %v0, i32 3072, !dbg !1432
  %arrayidx2.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1433
  tail call void @pqcrystals_dilithium2_ref_poly_decompose(ptr noundef nonnull %arrayidx.3, ptr noundef nonnull %arrayidx1.3, ptr noundef nonnull %arrayidx2.3) #10, !dbg !1428
    #dbg_value(i32 4, !1427, !DIExpression(), !1424)
  ret void, !dbg !1434
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local i32 @pqcrystals_dilithium2_ref_polyveck_make_hint(ptr nocapture noundef writeonly %h, ptr nocapture noundef readonly %v0, ptr nocapture noundef readonly %v1) local_unnamed_addr #2 !dbg !1435 {
entry:
    #dbg_value(ptr %h, !1438, !DIExpression(), !1439)
    #dbg_value(ptr %v0, !1440, !DIExpression(), !1439)
    #dbg_value(ptr %v1, !1441, !DIExpression(), !1439)
    #dbg_value(i32 0, !1442, !DIExpression(), !1439)
    #dbg_value(i32 0, !1443, !DIExpression(), !1439)
    #dbg_value(i32 0, !1442, !DIExpression(), !1439)
    #dbg_value(i32 0, !1443, !DIExpression(), !1439)
  br label %for.body.i, !dbg !1444

for.body.i:                                       ; preds = %entry, %for.body.i
  %s.09.i = phi i32 [ %add.i, %for.body.i ], [ 0, %entry ]
  %i.08.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %s.09.i, !1452, !DIExpression(), !1453)
    #dbg_value(i32 %i.08.i, !1454, !DIExpression(), !1453)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v0, i32 0, i32 0, i32 %i.08.i, !dbg !1455
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1455
  %arrayidx1.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v1, i32 0, i32 0, i32 %i.08.i, !dbg !1458
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1458
    #dbg_value(i32 %0, !1459, !DIExpression(), !1463)
    #dbg_value(i32 %1, !1465, !DIExpression(), !1463)
  %2 = add i32 %0, -95233, !dbg !1466
  %or.cond.i.i = icmp ult i32 %2, -190465, !dbg !1466
  %cmp3.i.i = icmp eq i32 %0, -95232, !dbg !1466
  %cmp4.i.i = icmp ne i32 %1, 0, !dbg !1466
  %or.cond1.i.i = and i1 %cmp3.i.i, %cmp4.i.i, !dbg !1466
  %narrow.i.i = or i1 %or.cond.i.i, %or.cond1.i.i, !dbg !1466
  %retval.0.i.i = zext i1 %narrow.i.i to i32, !dbg !1466
  %arrayidx2.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 0, i32 %i.08.i, !dbg !1468
  store i32 %retval.0.i.i, ptr %arrayidx2.i, align 4, !dbg !1469
  %add.i = add i32 %s.09.i, %retval.0.i.i, !dbg !1470
    #dbg_value(i32 %add.i, !1452, !DIExpression(), !1453)
  %inc.i = add nuw nsw i32 %i.08.i, 1, !dbg !1471
    #dbg_value(i32 %inc.i, !1454, !DIExpression(), !1453)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1472
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1444, !llvm.loop !1473

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %s.09.i.1 = phi i32 [ %add.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
  %i.08.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %s.09.i.1, !1452, !DIExpression(), !1453)
    #dbg_value(i32 %i.08.i.1, !1454, !DIExpression(), !1453)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v0, i32 0, i32 1, i32 %i.08.i.1, !dbg !1455
  %3 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1455
  %arrayidx1.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v1, i32 0, i32 1, i32 %i.08.i.1, !dbg !1458
  %4 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1458
    #dbg_value(i32 %3, !1459, !DIExpression(), !1463)
    #dbg_value(i32 %4, !1465, !DIExpression(), !1463)
  %5 = add i32 %3, -95233, !dbg !1466
  %or.cond.i.i.1 = icmp ult i32 %5, -190465, !dbg !1466
  %cmp3.i.i.1 = icmp eq i32 %3, -95232, !dbg !1466
  %cmp4.i.i.1 = icmp ne i32 %4, 0, !dbg !1466
  %or.cond1.i.i.1 = and i1 %cmp3.i.i.1, %cmp4.i.i.1, !dbg !1466
  %narrow.i.i.1 = or i1 %or.cond.i.i.1, %or.cond1.i.i.1, !dbg !1466
  %retval.0.i.i.1 = zext i1 %narrow.i.i.1 to i32, !dbg !1466
  %arrayidx2.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 1, i32 %i.08.i.1, !dbg !1468
  store i32 %retval.0.i.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1469
  %add.i.1 = add i32 %s.09.i.1, %retval.0.i.i.1, !dbg !1470
    #dbg_value(i32 %add.i.1, !1452, !DIExpression(), !1453)
  %inc.i.1 = add nuw nsw i32 %i.08.i.1, 1, !dbg !1471
    #dbg_value(i32 %inc.i.1, !1454, !DIExpression(), !1453)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1472
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1444, !llvm.loop !1473

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %s.09.i.2 = phi i32 [ %add.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
  %i.08.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %s.09.i.2, !1452, !DIExpression(), !1453)
    #dbg_value(i32 %i.08.i.2, !1454, !DIExpression(), !1453)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v0, i32 0, i32 2, i32 %i.08.i.2, !dbg !1455
  %6 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1455
  %arrayidx1.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v1, i32 0, i32 2, i32 %i.08.i.2, !dbg !1458
  %7 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1458
    #dbg_value(i32 %6, !1459, !DIExpression(), !1463)
    #dbg_value(i32 %7, !1465, !DIExpression(), !1463)
  %8 = add i32 %6, -95233, !dbg !1466
  %or.cond.i.i.2 = icmp ult i32 %8, -190465, !dbg !1466
  %cmp3.i.i.2 = icmp eq i32 %6, -95232, !dbg !1466
  %cmp4.i.i.2 = icmp ne i32 %7, 0, !dbg !1466
  %or.cond1.i.i.2 = and i1 %cmp3.i.i.2, %cmp4.i.i.2, !dbg !1466
  %narrow.i.i.2 = or i1 %or.cond.i.i.2, %or.cond1.i.i.2, !dbg !1466
  %retval.0.i.i.2 = zext i1 %narrow.i.i.2 to i32, !dbg !1466
  %arrayidx2.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 2, i32 %i.08.i.2, !dbg !1468
  store i32 %retval.0.i.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1469
  %add.i.2 = add i32 %s.09.i.2, %retval.0.i.i.2, !dbg !1470
    #dbg_value(i32 %add.i.2, !1452, !DIExpression(), !1453)
  %inc.i.2 = add nuw nsw i32 %i.08.i.2, 1, !dbg !1471
    #dbg_value(i32 %inc.i.2, !1454, !DIExpression(), !1453)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1472
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1444, !llvm.loop !1473

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %s.09.i.3 = phi i32 [ %add.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
  %i.08.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %s.09.i.3, !1452, !DIExpression(), !1453)
    #dbg_value(i32 %i.08.i.3, !1454, !DIExpression(), !1453)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v0, i32 0, i32 3, i32 %i.08.i.3, !dbg !1455
  %9 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1455
  %arrayidx1.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %v1, i32 0, i32 3, i32 %i.08.i.3, !dbg !1458
  %10 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1458
    #dbg_value(i32 %9, !1459, !DIExpression(), !1463)
    #dbg_value(i32 %10, !1465, !DIExpression(), !1463)
  %11 = add i32 %9, -95233, !dbg !1466
  %or.cond.i.i.3 = icmp ult i32 %11, -190465, !dbg !1466
  %cmp3.i.i.3 = icmp eq i32 %9, -95232, !dbg !1466
  %cmp4.i.i.3 = icmp ne i32 %10, 0, !dbg !1466
  %or.cond1.i.i.3 = and i1 %cmp3.i.i.3, %cmp4.i.i.3, !dbg !1466
  %narrow.i.i.3 = or i1 %or.cond.i.i.3, %or.cond1.i.i.3, !dbg !1466
  %retval.0.i.i.3 = zext i1 %narrow.i.i.3 to i32, !dbg !1466
  %arrayidx2.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 3, i32 %i.08.i.3, !dbg !1468
  store i32 %retval.0.i.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1469
  %add.i.3 = add i32 %s.09.i.3, %retval.0.i.i.3, !dbg !1470
    #dbg_value(i32 %add.i.3, !1452, !DIExpression(), !1453)
  %inc.i.3 = add nuw nsw i32 %i.08.i.3, 1, !dbg !1471
    #dbg_value(i32 %inc.i.3, !1454, !DIExpression(), !1453)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1472
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_make_hint.exit.3, label %for.body.i.3, !dbg !1444, !llvm.loop !1473

pqcrystals_dilithium2_ref_poly_make_hint.exit.3:  ; preds = %for.body.i.3
  %add.1 = add i32 %add.i.1, %add.i, !dbg !1475
  %add.2 = add i32 %add.i.2, %add.1, !dbg !1475
  %add.3 = add i32 %add.i.3, %add.2, !dbg !1475
    #dbg_value(i32 %add.3, !1442, !DIExpression(), !1439)
    #dbg_value(i32 4, !1443, !DIExpression(), !1439)
  ret i32 %add.3, !dbg !1476
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_use_hint(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %h) local_unnamed_addr #2 !dbg !1477 {
entry:
    #dbg_value(ptr %w, !1478, !DIExpression(), !1479)
    #dbg_value(ptr %u, !1480, !DIExpression(), !1479)
    #dbg_value(ptr %h, !1481, !DIExpression(), !1479)
    #dbg_value(i32 0, !1482, !DIExpression(), !1479)
    #dbg_value(i32 0, !1482, !DIExpression(), !1479)
  br label %for.body.i, !dbg !1483

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1489, !DIExpression(), !1490)
  %arrayidx.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1491
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1491
  %arrayidx1.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 0, i32 %i.05.i, !dbg !1493
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1493
  %call.i = tail call i32 @pqcrystals_dilithium2_ref_use_hint(i32 noundef %0, i32 noundef %1) #10, !dbg !1494
  %arrayidx2.i = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1495
  store i32 %call.i, ptr %arrayidx2.i, align 4, !dbg !1496
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1497
    #dbg_value(i32 %inc.i, !1489, !DIExpression(), !1490)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1498
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1483, !llvm.loop !1499

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1489, !DIExpression(), !1490)
  %arrayidx.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1491
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1491
  %arrayidx1.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 1, i32 %i.05.i.1, !dbg !1493
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1493
  %call.i.1 = tail call i32 @pqcrystals_dilithium2_ref_use_hint(i32 noundef %2, i32 noundef %3) #10, !dbg !1494
  %arrayidx2.i.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1495
  store i32 %call.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1496
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1497
    #dbg_value(i32 %inc.i.1, !1489, !DIExpression(), !1490)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1498
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1483, !llvm.loop !1499

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1489, !DIExpression(), !1490)
  %arrayidx.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1491
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1491
  %arrayidx1.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 2, i32 %i.05.i.2, !dbg !1493
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1493
  %call.i.2 = tail call i32 @pqcrystals_dilithium2_ref_use_hint(i32 noundef %4, i32 noundef %5) #10, !dbg !1494
  %arrayidx2.i.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1495
  store i32 %call.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1496
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1497
    #dbg_value(i32 %inc.i.2, !1489, !DIExpression(), !1490)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1498
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1483, !llvm.loop !1499

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1489, !DIExpression(), !1490)
  %arrayidx.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1491
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1491
  %arrayidx1.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 3, i32 %i.05.i.3, !dbg !1493
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1493
  %call.i.3 = tail call i32 @pqcrystals_dilithium2_ref_use_hint(i32 noundef %6, i32 noundef %7) #10, !dbg !1494
  %arrayidx2.i.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1495
  store i32 %call.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1496
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1497
    #dbg_value(i32 %inc.i.3, !1489, !DIExpression(), !1490)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1498
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium2_ref_poly_use_hint.exit.3, label %for.body.i.3, !dbg !1483, !llvm.loop !1499

pqcrystals_dilithium2_ref_poly_use_hint.exit.3:   ; preds = %for.body.i.3
    #dbg_value(i32 4, !1482, !DIExpression(), !1479)
  ret void, !dbg !1501
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyveck_pack_w1(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %w1) local_unnamed_addr #2 !dbg !1502 {
entry:
    #dbg_value(ptr %r, !1505, !DIExpression(), !1506)
    #dbg_value(ptr %w1, !1507, !DIExpression(), !1506)
    #dbg_value(i32 0, !1508, !DIExpression(), !1506)
    #dbg_value(i32 0, !1508, !DIExpression(), !1506)
  tail call void @pqcrystals_dilithium2_ref_polyw1_pack(ptr noundef %r, ptr noundef %w1) #10, !dbg !1509
    #dbg_value(i32 1, !1508, !DIExpression(), !1506)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %r, i32 192, !dbg !1512
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %w1, i32 1024, !dbg !1513
  tail call void @pqcrystals_dilithium2_ref_polyw1_pack(ptr noundef nonnull %arrayidx.1, ptr noundef nonnull %arrayidx1.1) #10, !dbg !1509
    #dbg_value(i32 2, !1508, !DIExpression(), !1506)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %r, i32 384, !dbg !1512
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %w1, i32 2048, !dbg !1513
  tail call void @pqcrystals_dilithium2_ref_polyw1_pack(ptr noundef nonnull %arrayidx.2, ptr noundef nonnull %arrayidx1.2) #10, !dbg !1509
    #dbg_value(i32 3, !1508, !DIExpression(), !1506)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %r, i32 576, !dbg !1512
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %w1, i32 3072, !dbg !1513
  tail call void @pqcrystals_dilithium2_ref_polyw1_pack(ptr noundef nonnull %arrayidx.3, ptr noundef nonnull %arrayidx1.3) #10, !dbg !1509
    #dbg_value(i32 4, !1508, !DIExpression(), !1506)
  ret void, !dbg !1514
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_reduce(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1031 {
entry:
    #dbg_value(ptr %a, !1515, !DIExpression(), !1516)
    #dbg_value(i32 0, !1035, !DIExpression(), !1516)
  br label %for.body, !dbg !1517

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1035, !DIExpression(), !1516)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1518
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1518
    #dbg_value(i32 %0, !1039, !DIExpression(), !1519)
  %add.i = add nsw i32 %0, 4194304, !dbg !1521
  %shr.i = ashr i32 %add.i, 23, !dbg !1522
    #dbg_value(i32 %shr.i, !1047, !DIExpression(), !1519)
  %mul.neg.i = mul nsw i32 %shr.i, -8380417, !dbg !1523
  %sub.i = add i32 %mul.neg.i, %0, !dbg !1524
    #dbg_value(i32 %sub.i, !1047, !DIExpression(), !1519)
  store i32 %sub.i, ptr %arrayidx, align 4, !dbg !1525
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1526
    #dbg_value(i32 %inc, !1035, !DIExpression(), !1516)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1527
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1517, !llvm.loop !1528

for.end:                                          ; preds = %for.body
  ret void, !dbg !1530
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_caddq(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1212 {
entry:
    #dbg_value(ptr %a, !1531, !DIExpression(), !1532)
    #dbg_value(i32 0, !1216, !DIExpression(), !1532)
  br label %for.body, !dbg !1533

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1216, !DIExpression(), !1532)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1534
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1534
    #dbg_value(i32 %0, !1220, !DIExpression(), !1535)
  %isneg.i = icmp slt i32 %0, 0, !dbg !1537
  %and.i = select i1 %isneg.i, i32 8380417, i32 0, !dbg !1537
  %add.i = add nsw i32 %and.i, %0, !dbg !1538
    #dbg_value(i32 %add.i, !1220, !DIExpression(), !1535)
  store i32 %add.i, ptr %arrayidx, align 4, !dbg !1539
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1540
    #dbg_value(i32 %inc, !1216, !DIExpression(), !1532)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1541
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1533, !llvm.loop !1542

for.end:                                          ; preds = %for.body
  ret void, !dbg !1544
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_add(ptr nocapture noundef writeonly %c, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %b) local_unnamed_addr #2 !dbg !981 {
entry:
    #dbg_value(ptr %c, !1545, !DIExpression(), !1546)
    #dbg_value(ptr %a, !1547, !DIExpression(), !1546)
    #dbg_value(ptr %b, !1548, !DIExpression(), !1546)
    #dbg_value(i32 0, !980, !DIExpression(), !1546)
  br label %for.body, !dbg !1549

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !980, !DIExpression(), !1546)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1550
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1550
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1551
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1551
  %add = add nsw i32 %1, %0, !dbg !1552
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.05, !dbg !1553
  store i32 %add, ptr %arrayidx2, align 4, !dbg !1554
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1555
    #dbg_value(i32 %inc, !980, !DIExpression(), !1546)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1556
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1549, !llvm.loop !1557

for.end:                                          ; preds = %for.body
  ret void, !dbg !1559
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_sub(ptr nocapture noundef writeonly %c, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %b) local_unnamed_addr #2 !dbg !1265 {
entry:
    #dbg_value(ptr %c, !1560, !DIExpression(), !1561)
    #dbg_value(ptr %a, !1562, !DIExpression(), !1561)
    #dbg_value(ptr %b, !1563, !DIExpression(), !1561)
    #dbg_value(i32 0, !1269, !DIExpression(), !1561)
  br label %for.body, !dbg !1564

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1269, !DIExpression(), !1561)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1565
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1565
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1566
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1566
  %sub = sub nsw i32 %0, %1, !dbg !1567
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.05, !dbg !1568
  store i32 %sub, ptr %arrayidx2, align 4, !dbg !1569
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1570
    #dbg_value(i32 %inc, !1269, !DIExpression(), !1561)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1571
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1564, !llvm.loop !1572

for.end:                                          ; preds = %for.body
  ret void, !dbg !1574
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_shiftl(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1288 {
entry:
    #dbg_value(ptr %a, !1575, !DIExpression(), !1576)
    #dbg_value(i32 0, !1292, !DIExpression(), !1576)
  br label %for.body, !dbg !1577

for.body:                                         ; preds = %entry, %for.body
  %i.03 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.03, !1292, !DIExpression(), !1576)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.03, !dbg !1578
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1579
  %shl = shl i32 %0, 13, !dbg !1579
  store i32 %shl, ptr %arrayidx, align 4, !dbg !1579
  %inc = add nuw nsw i32 %i.03, 1, !dbg !1580
    #dbg_value(i32 %inc, !1292, !DIExpression(), !1576)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1581
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1577, !llvm.loop !1582

for.end:                                          ; preds = %for.body
  ret void, !dbg !1584
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_ntt(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !548 {
entry:
    #dbg_value(ptr %a, !547, !DIExpression(), !1585)
  tail call void @pqcrystals_dilithium2_ref_ntt(ptr noundef %a) #10, !dbg !1586
  ret void, !dbg !1587
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_invntt_tomont(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1095 {
entry:
    #dbg_value(ptr %a, !1094, !DIExpression(), !1588)
  tail call void @pqcrystals_dilithium2_ref_invntt_tomont(ptr noundef %a) #10, !dbg !1589
  ret void, !dbg !1590
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_pointwise_montgomery(ptr nocapture noundef writeonly %c, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %b) local_unnamed_addr #2 !dbg !919 {
entry:
    #dbg_value(ptr %c, !918, !DIExpression(), !1591)
    #dbg_value(ptr %a, !926, !DIExpression(), !1591)
    #dbg_value(ptr %b, !927, !DIExpression(), !1591)
    #dbg_value(i32 0, !928, !DIExpression(), !1591)
  br label %for.body, !dbg !1592

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !928, !DIExpression(), !1591)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1593
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1593
  %conv = sext i32 %0 to i64, !dbg !1594
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1595
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1595
  %conv2 = sext i32 %1 to i64, !dbg !1595
  %mul = mul nsw i64 %conv2, %conv, !dbg !1596
    #dbg_value(i64 %mul, !936, !DIExpression(), !1597)
  %2 = trunc i64 %mul to i32, !dbg !1599
  %conv2.i = mul i32 %2, 58728449, !dbg !1599
    #dbg_value(i32 %conv2.i, !944, !DIExpression(), !1597)
  %conv3.i = sext i32 %conv2.i to i64, !dbg !1600
  %mul4.neg.i = mul nsw i64 %conv3.i, -8380417, !dbg !1601
  %sub.i = add nsw i64 %mul4.neg.i, %mul, !dbg !1602
  %shr.i = lshr i64 %sub.i, 32, !dbg !1603
  %conv5.i = trunc nuw i64 %shr.i to i32, !dbg !1604
    #dbg_value(i32 %conv5.i, !944, !DIExpression(), !1597)
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.05, !dbg !1605
  store i32 %conv5.i, ptr %arrayidx3, align 4, !dbg !1606
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1607
    #dbg_value(i32 %inc, !928, !DIExpression(), !1591)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1608
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1592, !llvm.loop !1609

for.end:                                          ; preds = %for.body
  ret void, !dbg !1611
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_power2round(ptr nocapture noundef writeonly %a1, ptr nocapture noundef writeonly %a0, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1389 {
entry:
    #dbg_value(ptr %a1, !1612, !DIExpression(), !1613)
    #dbg_value(ptr %a0, !1614, !DIExpression(), !1613)
    #dbg_value(ptr %a, !1615, !DIExpression(), !1613)
    #dbg_value(i32 0, !1395, !DIExpression(), !1613)
  br label %for.body, !dbg !1616

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1395, !DIExpression(), !1613)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a0, i32 0, i32 %i.05, !dbg !1617
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1618
  %0 = load i32, ptr %arrayidx1, align 4, !dbg !1618
    #dbg_value(ptr %arrayidx, !1400, !DIExpression(), !1619)
    #dbg_value(i32 %0, !1408, !DIExpression(), !1619)
  %sub.i = add nsw i32 %0, 4095, !dbg !1621
  %shr.i = ashr i32 %sub.i, 13, !dbg !1622
    #dbg_value(i32 %shr.i, !1411, !DIExpression(), !1619)
  %shl.i = and i32 %sub.i, -8192, !dbg !1623
  %sub1.i = sub nsw i32 %0, %shl.i, !dbg !1624
  store i32 %sub1.i, ptr %arrayidx, align 4, !dbg !1625
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %a1, i32 0, i32 %i.05, !dbg !1626
  store i32 %shr.i, ptr %arrayidx2, align 4, !dbg !1627
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1628
    #dbg_value(i32 %inc, !1395, !DIExpression(), !1613)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1629
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1616, !llvm.loop !1630

for.end:                                          ; preds = %for.body
  ret void, !dbg !1632
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_decompose(ptr nocapture noundef writeonly %a1, ptr nocapture noundef writeonly %a0, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1633 {
entry:
    #dbg_value(ptr %a1, !1634, !DIExpression(), !1635)
    #dbg_value(ptr %a0, !1636, !DIExpression(), !1635)
    #dbg_value(ptr %a, !1637, !DIExpression(), !1635)
    #dbg_value(i32 0, !1638, !DIExpression(), !1635)
  br label %for.body, !dbg !1639

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1638, !DIExpression(), !1635)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a0, i32 0, i32 %i.05, !dbg !1641
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1643
  %0 = load i32, ptr %arrayidx1, align 4, !dbg !1643
    #dbg_value(ptr %arrayidx, !1644, !DIExpression(), !1646)
    #dbg_value(i32 %0, !1648, !DIExpression(), !1646)
  %add.i = add nsw i32 %0, 127, !dbg !1649
  %shr.i = ashr i32 %add.i, 7, !dbg !1650
    #dbg_value(i32 %shr.i, !1651, !DIExpression(), !1646)
  %mul.i = mul nsw i32 %shr.i, 11275, !dbg !1652
  %add1.i = add nsw i32 %mul.i, 8388608, !dbg !1653
  %shr2.i = ashr i32 %add1.i, 24, !dbg !1654
    #dbg_value(i32 %shr2.i, !1651, !DIExpression(), !1646)
  %1 = icmp sgt i32 %shr2.i, 43, !dbg !1655
  %xor.i = select i1 %1, i32 0, i32 %shr2.i, !dbg !1656
    #dbg_value(i32 %xor.i, !1651, !DIExpression(), !1646)
  %mul5.neg.i = mul nsw i32 %xor.i, -190464, !dbg !1657
  %sub6.i = add i32 %mul5.neg.i, %0, !dbg !1658
  %2 = icmp sgt i32 %sub6.i, 4190208, !dbg !1659
  %and9.neg.i = select i1 %2, i32 -8380417, i32 0, !dbg !1660
  %sub10.i = add i32 %and9.neg.i, %sub6.i, !dbg !1661
  store i32 %sub10.i, ptr %arrayidx, align 4, !dbg !1661
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %a1, i32 0, i32 %i.05, !dbg !1662
  store i32 %xor.i, ptr %arrayidx2, align 4, !dbg !1663
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1664
    #dbg_value(i32 %inc, !1638, !DIExpression(), !1635)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1665
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1639, !llvm.loop !1666

for.end:                                          ; preds = %for.body
  ret void, !dbg !1668
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local i32 @pqcrystals_dilithium2_ref_poly_make_hint(ptr nocapture noundef writeonly %h, ptr nocapture noundef readonly %a0, ptr nocapture noundef readonly %a1) local_unnamed_addr #2 !dbg !1446 {
entry:
    #dbg_value(ptr %h, !1669, !DIExpression(), !1670)
    #dbg_value(ptr %a0, !1671, !DIExpression(), !1670)
    #dbg_value(ptr %a1, !1672, !DIExpression(), !1670)
    #dbg_value(i32 0, !1452, !DIExpression(), !1670)
    #dbg_value(i32 0, !1454, !DIExpression(), !1670)
  br label %for.body, !dbg !1673

for.body:                                         ; preds = %entry, %for.body
  %s.09 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.08 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %s.09, !1452, !DIExpression(), !1670)
    #dbg_value(i32 %i.08, !1454, !DIExpression(), !1670)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a0, i32 0, i32 %i.08, !dbg !1674
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1674
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %a1, i32 0, i32 %i.08, !dbg !1675
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1675
    #dbg_value(i32 %0, !1459, !DIExpression(), !1676)
    #dbg_value(i32 %1, !1465, !DIExpression(), !1676)
  %2 = add i32 %0, -95233, !dbg !1678
  %or.cond.i = icmp ult i32 %2, -190465, !dbg !1678
  %cmp3.i = icmp eq i32 %0, -95232, !dbg !1678
  %cmp4.i = icmp ne i32 %1, 0, !dbg !1678
  %or.cond1.i = and i1 %cmp3.i, %cmp4.i, !dbg !1678
  %narrow.i = or i1 %or.cond.i, %or.cond1.i, !dbg !1678
  %retval.0.i = zext i1 %narrow.i to i32, !dbg !1678
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %h, i32 0, i32 %i.08, !dbg !1679
  store i32 %retval.0.i, ptr %arrayidx2, align 4, !dbg !1680
  %add = add i32 %s.09, %retval.0.i, !dbg !1681
    #dbg_value(i32 %add, !1452, !DIExpression(), !1670)
  %inc = add nuw nsw i32 %i.08, 1, !dbg !1682
    #dbg_value(i32 %inc, !1454, !DIExpression(), !1670)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1683
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1673, !llvm.loop !1684

for.end:                                          ; preds = %for.body
  ret i32 %add, !dbg !1686
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_use_hint(ptr nocapture noundef writeonly %b, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %h) local_unnamed_addr #2 !dbg !1485 {
entry:
    #dbg_value(ptr %b, !1687, !DIExpression(), !1688)
    #dbg_value(ptr %a, !1689, !DIExpression(), !1688)
    #dbg_value(ptr %h, !1690, !DIExpression(), !1688)
    #dbg_value(i32 0, !1489, !DIExpression(), !1688)
  br label %for.body, !dbg !1691

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1489, !DIExpression(), !1688)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1692
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1692
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %h, i32 0, i32 %i.05, !dbg !1693
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1693
  %call = tail call i32 @pqcrystals_dilithium2_ref_use_hint(i32 noundef %0, i32 noundef %1) #10, !dbg !1694
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1695
  store i32 %call, ptr %arrayidx2, align 4, !dbg !1696
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1697
    #dbg_value(i32 %inc, !1489, !DIExpression(), !1688)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1698
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1691, !llvm.loop !1699

for.end:                                          ; preds = %for.body
  ret void, !dbg !1701
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium2_ref_poly_chknorm(ptr nocapture noundef readonly %a, i32 noundef %B) local_unnamed_addr #3 !dbg !1144 {
entry:
    #dbg_value(ptr %a, !1702, !DIExpression(), !1703)
    #dbg_value(i32 %B, !1704, !DIExpression(), !1703)
  %cmp = icmp sgt i32 %B, 1047552, !dbg !1705
  br i1 %cmp, label %return, label %for.body, !dbg !1705

for.cond:                                         ; preds = %for.body
  %inc = add nuw nsw i32 %i.09, 1, !dbg !1706
    #dbg_value(i32 %inc, !1154, !DIExpression(), !1703)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1707
  br i1 %exitcond.not, label %return, label %for.body, !dbg !1708, !llvm.loop !1709

for.body:                                         ; preds = %entry, %for.cond
  %i.09 = phi i32 [ %inc, %for.cond ], [ 0, %entry ]
    #dbg_value(i32 %i.09, !1154, !DIExpression(), !1703)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.09, !dbg !1711
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1711
    #dbg_value(i32 %0, !1162, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1703)
  %1 = tail call i32 @llvm.smin.i32(i32 %0, i32 0), !dbg !1712
  %and = shl i32 %1, 1, !dbg !1712
  %sub = sub nsw i32 %0, %and, !dbg !1713
    #dbg_value(i32 %sub, !1162, !DIExpression(), !1703)
  %cmp4.not = icmp slt i32 %sub, %B, !dbg !1714
    #dbg_value(i32 %i.09, !1154, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1703)
  br i1 %cmp4.not, label %for.cond, label %return, !dbg !1714

return:                                           ; preds = %for.cond, %for.body, %entry
  %retval.0 = phi i32 [ 1, %entry ], [ 0, %for.cond ], [ 1, %for.body ], !dbg !1703
  ret i32 %retval.0, !dbg !1715
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_uniform(ptr nocapture noundef writeonly %a, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1716 {
entry:
  %buf = alloca [842 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %a, !1719, !DIExpression(), !1720)
    #dbg_value(ptr %seed, !1721, !DIExpression(), !1720)
    #dbg_value(i16 %nonce, !1722, !DIExpression(), !1720)
    #dbg_value(i32 840, !1723, !DIExpression(), !1720)
    #dbg_declare(ptr %buf, !1724, !DIExpression(), !1728)
    #dbg_declare(ptr %state, !1729, !DIExpression(), !1732)
  call void @pqcrystals_dilithium2_ref_dilithium_shake128_stream_init(ptr noundef nonnull %state, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1733
    #dbg_value(ptr %buf, !1734, !DIExpression(), !1736)
    #dbg_value(i32 5, !1738, !DIExpression(), !1736)
    #dbg_value(ptr %state, !1739, !DIExpression(), !1736)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 5, ptr noundef nonnull %state, i32 noundef 168) #10, !dbg !1740
  %call = call fastcc i32 @rej_uniform(ptr noundef %a, i32 noundef 256, ptr noundef %buf, i32 noundef 840) #10, !dbg !1741
    #dbg_value(i32 %call, !1742, !DIExpression(), !1720)
  %cmp16 = icmp ult i32 %call, 256, !dbg !1743
  br i1 %cmp16, label %while.body, label %while.end, !dbg !1744

while.body:                                       ; preds = %entry, %for.end
  %buflen.018 = phi i32 [ %add6, %for.end ], [ 840, %entry ]
  %ctr.017 = phi i32 [ %add12, %for.end ], [ %call, %entry ]
    #dbg_value(i32 %buflen.018, !1723, !DIExpression(), !1720)
    #dbg_value(i32 %ctr.017, !1742, !DIExpression(), !1720)
  %rem = urem i32 %buflen.018, 3, !dbg !1745
    #dbg_value(i32 %rem, !1747, !DIExpression(), !1720)
    #dbg_value(i32 0, !1748, !DIExpression(), !1720)
  %cmp314.not = icmp eq i32 %rem, 0, !dbg !1749
  br i1 %cmp314.not, label %for.end, label %for.body.lr.ph, !dbg !1752

for.body.lr.ph:                                   ; preds = %while.body
  %sub = sub nuw nsw i32 %buflen.018, %rem
  br label %for.body, !dbg !1752

for.body:                                         ; preds = %for.body.lr.ph, %for.body
  %i.015 = phi i32 [ 0, %for.body.lr.ph ], [ %inc, %for.body ]
    #dbg_value(i32 %i.015, !1748, !DIExpression(), !1720)
  %add = add nuw nsw i32 %sub, %i.015, !dbg !1753
  %arrayidx = getelementptr inbounds nuw [842 x i8], ptr %buf, i32 0, i32 %add, !dbg !1754
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1754
  %arrayidx4 = getelementptr inbounds nuw [842 x i8], ptr %buf, i32 0, i32 %i.015, !dbg !1755
  store i8 %0, ptr %arrayidx4, align 1, !dbg !1756
  %inc = add nuw nsw i32 %i.015, 1, !dbg !1757
    #dbg_value(i32 %inc, !1748, !DIExpression(), !1720)
  %cmp3 = icmp samesign ult i32 %inc, %rem, !dbg !1749
  br i1 %cmp3, label %for.body, label %for.end, !dbg !1752, !llvm.loop !1758

for.end:                                          ; preds = %for.body, %while.body
  %add.ptr = getelementptr inbounds nuw i8, ptr %buf, i32 %rem, !dbg !1760
    #dbg_value(ptr %add.ptr, !1734, !DIExpression(), !1761)
    #dbg_value(i32 1, !1738, !DIExpression(), !1761)
    #dbg_value(ptr %state, !1739, !DIExpression(), !1761)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %add.ptr, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 168) #10, !dbg !1763
  %add6 = or disjoint i32 %rem, 168, !dbg !1764
    #dbg_value(i32 %add6, !1723, !DIExpression(), !1720)
  %add.ptr8 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.017, !dbg !1765
  %sub9 = sub nuw nsw i32 256, %ctr.017, !dbg !1766
  %call11 = call fastcc i32 @rej_uniform(ptr noundef %add.ptr8, i32 noundef %sub9, ptr noundef %buf, i32 noundef %add6) #10, !dbg !1767
  %add12 = add i32 %call11, %ctr.017, !dbg !1768
    #dbg_value(i32 %add12, !1742, !DIExpression(), !1720)
  %cmp = icmp ult i32 %add12, 256, !dbg !1743
  br i1 %cmp, label %while.body, label %while.end, !dbg !1744, !llvm.loop !1769

while.end:                                        ; preds = %for.end, %entry
  ret void, !dbg !1771
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @rej_uniform(ptr nocapture noundef writeonly %a, i32 noundef range(i32 1, 257) %len, ptr nocapture noundef nonnull readonly %buf, i32 noundef range(i32 168, 841) %buflen) unnamed_addr #2 !dbg !1772 {
entry:
    #dbg_value(ptr %a, !1775, !DIExpression(), !1776)
    #dbg_value(i32 %len, !1777, !DIExpression(), !1776)
    #dbg_value(ptr %buf, !1778, !DIExpression(), !1776)
    #dbg_value(i32 %buflen, !1779, !DIExpression(), !1776)
    #dbg_value(i32 0, !1780, !DIExpression(), !1776)
    #dbg_value(i32 0, !1781, !DIExpression(), !1776)
  br label %while.body, !dbg !1782

while.body:                                       ; preds = %entry, %if.end
  %add14 = phi i32 [ 3, %entry ], [ %add, %if.end ]
  %pos.013 = phi i32 [ 0, %entry ], [ %add14, %if.end ]
  %ctr.012 = phi i32 [ 0, %entry ], [ %ctr.1, %if.end ]
    #dbg_value(i32 %pos.013, !1780, !DIExpression(), !1776)
    #dbg_value(i32 %ctr.012, !1781, !DIExpression(), !1776)
    #dbg_value(i32 %pos.013, !1780, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1776)
  %arrayidx = getelementptr inbounds nuw i8, ptr %buf, i32 %pos.013, !dbg !1783
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1783
  %conv = zext i8 %0 to i32, !dbg !1783
    #dbg_value(i32 %conv, !1785, !DIExpression(), !1776)
    #dbg_value(i32 %pos.013, !1780, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1776)
  %arrayidx3 = getelementptr i8, ptr %arrayidx, i32 1, !dbg !1786
  %1 = load i8, ptr %arrayidx3, align 1, !dbg !1786
  %conv4 = zext i8 %1 to i32, !dbg !1787
  %shl = shl nuw nsw i32 %conv4, 8, !dbg !1788
  %or = or disjoint i32 %shl, %conv, !dbg !1789
    #dbg_value(i32 %or, !1785, !DIExpression(), !1776)
    #dbg_value(i32 %add14, !1780, !DIExpression(), !1776)
  %arrayidx6 = getelementptr i8, ptr %arrayidx, i32 2, !dbg !1790
  %2 = load i8, ptr %arrayidx6, align 1, !dbg !1790
  %conv7 = zext i8 %2 to i32, !dbg !1791
  %shl8 = shl nuw nsw i32 %conv7, 16, !dbg !1792
    #dbg_value(!DIArgList(i32 %or, i32 %shl8), !1785, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1776)
  %shl8.masked = and i32 %shl8, 8323072, !dbg !1793
  %and = or disjoint i32 %or, %shl8.masked, !dbg !1793
    #dbg_value(i32 %and, !1785, !DIExpression(), !1776)
  %cmp10 = icmp samesign ult i32 %and, 8380417, !dbg !1794
  br i1 %cmp10, label %if.then, label %if.end, !dbg !1794

if.then:                                          ; preds = %while.body
  %inc12 = add nuw nsw i32 %ctr.012, 1, !dbg !1796
    #dbg_value(i32 %inc12, !1781, !DIExpression(), !1776)
  %arrayidx13 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.012, !dbg !1797
  store i32 %and, ptr %arrayidx13, align 4, !dbg !1798
  br label %if.end, !dbg !1797

if.end:                                           ; preds = %if.then, %while.body
  %ctr.1 = phi i32 [ %inc12, %if.then ], [ %ctr.012, %while.body ], !dbg !1776
    #dbg_value(i32 %add14, !1780, !DIExpression(), !1776)
    #dbg_value(i32 %ctr.1, !1781, !DIExpression(), !1776)
  %cmp = icmp ult i32 %ctr.1, %len, !dbg !1799
  %add = add nuw nsw i32 %add14, 3, !dbg !1800
  %cmp1 = icmp samesign ule i32 %add, %buflen, !dbg !1800
  %3 = and i1 %cmp, %cmp1, !dbg !1800
  br i1 %3, label %while.body, label %while.end, !dbg !1782, !llvm.loop !1801

while.end:                                        ; preds = %if.end
  ret i32 %ctr.1, !dbg !1803
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_uniform_eta(ptr nocapture noundef writeonly %a, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1804 {
entry:
  %buf = alloca [136 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %a, !1805, !DIExpression(), !1806)
    #dbg_value(ptr %seed, !1807, !DIExpression(), !1806)
    #dbg_value(i16 %nonce, !1808, !DIExpression(), !1806)
    #dbg_value(i32 136, !1809, !DIExpression(), !1806)
    #dbg_declare(ptr %buf, !1810, !DIExpression(), !1814)
    #dbg_declare(ptr %state, !1815, !DIExpression(), !1817)
  call void @pqcrystals_dilithium2_ref_dilithium_shake256_stream_init(ptr noundef nonnull %state, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1818
    #dbg_value(ptr %buf, !1819, !DIExpression(), !1821)
    #dbg_value(i32 1, !1823, !DIExpression(), !1821)
    #dbg_value(ptr %state, !1824, !DIExpression(), !1821)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !1825
  %call = call fastcc i32 @rej_eta(ptr noundef %a, i32 noundef 256, ptr noundef %buf) #10, !dbg !1826
    #dbg_value(i32 %call, !1827, !DIExpression(), !1806)
  %cmp5 = icmp ult i32 %call, 256, !dbg !1828
  br i1 %cmp5, label %while.body, label %while.end, !dbg !1829

while.body:                                       ; preds = %entry, %while.body
  %ctr.06 = phi i32 [ %add, %while.body ], [ %call, %entry ]
    #dbg_value(i32 %ctr.06, !1827, !DIExpression(), !1806)
    #dbg_value(ptr %buf, !1819, !DIExpression(), !1830)
    #dbg_value(i32 1, !1823, !DIExpression(), !1830)
    #dbg_value(ptr %state, !1824, !DIExpression(), !1830)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !1833
  %add.ptr = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.06, !dbg !1834
  %sub = sub nuw nsw i32 256, %ctr.06, !dbg !1835
  %call6 = call fastcc i32 @rej_eta(ptr noundef %add.ptr, i32 noundef %sub, ptr noundef %buf) #10, !dbg !1836
  %add = add i32 %call6, %ctr.06, !dbg !1837
    #dbg_value(i32 %add, !1827, !DIExpression(), !1806)
  %cmp = icmp ult i32 %add, 256, !dbg !1828
  br i1 %cmp, label %while.body, label %while.end, !dbg !1829, !llvm.loop !1838

while.end:                                        ; preds = %while.body, %entry
  ret void, !dbg !1840
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @rej_eta(ptr nocapture noundef writeonly %a, i32 noundef range(i32 1, 257) %len, ptr nocapture noundef nonnull readonly %buf) unnamed_addr #2 !dbg !1841 {
entry:
    #dbg_value(ptr %a, !1843, !DIExpression(), !1844)
    #dbg_value(i32 %len, !1845, !DIExpression(), !1844)
    #dbg_value(ptr %buf, !1846, !DIExpression(), !1844)
    #dbg_value(i32 136, !1847, !DIExpression(), !1844)
    #dbg_value(i32 0, !1848, !DIExpression(), !1844)
    #dbg_value(i32 0, !1849, !DIExpression(), !1844)
  br label %while.body, !dbg !1850

while.body:                                       ; preds = %entry, %if.end23
  %pos.017 = phi i32 [ 0, %entry ], [ %inc, %if.end23 ]
  %ctr.016 = phi i32 [ 0, %entry ], [ %ctr.2, %if.end23 ]
    #dbg_value(i32 %pos.017, !1848, !DIExpression(), !1844)
    #dbg_value(i32 %ctr.016, !1849, !DIExpression(), !1844)
  %arrayidx = getelementptr inbounds nuw i8, ptr %buf, i32 %pos.017, !dbg !1851
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1851
  %conv = zext i8 %0 to i32, !dbg !1851
  %and = and i32 %conv, 15, !dbg !1853
    #dbg_value(i32 %and, !1854, !DIExpression(), !1844)
  %inc = add nuw nsw i32 %pos.017, 1, !dbg !1855
    #dbg_value(i32 %inc, !1848, !DIExpression(), !1844)
  %shr = lshr i32 %conv, 4, !dbg !1856
    #dbg_value(i32 %shr, !1857, !DIExpression(), !1844)
  %cmp4.not = icmp eq i32 %and, 15, !dbg !1858
  br i1 %cmp4.not, label %if.end, label %if.then, !dbg !1858

if.then:                                          ; preds = %while.body
  %mul = mul nuw nsw i32 %and, 205, !dbg !1860
  %shr6 = lshr i32 %mul, 10, !dbg !1862
    #dbg_value(i32 poison, !1854, !DIExpression(), !1844)
  %mul7.neg.neg = mul nuw nsw i32 %shr6, 5, !dbg !1863
  %reass.sub = sub nsw i32 %mul7.neg.neg, %and, !dbg !1863
  %sub8 = add nsw i32 %reass.sub, 2, !dbg !1863
  %inc9 = add nuw nsw i32 %ctr.016, 1, !dbg !1864
    #dbg_value(i32 %inc9, !1849, !DIExpression(), !1844)
  %arrayidx10 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.016, !dbg !1865
  store i32 %sub8, ptr %arrayidx10, align 4, !dbg !1866
  br label %if.end, !dbg !1867

if.end:                                           ; preds = %if.then, %while.body
  %ctr.1 = phi i32 [ %inc9, %if.then ], [ %ctr.016, %while.body ], !dbg !1844
    #dbg_value(i32 %ctr.1, !1849, !DIExpression(), !1844)
  %cmp11.not = icmp ne i32 %shr, 15, !dbg !1868
  %cmp13 = icmp ult i32 %ctr.1, %len
  %or.cond = select i1 %cmp11.not, i1 %cmp13, i1 false, !dbg !1870
  br i1 %or.cond, label %if.then15, label %if.end23, !dbg !1870

if.then15:                                        ; preds = %if.end
  %mul16 = mul nuw nsw i32 %shr, 205, !dbg !1871
  %shr17 = lshr i32 %mul16, 10, !dbg !1873
    #dbg_value(i32 poison, !1857, !DIExpression(), !1844)
  %mul18.neg.neg = mul nuw nsw i32 %shr17, 5, !dbg !1874
  %reass.sub18 = sub nsw i32 %mul18.neg.neg, %shr, !dbg !1874
  %sub20 = add nsw i32 %reass.sub18, 2, !dbg !1874
  %inc21 = add nuw nsw i32 %ctr.1, 1, !dbg !1875
    #dbg_value(i32 %inc21, !1849, !DIExpression(), !1844)
  %arrayidx22 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.1, !dbg !1876
  store i32 %sub20, ptr %arrayidx22, align 4, !dbg !1877
  br label %if.end23, !dbg !1878

if.end23:                                         ; preds = %if.then15, %if.end
  %ctr.2 = phi i32 [ %inc21, %if.then15 ], [ %ctr.1, %if.end ], !dbg !1879
    #dbg_value(i32 %inc, !1848, !DIExpression(), !1844)
    #dbg_value(i32 %ctr.2, !1849, !DIExpression(), !1844)
  %cmp = icmp ult i32 %ctr.2, %len, !dbg !1880
  %cmp1 = icmp samesign ult i32 %pos.017, 135, !dbg !1881
  %1 = select i1 %cmp, i1 %cmp1, i1 false, !dbg !1881
  br i1 %1, label %while.body, label %while.end, !dbg !1850, !llvm.loop !1882

while.end:                                        ; preds = %if.end23
  ret i32 %ctr.2, !dbg !1884
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_uniform_gamma1(ptr nocapture noundef writeonly %a, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1885 {
entry:
  %buf = alloca [680 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %a, !1886, !DIExpression(), !1887)
    #dbg_value(ptr %seed, !1888, !DIExpression(), !1887)
    #dbg_value(i16 %nonce, !1889, !DIExpression(), !1887)
    #dbg_declare(ptr %buf, !1890, !DIExpression(), !1894)
    #dbg_declare(ptr %state, !1895, !DIExpression(), !1896)
  call void @pqcrystals_dilithium2_ref_dilithium_shake256_stream_init(ptr noundef nonnull %state, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1897
    #dbg_value(ptr %buf, !1819, !DIExpression(), !1898)
    #dbg_value(i32 5, !1823, !DIExpression(), !1898)
    #dbg_value(ptr %state, !1824, !DIExpression(), !1898)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 5, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !1900
  call void @pqcrystals_dilithium2_ref_polyz_unpack(ptr noundef %a, ptr noundef nonnull %buf) #10, !dbg !1901
  ret void, !dbg !1902
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyz_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1903 {
entry:
    #dbg_value(ptr %r, !1906, !DIExpression(), !1907)
    #dbg_value(ptr %a, !1908, !DIExpression(), !1907)
    #dbg_value(i32 0, !1909, !DIExpression(), !1907)
  br label %for.body, !dbg !1910

for.body:                                         ; preds = %entry, %for.body
  %i.072 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.072, !1909, !DIExpression(), !1907)
  %mul = mul nuw nsw i32 %i.072, 9, !dbg !1912
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !1915
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1915
  %conv = zext i8 %0 to i32, !dbg !1915
  %mul1 = shl nuw nsw i32 %i.072, 2, !dbg !1916
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul1, !dbg !1917
  store i32 %conv, ptr %arrayidx3, align 4, !dbg !1918
  %arrayidx6 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !1919
  %1 = load i8, ptr %arrayidx6, align 1, !dbg !1919
  %conv7 = zext i8 %1 to i32, !dbg !1920
  %shl = shl nuw nsw i32 %conv7, 8, !dbg !1921
  %or = or disjoint i32 %shl, %conv, !dbg !1922
  store i32 %or, ptr %arrayidx3, align 4, !dbg !1922
  %arrayidx13 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !1923
  %2 = load i8, ptr %arrayidx13, align 1, !dbg !1923
  %conv14 = zext i8 %2 to i32, !dbg !1924
  %shl15 = shl nuw nsw i32 %conv14, 16, !dbg !1925
  %shl15.masked = and i32 %shl15, 196608, !dbg !1926
  %and = or disjoint i32 %shl15.masked, %or, !dbg !1926
  store i32 %and, ptr %arrayidx3, align 4, !dbg !1926
  %3 = load i8, ptr %arrayidx13, align 1, !dbg !1927
  %4 = lshr i8 %3, 2, !dbg !1928
  %shr = zext nneg i8 %4 to i32, !dbg !1928
  %add28 = or disjoint i32 %mul1, 1, !dbg !1929
  %arrayidx29 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add28, !dbg !1930
  store i32 %shr, ptr %arrayidx29, align 4, !dbg !1931
  %arrayidx32 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 3, !dbg !1932
  %5 = load i8, ptr %arrayidx32, align 1, !dbg !1932
  %conv33 = zext i8 %5 to i32, !dbg !1933
  %shl34 = shl nuw nsw i32 %conv33, 6, !dbg !1934
  %or38 = or disjoint i32 %shl34, %shr, !dbg !1935
  store i32 %or38, ptr %arrayidx29, align 4, !dbg !1935
  %arrayidx41 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 4, !dbg !1936
  %6 = load i8, ptr %arrayidx41, align 1, !dbg !1936
  %conv42 = zext i8 %6 to i32, !dbg !1937
  %shl43 = shl nuw nsw i32 %conv42, 14, !dbg !1938
  %shl43.masked = and i32 %shl43, 245760, !dbg !1939
  %and51 = or disjoint i32 %shl43.masked, %or38, !dbg !1939
  store i32 %and51, ptr %arrayidx29, align 4, !dbg !1939
  %7 = load i8, ptr %arrayidx41, align 1, !dbg !1940
  %8 = lshr i8 %7, 4, !dbg !1941
  %shr56 = zext nneg i8 %8 to i32, !dbg !1941
  %add58 = or disjoint i32 %mul1, 2, !dbg !1942
  %arrayidx59 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add58, !dbg !1943
  store i32 %shr56, ptr %arrayidx59, align 4, !dbg !1944
  %arrayidx62 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 5, !dbg !1945
  %9 = load i8, ptr %arrayidx62, align 1, !dbg !1945
  %conv63 = zext i8 %9 to i32, !dbg !1946
  %shl64 = shl nuw nsw i32 %conv63, 4, !dbg !1947
  %or68 = or disjoint i32 %shl64, %shr56, !dbg !1948
  store i32 %or68, ptr %arrayidx59, align 4, !dbg !1948
  %arrayidx71 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 6, !dbg !1949
  %10 = load i8, ptr %arrayidx71, align 1, !dbg !1949
  %conv72 = zext i8 %10 to i32, !dbg !1950
  %shl73 = shl nuw nsw i32 %conv72, 12, !dbg !1951
  %shl73.masked = and i32 %shl73, 258048, !dbg !1952
  %and81 = or disjoint i32 %shl73.masked, %or68, !dbg !1952
  store i32 %and81, ptr %arrayidx59, align 4, !dbg !1952
  %11 = load i8, ptr %arrayidx71, align 1, !dbg !1953
  %12 = lshr i8 %11, 6, !dbg !1954
  %shr86 = zext nneg i8 %12 to i32, !dbg !1954
  %add88 = or disjoint i32 %mul1, 3, !dbg !1955
  %arrayidx89 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add88, !dbg !1956
  store i32 %shr86, ptr %arrayidx89, align 4, !dbg !1957
  %arrayidx92 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 7, !dbg !1958
  %13 = load i8, ptr %arrayidx92, align 1, !dbg !1958
  %conv93 = zext i8 %13 to i32, !dbg !1959
  %shl94 = shl nuw nsw i32 %conv93, 2, !dbg !1960
  %or98 = or disjoint i32 %shl94, %shr86, !dbg !1961
  store i32 %or98, ptr %arrayidx89, align 4, !dbg !1961
  %arrayidx101 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 8, !dbg !1962
  %14 = load i8, ptr %arrayidx101, align 1, !dbg !1962
  %conv102 = zext i8 %14 to i32, !dbg !1963
  %shl103 = shl nuw nsw i32 %conv102, 10, !dbg !1964
  %or107 = or disjoint i32 %shl103, %or98, !dbg !1965
  %sub = sub nsw i32 131072, %and, !dbg !1966
  store i32 %sub, ptr %arrayidx3, align 4, !dbg !1967
  %sub121 = sub nsw i32 131072, %and51, !dbg !1968
  store i32 %sub121, ptr %arrayidx29, align 4, !dbg !1969
  %sub128 = sub nsw i32 131072, %and81, !dbg !1970
  store i32 %sub128, ptr %arrayidx59, align 4, !dbg !1971
  %sub135 = sub nsw i32 131072, %or107, !dbg !1972
  store i32 %sub135, ptr %arrayidx89, align 4, !dbg !1973
  %inc = add nuw nsw i32 %i.072, 1, !dbg !1974
    #dbg_value(i32 %inc, !1909, !DIExpression(), !1907)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !1975
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1910, !llvm.loop !1976

for.end:                                          ; preds = %for.body
  ret void, !dbg !1978
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_poly_challenge(ptr nocapture noundef %c, ptr nocapture noundef readonly %seed) local_unnamed_addr #2 !dbg !1979 {
entry:
  %buf = alloca [136 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %c, !1980, !DIExpression(), !1981)
    #dbg_value(ptr %seed, !1982, !DIExpression(), !1981)
    #dbg_declare(ptr %buf, !1983, !DIExpression(), !1984)
    #dbg_declare(ptr %state, !1985, !DIExpression(), !1986)
    #dbg_value(ptr %state, !388, !DIExpression(), !1987)
    #dbg_value(ptr %state, !395, !DIExpression(), !1989)
    #dbg_value(i32 0, !402, !DIExpression(), !1989)
    #dbg_value(i32 0, !402, !DIExpression(), !1989)
  store i64 0, ptr %state, align 8, !dbg !1991
    #dbg_value(i32 1, !402, !DIExpression(), !1989)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !1992
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !1991
    #dbg_value(i32 2, !402, !DIExpression(), !1989)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !1992
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !1991
    #dbg_value(i32 3, !402, !DIExpression(), !1989)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !1992
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !1991
    #dbg_value(i32 4, !402, !DIExpression(), !1989)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !1992
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !1991
    #dbg_value(i32 5, !402, !DIExpression(), !1989)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !1992
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !1991
    #dbg_value(i32 6, !402, !DIExpression(), !1989)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !1992
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !1991
    #dbg_value(i32 7, !402, !DIExpression(), !1989)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !1992
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !1991
    #dbg_value(i32 8, !402, !DIExpression(), !1989)
  %arrayidx.8.i = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !1992
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !1991
    #dbg_value(i32 9, !402, !DIExpression(), !1989)
  %arrayidx.9.i = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !1992
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !1991
    #dbg_value(i32 10, !402, !DIExpression(), !1989)
  %arrayidx.10.i = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !1992
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !1991
    #dbg_value(i32 11, !402, !DIExpression(), !1989)
  %arrayidx.11.i = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !1992
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !1991
    #dbg_value(i32 12, !402, !DIExpression(), !1989)
  %arrayidx.12.i = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !1992
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !1991
    #dbg_value(i32 13, !402, !DIExpression(), !1989)
  %arrayidx.13.i = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !1992
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !1991
    #dbg_value(i32 14, !402, !DIExpression(), !1989)
  %arrayidx.14.i = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !1992
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !1991
    #dbg_value(i32 15, !402, !DIExpression(), !1989)
  %arrayidx.15.i = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !1992
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !1991
    #dbg_value(i32 16, !402, !DIExpression(), !1989)
  %arrayidx.16.i = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !1992
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !1991
    #dbg_value(i32 17, !402, !DIExpression(), !1989)
  %arrayidx.17.i = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !1992
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !1991
    #dbg_value(i32 18, !402, !DIExpression(), !1989)
  %arrayidx.18.i = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !1992
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !1991
    #dbg_value(i32 19, !402, !DIExpression(), !1989)
  %arrayidx.19.i = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !1992
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !1991
    #dbg_value(i32 20, !402, !DIExpression(), !1989)
  %arrayidx.20.i = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !1992
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !1991
    #dbg_value(i32 21, !402, !DIExpression(), !1989)
  %arrayidx.21.i = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !1992
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !1991
    #dbg_value(i32 22, !402, !DIExpression(), !1989)
  %arrayidx.22.i = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !1992
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !1991
    #dbg_value(i32 23, !402, !DIExpression(), !1989)
  %arrayidx.23.i = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !1992
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !1991
    #dbg_value(i32 24, !402, !DIExpression(), !1989)
  %arrayidx.24.i = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !1992
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !1991
    #dbg_value(i32 25, !402, !DIExpression(), !1989)
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !1993
  store i64 0, ptr %arrayidx.i, align 8, !dbg !1994
    #dbg_value(ptr %state, !409, !DIExpression(), !1995)
    #dbg_value(ptr %seed, !415, !DIExpression(), !1995)
    #dbg_value(i32 32, !416, !DIExpression(), !1995)
  %call.i = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef readonly %seed, i32 noundef 32) #10, !dbg !1997
    #dbg_value(i32 %call.i, !418, !DIExpression(), !1995)
  %conv1.i = zext i32 %call.i to i64, !dbg !1998
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !1999
    #dbg_value(ptr %state, !431, !DIExpression(), !2000)
    #dbg_value(ptr %state, !435, !DIExpression(), !2002)
    #dbg_value(i32 %call.i, !441, !DIExpression(), !2002)
    #dbg_value(i32 136, !442, !DIExpression(), !2002)
    #dbg_value(i8 31, !443, !DIExpression(), !2002)
  %rem.i.i = shl i32 %call.i, 3, !dbg !2004
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !2004
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !2005
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !2005
  %div3.i.i = lshr i32 %call.i, 3, !dbg !2006
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !2007
  %0 = load i64, ptr %arrayidx.i.i, align 8, !dbg !2008
  %xor.i.i = xor i64 %shl.i.i, %0, !dbg !2008
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !2008
  %1 = load i64, ptr %arrayidx.16.i, align 8, !dbg !2009
  %xor3.i.i = xor i64 %1, -9223372036854775808, !dbg !2009
  store i64 %xor3.i.i, ptr %arrayidx.16.i, align 8, !dbg !2009
  store i64 136, ptr %arrayidx.i, align 8, !dbg !2010
    #dbg_value(ptr %buf, !1819, !DIExpression(), !2011)
    #dbg_value(i32 1, !1823, !DIExpression(), !2011)
    #dbg_value(ptr %state, !1824, !DIExpression(), !2011)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !2013
    #dbg_value(i64 0, !2014, !DIExpression(), !1981)
    #dbg_value(i32 0, !2015, !DIExpression(), !1981)
    #dbg_value(i64 0, !2014, !DIExpression(), !1981)
    #dbg_value(i32 0, !2015, !DIExpression(), !1981)
  %2 = load i8, ptr %buf, align 1, !dbg !2016
    #dbg_value(i64 %conv, !2014, !DIExpression(), !1981)
    #dbg_value(i32 1, !2015, !DIExpression(), !1981)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %buf, i32 1, !dbg !2016
  %3 = load i8, ptr %arrayidx.1, align 1, !dbg !2016
  %conv.1 = zext i8 %3 to i64, !dbg !2019
  %shl.1 = shl nuw nsw i64 %conv.1, 8, !dbg !2020
    #dbg_value(i64 %or.1, !2014, !DIExpression(), !1981)
    #dbg_value(i32 2, !2015, !DIExpression(), !1981)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %buf, i32 2, !dbg !2016
  %4 = load i8, ptr %arrayidx.2, align 1, !dbg !2016
  %conv.2 = zext i8 %4 to i64, !dbg !2019
  %shl.2 = shl nuw nsw i64 %conv.2, 16, !dbg !2020
    #dbg_value(i64 %or.2, !2014, !DIExpression(), !1981)
    #dbg_value(i32 3, !2015, !DIExpression(), !1981)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %buf, i32 3, !dbg !2016
  %5 = load i8, ptr %arrayidx.3, align 1, !dbg !2016
  %conv.3 = zext i8 %5 to i64, !dbg !2019
  %shl.3 = shl nuw nsw i64 %conv.3, 24, !dbg !2020
    #dbg_value(i64 %or.3, !2014, !DIExpression(), !1981)
    #dbg_value(i32 4, !2015, !DIExpression(), !1981)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %buf, i32 4, !dbg !2016
  %6 = load i8, ptr %arrayidx.4, align 1, !dbg !2016
  %conv.4 = zext i8 %6 to i64, !dbg !2019
  %shl.4 = shl nuw nsw i64 %conv.4, 32, !dbg !2020
    #dbg_value(i64 %or.4, !2014, !DIExpression(), !1981)
    #dbg_value(i32 5, !2015, !DIExpression(), !1981)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %buf, i32 5, !dbg !2016
  %7 = load i8, ptr %arrayidx.5, align 1, !dbg !2016
  %conv.5 = zext i8 %7 to i64, !dbg !2019
  %shl.5 = shl nuw nsw i64 %conv.5, 40, !dbg !2020
    #dbg_value(i64 %or.5, !2014, !DIExpression(), !1981)
    #dbg_value(i32 6, !2015, !DIExpression(), !1981)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %buf, i32 6, !dbg !2016
  %8 = load i8, ptr %arrayidx.6, align 1, !dbg !2016
  %conv.6 = zext i8 %8 to i64, !dbg !2019
  %shl.6 = shl nuw nsw i64 %conv.6, 48, !dbg !2020
    #dbg_value(i64 %or.6, !2014, !DIExpression(), !1981)
    #dbg_value(i32 7, !2015, !DIExpression(), !1981)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %buf, i32 7, !dbg !2016
  %9 = load i8, ptr %arrayidx.7, align 1, !dbg !2016
  %conv.7 = zext i8 %9 to i64, !dbg !2019
  %shl.7 = shl nuw i64 %conv.7, 56, !dbg !2020
    #dbg_value(i64 %or.7, !2014, !DIExpression(), !1981)
    #dbg_value(i32 8, !2015, !DIExpression(), !1981)
    #dbg_value(i32 0, !2015, !DIExpression(), !1981)
  br label %for.body4, !dbg !2021

for.body4:                                        ; preds = %entry, %for.body4
  %i.124 = phi i32 [ 0, %entry ], [ %inc7, %for.body4 ]
    #dbg_value(i32 %i.124, !2015, !DIExpression(), !1981)
  %arrayidx5 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.124, !dbg !2023
  store i32 0, ptr %arrayidx5, align 4, !dbg !2025
  %inc7 = add nuw nsw i32 %i.124, 1, !dbg !2026
    #dbg_value(i32 %inc7, !2015, !DIExpression(), !1981)
  %exitcond.not = icmp eq i32 %inc7, 256, !dbg !2027
  br i1 %exitcond.not, label %do.body.preheader.preheader, label %for.body4, !dbg !2021, !llvm.loop !2028

do.body.preheader.preheader:                      ; preds = %for.body4
  %conv = zext i8 %2 to i64, !dbg !2019
  %or.1 = or disjoint i64 %shl.1, %conv, !dbg !2030
  %or.2 = or disjoint i64 %shl.2, %or.1, !dbg !2030
  %or.3 = or disjoint i64 %shl.3, %or.2, !dbg !2030
  %or.4 = or disjoint i64 %shl.4, %or.3, !dbg !2030
  %or.5 = or i64 %shl.5, %or.4, !dbg !2030
  %or.6 = or i64 %shl.6, %or.5, !dbg !2030
  %or.7 = or i64 %shl.7, %or.6, !dbg !2030
  br label %do.body.preheader, !dbg !2031

do.body.preheader:                                ; preds = %do.body.preheader.preheader, %do.end
  %signs.127 = phi i64 [ %shr, %do.end ], [ %or.7, %do.body.preheader.preheader ]
  %pos.026 = phi i32 [ %inc16, %do.end ], [ 8, %do.body.preheader.preheader ]
  %i.225 = phi i32 [ %inc27, %do.end ], [ 217, %do.body.preheader.preheader ]
    #dbg_value(i64 %signs.127, !2014, !DIExpression(), !1981)
    #dbg_value(i32 %pos.026, !2033, !DIExpression(), !1981)
    #dbg_value(i32 %i.225, !2015, !DIExpression(), !1981)
  br label %do.body, !dbg !2034

do.body:                                          ; preds = %do.body.preheader, %if.end
  %pos.1 = phi i32 [ %inc16, %if.end ], [ %pos.026, %do.body.preheader ], !dbg !1981
    #dbg_value(i32 %pos.1, !2033, !DIExpression(), !1981)
  %cmp13 = icmp ugt i32 %pos.1, 135, !dbg !2037
  br i1 %cmp13, label %if.then, label %if.end, !dbg !2037

if.then:                                          ; preds = %do.body
    #dbg_value(ptr %buf, !1819, !DIExpression(), !2040)
    #dbg_value(i32 1, !1823, !DIExpression(), !2040)
    #dbg_value(ptr %state, !1824, !DIExpression(), !2040)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !2043
    #dbg_value(i32 0, !2033, !DIExpression(), !1981)
  br label %if.end, !dbg !2044

if.end:                                           ; preds = %if.then, %do.body
  %pos.2 = phi i32 [ 0, %if.then ], [ %pos.1, %do.body ], !dbg !1981
    #dbg_value(i32 %pos.2, !2033, !DIExpression(), !1981)
  %inc16 = add nuw nsw i32 %pos.2, 1, !dbg !2045
    #dbg_value(i32 %inc16, !2033, !DIExpression(), !1981)
  %arrayidx17 = getelementptr inbounds nuw [136 x i8], ptr %buf, i32 0, i32 %pos.2, !dbg !2046
  %10 = load i8, ptr %arrayidx17, align 1, !dbg !2046
  %conv18 = zext i8 %10 to i32, !dbg !2046
    #dbg_value(i32 %conv18, !2047, !DIExpression(), !1981)
  %cmp19 = icmp samesign ult i32 %i.225, %conv18, !dbg !2048
  br i1 %cmp19, label %do.body, label %do.end, !dbg !2049, !llvm.loop !2050

do.end:                                           ; preds = %if.end
  %arrayidx21 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %conv18, !dbg !2052
  %11 = load i32, ptr %arrayidx21, align 4, !dbg !2052
  %arrayidx22 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.225, !dbg !2053
  store i32 %11, ptr %arrayidx22, align 4, !dbg !2054
  %signs.1.tr = trunc i64 %signs.127 to i32, !dbg !2055
  %12 = shl i32 %signs.1.tr, 1, !dbg !2055
  %13 = and i32 %12, 2, !dbg !2055
  %conv24 = sub nsw i32 1, %13, !dbg !2055
  store i32 %conv24, ptr %arrayidx21, align 4, !dbg !2056
  %shr = lshr i64 %signs.127, 1, !dbg !2057
    #dbg_value(i64 %shr, !2014, !DIExpression(), !1981)
  %inc27 = add nuw nsw i32 %i.225, 1, !dbg !2058
    #dbg_value(i32 %inc16, !2033, !DIExpression(), !1981)
    #dbg_value(i32 %inc27, !2015, !DIExpression(), !1981)
  %exitcond28.not = icmp eq i32 %inc27, 256, !dbg !2059
  br i1 %exitcond28.not, label %for.end28, label %do.body.preheader, !dbg !2031, !llvm.loop !2060

for.end28:                                        ; preds = %do.end
  ret void, !dbg !2062
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyeta_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2063 {
entry:
    #dbg_value(ptr %r, !2066, !DIExpression(), !2067)
    #dbg_value(ptr %a, !2068, !DIExpression(), !2067)
    #dbg_value(i32 0, !2069, !DIExpression(), !2067)
  br label %for.body, !dbg !2070

for.body:                                         ; preds = %entry, %for.body
  %i.024 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.024, !2069, !DIExpression(), !2067)
  %mul = shl nuw nsw i32 %i.024, 3, !dbg !2072
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2075
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2075
  %conv = sub i32 2, %0, !dbg !2076
    #dbg_value(!DIArgList(i8 2, i32 %0), !2077, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !2067)
  %add3 = or disjoint i32 %mul, 1, !dbg !2081
  %arrayidx4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add3, !dbg !2082
  %1 = load i32, ptr %arrayidx4, align 4, !dbg !2082
    #dbg_value(!DIArgList(i8 2, i32 %1), !2077, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !2067)
  %add9 = or disjoint i32 %mul, 2, !dbg !2083
  %arrayidx10 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add9, !dbg !2084
  %2 = load i32, ptr %arrayidx10, align 4, !dbg !2084
  %conv12 = sub i32 2, %2, !dbg !2085
    #dbg_value(!DIArgList(i8 2, i32 %2), !2077, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 16, 8), !2067)
  %add15 = or disjoint i32 %mul, 3, !dbg !2086
  %arrayidx16 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add15, !dbg !2087
  %3 = load i32, ptr %arrayidx16, align 4, !dbg !2087
    #dbg_value(!DIArgList(i8 2, i32 %3), !2077, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 24, 8), !2067)
  %add21 = or disjoint i32 %mul, 4, !dbg !2088
  %arrayidx22 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add21, !dbg !2089
  %4 = load i32, ptr %arrayidx22, align 4, !dbg !2089
    #dbg_value(!DIArgList(i8 2, i32 %4), !2077, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 32, 8), !2067)
  %add27 = or disjoint i32 %mul, 5, !dbg !2090
  %arrayidx28 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add27, !dbg !2091
  %5 = load i32, ptr %arrayidx28, align 4, !dbg !2091
  %conv30 = sub i32 2, %5, !dbg !2092
    #dbg_value(!DIArgList(i8 2, i32 %5), !2077, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 40, 8), !2067)
  %add33 = or disjoint i32 %mul, 6, !dbg !2093
  %arrayidx34 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add33, !dbg !2094
  %6 = load i32, ptr %arrayidx34, align 4, !dbg !2094
    #dbg_value(!DIArgList(i8 2, i32 %6), !2077, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 48, 8), !2067)
  %add39 = or disjoint i32 %mul, 7, !dbg !2095
  %arrayidx40 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add39, !dbg !2096
  %7 = load i32, ptr %arrayidx40, align 4, !dbg !2096
    #dbg_value(!DIArgList(i8 2, i32 %7), !2077, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 56, 8), !2067)
  %8 = shl i32 %1, 3, !dbg !2097
  %conv47 = sub i32 16, %8, !dbg !2097
  %or = or i32 %conv47, %conv, !dbg !2098
  %conv49 = and i32 %conv12, 255, !dbg !2099
  %shl50 = shl nuw nsw i32 %conv49, 6, !dbg !2100
  %or51 = or i32 %or, %shl50, !dbg !2101
  %conv52 = trunc i32 %or51 to i8, !dbg !2102
  %mul53 = mul nuw nsw i32 %i.024, 3, !dbg !2103
  %arrayidx55 = getelementptr inbounds nuw i8, ptr %r, i32 %mul53, !dbg !2104
  store i8 %conv52, ptr %arrayidx55, align 1, !dbg !2105
  %shr58 = lshr i32 %conv49, 2, !dbg !2106
  %9 = shl i32 %3, 1, !dbg !2107
  %conv60 = sub i32 4, %9, !dbg !2107
  %shl61 = and i32 %conv60, 254, !dbg !2107
  %or62 = or i32 %shl61, %shr58, !dbg !2108
  %10 = shl i32 %4, 4, !dbg !2109
  %conv64 = sub i32 32, %10, !dbg !2109
  %or66 = or i32 %or62, %conv64, !dbg !2110
  %conv68 = and i32 %conv30, 255, !dbg !2111
  %shl69 = shl nuw nsw i32 %conv68, 7, !dbg !2112
  %or70 = or i32 %or66, %shl69, !dbg !2113
  %conv71 = trunc i32 %or70 to i8, !dbg !2114
  %arrayidx74 = getelementptr inbounds nuw i8, ptr %arrayidx55, i32 1, !dbg !2115
  store i8 %conv71, ptr %arrayidx74, align 1, !dbg !2116
  %shr77 = lshr i32 %conv68, 1, !dbg !2117
  %11 = shl i32 %6, 2, !dbg !2118
  %conv79 = sub i32 8, %11, !dbg !2118
  %or81 = or i32 %shr77, %conv79, !dbg !2119
  %12 = shl i32 %7, 5, !dbg !2120
  %conv83 = sub i32 64, %12, !dbg !2120
  %or85 = or i32 %or81, %conv83, !dbg !2121
  %conv86 = trunc i32 %or85 to i8, !dbg !2122
  %arrayidx89 = getelementptr inbounds nuw i8, ptr %arrayidx55, i32 2, !dbg !2123
  store i8 %conv86, ptr %arrayidx89, align 1, !dbg !2124
  %inc = add nuw nsw i32 %i.024, 1, !dbg !2125
    #dbg_value(i32 %inc, !2069, !DIExpression(), !2067)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !2126
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2070, !llvm.loop !2127

for.end:                                          ; preds = %for.body
  ret void, !dbg !2129
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyeta_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2130 {
entry:
    #dbg_value(ptr %r, !2131, !DIExpression(), !2132)
    #dbg_value(ptr %a, !2133, !DIExpression(), !2132)
    #dbg_value(i32 0, !2134, !DIExpression(), !2132)
  br label %for.body, !dbg !2135

for.body:                                         ; preds = %entry, %for.body
  %i.068 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.068, !2134, !DIExpression(), !2132)
  %mul = mul nuw nsw i32 %i.068, 3, !dbg !2137
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !2140
  %0 = load i8, ptr %arrayidx, align 1, !dbg !2140
  %1 = and i8 %0, 7, !dbg !2141
  %and = zext nneg i8 %1 to i32, !dbg !2141
  %mul1 = shl nuw nsw i32 %i.068, 3, !dbg !2142
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul1, !dbg !2143
  store i32 %and, ptr %arrayidx3, align 4, !dbg !2144
  %2 = load i8, ptr %arrayidx, align 1, !dbg !2145
  %3 = lshr i8 %2, 3, !dbg !2146
  %4 = and i8 %3, 7, !dbg !2147
  %and9 = zext nneg i8 %4 to i32, !dbg !2147
  %add11 = or disjoint i32 %mul1, 1, !dbg !2148
  %arrayidx12 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add11, !dbg !2149
  store i32 %and9, ptr %arrayidx12, align 4, !dbg !2150
  %5 = load i8, ptr %arrayidx, align 1, !dbg !2151
  %6 = lshr i8 %5, 6, !dbg !2152
  %shr17 = zext nneg i8 %6 to i32, !dbg !2152
  %arrayidx20 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !2153
  %7 = load i8, ptr %arrayidx20, align 1, !dbg !2153
  %conv21 = zext i8 %7 to i32, !dbg !2153
  %shl = shl nuw nsw i32 %conv21, 2, !dbg !2154
  %shl.masked = and i32 %shl, 4, !dbg !2155
  %and22 = or disjoint i32 %shl.masked, %shr17, !dbg !2155
  %add24 = or disjoint i32 %mul1, 2, !dbg !2156
  %arrayidx25 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add24, !dbg !2157
  store i32 %and22, ptr %arrayidx25, align 4, !dbg !2158
  %8 = load i8, ptr %arrayidx20, align 1, !dbg !2159
  %9 = lshr i8 %8, 1, !dbg !2160
  %10 = and i8 %9, 7, !dbg !2161
  %and31 = zext nneg i8 %10 to i32, !dbg !2161
  %add33 = or disjoint i32 %mul1, 3, !dbg !2162
  %arrayidx34 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add33, !dbg !2163
  store i32 %and31, ptr %arrayidx34, align 4, !dbg !2164
  %11 = load i8, ptr %arrayidx20, align 1, !dbg !2165
  %12 = lshr i8 %11, 4, !dbg !2166
  %13 = and i8 %12, 7, !dbg !2167
  %and40 = zext nneg i8 %13 to i32, !dbg !2167
  %add42 = or disjoint i32 %mul1, 4, !dbg !2168
  %arrayidx43 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add42, !dbg !2169
  store i32 %and40, ptr %arrayidx43, align 4, !dbg !2170
  %14 = load i8, ptr %arrayidx20, align 1, !dbg !2171
  %15 = lshr i8 %14, 7, !dbg !2172
  %shr48 = zext nneg i8 %15 to i32, !dbg !2172
  %arrayidx51 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !2173
  %16 = load i8, ptr %arrayidx51, align 1, !dbg !2173
  %conv52 = zext i8 %16 to i32, !dbg !2173
  %shl53 = shl nuw nsw i32 %conv52, 1, !dbg !2174
  %shl53.masked = and i32 %shl53, 6, !dbg !2175
  %and55 = or disjoint i32 %shl53.masked, %shr48, !dbg !2175
  %add57 = or disjoint i32 %mul1, 5, !dbg !2176
  %arrayidx58 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add57, !dbg !2177
  store i32 %and55, ptr %arrayidx58, align 4, !dbg !2178
  %17 = load i8, ptr %arrayidx51, align 1, !dbg !2179
  %18 = lshr i8 %17, 2, !dbg !2180
  %19 = and i8 %18, 7, !dbg !2181
  %and64 = zext nneg i8 %19 to i32, !dbg !2181
  %add66 = or disjoint i32 %mul1, 6, !dbg !2182
  %arrayidx67 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add66, !dbg !2183
  store i32 %and64, ptr %arrayidx67, align 4, !dbg !2184
  %20 = load i8, ptr %arrayidx51, align 1, !dbg !2185
  %21 = lshr i8 %20, 5, !dbg !2186
  %shr72 = zext nneg i8 %21 to i32, !dbg !2186
  %add75 = or disjoint i32 %mul1, 7, !dbg !2187
  %arrayidx76 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add75, !dbg !2188
  %sub = sub nsw i32 2, %and, !dbg !2189
  store i32 %sub, ptr %arrayidx3, align 4, !dbg !2190
  %sub86 = sub nsw i32 2, %and9, !dbg !2191
  store i32 %sub86, ptr %arrayidx12, align 4, !dbg !2192
  %sub93 = sub nsw i32 2, %and22, !dbg !2193
  store i32 %sub93, ptr %arrayidx25, align 4, !dbg !2194
  %sub100 = sub nsw i32 2, %and31, !dbg !2195
  store i32 %sub100, ptr %arrayidx34, align 4, !dbg !2196
  %sub107 = sub nsw i32 2, %and40, !dbg !2197
  store i32 %sub107, ptr %arrayidx43, align 4, !dbg !2198
  %sub114 = sub nsw i32 2, %and55, !dbg !2199
  store i32 %sub114, ptr %arrayidx58, align 4, !dbg !2200
  %sub121 = sub nsw i32 2, %and64, !dbg !2201
  store i32 %sub121, ptr %arrayidx67, align 4, !dbg !2202
  %sub128 = sub nsw i32 2, %shr72, !dbg !2203
  store i32 %sub128, ptr %arrayidx76, align 4, !dbg !2204
  %inc = add nuw nsw i32 %i.068, 1, !dbg !2205
    #dbg_value(i32 %inc, !2134, !DIExpression(), !2132)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !2206
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2135, !llvm.loop !2207

for.end:                                          ; preds = %for.body
  ret void, !dbg !2209
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyt1_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2210 {
entry:
    #dbg_value(ptr %r, !2211, !DIExpression(), !2212)
    #dbg_value(ptr %a, !2213, !DIExpression(), !2212)
    #dbg_value(i32 0, !2214, !DIExpression(), !2212)
  br label %for.body, !dbg !2215

for.body:                                         ; preds = %entry, %for.body
  %i.026 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.026, !2214, !DIExpression(), !2212)
  %mul = shl nuw nsw i32 %i.026, 2, !dbg !2217
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2220
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2220
  %conv = trunc i32 %0 to i8, !dbg !2221
  %mul1 = mul nuw nsw i32 %i.026, 5, !dbg !2222
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %r, i32 %mul1, !dbg !2223
  store i8 %conv, ptr %arrayidx3, align 1, !dbg !2224
  %1 = load i32, ptr %arrayidx, align 4, !dbg !2225
  %shr7 = lshr i32 %1, 8, !dbg !2226
  %add9 = or disjoint i32 %mul, 1, !dbg !2227
  %arrayidx10 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add9, !dbg !2228
  %2 = load i32, ptr %arrayidx10, align 4, !dbg !2228
  %shl = shl i32 %2, 2, !dbg !2229
  %or = or i32 %shl, %shr7, !dbg !2230
  %conv11 = trunc i32 %or to i8, !dbg !2231
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 1, !dbg !2232
  store i8 %conv11, ptr %arrayidx14, align 1, !dbg !2233
  %3 = load i32, ptr %arrayidx10, align 4, !dbg !2234
  %shr18 = lshr i32 %3, 6, !dbg !2235
  %add20 = or disjoint i32 %mul, 2, !dbg !2236
  %arrayidx21 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add20, !dbg !2237
  %4 = load i32, ptr %arrayidx21, align 4, !dbg !2237
  %shl22 = shl i32 %4, 4, !dbg !2238
  %or23 = or i32 %shl22, %shr18, !dbg !2239
  %conv24 = trunc i32 %or23 to i8, !dbg !2240
  %arrayidx27 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 2, !dbg !2241
  store i8 %conv24, ptr %arrayidx27, align 1, !dbg !2242
  %5 = load i32, ptr %arrayidx21, align 4, !dbg !2243
  %shr31 = lshr i32 %5, 4, !dbg !2244
  %add33 = or disjoint i32 %mul, 3, !dbg !2245
  %arrayidx34 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add33, !dbg !2246
  %6 = load i32, ptr %arrayidx34, align 4, !dbg !2246
  %shl35 = shl i32 %6, 6, !dbg !2247
  %or36 = or i32 %shl35, %shr31, !dbg !2248
  %conv37 = trunc i32 %or36 to i8, !dbg !2249
  %arrayidx40 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 3, !dbg !2250
  store i8 %conv37, ptr %arrayidx40, align 1, !dbg !2251
  %7 = load i32, ptr %arrayidx34, align 4, !dbg !2252
  %shr44 = lshr i32 %7, 2, !dbg !2253
  %conv45 = trunc i32 %shr44 to i8, !dbg !2254
  %arrayidx48 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 4, !dbg !2255
  store i8 %conv45, ptr %arrayidx48, align 1, !dbg !2256
  %inc = add nuw nsw i32 %i.026, 1, !dbg !2257
    #dbg_value(i32 %inc, !2214, !DIExpression(), !2212)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !2258
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2215, !llvm.loop !2259

for.end:                                          ; preds = %for.body
  ret void, !dbg !2261
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyt1_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2262 {
entry:
    #dbg_value(ptr %r, !2263, !DIExpression(), !2264)
    #dbg_value(ptr %a, !2265, !DIExpression(), !2264)
    #dbg_value(i32 0, !2266, !DIExpression(), !2264)
  br label %for.body, !dbg !2267

for.body:                                         ; preds = %entry, %for.body
  %i.024 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.024, !2266, !DIExpression(), !2264)
  %mul = mul nuw nsw i32 %i.024, 5, !dbg !2269
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !2272
  %0 = load i8, ptr %arrayidx, align 1, !dbg !2272
  %conv = zext i8 %0 to i32, !dbg !2272
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !2273
  %1 = load i8, ptr %arrayidx3, align 1, !dbg !2273
  %conv4 = zext i8 %1 to i32, !dbg !2274
  %shl = shl nuw nsw i32 %conv4, 8, !dbg !2275
  %shl.masked = and i32 %shl, 768, !dbg !2276
  %and = or disjoint i32 %shl.masked, %conv, !dbg !2276
  %mul5 = shl nuw nsw i32 %i.024, 2, !dbg !2277
  %arrayidx7 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul5, !dbg !2278
  store i32 %and, ptr %arrayidx7, align 4, !dbg !2279
  %2 = load i8, ptr %arrayidx3, align 1, !dbg !2280
  %3 = lshr i8 %2, 2, !dbg !2281
  %shr12 = zext nneg i8 %3 to i32, !dbg !2281
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !2282
  %4 = load i8, ptr %arrayidx15, align 1, !dbg !2282
  %conv16 = zext i8 %4 to i32, !dbg !2283
  %shl17 = shl nuw nsw i32 %conv16, 6, !dbg !2284
  %shl17.masked = and i32 %shl17, 960, !dbg !2285
  %and19 = or disjoint i32 %shl17.masked, %shr12, !dbg !2285
  %add21 = or disjoint i32 %mul5, 1, !dbg !2286
  %arrayidx22 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add21, !dbg !2287
  store i32 %and19, ptr %arrayidx22, align 4, !dbg !2288
  %5 = load i8, ptr %arrayidx15, align 1, !dbg !2289
  %6 = lshr i8 %5, 4, !dbg !2290
  %shr27 = zext nneg i8 %6 to i32, !dbg !2290
  %arrayidx30 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 3, !dbg !2291
  %7 = load i8, ptr %arrayidx30, align 1, !dbg !2291
  %conv31 = zext i8 %7 to i32, !dbg !2292
  %shl32 = shl nuw nsw i32 %conv31, 4, !dbg !2293
  %shl32.masked = and i32 %shl32, 1008, !dbg !2294
  %and34 = or disjoint i32 %shl32.masked, %shr27, !dbg !2294
  %add36 = or disjoint i32 %mul5, 2, !dbg !2295
  %arrayidx37 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add36, !dbg !2296
  store i32 %and34, ptr %arrayidx37, align 4, !dbg !2297
  %8 = load i8, ptr %arrayidx30, align 1, !dbg !2298
  %9 = lshr i8 %8, 6, !dbg !2299
  %shr42 = zext nneg i8 %9 to i32, !dbg !2299
  %arrayidx45 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 4, !dbg !2300
  %10 = load i8, ptr %arrayidx45, align 1, !dbg !2300
  %conv46 = zext i8 %10 to i32, !dbg !2301
  %shl47 = shl nuw nsw i32 %conv46, 2, !dbg !2302
  %or48 = or disjoint i32 %shl47, %shr42, !dbg !2303
  %add51 = or disjoint i32 %mul5, 3, !dbg !2304
  %arrayidx52 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add51, !dbg !2305
  store i32 %or48, ptr %arrayidx52, align 4, !dbg !2306
  %inc = add nuw nsw i32 %i.024, 1, !dbg !2307
    #dbg_value(i32 %inc, !2266, !DIExpression(), !2264)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !2308
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2267, !llvm.loop !2309

for.end:                                          ; preds = %for.body
  ret void, !dbg !2311
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyt0_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2312 {
entry:
    #dbg_value(ptr %r, !2313, !DIExpression(), !2314)
    #dbg_value(ptr %a, !2315, !DIExpression(), !2314)
    #dbg_value(i32 0, !2316, !DIExpression(), !2314)
  br label %for.body, !dbg !2317

for.body:                                         ; preds = %entry, %for.body
  %i.068 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.068, !2316, !DIExpression(), !2314)
  %mul = shl nuw nsw i32 %i.068, 3, !dbg !2319
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2322
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2322
  %sub = sub nsw i32 4096, %0, !dbg !2323
    #dbg_value(i32 %sub, !2324, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2314)
  %add3 = or disjoint i32 %mul, 1, !dbg !2326
  %arrayidx4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add3, !dbg !2327
  %1 = load i32, ptr %arrayidx4, align 4, !dbg !2327
  %sub5 = sub nsw i32 4096, %1, !dbg !2328
    #dbg_value(i32 %sub5, !2324, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2314)
  %add8 = or disjoint i32 %mul, 2, !dbg !2329
  %arrayidx9 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add8, !dbg !2330
  %2 = load i32, ptr %arrayidx9, align 4, !dbg !2330
  %sub10 = sub nsw i32 4096, %2, !dbg !2331
    #dbg_value(i32 %sub10, !2324, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2314)
  %add13 = or disjoint i32 %mul, 3, !dbg !2332
  %arrayidx14 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add13, !dbg !2333
  %3 = load i32, ptr %arrayidx14, align 4, !dbg !2333
  %sub15 = sub nsw i32 4096, %3, !dbg !2334
    #dbg_value(i32 %sub15, !2324, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2314)
  %add18 = or disjoint i32 %mul, 4, !dbg !2335
  %arrayidx19 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add18, !dbg !2336
  %4 = load i32, ptr %arrayidx19, align 4, !dbg !2336
  %sub20 = sub nsw i32 4096, %4, !dbg !2337
    #dbg_value(i32 %sub20, !2324, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2314)
  %add23 = or disjoint i32 %mul, 5, !dbg !2338
  %arrayidx24 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add23, !dbg !2339
  %5 = load i32, ptr %arrayidx24, align 4, !dbg !2339
  %sub25 = sub nsw i32 4096, %5, !dbg !2340
    #dbg_value(i32 %sub25, !2324, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2314)
  %add28 = or disjoint i32 %mul, 6, !dbg !2341
  %arrayidx29 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add28, !dbg !2342
  %6 = load i32, ptr %arrayidx29, align 4, !dbg !2342
  %sub30 = sub nsw i32 4096, %6, !dbg !2343
    #dbg_value(i32 %sub30, !2324, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2314)
  %add33 = or disjoint i32 %mul, 7, !dbg !2344
  %arrayidx34 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add33, !dbg !2345
  %7 = load i32, ptr %arrayidx34, align 4, !dbg !2345
  %sub35 = sub nsw i32 4096, %7, !dbg !2346
    #dbg_value(i32 %sub35, !2324, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2314)
  %conv = trunc i32 %sub to i8, !dbg !2347
  %mul38 = mul nuw nsw i32 %i.068, 13, !dbg !2348
  %arrayidx40 = getelementptr inbounds nuw i8, ptr %r, i32 %mul38, !dbg !2349
  store i8 %conv, ptr %arrayidx40, align 1, !dbg !2350
  %shr = lshr i32 %sub, 8, !dbg !2351
  %arrayidx45 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 1, !dbg !2352
  %shl = shl i32 %sub5, 5, !dbg !2353
  %or = or i32 %shl, %shr, !dbg !2354
  %conv51 = trunc i32 %or to i8, !dbg !2354
  store i8 %conv51, ptr %arrayidx45, align 1, !dbg !2354
  %shr53 = lshr i32 %sub5, 3, !dbg !2355
  %conv54 = trunc i32 %shr53 to i8, !dbg !2356
  %arrayidx57 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 2, !dbg !2357
  store i8 %conv54, ptr %arrayidx57, align 1, !dbg !2358
  %shr59 = lshr i32 %sub5, 11, !dbg !2359
  %arrayidx63 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 3, !dbg !2360
  %shl65 = shl i32 %sub10, 2, !dbg !2361
  %or70 = or i32 %shl65, %shr59, !dbg !2362
  %conv71 = trunc i32 %or70 to i8, !dbg !2362
  store i8 %conv71, ptr %arrayidx63, align 1, !dbg !2362
  %shr73 = lshr i32 %sub10, 6, !dbg !2363
  %arrayidx77 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 4, !dbg !2364
  %shl79 = shl i32 %sub15, 7, !dbg !2365
  %or84 = or i32 %shl79, %shr73, !dbg !2366
  %conv85 = trunc i32 %or84 to i8, !dbg !2366
  store i8 %conv85, ptr %arrayidx77, align 1, !dbg !2366
  %shr87 = lshr i32 %sub15, 1, !dbg !2367
  %conv88 = trunc i32 %shr87 to i8, !dbg !2368
  %arrayidx91 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 5, !dbg !2369
  store i8 %conv88, ptr %arrayidx91, align 1, !dbg !2370
  %shr93 = lshr i32 %sub15, 9, !dbg !2371
  %arrayidx97 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 6, !dbg !2372
  %shl99 = shl i32 %sub20, 4, !dbg !2373
  %or104 = or i32 %shl99, %shr93, !dbg !2374
  %conv105 = trunc i32 %or104 to i8, !dbg !2374
  store i8 %conv105, ptr %arrayidx97, align 1, !dbg !2374
  %shr107 = lshr i32 %sub20, 4, !dbg !2375
  %conv108 = trunc i32 %shr107 to i8, !dbg !2376
  %arrayidx111 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 7, !dbg !2377
  store i8 %conv108, ptr %arrayidx111, align 1, !dbg !2378
  %shr113 = lshr i32 %sub20, 12, !dbg !2379
  %arrayidx117 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 8, !dbg !2380
  %shl119 = shl i32 %sub25, 1, !dbg !2381
  %or124 = or i32 %shl119, %shr113, !dbg !2382
  %conv125 = trunc i32 %or124 to i8, !dbg !2382
  store i8 %conv125, ptr %arrayidx117, align 1, !dbg !2382
  %shr127 = lshr i32 %sub25, 7, !dbg !2383
  %arrayidx131 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 9, !dbg !2384
  %shl133 = shl i32 %sub30, 6, !dbg !2385
  %or138 = or i32 %shl133, %shr127, !dbg !2386
  %conv139 = trunc i32 %or138 to i8, !dbg !2386
  store i8 %conv139, ptr %arrayidx131, align 1, !dbg !2386
  %shr141 = lshr i32 %sub30, 2, !dbg !2387
  %conv142 = trunc i32 %shr141 to i8, !dbg !2388
  %arrayidx145 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 10, !dbg !2389
  store i8 %conv142, ptr %arrayidx145, align 1, !dbg !2390
  %shr147 = lshr i32 %sub30, 10, !dbg !2391
  %arrayidx151 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 11, !dbg !2392
  %shl153 = shl i32 %sub35, 3, !dbg !2393
  %or158 = or i32 %shl153, %shr147, !dbg !2394
  %conv159 = trunc i32 %or158 to i8, !dbg !2394
  store i8 %conv159, ptr %arrayidx151, align 1, !dbg !2394
  %shr161 = lshr i32 %sub35, 5, !dbg !2395
  %conv162 = trunc i32 %shr161 to i8, !dbg !2396
  %arrayidx165 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 12, !dbg !2397
  store i8 %conv162, ptr %arrayidx165, align 1, !dbg !2398
  %inc = add nuw nsw i32 %i.068, 1, !dbg !2399
    #dbg_value(i32 %inc, !2316, !DIExpression(), !2314)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !2400
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2317, !llvm.loop !2401

for.end:                                          ; preds = %for.body
  ret void, !dbg !2403
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyt0_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2404 {
entry:
    #dbg_value(ptr %r, !2405, !DIExpression(), !2406)
    #dbg_value(ptr %a, !2407, !DIExpression(), !2406)
    #dbg_value(i32 0, !2408, !DIExpression(), !2406)
  br label %for.body, !dbg !2409

for.body:                                         ; preds = %entry, %for.body
  %i.0128 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.0128, !2408, !DIExpression(), !2406)
  %mul = mul nuw nsw i32 %i.0128, 13, !dbg !2411
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !2414
  %0 = load i8, ptr %arrayidx, align 1, !dbg !2414
  %conv = zext i8 %0 to i32, !dbg !2414
  %mul1 = shl nuw nsw i32 %i.0128, 3, !dbg !2415
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul1, !dbg !2416
  store i32 %conv, ptr %arrayidx3, align 4, !dbg !2417
  %arrayidx6 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !2418
  %1 = load i8, ptr %arrayidx6, align 1, !dbg !2418
  %conv7 = zext i8 %1 to i32, !dbg !2419
  %shl = shl nuw nsw i32 %conv7, 8, !dbg !2420
  %shl.masked = and i32 %shl, 7936, !dbg !2421
  %and = or disjoint i32 %shl.masked, %conv, !dbg !2421
  store i32 %and, ptr %arrayidx3, align 4, !dbg !2421
  %2 = load i8, ptr %arrayidx6, align 1, !dbg !2422
  %3 = lshr i8 %2, 5, !dbg !2423
  %shr = zext nneg i8 %3 to i32, !dbg !2423
  %add19 = or disjoint i32 %mul1, 1, !dbg !2424
  %arrayidx20 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add19, !dbg !2425
  store i32 %shr, ptr %arrayidx20, align 4, !dbg !2426
  %arrayidx23 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !2427
  %4 = load i8, ptr %arrayidx23, align 1, !dbg !2427
  %conv24 = zext i8 %4 to i32, !dbg !2428
  %shl25 = shl nuw nsw i32 %conv24, 3, !dbg !2429
  %or29 = or disjoint i32 %shl25, %shr, !dbg !2430
  store i32 %or29, ptr %arrayidx20, align 4, !dbg !2430
  %arrayidx32 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 3, !dbg !2431
  %5 = load i8, ptr %arrayidx32, align 1, !dbg !2431
  %conv33 = zext i8 %5 to i32, !dbg !2432
  %shl34 = shl nuw nsw i32 %conv33, 11, !dbg !2433
  %shl34.masked = and i32 %shl34, 6144, !dbg !2434
  %and42 = or disjoint i32 %shl34.masked, %or29, !dbg !2434
  store i32 %and42, ptr %arrayidx20, align 4, !dbg !2434
  %6 = load i8, ptr %arrayidx32, align 1, !dbg !2435
  %7 = lshr i8 %6, 2, !dbg !2436
  %shr47 = zext nneg i8 %7 to i32, !dbg !2436
  %add49 = or disjoint i32 %mul1, 2, !dbg !2437
  %arrayidx50 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add49, !dbg !2438
  store i32 %shr47, ptr %arrayidx50, align 4, !dbg !2439
  %arrayidx53 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 4, !dbg !2440
  %8 = load i8, ptr %arrayidx53, align 1, !dbg !2440
  %conv54 = zext i8 %8 to i32, !dbg !2441
  %shl55 = shl nuw nsw i32 %conv54, 6, !dbg !2442
  %shl55.masked = and i32 %shl55, 8128, !dbg !2443
  %and63 = or disjoint i32 %shl55.masked, %shr47, !dbg !2443
  store i32 %and63, ptr %arrayidx50, align 4, !dbg !2443
  %9 = load i8, ptr %arrayidx53, align 1, !dbg !2444
  %10 = lshr i8 %9, 7, !dbg !2445
  %shr68 = zext nneg i8 %10 to i32, !dbg !2445
  %add70 = or disjoint i32 %mul1, 3, !dbg !2446
  %arrayidx71 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add70, !dbg !2447
  store i32 %shr68, ptr %arrayidx71, align 4, !dbg !2448
  %arrayidx74 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 5, !dbg !2449
  %11 = load i8, ptr %arrayidx74, align 1, !dbg !2449
  %conv75 = zext i8 %11 to i32, !dbg !2450
  %shl76 = shl nuw nsw i32 %conv75, 1, !dbg !2451
  %or80 = or disjoint i32 %shl76, %shr68, !dbg !2452
  store i32 %or80, ptr %arrayidx71, align 4, !dbg !2452
  %arrayidx83 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 6, !dbg !2453
  %12 = load i8, ptr %arrayidx83, align 1, !dbg !2453
  %conv84 = zext i8 %12 to i32, !dbg !2454
  %shl85 = shl nuw nsw i32 %conv84, 9, !dbg !2455
  %shl85.masked = and i32 %shl85, 7680, !dbg !2456
  %and93 = or disjoint i32 %shl85.masked, %or80, !dbg !2456
  store i32 %and93, ptr %arrayidx71, align 4, !dbg !2456
  %13 = load i8, ptr %arrayidx83, align 1, !dbg !2457
  %14 = lshr i8 %13, 4, !dbg !2458
  %shr98 = zext nneg i8 %14 to i32, !dbg !2458
  %add100 = or disjoint i32 %mul1, 4, !dbg !2459
  %arrayidx101 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add100, !dbg !2460
  store i32 %shr98, ptr %arrayidx101, align 4, !dbg !2461
  %arrayidx104 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 7, !dbg !2462
  %15 = load i8, ptr %arrayidx104, align 1, !dbg !2462
  %conv105 = zext i8 %15 to i32, !dbg !2463
  %shl106 = shl nuw nsw i32 %conv105, 4, !dbg !2464
  %or110 = or disjoint i32 %shl106, %shr98, !dbg !2465
  store i32 %or110, ptr %arrayidx101, align 4, !dbg !2465
  %arrayidx113 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 8, !dbg !2466
  %16 = load i8, ptr %arrayidx113, align 1, !dbg !2466
  %conv114 = zext i8 %16 to i32, !dbg !2467
  %shl115 = shl nuw nsw i32 %conv114, 12, !dbg !2468
  %shl115.masked = and i32 %shl115, 4096, !dbg !2469
  %and123 = or disjoint i32 %shl115.masked, %or110, !dbg !2469
  store i32 %and123, ptr %arrayidx101, align 4, !dbg !2469
  %17 = load i8, ptr %arrayidx113, align 1, !dbg !2470
  %18 = lshr i8 %17, 1, !dbg !2471
  %shr128 = zext nneg i8 %18 to i32, !dbg !2471
  %add130 = or disjoint i32 %mul1, 5, !dbg !2472
  %arrayidx131 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add130, !dbg !2473
  store i32 %shr128, ptr %arrayidx131, align 4, !dbg !2474
  %arrayidx134 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 9, !dbg !2475
  %19 = load i8, ptr %arrayidx134, align 1, !dbg !2475
  %conv135 = zext i8 %19 to i32, !dbg !2476
  %shl136 = shl nuw nsw i32 %conv135, 7, !dbg !2477
  %shl136.masked = and i32 %shl136, 8064, !dbg !2478
  %and144 = or disjoint i32 %shl136.masked, %shr128, !dbg !2478
  store i32 %and144, ptr %arrayidx131, align 4, !dbg !2478
  %20 = load i8, ptr %arrayidx134, align 1, !dbg !2479
  %21 = lshr i8 %20, 6, !dbg !2480
  %shr149 = zext nneg i8 %21 to i32, !dbg !2480
  %add151 = or disjoint i32 %mul1, 6, !dbg !2481
  %arrayidx152 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add151, !dbg !2482
  store i32 %shr149, ptr %arrayidx152, align 4, !dbg !2483
  %arrayidx155 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 10, !dbg !2484
  %22 = load i8, ptr %arrayidx155, align 1, !dbg !2484
  %conv156 = zext i8 %22 to i32, !dbg !2485
  %shl157 = shl nuw nsw i32 %conv156, 2, !dbg !2486
  %or161 = or disjoint i32 %shl157, %shr149, !dbg !2487
  store i32 %or161, ptr %arrayidx152, align 4, !dbg !2487
  %arrayidx164 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 11, !dbg !2488
  %23 = load i8, ptr %arrayidx164, align 1, !dbg !2488
  %conv165 = zext i8 %23 to i32, !dbg !2489
  %shl166 = shl nuw nsw i32 %conv165, 10, !dbg !2490
  %shl166.masked = and i32 %shl166, 7168, !dbg !2491
  %and174 = or disjoint i32 %shl166.masked, %or161, !dbg !2491
  store i32 %and174, ptr %arrayidx152, align 4, !dbg !2491
  %24 = load i8, ptr %arrayidx164, align 1, !dbg !2492
  %25 = lshr i8 %24, 3, !dbg !2493
  %shr179 = zext nneg i8 %25 to i32, !dbg !2493
  %add181 = or disjoint i32 %mul1, 7, !dbg !2494
  %arrayidx182 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add181, !dbg !2495
  store i32 %shr179, ptr %arrayidx182, align 4, !dbg !2496
  %arrayidx185 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 12, !dbg !2497
  %26 = load i8, ptr %arrayidx185, align 1, !dbg !2497
  %conv186 = zext i8 %26 to i32, !dbg !2498
  %shl187 = shl nuw nsw i32 %conv186, 5, !dbg !2499
  %or191 = or disjoint i32 %shl187, %shr179, !dbg !2500
  %sub = sub nsw i32 4096, %and, !dbg !2501
  store i32 %sub, ptr %arrayidx3, align 4, !dbg !2502
  %sub205 = sub nsw i32 4096, %and42, !dbg !2503
  store i32 %sub205, ptr %arrayidx20, align 4, !dbg !2504
  %sub212 = sub nsw i32 4096, %and63, !dbg !2505
  store i32 %sub212, ptr %arrayidx50, align 4, !dbg !2506
  %sub219 = sub nsw i32 4096, %and93, !dbg !2507
  store i32 %sub219, ptr %arrayidx71, align 4, !dbg !2508
  %sub226 = sub nsw i32 4096, %and123, !dbg !2509
  store i32 %sub226, ptr %arrayidx101, align 4, !dbg !2510
  %sub233 = sub nsw i32 4096, %and144, !dbg !2511
  store i32 %sub233, ptr %arrayidx131, align 4, !dbg !2512
  %sub240 = sub nsw i32 4096, %and174, !dbg !2513
  store i32 %sub240, ptr %arrayidx152, align 4, !dbg !2514
  %sub247 = sub nsw i32 4096, %or191, !dbg !2515
  store i32 %sub247, ptr %arrayidx182, align 4, !dbg !2516
  %inc = add nuw nsw i32 %i.0128, 1, !dbg !2517
    #dbg_value(i32 %inc, !2408, !DIExpression(), !2406)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !2518
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2409, !llvm.loop !2519

for.end:                                          ; preds = %for.body
  ret void, !dbg !2521
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyz_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2522 {
entry:
    #dbg_value(ptr %r, !2523, !DIExpression(), !2524)
    #dbg_value(ptr %a, !2525, !DIExpression(), !2524)
    #dbg_value(i32 0, !2526, !DIExpression(), !2524)
  br label %for.body, !dbg !2527

for.body:                                         ; preds = %entry, %for.body
  %i.040 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.040, !2526, !DIExpression(), !2524)
  %mul = shl nuw nsw i32 %i.040, 2, !dbg !2529
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2532
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2532
  %sub = sub nsw i32 131072, %0, !dbg !2533
    #dbg_value(i32 %sub, !2534, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2524)
  %add3 = or disjoint i32 %mul, 1, !dbg !2536
  %arrayidx4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add3, !dbg !2537
  %1 = load i32, ptr %arrayidx4, align 4, !dbg !2537
  %sub5 = sub nsw i32 131072, %1, !dbg !2538
    #dbg_value(i32 %sub5, !2534, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2524)
  %add8 = or disjoint i32 %mul, 2, !dbg !2539
  %arrayidx9 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add8, !dbg !2540
  %2 = load i32, ptr %arrayidx9, align 4, !dbg !2540
  %sub10 = sub nsw i32 131072, %2, !dbg !2541
    #dbg_value(i32 %sub10, !2534, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2524)
  %add13 = or disjoint i32 %mul, 3, !dbg !2542
  %arrayidx14 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add13, !dbg !2543
  %3 = load i32, ptr %arrayidx14, align 4, !dbg !2543
  %sub15 = sub nsw i32 131072, %3, !dbg !2544
    #dbg_value(i32 %sub15, !2534, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2524)
  %conv = trunc i32 %sub to i8, !dbg !2545
  %mul18 = mul nuw nsw i32 %i.040, 9, !dbg !2546
  %arrayidx20 = getelementptr inbounds nuw i8, ptr %r, i32 %mul18, !dbg !2547
  store i8 %conv, ptr %arrayidx20, align 1, !dbg !2548
  %shr = lshr i32 %sub, 8, !dbg !2549
  %conv22 = trunc i32 %shr to i8, !dbg !2550
  %arrayidx25 = getelementptr inbounds nuw i8, ptr %arrayidx20, i32 1, !dbg !2551
  store i8 %conv22, ptr %arrayidx25, align 1, !dbg !2552
  %shr27 = lshr i32 %sub, 16, !dbg !2553
  %arrayidx31 = getelementptr inbounds nuw i8, ptr %arrayidx20, i32 2, !dbg !2554
  %shl = shl i32 %sub5, 2, !dbg !2555
  %or = or i32 %shl, %shr27, !dbg !2556
  %conv37 = trunc i32 %or to i8, !dbg !2556
  store i8 %conv37, ptr %arrayidx31, align 1, !dbg !2556
  %shr39 = lshr i32 %sub5, 6, !dbg !2557
  %conv40 = trunc i32 %shr39 to i8, !dbg !2558
  %arrayidx43 = getelementptr inbounds nuw i8, ptr %arrayidx20, i32 3, !dbg !2559
  store i8 %conv40, ptr %arrayidx43, align 1, !dbg !2560
  %shr45 = lshr i32 %sub5, 14, !dbg !2561
  %arrayidx49 = getelementptr inbounds nuw i8, ptr %arrayidx20, i32 4, !dbg !2562
  %shl51 = shl i32 %sub10, 4, !dbg !2563
  %or56 = or i32 %shl51, %shr45, !dbg !2564
  %conv57 = trunc i32 %or56 to i8, !dbg !2564
  store i8 %conv57, ptr %arrayidx49, align 1, !dbg !2564
  %shr59 = lshr i32 %sub10, 4, !dbg !2565
  %conv60 = trunc i32 %shr59 to i8, !dbg !2566
  %arrayidx63 = getelementptr inbounds nuw i8, ptr %arrayidx20, i32 5, !dbg !2567
  store i8 %conv60, ptr %arrayidx63, align 1, !dbg !2568
  %shr65 = lshr i32 %sub10, 12, !dbg !2569
  %arrayidx69 = getelementptr inbounds nuw i8, ptr %arrayidx20, i32 6, !dbg !2570
  %shl71 = shl i32 %sub15, 6, !dbg !2571
  %or76 = or i32 %shl71, %shr65, !dbg !2572
  %conv77 = trunc i32 %or76 to i8, !dbg !2572
  store i8 %conv77, ptr %arrayidx69, align 1, !dbg !2572
  %shr79 = lshr i32 %sub15, 2, !dbg !2573
  %conv80 = trunc i32 %shr79 to i8, !dbg !2574
  %arrayidx83 = getelementptr inbounds nuw i8, ptr %arrayidx20, i32 7, !dbg !2575
  store i8 %conv80, ptr %arrayidx83, align 1, !dbg !2576
  %shr85 = lshr i32 %sub15, 10, !dbg !2577
  %conv86 = trunc i32 %shr85 to i8, !dbg !2578
  %arrayidx89 = getelementptr inbounds nuw i8, ptr %arrayidx20, i32 8, !dbg !2579
  store i8 %conv86, ptr %arrayidx89, align 1, !dbg !2580
  %inc = add nuw nsw i32 %i.040, 1, !dbg !2581
    #dbg_value(i32 %inc, !2526, !DIExpression(), !2524)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !2582
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2527, !llvm.loop !2583

for.end:                                          ; preds = %for.body
  ret void, !dbg !2585
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_polyw1_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2586 {
entry:
    #dbg_value(ptr %r, !2587, !DIExpression(), !2588)
    #dbg_value(ptr %a, !2589, !DIExpression(), !2588)
    #dbg_value(i32 0, !2590, !DIExpression(), !2588)
  br label %for.body, !dbg !2591

for.body:                                         ; preds = %entry, %for.body
  %i.024 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.024, !2590, !DIExpression(), !2588)
  %mul = shl nuw nsw i32 %i.024, 2, !dbg !2593
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2596
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2596
  %conv = trunc i32 %0 to i8, !dbg !2596
  %mul1 = mul nuw nsw i32 %i.024, 3, !dbg !2597
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %r, i32 %mul1, !dbg !2598
  store i8 %conv, ptr %arrayidx3, align 1, !dbg !2599
  %add5 = or disjoint i32 %mul, 1, !dbg !2600
  %arrayidx6 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add5, !dbg !2601
  %1 = load i32, ptr %arrayidx6, align 4, !dbg !2601
  %shl = shl i32 %1, 6, !dbg !2602
  %or = or i32 %shl, %0, !dbg !2603
  %conv11 = trunc i32 %or to i8, !dbg !2603
  store i8 %conv11, ptr %arrayidx3, align 1, !dbg !2603
  %2 = load i32, ptr %arrayidx6, align 4, !dbg !2604
  %shr = lshr i32 %2, 2, !dbg !2605
  %conv15 = trunc i32 %shr to i8, !dbg !2604
  %arrayidx18 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 1, !dbg !2606
  store i8 %conv15, ptr %arrayidx18, align 1, !dbg !2607
  %add20 = or disjoint i32 %mul, 2, !dbg !2608
  %arrayidx21 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add20, !dbg !2609
  %3 = load i32, ptr %arrayidx21, align 4, !dbg !2609
  %shl22 = shl i32 %3, 4, !dbg !2610
  %or27 = or i32 %shl22, %shr, !dbg !2611
  %conv28 = trunc i32 %or27 to i8, !dbg !2611
  store i8 %conv28, ptr %arrayidx18, align 1, !dbg !2611
  %4 = load i32, ptr %arrayidx21, align 4, !dbg !2612
  %shr32 = lshr i32 %4, 4, !dbg !2613
  %conv33 = trunc i32 %shr32 to i8, !dbg !2612
  %arrayidx36 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 2, !dbg !2614
  store i8 %conv33, ptr %arrayidx36, align 1, !dbg !2615
  %add38 = or disjoint i32 %mul, 3, !dbg !2616
  %arrayidx39 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add38, !dbg !2617
  %5 = load i32, ptr %arrayidx39, align 4, !dbg !2617
  %shl40 = shl i32 %5, 2, !dbg !2618
  %or45 = or i32 %shl40, %shr32, !dbg !2619
  %conv46 = trunc i32 %or45 to i8, !dbg !2619
  store i8 %conv46, ptr %arrayidx36, align 1, !dbg !2619
  %inc = add nuw nsw i32 %i.024, 1, !dbg !2620
    #dbg_value(i32 %inc, !2590, !DIExpression(), !2588)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !2621
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2591, !llvm.loop !2622

for.end:                                          ; preds = %for.body
  ret void, !dbg !2624
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_ntt(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !2625 {
entry:
    #dbg_value(ptr %a, !2628, !DIExpression(), !2629)
    #dbg_value(i32 0, !2630, !DIExpression(), !2629)
    #dbg_value(i32 128, !2631, !DIExpression(), !2629)
  br label %for.cond1.preheader, !dbg !2632

for.cond1.preheader:                              ; preds = %entry, %for.inc20
  %len.024 = phi i32 [ 128, %entry ], [ %shr, %for.inc20 ]
  %k.023 = phi i32 [ 0, %entry ], [ %inc, %for.inc20 ]
    #dbg_value(i32 %len.024, !2631, !DIExpression(), !2629)
    #dbg_value(i32 %k.023, !2630, !DIExpression(), !2629)
    #dbg_value(i32 0, !2634, !DIExpression(), !2629)
    #dbg_value(i32 %k.023, !2630, !DIExpression(), !2629)
  br label %for.body3, !dbg !2635

for.body3:                                        ; preds = %for.cond1.preheader, %for.inc17
  %start.022 = phi i32 [ 0, %for.cond1.preheader ], [ %add18, %for.inc17 ]
  %k.121 = phi i32 [ %k.023, %for.cond1.preheader ], [ %inc, %for.inc17 ]
    #dbg_value(i32 %start.022, !2634, !DIExpression(), !2629)
    #dbg_value(i32 %k.121, !2630, !DIExpression(), !2629)
  %inc = add i32 %k.121, 1, !dbg !2639
    #dbg_value(i32 %inc, !2630, !DIExpression(), !2629)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr @zetas, i32 0, i32 %inc, !dbg !2642
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2642
    #dbg_value(i32 %0, !2643, !DIExpression(), !2629)
    #dbg_value(i32 %start.022, !2644, !DIExpression(), !2629)
  %add = add nuw nsw i32 %start.022, %len.024
  %conv = sext i32 %0 to i64
    #dbg_value(i32 %start.022, !2644, !DIExpression(), !2629)
  br label %for.body6, !dbg !2645

for.body6:                                        ; preds = %for.body3, %for.body6
  %j.020 = phi i32 [ %start.022, %for.body3 ], [ %inc16, %for.body6 ]
    #dbg_value(i32 %j.020, !2644, !DIExpression(), !2629)
  %1 = getelementptr i32, ptr %a, i32 %j.020, !dbg !2647
  %arrayidx8 = getelementptr i32, ptr %1, i32 %len.024, !dbg !2647
  %2 = load i32, ptr %arrayidx8, align 4, !dbg !2647
  %conv9 = sext i32 %2 to i64, !dbg !2647
  %mul = mul nsw i64 %conv9, %conv, !dbg !2650
    #dbg_value(i64 %mul, !936, !DIExpression(), !2651)
  %3 = trunc i64 %mul to i32, !dbg !2653
  %conv2.i = mul i32 %3, 58728449, !dbg !2653
    #dbg_value(i32 %conv2.i, !944, !DIExpression(), !2651)
  %conv3.i = sext i32 %conv2.i to i64, !dbg !2654
  %mul4.neg.i = mul nsw i64 %conv3.i, -8380417, !dbg !2655
  %sub.i = add nsw i64 %mul4.neg.i, %mul, !dbg !2656
  %shr.i = lshr i64 %sub.i, 32, !dbg !2657
  %conv5.i = trunc nuw i64 %shr.i to i32, !dbg !2658
    #dbg_value(i32 %conv5.i, !944, !DIExpression(), !2651)
    #dbg_value(i32 %conv5.i, !2659, !DIExpression(), !2629)
  %4 = load i32, ptr %1, align 4, !dbg !2660
  %sub = sub nsw i32 %4, %conv5.i, !dbg !2661
  store i32 %sub, ptr %arrayidx8, align 4, !dbg !2662
  %5 = load i32, ptr %1, align 4, !dbg !2663
  %add14 = add nsw i32 %5, %conv5.i, !dbg !2664
  store i32 %add14, ptr %1, align 4, !dbg !2665
  %inc16 = add nuw nsw i32 %j.020, 1, !dbg !2666
    #dbg_value(i32 %inc16, !2644, !DIExpression(), !2629)
  %cmp5 = icmp samesign ult i32 %inc16, %add, !dbg !2667
  br i1 %cmp5, label %for.body6, label %for.inc17, !dbg !2645, !llvm.loop !2668

for.inc17:                                        ; preds = %for.body6
  %add18 = add nuw nsw i32 %inc16, %len.024, !dbg !2670
    #dbg_value(i32 %add18, !2634, !DIExpression(), !2629)
    #dbg_value(i32 %inc, !2630, !DIExpression(), !2629)
  %cmp2 = icmp samesign ult i32 %add18, 256, !dbg !2671
  br i1 %cmp2, label %for.body3, label %for.inc20, !dbg !2635, !llvm.loop !2672

for.inc20:                                        ; preds = %for.inc17
  %shr = lshr i32 %len.024, 1, !dbg !2674
    #dbg_value(i32 %shr, !2631, !DIExpression(), !2629)
    #dbg_value(i32 %inc, !2630, !DIExpression(), !2629)
  %cmp.not = icmp samesign ult i32 %len.024, 2, !dbg !2675
  br i1 %cmp.not, label %for.end21, label %for.cond1.preheader, !dbg !2632, !llvm.loop !2676

for.end21:                                        ; preds = %for.inc20
  ret void, !dbg !2678
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_invntt_tomont(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !2679 {
entry:
    #dbg_value(ptr %a, !2680, !DIExpression(), !2681)
    #dbg_value(i32 41978, !2682, !DIExpression(), !2681)
    #dbg_value(i32 256, !2683, !DIExpression(), !2681)
    #dbg_value(i32 1, !2684, !DIExpression(), !2681)
  br label %for.cond1.preheader, !dbg !2685

for.cond1.preheader:                              ; preds = %entry, %for.inc25
  %len.043 = phi i32 [ 1, %entry ], [ %shl, %for.inc25 ]
  %k.042 = phi i32 [ 256, %entry ], [ %dec, %for.inc25 ]
    #dbg_value(i32 %len.043, !2684, !DIExpression(), !2681)
    #dbg_value(i32 %k.042, !2683, !DIExpression(), !2681)
    #dbg_value(i32 0, !2687, !DIExpression(), !2681)
    #dbg_value(i32 %k.042, !2683, !DIExpression(), !2681)
  br label %for.body3, !dbg !2688

for.body3:                                        ; preds = %for.cond1.preheader, %for.inc22
  %start.041 = phi i32 [ 0, %for.cond1.preheader ], [ %add23, %for.inc22 ]
  %k.140 = phi i32 [ %k.042, %for.cond1.preheader ], [ %dec, %for.inc22 ]
    #dbg_value(i32 %start.041, !2687, !DIExpression(), !2681)
    #dbg_value(i32 %k.140, !2683, !DIExpression(), !2681)
  %dec = add i32 %k.140, -1, !dbg !2692
    #dbg_value(i32 %dec, !2683, !DIExpression(), !2681)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr @zetas, i32 0, i32 %dec, !dbg !2695
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2695
  %sub = sub nsw i32 0, %0, !dbg !2696
    #dbg_value(i32 %sub, !2697, !DIExpression(), !2681)
    #dbg_value(i32 %start.041, !2698, !DIExpression(), !2681)
  %add = add nuw nsw i32 %start.041, %len.043
  %conv = sext i32 %sub to i64
    #dbg_value(i32 %start.041, !2698, !DIExpression(), !2681)
  br label %for.body6, !dbg !2699

for.body6:                                        ; preds = %for.body3, %for.body6
  %j.039 = phi i32 [ %start.041, %for.body3 ], [ %inc, %for.body6 ]
    #dbg_value(i32 %j.039, !2698, !DIExpression(), !2681)
  %arrayidx7 = getelementptr inbounds nuw i32, ptr %a, i32 %j.039, !dbg !2701
  %1 = load i32, ptr %arrayidx7, align 4, !dbg !2701
    #dbg_value(i32 %1, !2704, !DIExpression(), !2681)
  %arrayidx9 = getelementptr inbounds nuw i32, ptr %arrayidx7, i32 %len.043, !dbg !2705
  %2 = load i32, ptr %arrayidx9, align 4, !dbg !2705
  %add10 = add nsw i32 %2, %1, !dbg !2706
  store i32 %add10, ptr %arrayidx7, align 4, !dbg !2707
  %sub14 = sub nsw i32 %1, %2, !dbg !2708
  %conv19 = sext i32 %sub14 to i64, !dbg !2709
  %mul = mul nsw i64 %conv19, %conv, !dbg !2710
    #dbg_value(i64 %mul, !936, !DIExpression(), !2711)
  %3 = trunc i64 %mul to i32, !dbg !2713
  %conv2.i = mul i32 %3, 58728449, !dbg !2713
    #dbg_value(i32 %conv2.i, !944, !DIExpression(), !2711)
  %conv3.i = sext i32 %conv2.i to i64, !dbg !2714
  %mul4.neg.i = mul nsw i64 %conv3.i, -8380417, !dbg !2715
  %sub.i = add nsw i64 %mul4.neg.i, %mul, !dbg !2716
  %shr.i = lshr i64 %sub.i, 32, !dbg !2717
  %conv5.i = trunc nuw i64 %shr.i to i32, !dbg !2718
    #dbg_value(i32 %conv5.i, !944, !DIExpression(), !2711)
  store i32 %conv5.i, ptr %arrayidx9, align 4, !dbg !2719
  %inc = add nuw nsw i32 %j.039, 1, !dbg !2720
    #dbg_value(i32 %inc, !2698, !DIExpression(), !2681)
  %cmp5 = icmp samesign ult i32 %inc, %add, !dbg !2721
  br i1 %cmp5, label %for.body6, label %for.inc22, !dbg !2699, !llvm.loop !2722

for.inc22:                                        ; preds = %for.body6
  %add23 = add nuw nsw i32 %inc, %len.043, !dbg !2724
    #dbg_value(i32 %add23, !2687, !DIExpression(), !2681)
    #dbg_value(i32 %dec, !2683, !DIExpression(), !2681)
  %cmp2 = icmp samesign ult i32 %add23, 256, !dbg !2725
  br i1 %cmp2, label %for.body3, label %for.inc25, !dbg !2688, !llvm.loop !2726

for.inc25:                                        ; preds = %for.inc22
  %shl = shl nuw nsw i32 %len.043, 1, !dbg !2728
    #dbg_value(i32 %shl, !2684, !DIExpression(), !2681)
    #dbg_value(i32 %dec, !2683, !DIExpression(), !2681)
  %cmp = icmp samesign ult i32 %len.043, 128, !dbg !2729
  br i1 %cmp, label %for.cond1.preheader, label %for.body30, !dbg !2685, !llvm.loop !2730

for.body30:                                       ; preds = %for.inc25, %for.body30
  %j.144 = phi i32 [ %inc37, %for.body30 ], [ 0, %for.inc25 ]
    #dbg_value(i32 %j.144, !2698, !DIExpression(), !2681)
  %arrayidx31 = getelementptr inbounds nuw i32, ptr %a, i32 %j.144, !dbg !2732
  %4 = load i32, ptr %arrayidx31, align 4, !dbg !2732
  %conv32 = sext i32 %4 to i64, !dbg !2732
  %mul33 = mul nsw i64 %conv32, 41978, !dbg !2736
    #dbg_value(i64 %mul33, !936, !DIExpression(), !2737)
  %5 = trunc i64 %mul33 to i32, !dbg !2739
  %conv2.i33 = mul i32 %5, 58728449, !dbg !2739
    #dbg_value(i32 %conv2.i33, !944, !DIExpression(), !2737)
  %conv3.i34 = sext i32 %conv2.i33 to i64, !dbg !2740
  %mul4.neg.i35 = mul nsw i64 %conv3.i34, -8380417, !dbg !2741
  %sub.i36 = add nsw i64 %mul4.neg.i35, %mul33, !dbg !2742
  %shr.i37 = lshr i64 %sub.i36, 32, !dbg !2743
  %conv5.i38 = trunc nuw i64 %shr.i37 to i32, !dbg !2744
    #dbg_value(i32 %conv5.i38, !944, !DIExpression(), !2737)
  store i32 %conv5.i38, ptr %arrayidx31, align 4, !dbg !2745
  %inc37 = add nuw nsw i32 %j.144, 1, !dbg !2746
    #dbg_value(i32 %inc37, !2698, !DIExpression(), !2681)
  %exitcond.not = icmp eq i32 %inc37, 256, !dbg !2747
  br i1 %exitcond.not, label %for.end38, label %for.body30, !dbg !2748, !llvm.loop !2749

for.end38:                                        ; preds = %for.body30
  ret void, !dbg !2751
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @pqcrystals_dilithium2_ref_montgomery_reduce(i64 noundef %a) local_unnamed_addr #4 !dbg !937 {
entry:
    #dbg_value(i64 %a, !936, !DIExpression(), !2752)
  %0 = trunc i64 %a to i32, !dbg !2753
  %conv2 = mul i32 %0, 58728449, !dbg !2753
    #dbg_value(i32 %conv2, !944, !DIExpression(), !2752)
  %conv3 = sext i32 %conv2 to i64, !dbg !2754
  %mul4.neg = mul nsw i64 %conv3, -8380417, !dbg !2755
  %sub = add i64 %mul4.neg, %a, !dbg !2756
  %shr = lshr i64 %sub, 32, !dbg !2757
  %conv5 = trunc nuw i64 %shr to i32, !dbg !2758
    #dbg_value(i32 %conv5, !944, !DIExpression(), !2752)
  ret i32 %conv5, !dbg !2759
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @pqcrystals_dilithium2_ref_reduce32(i32 noundef %a) local_unnamed_addr #4 !dbg !1040 {
entry:
    #dbg_value(i32 %a, !1039, !DIExpression(), !2760)
  %add = add nsw i32 %a, 4194304, !dbg !2761
  %shr = ashr i32 %add, 23, !dbg !2762
    #dbg_value(i32 %shr, !1047, !DIExpression(), !2760)
  %mul.neg = mul nsw i32 %shr, -8380417, !dbg !2763
  %sub = add i32 %mul.neg, %a, !dbg !2764
    #dbg_value(i32 %sub, !1047, !DIExpression(), !2760)
  ret i32 %sub, !dbg !2765
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 -2139103231, -2147483648) i32 @pqcrystals_dilithium2_ref_caddq(i32 noundef %a) local_unnamed_addr #4 !dbg !1221 {
entry:
    #dbg_value(i32 %a, !1220, !DIExpression(), !2766)
  %isneg = icmp slt i32 %a, 0, !dbg !2767
  %and = select i1 %isneg, i32 8380417, i32 0, !dbg !2767
  %add = add nsw i32 %and, %a, !dbg !2768
    #dbg_value(i32 %add, !1220, !DIExpression(), !2766)
  ret i32 %add, !dbg !2769
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 -2139103231, -2147483648) i32 @pqcrystals_dilithium2_ref_freeze(i32 noundef %a) local_unnamed_addr #4 !dbg !2770 {
entry:
    #dbg_value(i32 %a, !2771, !DIExpression(), !2772)
    #dbg_value(i32 %a, !1039, !DIExpression(), !2773)
  %add.i = add nsw i32 %a, 4194304, !dbg !2775
  %shr.i = ashr i32 %add.i, 23, !dbg !2776
    #dbg_value(i32 %shr.i, !1047, !DIExpression(), !2773)
  %mul.neg.i = mul nsw i32 %shr.i, -8380417, !dbg !2777
  %sub.i = add i32 %mul.neg.i, %a, !dbg !2778
    #dbg_value(i32 %sub.i, !1047, !DIExpression(), !2773)
    #dbg_value(i32 %sub.i, !2771, !DIExpression(), !2772)
    #dbg_value(i32 %sub.i, !1220, !DIExpression(), !2779)
  %isneg.i = icmp slt i32 %sub.i, 0, !dbg !2781
  %and.i = select i1 %isneg.i, i32 8380417, i32 0, !dbg !2781
  %add.i3 = add nsw i32 %and.i, %sub.i, !dbg !2782
    #dbg_value(i32 %add.i3, !1220, !DIExpression(), !2779)
    #dbg_value(i32 %add.i3, !2771, !DIExpression(), !2772)
  ret i32 %add.i3, !dbg !2783
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_init(ptr nocapture noundef writeonly initializes((0, 208)) %state) local_unnamed_addr #5 !dbg !2784 {
entry:
    #dbg_value(ptr %state, !2785, !DIExpression(), !2786)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !2787
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !2788
  store i64 0, ptr %arrayidx, align 8, !dbg !2789
  ret void, !dbg !2790
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define internal fastcc void @keccak_init(ptr nocapture noundef writeonly initializes((0, 200)) %s) unnamed_addr #5 !dbg !396 {
entry:
    #dbg_value(ptr %s, !395, !DIExpression(), !2791)
    #dbg_value(i32 0, !402, !DIExpression(), !2791)
    #dbg_value(i32 0, !402, !DIExpression(), !2791)
  store i64 0, ptr %s, align 8, !dbg !2792
    #dbg_value(i32 1, !402, !DIExpression(), !2791)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !2793
  store i64 0, ptr %arrayidx.1, align 8, !dbg !2792
    #dbg_value(i32 2, !402, !DIExpression(), !2791)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !2793
  store i64 0, ptr %arrayidx.2, align 8, !dbg !2792
    #dbg_value(i32 3, !402, !DIExpression(), !2791)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !2793
  store i64 0, ptr %arrayidx.3, align 8, !dbg !2792
    #dbg_value(i32 4, !402, !DIExpression(), !2791)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %s, i32 32, !dbg !2793
  store i64 0, ptr %arrayidx.4, align 8, !dbg !2792
    #dbg_value(i32 5, !402, !DIExpression(), !2791)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %s, i32 40, !dbg !2793
  store i64 0, ptr %arrayidx.5, align 8, !dbg !2792
    #dbg_value(i32 6, !402, !DIExpression(), !2791)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %s, i32 48, !dbg !2793
  store i64 0, ptr %arrayidx.6, align 8, !dbg !2792
    #dbg_value(i32 7, !402, !DIExpression(), !2791)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %s, i32 56, !dbg !2793
  store i64 0, ptr %arrayidx.7, align 8, !dbg !2792
    #dbg_value(i32 8, !402, !DIExpression(), !2791)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %s, i32 64, !dbg !2793
  store i64 0, ptr %arrayidx.8, align 8, !dbg !2792
    #dbg_value(i32 9, !402, !DIExpression(), !2791)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %s, i32 72, !dbg !2793
  store i64 0, ptr %arrayidx.9, align 8, !dbg !2792
    #dbg_value(i32 10, !402, !DIExpression(), !2791)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %s, i32 80, !dbg !2793
  store i64 0, ptr %arrayidx.10, align 8, !dbg !2792
    #dbg_value(i32 11, !402, !DIExpression(), !2791)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %s, i32 88, !dbg !2793
  store i64 0, ptr %arrayidx.11, align 8, !dbg !2792
    #dbg_value(i32 12, !402, !DIExpression(), !2791)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %s, i32 96, !dbg !2793
  store i64 0, ptr %arrayidx.12, align 8, !dbg !2792
    #dbg_value(i32 13, !402, !DIExpression(), !2791)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %s, i32 104, !dbg !2793
  store i64 0, ptr %arrayidx.13, align 8, !dbg !2792
    #dbg_value(i32 14, !402, !DIExpression(), !2791)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %s, i32 112, !dbg !2793
  store i64 0, ptr %arrayidx.14, align 8, !dbg !2792
    #dbg_value(i32 15, !402, !DIExpression(), !2791)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %s, i32 120, !dbg !2793
  store i64 0, ptr %arrayidx.15, align 8, !dbg !2792
    #dbg_value(i32 16, !402, !DIExpression(), !2791)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %s, i32 128, !dbg !2793
  store i64 0, ptr %arrayidx.16, align 8, !dbg !2792
    #dbg_value(i32 17, !402, !DIExpression(), !2791)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %s, i32 136, !dbg !2793
  store i64 0, ptr %arrayidx.17, align 8, !dbg !2792
    #dbg_value(i32 18, !402, !DIExpression(), !2791)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %s, i32 144, !dbg !2793
  store i64 0, ptr %arrayidx.18, align 8, !dbg !2792
    #dbg_value(i32 19, !402, !DIExpression(), !2791)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %s, i32 152, !dbg !2793
  store i64 0, ptr %arrayidx.19, align 8, !dbg !2792
    #dbg_value(i32 20, !402, !DIExpression(), !2791)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %s, i32 160, !dbg !2793
  store i64 0, ptr %arrayidx.20, align 8, !dbg !2792
    #dbg_value(i32 21, !402, !DIExpression(), !2791)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %s, i32 168, !dbg !2793
  store i64 0, ptr %arrayidx.21, align 8, !dbg !2792
    #dbg_value(i32 22, !402, !DIExpression(), !2791)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %s, i32 176, !dbg !2793
  store i64 0, ptr %arrayidx.22, align 8, !dbg !2792
    #dbg_value(i32 23, !402, !DIExpression(), !2791)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %s, i32 184, !dbg !2793
  store i64 0, ptr %arrayidx.23, align 8, !dbg !2792
    #dbg_value(i32 24, !402, !DIExpression(), !2791)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %s, i32 192, !dbg !2793
  store i64 0, ptr %arrayidx.24, align 8, !dbg !2792
    #dbg_value(i32 25, !402, !DIExpression(), !2791)
  ret void, !dbg !2794
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_absorb(ptr nocapture noundef %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !2795 {
entry:
    #dbg_value(ptr %state, !2796, !DIExpression(), !2797)
    #dbg_value(ptr %in, !2798, !DIExpression(), !2797)
    #dbg_value(i32 %inlen, !2799, !DIExpression(), !2797)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !2800
  %0 = load i64, ptr %arrayidx, align 8, !dbg !2800
  %conv = trunc i64 %0 to i32, !dbg !2801
  %call = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %conv, i32 noundef 168, ptr noundef %in, i32 noundef %inlen) #10, !dbg !2802
    #dbg_value(i32 %call, !2803, !DIExpression(), !2797)
  %conv1 = zext i32 %call to i64, !dbg !2804
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !2805
  ret void, !dbg !2806
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @keccak_absorb(ptr nocapture noundef %s, i32 noundef %pos, i32 noundef range(i32 136, 169) %r, ptr nocapture noundef readonly %in, i32 noundef %inlen) unnamed_addr #2 !dbg !2807 {
entry:
    #dbg_value(ptr %s, !2810, !DIExpression(), !2811)
    #dbg_value(i32 %pos, !2812, !DIExpression(), !2811)
    #dbg_value(i32 %r, !2813, !DIExpression(), !2811)
    #dbg_value(ptr %in, !2814, !DIExpression(), !2811)
    #dbg_value(i32 %inlen, !2815, !DIExpression(), !2811)
  %add25 = add i32 %inlen, %pos, !dbg !2816
  %cmp.not26 = icmp ult i32 %add25, %r, !dbg !2817
  br i1 %cmp.not26, label %for.cond3.preheader, label %for.cond.preheader, !dbg !2818

for.cond.preheader:                               ; preds = %entry, %for.end
  %inlen.addr.029 = phi i32 [ %sub2, %for.end ], [ %inlen, %entry ]
  %in.addr.028 = phi ptr [ %in.addr.1.lcssa, %for.end ], [ %in, %entry ]
  %pos.addr.027 = phi i32 [ 0, %for.end ], [ %pos, %entry ]
    #dbg_value(i32 %inlen.addr.029, !2815, !DIExpression(), !2811)
    #dbg_value(i32 %pos.addr.027, !2812, !DIExpression(), !2811)
    #dbg_value(i32 %pos.addr.027, !2819, !DIExpression(), !2811)
    #dbg_value(ptr %in.addr.028, !2814, !DIExpression(), !2811)
  %cmp122 = icmp ult i32 %pos.addr.027, %r, !dbg !2820
  br i1 %cmp122, label %for.body, label %for.end, !dbg !2824

for.cond3.preheader:                              ; preds = %for.end, %entry
  %pos.addr.0.lcssa = phi i32 [ %pos, %entry ], [ 0, %for.end ]
  %in.addr.0.lcssa = phi ptr [ %in, %entry ], [ %in.addr.1.lcssa, %for.end ]
  %add.lcssa = phi i32 [ %add25, %entry ], [ %sub2, %for.end ], !dbg !2816
    #dbg_value(i32 %pos.addr.0.lcssa, !2819, !DIExpression(), !2811)
    #dbg_value(ptr %in.addr.0.lcssa, !2814, !DIExpression(), !2811)
  %cmp533 = icmp ult i32 %pos.addr.0.lcssa, %add.lcssa, !dbg !2825
  br i1 %cmp533, label %for.body7, label %for.end19, !dbg !2828

for.body:                                         ; preds = %for.cond.preheader, %for.body
  %i.024 = phi i32 [ %inc, %for.body ], [ %pos.addr.027, %for.cond.preheader ]
  %in.addr.123 = phi ptr [ %incdec.ptr, %for.body ], [ %in.addr.028, %for.cond.preheader ]
    #dbg_value(i32 %i.024, !2819, !DIExpression(), !2811)
    #dbg_value(ptr %in.addr.123, !2814, !DIExpression(), !2811)
  %incdec.ptr = getelementptr inbounds nuw i8, ptr %in.addr.123, i32 1, !dbg !2829
    #dbg_value(ptr %incdec.ptr, !2814, !DIExpression(), !2811)
  %0 = load i8, ptr %in.addr.123, align 1, !dbg !2830
  %conv = zext i8 %0 to i64, !dbg !2831
  %rem = shl i32 %i.024, 3, !dbg !2832
  %mul = and i32 %rem, 56, !dbg !2832
  %sh_prom = zext nneg i32 %mul to i64, !dbg !2833
  %shl = shl nuw i64 %conv, %sh_prom, !dbg !2833
  %div21 = lshr i32 %i.024, 3, !dbg !2834
  %arrayidx = getelementptr inbounds nuw i64, ptr %s, i32 %div21, !dbg !2835
  %1 = load i64, ptr %arrayidx, align 8, !dbg !2836
  %xor = xor i64 %shl, %1, !dbg !2836
  store i64 %xor, ptr %arrayidx, align 8, !dbg !2836
  %inc = add nuw nsw i32 %i.024, 1, !dbg !2837
    #dbg_value(i32 %inc, !2819, !DIExpression(), !2811)
  %exitcond.not = icmp eq i32 %inc, %r, !dbg !2820
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2824, !llvm.loop !2838

for.end:                                          ; preds = %for.body, %for.cond.preheader
  %in.addr.1.lcssa = phi ptr [ %in.addr.028, %for.cond.preheader ], [ %incdec.ptr, %for.body ]
  %sub.neg = sub i32 %pos.addr.027, %r, !dbg !2840
  %sub2 = add i32 %sub.neg, %inlen.addr.029, !dbg !2841
    #dbg_value(i32 %sub2, !2815, !DIExpression(), !2811)
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef %s) #10, !dbg !2842
    #dbg_value(ptr %in.addr.1.lcssa, !2814, !DIExpression(), !2811)
    #dbg_value(i32 0, !2812, !DIExpression(), !2811)
  %cmp.not = icmp ult i32 %sub2, %r, !dbg !2817
  br i1 %cmp.not, label %for.cond3.preheader, label %for.cond.preheader, !dbg !2818, !llvm.loop !2843

for.body7:                                        ; preds = %for.cond3.preheader, %for.body7
  %i.135 = phi i32 [ %inc18, %for.body7 ], [ %pos.addr.0.lcssa, %for.cond3.preheader ]
  %in.addr.234 = phi ptr [ %incdec.ptr8, %for.body7 ], [ %in.addr.0.lcssa, %for.cond3.preheader ]
    #dbg_value(i32 %i.135, !2819, !DIExpression(), !2811)
    #dbg_value(ptr %in.addr.234, !2814, !DIExpression(), !2811)
  %incdec.ptr8 = getelementptr inbounds nuw i8, ptr %in.addr.234, i32 1, !dbg !2845
    #dbg_value(ptr %incdec.ptr8, !2814, !DIExpression(), !2811)
  %2 = load i8, ptr %in.addr.234, align 1, !dbg !2846
  %conv9 = zext i8 %2 to i64, !dbg !2847
  %rem10 = shl i32 %i.135, 3, !dbg !2848
  %mul11 = and i32 %rem10, 56, !dbg !2848
  %sh_prom12 = zext nneg i32 %mul11 to i64, !dbg !2849
  %shl13 = shl nuw i64 %conv9, %sh_prom12, !dbg !2849
  %div1420 = lshr i32 %i.135, 3, !dbg !2850
  %arrayidx15 = getelementptr inbounds nuw i64, ptr %s, i32 %div1420, !dbg !2851
  %3 = load i64, ptr %arrayidx15, align 8, !dbg !2852
  %xor16 = xor i64 %shl13, %3, !dbg !2852
  store i64 %xor16, ptr %arrayidx15, align 8, !dbg !2852
  %inc18 = add nuw nsw i32 %i.135, 1, !dbg !2853
    #dbg_value(i32 %inc18, !2819, !DIExpression(), !2811)
  %exitcond37.not = icmp eq i32 %inc18, %add.lcssa, !dbg !2825
  br i1 %exitcond37.not, label %for.end19, label %for.body7, !dbg !2828, !llvm.loop !2854

for.end19:                                        ; preds = %for.body7, %for.cond3.preheader
  %i.1.lcssa = phi i32 [ %pos.addr.0.lcssa, %for.cond3.preheader ], [ %add.lcssa, %for.body7 ], !dbg !2856
  ret i32 %i.1.lcssa, !dbg !2857
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc void @KeccakF1600_StatePermute(ptr nocapture noundef %state) unnamed_addr #2 !dbg !2858 {
entry:
    #dbg_value(ptr %state, !2859, !DIExpression(), !2860)
  %0 = load i64, ptr %state, align 8, !dbg !2861
    #dbg_value(i64 %0, !2862, !DIExpression(), !2860)
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !2863
  %1 = load i64, ptr %arrayidx1, align 8, !dbg !2863
    #dbg_value(i64 %1, !2864, !DIExpression(), !2860)
  %arrayidx2 = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !2865
  %2 = load i64, ptr %arrayidx2, align 8, !dbg !2865
    #dbg_value(i64 %2, !2866, !DIExpression(), !2860)
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !2867
  %3 = load i64, ptr %arrayidx3, align 8, !dbg !2867
    #dbg_value(i64 %3, !2868, !DIExpression(), !2860)
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !2869
  %4 = load i64, ptr %arrayidx4, align 8, !dbg !2869
    #dbg_value(i64 %4, !2870, !DIExpression(), !2860)
  %arrayidx5 = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !2871
  %5 = load i64, ptr %arrayidx5, align 8, !dbg !2871
    #dbg_value(i64 %5, !2872, !DIExpression(), !2860)
  %arrayidx6 = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !2873
  %6 = load i64, ptr %arrayidx6, align 8, !dbg !2873
    #dbg_value(i64 %6, !2874, !DIExpression(), !2860)
  %arrayidx7 = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !2875
  %7 = load i64, ptr %arrayidx7, align 8, !dbg !2875
    #dbg_value(i64 %7, !2876, !DIExpression(), !2860)
  %arrayidx8 = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !2877
  %8 = load i64, ptr %arrayidx8, align 8, !dbg !2877
    #dbg_value(i64 %8, !2878, !DIExpression(), !2860)
  %arrayidx9 = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !2879
  %9 = load i64, ptr %arrayidx9, align 8, !dbg !2879
    #dbg_value(i64 %9, !2880, !DIExpression(), !2860)
  %arrayidx10 = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !2881
  %10 = load i64, ptr %arrayidx10, align 8, !dbg !2881
    #dbg_value(i64 %10, !2882, !DIExpression(), !2860)
  %arrayidx11 = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !2883
  %11 = load i64, ptr %arrayidx11, align 8, !dbg !2883
    #dbg_value(i64 %11, !2884, !DIExpression(), !2860)
  %arrayidx12 = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !2885
  %12 = load i64, ptr %arrayidx12, align 8, !dbg !2885
    #dbg_value(i64 %12, !2886, !DIExpression(), !2860)
  %arrayidx13 = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !2887
  %13 = load i64, ptr %arrayidx13, align 8, !dbg !2887
    #dbg_value(i64 %13, !2888, !DIExpression(), !2860)
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !2889
  %14 = load i64, ptr %arrayidx14, align 8, !dbg !2889
    #dbg_value(i64 %14, !2890, !DIExpression(), !2860)
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !2891
  %15 = load i64, ptr %arrayidx15, align 8, !dbg !2891
    #dbg_value(i64 %15, !2892, !DIExpression(), !2860)
  %arrayidx16 = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !2893
  %16 = load i64, ptr %arrayidx16, align 8, !dbg !2893
    #dbg_value(i64 %16, !2894, !DIExpression(), !2860)
  %arrayidx17 = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !2895
  %17 = load i64, ptr %arrayidx17, align 8, !dbg !2895
    #dbg_value(i64 %17, !2896, !DIExpression(), !2860)
  %arrayidx18 = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !2897
  %18 = load i64, ptr %arrayidx18, align 8, !dbg !2897
    #dbg_value(i64 %18, !2898, !DIExpression(), !2860)
  %arrayidx19 = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !2899
  %19 = load i64, ptr %arrayidx19, align 8, !dbg !2899
    #dbg_value(i64 %19, !2900, !DIExpression(), !2860)
  %arrayidx20 = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !2901
  %20 = load i64, ptr %arrayidx20, align 8, !dbg !2901
    #dbg_value(i64 %20, !2902, !DIExpression(), !2860)
  %arrayidx21 = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !2903
  %21 = load i64, ptr %arrayidx21, align 8, !dbg !2903
    #dbg_value(i64 %21, !2904, !DIExpression(), !2860)
  %arrayidx22 = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !2905
  %22 = load i64, ptr %arrayidx22, align 8, !dbg !2905
    #dbg_value(i64 %22, !2906, !DIExpression(), !2860)
  %arrayidx23 = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !2907
  %23 = load i64, ptr %arrayidx23, align 8, !dbg !2907
    #dbg_value(i64 %23, !2908, !DIExpression(), !2860)
  %arrayidx24 = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !2909
  %24 = load i64, ptr %arrayidx24, align 8, !dbg !2909
    #dbg_value(i64 %24, !2910, !DIExpression(), !2860)
    #dbg_value(i32 0, !2911, !DIExpression(), !2860)
    #dbg_value(i64 %0, !2862, !DIExpression(), !2860)
    #dbg_value(i64 %1, !2864, !DIExpression(), !2860)
    #dbg_value(i64 %2, !2866, !DIExpression(), !2860)
    #dbg_value(i64 %3, !2868, !DIExpression(), !2860)
    #dbg_value(i64 %4, !2870, !DIExpression(), !2860)
    #dbg_value(i64 %5, !2872, !DIExpression(), !2860)
    #dbg_value(i64 %6, !2874, !DIExpression(), !2860)
    #dbg_value(i64 %7, !2876, !DIExpression(), !2860)
    #dbg_value(i64 %8, !2878, !DIExpression(), !2860)
    #dbg_value(i64 %9, !2880, !DIExpression(), !2860)
    #dbg_value(i64 %10, !2882, !DIExpression(), !2860)
    #dbg_value(i64 %11, !2884, !DIExpression(), !2860)
    #dbg_value(i64 %12, !2886, !DIExpression(), !2860)
    #dbg_value(i64 %13, !2888, !DIExpression(), !2860)
    #dbg_value(i64 %14, !2890, !DIExpression(), !2860)
    #dbg_value(i64 %15, !2892, !DIExpression(), !2860)
    #dbg_value(i64 %16, !2894, !DIExpression(), !2860)
    #dbg_value(i64 %17, !2896, !DIExpression(), !2860)
    #dbg_value(i64 %18, !2898, !DIExpression(), !2860)
    #dbg_value(i64 %19, !2900, !DIExpression(), !2860)
    #dbg_value(i64 %20, !2902, !DIExpression(), !2860)
    #dbg_value(i64 %21, !2904, !DIExpression(), !2860)
    #dbg_value(i64 %22, !2906, !DIExpression(), !2860)
    #dbg_value(i64 %23, !2908, !DIExpression(), !2860)
  br label %for.body, !dbg !2912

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
    #dbg_value(i32 %round.0473, !2911, !DIExpression(), !2860)
    #dbg_value(i64 %Aba.0472, !2862, !DIExpression(), !2860)
    #dbg_value(i64 %Abe.0471, !2864, !DIExpression(), !2860)
    #dbg_value(i64 %Abi.0470, !2866, !DIExpression(), !2860)
    #dbg_value(i64 %Abo.0469, !2868, !DIExpression(), !2860)
    #dbg_value(i64 %Abu.0468, !2870, !DIExpression(), !2860)
    #dbg_value(i64 %Aga.0467, !2872, !DIExpression(), !2860)
    #dbg_value(i64 %Age.0466, !2874, !DIExpression(), !2860)
    #dbg_value(i64 %Agi.0465, !2876, !DIExpression(), !2860)
    #dbg_value(i64 %Ago.0464, !2878, !DIExpression(), !2860)
    #dbg_value(i64 %Agu.0463, !2880, !DIExpression(), !2860)
    #dbg_value(i64 %Aka.0462, !2882, !DIExpression(), !2860)
    #dbg_value(i64 %Ake.0461, !2884, !DIExpression(), !2860)
    #dbg_value(i64 %Aki.0460, !2886, !DIExpression(), !2860)
    #dbg_value(i64 %Ako.0459, !2888, !DIExpression(), !2860)
    #dbg_value(i64 %Aku.0458, !2890, !DIExpression(), !2860)
    #dbg_value(i64 %Ama.0457, !2892, !DIExpression(), !2860)
    #dbg_value(i64 %Ame.0456, !2894, !DIExpression(), !2860)
    #dbg_value(i64 %Ami.0455, !2896, !DIExpression(), !2860)
    #dbg_value(i64 %Amo.0454, !2898, !DIExpression(), !2860)
    #dbg_value(i64 %Amu.0453, !2900, !DIExpression(), !2860)
    #dbg_value(i64 %Asa.0452, !2902, !DIExpression(), !2860)
    #dbg_value(i64 %Ase.0451, !2904, !DIExpression(), !2860)
    #dbg_value(i64 %Asi.0450, !2906, !DIExpression(), !2860)
    #dbg_value(i64 %Aso.0449, !2908, !DIExpression(), !2860)
    #dbg_value(i64 %Asu.0448, !2910, !DIExpression(), !2860)
  %xor = xor i64 %Ama.0457, %Asa.0452, !dbg !2914
  %xor25 = xor i64 %xor, %Aka.0462, !dbg !2917
  %xor26 = xor i64 %xor25, %Aga.0467, !dbg !2918
  %xor27 = xor i64 %xor26, %Aba.0472, !dbg !2919
    #dbg_value(i64 %xor27, !2920, !DIExpression(), !2860)
  %xor28 = xor i64 %Ame.0456, %Ase.0451, !dbg !2921
  %xor29 = xor i64 %xor28, %Ake.0461, !dbg !2922
  %xor30 = xor i64 %xor29, %Age.0466, !dbg !2923
  %xor31 = xor i64 %xor30, %Abe.0471, !dbg !2924
    #dbg_value(i64 %xor31, !2925, !DIExpression(), !2860)
  %xor32 = xor i64 %Ami.0455, %Asi.0450, !dbg !2926
  %xor33 = xor i64 %xor32, %Aki.0460, !dbg !2927
  %xor34 = xor i64 %xor33, %Agi.0465, !dbg !2928
  %xor35 = xor i64 %xor34, %Abi.0470, !dbg !2929
    #dbg_value(i64 %xor35, !2930, !DIExpression(), !2860)
  %xor36 = xor i64 %Amo.0454, %Aso.0449, !dbg !2931
  %xor37 = xor i64 %xor36, %Ako.0459, !dbg !2932
  %xor38 = xor i64 %xor37, %Ago.0464, !dbg !2933
  %xor39 = xor i64 %xor38, %Abo.0469, !dbg !2934
    #dbg_value(i64 %xor39, !2935, !DIExpression(), !2860)
  %xor40 = xor i64 %Amu.0453, %Asu.0448, !dbg !2936
  %xor41 = xor i64 %xor40, %Aku.0458, !dbg !2937
  %xor42 = xor i64 %xor41, %Agu.0463, !dbg !2938
  %xor43 = xor i64 %xor42, %Abu.0468, !dbg !2939
    #dbg_value(i64 %xor43, !2940, !DIExpression(), !2860)
  %25 = shl i64 %xor31, 1, !dbg !2941
  %26 = lshr i64 %xor31, 63, !dbg !2941
  %27 = or i64 %25, %26, !dbg !2941
  %xor45 = xor i64 %27, %xor43, !dbg !2942
    #dbg_value(i64 %xor45, !2943, !DIExpression(), !2860)
  %28 = shl i64 %xor35, 1, !dbg !2944
  %29 = lshr i64 %xor35, 63, !dbg !2944
  %30 = or i64 %28, %29, !dbg !2944
  %xor49 = xor i64 %xor27, %30, !dbg !2945
    #dbg_value(i64 %xor49, !2946, !DIExpression(), !2860)
  %31 = shl i64 %xor39, 1, !dbg !2947
  %32 = lshr i64 %xor39, 63, !dbg !2947
  %33 = or i64 %31, %32, !dbg !2947
  %xor53 = xor i64 %xor31, %33, !dbg !2948
    #dbg_value(i64 %xor53, !2949, !DIExpression(), !2860)
  %34 = shl i64 %xor43, 1, !dbg !2950
  %35 = lshr i64 %xor43, 63, !dbg !2950
  %36 = or i64 %34, %35, !dbg !2950
  %xor57 = xor i64 %xor35, %36, !dbg !2951
    #dbg_value(i64 %xor57, !2952, !DIExpression(), !2860)
  %37 = shl i64 %xor27, 1, !dbg !2953
  %38 = lshr i64 %xor27, 63, !dbg !2953
  %39 = or i64 %37, %38, !dbg !2953
  %xor61 = xor i64 %39, %xor39, !dbg !2954
    #dbg_value(i64 %xor61, !2955, !DIExpression(), !2860)
  %xor62 = xor i64 %xor45, %Aba.0472, !dbg !2956
    #dbg_value(i64 %xor62, !2862, !DIExpression(), !2860)
    #dbg_value(i64 %xor62, !2920, !DIExpression(), !2860)
  %xor63 = xor i64 %xor49, %Age.0466, !dbg !2957
    #dbg_value(i64 %xor63, !2874, !DIExpression(), !2860)
  %40 = shl i64 %xor63, 44, !dbg !2958
  %41 = lshr i64 %xor63, 20, !dbg !2958
  %42 = or i64 %40, %41, !dbg !2958
    #dbg_value(i64 %42, !2925, !DIExpression(), !2860)
  %xor67 = xor i64 %xor53, %Aki.0460, !dbg !2959
    #dbg_value(i64 %xor67, !2886, !DIExpression(), !2860)
  %43 = shl i64 %xor67, 43, !dbg !2960
  %44 = lshr i64 %xor67, 21, !dbg !2960
  %45 = or i64 %43, %44, !dbg !2960
    #dbg_value(i64 %45, !2930, !DIExpression(), !2860)
  %xor71 = xor i64 %xor57, %Amo.0454, !dbg !2961
    #dbg_value(i64 %xor71, !2898, !DIExpression(), !2860)
  %46 = shl i64 %xor71, 21, !dbg !2962
  %47 = lshr i64 %xor71, 43, !dbg !2962
  %48 = or i64 %46, %47, !dbg !2962
    #dbg_value(i64 %48, !2935, !DIExpression(), !2860)
  %xor75 = xor i64 %xor61, %Asu.0448, !dbg !2963
    #dbg_value(i64 %xor75, !2910, !DIExpression(), !2860)
  %49 = shl i64 %xor75, 14, !dbg !2964
  %50 = lshr i64 %xor75, 50, !dbg !2964
  %51 = or i64 %49, %50, !dbg !2964
    #dbg_value(i64 %51, !2940, !DIExpression(), !2860)
  %not = xor i64 %42, -1, !dbg !2965
  %and = and i64 %45, %not, !dbg !2966
    #dbg_value(!DIArgList(i64 %xor62, i64 %and), !2967, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !2860)
  %arrayidx80 = getelementptr inbounds nuw [24 x i64], ptr @pqcrystals_dilithium_fips202_ref_KeccakF_RoundConstants, i32 0, i32 %round.0473, !dbg !2968
  %52 = load i64, ptr %arrayidx80, align 8, !dbg !2968
  %53 = xor i64 %and, %52, !dbg !2969
  %xor81 = xor i64 %53, %xor62, !dbg !2969
    #dbg_value(i64 %xor81, !2967, !DIExpression(), !2860)
  %not82 = xor i64 %45, -1, !dbg !2970
  %and83 = and i64 %48, %not82, !dbg !2971
  %xor84 = xor i64 %42, %and83, !dbg !2972
    #dbg_value(i64 %xor84, !2973, !DIExpression(), !2860)
  %not85 = xor i64 %48, -1, !dbg !2974
  %and86 = and i64 %51, %not85, !dbg !2975
  %xor87 = xor i64 %and86, %45, !dbg !2976
    #dbg_value(i64 %xor87, !2977, !DIExpression(), !2860)
  %not88 = xor i64 %51, -1, !dbg !2978
  %and89 = and i64 %xor62, %not88, !dbg !2979
  %xor90 = xor i64 %and89, %48, !dbg !2980
    #dbg_value(i64 %xor90, !2981, !DIExpression(), !2860)
  %not91 = xor i64 %xor62, -1, !dbg !2982
  %and92 = and i64 %42, %not91, !dbg !2983
  %xor93 = xor i64 %51, %and92, !dbg !2984
    #dbg_value(i64 %xor93, !2985, !DIExpression(), !2860)
  %xor94 = xor i64 %xor57, %Abo.0469, !dbg !2986
    #dbg_value(i64 %xor94, !2868, !DIExpression(), !2860)
  %54 = shl i64 %xor94, 28, !dbg !2987
  %55 = lshr i64 %xor94, 36, !dbg !2987
  %56 = or i64 %54, %55, !dbg !2987
    #dbg_value(i64 %56, !2920, !DIExpression(), !2860)
  %xor98 = xor i64 %xor61, %Agu.0463, !dbg !2988
    #dbg_value(i64 %xor98, !2880, !DIExpression(), !2860)
  %57 = shl i64 %xor98, 20, !dbg !2989
  %58 = lshr i64 %xor98, 44, !dbg !2989
  %59 = or i64 %57, %58, !dbg !2989
    #dbg_value(i64 %59, !2925, !DIExpression(), !2860)
  %xor102 = xor i64 %xor45, %Aka.0462, !dbg !2990
    #dbg_value(i64 %xor102, !2882, !DIExpression(), !2860)
  %60 = shl i64 %xor102, 3, !dbg !2991
  %61 = lshr i64 %xor102, 61, !dbg !2991
  %62 = or i64 %60, %61, !dbg !2991
    #dbg_value(i64 %62, !2930, !DIExpression(), !2860)
  %xor106 = xor i64 %xor49, %Ame.0456, !dbg !2992
    #dbg_value(i64 %xor106, !2894, !DIExpression(), !2860)
  %63 = shl i64 %xor106, 45, !dbg !2993
  %64 = lshr i64 %xor106, 19, !dbg !2993
  %65 = or i64 %63, %64, !dbg !2993
    #dbg_value(i64 %65, !2935, !DIExpression(), !2860)
  %xor110 = xor i64 %xor53, %Asi.0450, !dbg !2994
    #dbg_value(i64 %xor110, !2906, !DIExpression(), !2860)
  %66 = shl i64 %xor110, 61, !dbg !2995
  %67 = lshr i64 %xor110, 3, !dbg !2995
  %68 = or i64 %66, %67, !dbg !2995
    #dbg_value(i64 %68, !2940, !DIExpression(), !2860)
  %not114 = xor i64 %59, -1, !dbg !2996
  %and115 = and i64 %62, %not114, !dbg !2997
  %xor116 = xor i64 %and115, %56, !dbg !2998
    #dbg_value(i64 %xor116, !2999, !DIExpression(), !2860)
  %not117 = xor i64 %62, -1, !dbg !3000
  %and118 = and i64 %65, %not117, !dbg !3001
  %xor119 = xor i64 %59, %and118, !dbg !3002
    #dbg_value(i64 %xor119, !3003, !DIExpression(), !2860)
  %not120 = xor i64 %65, -1, !dbg !3004
  %and121 = and i64 %68, %not120, !dbg !3005
  %xor122 = xor i64 %and121, %62, !dbg !3006
    #dbg_value(i64 %xor122, !3007, !DIExpression(), !2860)
  %not123 = xor i64 %68, -1, !dbg !3008
  %and124 = and i64 %56, %not123, !dbg !3009
  %xor125 = xor i64 %65, %and124, !dbg !3010
    #dbg_value(i64 %xor125, !3011, !DIExpression(), !2860)
  %not126 = xor i64 %56, -1, !dbg !3012
  %and127 = and i64 %59, %not126, !dbg !3013
  %xor128 = xor i64 %and127, %68, !dbg !3014
    #dbg_value(i64 %xor128, !3015, !DIExpression(), !2860)
  %xor129 = xor i64 %xor49, %Abe.0471, !dbg !3016
    #dbg_value(i64 %xor129, !2864, !DIExpression(), !2860)
  %69 = shl i64 %xor129, 1, !dbg !3017
  %70 = lshr i64 %xor129, 63, !dbg !3017
  %71 = or i64 %69, %70, !dbg !3017
    #dbg_value(i64 %71, !2920, !DIExpression(), !2860)
  %xor133 = xor i64 %xor53, %Agi.0465, !dbg !3018
    #dbg_value(i64 %xor133, !2876, !DIExpression(), !2860)
  %72 = shl i64 %xor133, 6, !dbg !3019
  %73 = lshr i64 %xor133, 58, !dbg !3019
  %74 = or i64 %72, %73, !dbg !3019
    #dbg_value(i64 %74, !2925, !DIExpression(), !2860)
  %xor137 = xor i64 %xor57, %Ako.0459, !dbg !3020
    #dbg_value(i64 %xor137, !2888, !DIExpression(), !2860)
  %75 = shl i64 %xor137, 25, !dbg !3021
  %76 = lshr i64 %xor137, 39, !dbg !3021
  %77 = or i64 %75, %76, !dbg !3021
    #dbg_value(i64 %77, !2930, !DIExpression(), !2860)
  %xor141 = xor i64 %xor61, %Amu.0453, !dbg !3022
    #dbg_value(i64 %xor141, !2900, !DIExpression(), !2860)
  %78 = shl i64 %xor141, 8, !dbg !3023
  %79 = lshr i64 %xor141, 56, !dbg !3023
  %80 = or i64 %78, %79, !dbg !3023
    #dbg_value(i64 %80, !2935, !DIExpression(), !2860)
  %xor145 = xor i64 %xor45, %Asa.0452, !dbg !3024
    #dbg_value(i64 %xor145, !2902, !DIExpression(), !2860)
  %81 = shl i64 %xor145, 18, !dbg !3025
  %82 = lshr i64 %xor145, 46, !dbg !3025
  %83 = or i64 %81, %82, !dbg !3025
    #dbg_value(i64 %83, !2940, !DIExpression(), !2860)
  %not149 = xor i64 %74, -1, !dbg !3026
  %and150 = and i64 %77, %not149, !dbg !3027
  %xor151 = xor i64 %71, %and150, !dbg !3028
    #dbg_value(i64 %xor151, !3029, !DIExpression(), !2860)
  %not152 = xor i64 %77, -1, !dbg !3030
  %and153 = and i64 %80, %not152, !dbg !3031
  %xor154 = xor i64 %and153, %74, !dbg !3032
    #dbg_value(i64 %xor154, !3033, !DIExpression(), !2860)
  %not155 = xor i64 %80, -1, !dbg !3034
  %and156 = and i64 %83, %not155, !dbg !3035
  %xor157 = xor i64 %and156, %77, !dbg !3036
    #dbg_value(i64 %xor157, !3037, !DIExpression(), !2860)
  %not158 = xor i64 %83, -1, !dbg !3038
  %and159 = and i64 %71, %not158, !dbg !3039
  %xor160 = xor i64 %80, %and159, !dbg !3040
    #dbg_value(i64 %xor160, !3041, !DIExpression(), !2860)
  %not161 = xor i64 %71, -1, !dbg !3042
  %and162 = and i64 %74, %not161, !dbg !3043
  %xor163 = xor i64 %and162, %83, !dbg !3044
    #dbg_value(i64 %xor163, !3045, !DIExpression(), !2860)
  %xor164 = xor i64 %xor61, %Abu.0468, !dbg !3046
    #dbg_value(i64 %xor164, !2870, !DIExpression(), !2860)
  %84 = shl i64 %xor164, 27, !dbg !3047
  %85 = lshr i64 %xor164, 37, !dbg !3047
  %86 = or i64 %84, %85, !dbg !3047
    #dbg_value(i64 %86, !2920, !DIExpression(), !2860)
  %xor168 = xor i64 %xor45, %Aga.0467, !dbg !3048
    #dbg_value(i64 %xor168, !2872, !DIExpression(), !2860)
  %87 = shl i64 %xor168, 36, !dbg !3049
  %88 = lshr i64 %xor168, 28, !dbg !3049
  %89 = or i64 %87, %88, !dbg !3049
    #dbg_value(i64 %89, !2925, !DIExpression(), !2860)
  %xor172 = xor i64 %xor49, %Ake.0461, !dbg !3050
    #dbg_value(i64 %xor172, !2884, !DIExpression(), !2860)
  %90 = shl i64 %xor172, 10, !dbg !3051
  %91 = lshr i64 %xor172, 54, !dbg !3051
  %92 = or i64 %90, %91, !dbg !3051
    #dbg_value(i64 %92, !2930, !DIExpression(), !2860)
  %xor176 = xor i64 %xor53, %Ami.0455, !dbg !3052
    #dbg_value(i64 %xor176, !2896, !DIExpression(), !2860)
  %93 = shl i64 %xor176, 15, !dbg !3053
  %94 = lshr i64 %xor176, 49, !dbg !3053
  %95 = or i64 %93, %94, !dbg !3053
    #dbg_value(i64 %95, !2935, !DIExpression(), !2860)
  %xor180 = xor i64 %xor57, %Aso.0449, !dbg !3054
    #dbg_value(i64 %xor180, !2908, !DIExpression(), !2860)
  %96 = shl i64 %xor180, 56, !dbg !3055
  %97 = lshr i64 %xor180, 8, !dbg !3055
  %98 = or i64 %96, %97, !dbg !3055
    #dbg_value(i64 %98, !2940, !DIExpression(), !2860)
  %not184 = xor i64 %89, -1, !dbg !3056
  %and185 = and i64 %92, %not184, !dbg !3057
  %xor186 = xor i64 %86, %and185, !dbg !3058
    #dbg_value(i64 %xor186, !3059, !DIExpression(), !2860)
  %not187 = xor i64 %92, -1, !dbg !3060
  %and188 = and i64 %95, %not187, !dbg !3061
  %xor189 = xor i64 %and188, %89, !dbg !3062
    #dbg_value(i64 %xor189, !3063, !DIExpression(), !2860)
  %not190 = xor i64 %95, -1, !dbg !3064
  %and191 = and i64 %98, %not190, !dbg !3065
  %xor192 = xor i64 %92, %and191, !dbg !3066
    #dbg_value(i64 %xor192, !3067, !DIExpression(), !2860)
  %not193 = xor i64 %98, -1, !dbg !3068
  %and194 = and i64 %86, %not193, !dbg !3069
  %xor195 = xor i64 %and194, %95, !dbg !3070
    #dbg_value(i64 %xor195, !3071, !DIExpression(), !2860)
  %not196 = xor i64 %86, -1, !dbg !3072
  %and197 = and i64 %89, %not196, !dbg !3073
  %xor198 = xor i64 %and197, %98, !dbg !3074
    #dbg_value(i64 %xor198, !3075, !DIExpression(), !2860)
  %xor199 = xor i64 %xor53, %Abi.0470, !dbg !3076
    #dbg_value(i64 %xor199, !2866, !DIExpression(), !2860)
  %99 = shl i64 %xor199, 62, !dbg !3077
  %100 = lshr i64 %xor199, 2, !dbg !3077
  %101 = or i64 %99, %100, !dbg !3077
    #dbg_value(i64 %101, !2920, !DIExpression(), !2860)
  %xor203 = xor i64 %xor57, %Ago.0464, !dbg !3078
    #dbg_value(i64 %xor203, !2878, !DIExpression(), !2860)
  %102 = shl i64 %xor203, 55, !dbg !3079
  %103 = lshr i64 %xor203, 9, !dbg !3079
  %104 = or i64 %102, %103, !dbg !3079
    #dbg_value(i64 %104, !2925, !DIExpression(), !2860)
  %xor207 = xor i64 %xor61, %Aku.0458, !dbg !3080
    #dbg_value(i64 %xor207, !2890, !DIExpression(), !2860)
  %105 = shl i64 %xor207, 39, !dbg !3081
  %106 = lshr i64 %xor207, 25, !dbg !3081
  %107 = or i64 %105, %106, !dbg !3081
    #dbg_value(i64 %107, !2930, !DIExpression(), !2860)
  %xor211 = xor i64 %xor45, %Ama.0457, !dbg !3082
    #dbg_value(i64 %xor211, !2892, !DIExpression(), !2860)
  %108 = shl i64 %xor211, 41, !dbg !3083
  %109 = lshr i64 %xor211, 23, !dbg !3083
  %110 = or i64 %108, %109, !dbg !3083
    #dbg_value(i64 %110, !2935, !DIExpression(), !2860)
  %xor215 = xor i64 %xor49, %Ase.0451, !dbg !3084
    #dbg_value(i64 %xor215, !2904, !DIExpression(), !2860)
  %111 = shl i64 %xor215, 2, !dbg !3085
  %112 = lshr i64 %xor215, 62, !dbg !3085
  %113 = or i64 %111, %112, !dbg !3085
    #dbg_value(i64 %113, !2940, !DIExpression(), !2860)
  %not219 = xor i64 %104, -1, !dbg !3086
  %and220 = and i64 %107, %not219, !dbg !3087
  %xor221 = xor i64 %and220, %101, !dbg !3088
    #dbg_value(i64 %xor221, !3089, !DIExpression(), !2860)
  %not222 = xor i64 %107, -1, !dbg !3090
  %and223 = and i64 %110, %not222, !dbg !3091
  %xor224 = xor i64 %and223, %104, !dbg !3092
    #dbg_value(i64 %xor224, !3093, !DIExpression(), !2860)
  %not225 = xor i64 %110, -1, !dbg !3094
  %and226 = and i64 %113, %not225, !dbg !3095
  %xor227 = xor i64 %107, %and226, !dbg !3096
    #dbg_value(i64 %xor227, !3097, !DIExpression(), !2860)
  %not228 = xor i64 %113, -1, !dbg !3098
  %and229 = and i64 %101, %not228, !dbg !3099
  %xor230 = xor i64 %and229, %110, !dbg !3100
    #dbg_value(i64 %xor230, !3101, !DIExpression(), !2860)
  %not231 = xor i64 %101, -1, !dbg !3102
  %and232 = and i64 %104, %not231, !dbg !3103
  %xor233 = xor i64 %113, %and232, !dbg !3104
    #dbg_value(i64 %xor233, !3105, !DIExpression(), !2860)
  %xor234 = xor i64 %xor186, %xor151, !dbg !3106
  %xor235 = xor i64 %xor234, %xor116, !dbg !3107
  %xor236 = xor i64 %xor235, %xor221, !dbg !3108
  %xor237 = xor i64 %xor236, %xor81, !dbg !3109
    #dbg_value(i64 %xor237, !2920, !DIExpression(), !2860)
  %xor238 = xor i64 %xor119, %xor84, !dbg !3110
  %xor239 = xor i64 %xor238, %xor189, !dbg !3111
  %xor240 = xor i64 %xor239, %xor154, !dbg !3112
  %xor241 = xor i64 %xor240, %xor224, !dbg !3113
    #dbg_value(i64 %xor241, !2925, !DIExpression(), !2860)
  %xor242 = xor i64 %xor122, %xor192, !dbg !3114
  %xor243 = xor i64 %xor242, %xor227, !dbg !3115
  %xor244 = xor i64 %xor243, %xor87, !dbg !3116
  %xor245 = xor i64 %xor244, %xor157, !dbg !3117
    #dbg_value(i64 %xor245, !2930, !DIExpression(), !2860)
  %xor246 = xor i64 %xor160, %xor125, !dbg !3118
  %xor247 = xor i64 %xor246, %xor230, !dbg !3119
  %xor248 = xor i64 %xor247, %xor90, !dbg !3120
  %xor249 = xor i64 %xor248, %xor195, !dbg !3121
    #dbg_value(i64 %xor249, !2935, !DIExpression(), !2860)
  %xor250 = xor i64 %xor93, %xor233, !dbg !3122
  %xor251 = xor i64 %xor250, %xor163, !dbg !3123
  %xor252 = xor i64 %xor251, %xor128, !dbg !3124
  %xor253 = xor i64 %xor252, %xor198, !dbg !3125
    #dbg_value(i64 %xor253, !2940, !DIExpression(), !2860)
  %114 = shl i64 %xor241, 1, !dbg !3126
  %115 = lshr i64 %xor241, 63, !dbg !3126
  %116 = or i64 %114, %115, !dbg !3126
  %xor257 = xor i64 %xor253, %116, !dbg !3127
    #dbg_value(i64 %xor257, !2943, !DIExpression(), !2860)
  %117 = shl i64 %xor245, 1, !dbg !3128
  %118 = lshr i64 %xor245, 63, !dbg !3128
  %119 = or i64 %117, %118, !dbg !3128
  %xor261 = xor i64 %xor237, %119, !dbg !3129
    #dbg_value(i64 %xor261, !2946, !DIExpression(), !2860)
  %120 = shl i64 %xor249, 1, !dbg !3130
  %121 = lshr i64 %xor249, 63, !dbg !3130
  %122 = or i64 %120, %121, !dbg !3130
  %xor265 = xor i64 %122, %xor241, !dbg !3131
    #dbg_value(i64 %xor265, !2949, !DIExpression(), !2860)
  %123 = shl i64 %xor253, 1, !dbg !3132
  %124 = lshr i64 %xor253, 63, !dbg !3132
  %125 = or i64 %123, %124, !dbg !3132
  %xor269 = xor i64 %125, %xor245, !dbg !3133
    #dbg_value(i64 %xor269, !2952, !DIExpression(), !2860)
  %126 = shl i64 %xor237, 1, !dbg !3134
  %127 = lshr i64 %xor237, 63, !dbg !3134
  %128 = or i64 %126, %127, !dbg !3134
  %xor273 = xor i64 %128, %xor249, !dbg !3135
    #dbg_value(i64 %xor273, !2955, !DIExpression(), !2860)
  %xor274 = xor i64 %xor81, %xor257, !dbg !3136
    #dbg_value(i64 %xor274, !2967, !DIExpression(), !2860)
    #dbg_value(i64 %xor274, !2920, !DIExpression(), !2860)
  %xor275 = xor i64 %xor261, %xor119, !dbg !3137
    #dbg_value(i64 %xor275, !3003, !DIExpression(), !2860)
  %129 = shl i64 %xor275, 44, !dbg !3138
  %130 = lshr i64 %xor275, 20, !dbg !3138
  %131 = or i64 %129, %130, !dbg !3138
    #dbg_value(i64 %131, !2925, !DIExpression(), !2860)
  %xor279 = xor i64 %xor265, %xor157, !dbg !3139
    #dbg_value(i64 %xor279, !3037, !DIExpression(), !2860)
  %132 = shl i64 %xor279, 43, !dbg !3140
  %133 = lshr i64 %xor279, 21, !dbg !3140
  %134 = or i64 %132, %133, !dbg !3140
    #dbg_value(i64 %134, !2930, !DIExpression(), !2860)
  %xor283 = xor i64 %xor269, %xor195, !dbg !3141
    #dbg_value(i64 %xor283, !3071, !DIExpression(), !2860)
  %135 = shl i64 %xor283, 21, !dbg !3142
  %136 = lshr i64 %xor283, 43, !dbg !3142
  %137 = or i64 %135, %136, !dbg !3142
    #dbg_value(i64 %137, !2935, !DIExpression(), !2860)
  %xor287 = xor i64 %xor273, %xor233, !dbg !3143
    #dbg_value(i64 %xor287, !3105, !DIExpression(), !2860)
  %138 = shl i64 %xor287, 14, !dbg !3144
  %139 = lshr i64 %xor287, 50, !dbg !3144
  %140 = or i64 %138, %139, !dbg !3144
    #dbg_value(i64 %140, !2940, !DIExpression(), !2860)
  %not291 = xor i64 %131, -1, !dbg !3145
  %and292 = and i64 %134, %not291, !dbg !3146
    #dbg_value(!DIArgList(i64 %xor274, i64 %and292), !2862, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !2860)
  %add = or disjoint i32 %round.0473, 1, !dbg !3147
  %arrayidx294 = getelementptr inbounds nuw [24 x i64], ptr @pqcrystals_dilithium_fips202_ref_KeccakF_RoundConstants, i32 0, i32 %add, !dbg !3148
  %141 = load i64, ptr %arrayidx294, align 8, !dbg !3148
  %142 = xor i64 %141, %and292, !dbg !3149
  %xor295 = xor i64 %142, %xor274, !dbg !3149
    #dbg_value(i64 %xor295, !2862, !DIExpression(), !2860)
  %not296 = xor i64 %134, -1, !dbg !3150
  %and297 = and i64 %137, %not296, !dbg !3151
  %xor298 = xor i64 %131, %and297, !dbg !3152
    #dbg_value(i64 %xor298, !2864, !DIExpression(), !2860)
  %not299 = xor i64 %137, -1, !dbg !3153
  %and300 = and i64 %140, %not299, !dbg !3154
  %xor301 = xor i64 %and300, %134, !dbg !3155
    #dbg_value(i64 %xor301, !2866, !DIExpression(), !2860)
  %not302 = xor i64 %140, -1, !dbg !3156
  %and303 = and i64 %xor274, %not302, !dbg !3157
  %xor304 = xor i64 %and303, %137, !dbg !3158
    #dbg_value(i64 %xor304, !2868, !DIExpression(), !2860)
  %not305 = xor i64 %xor274, -1, !dbg !3159
  %and306 = and i64 %131, %not305, !dbg !3160
  %xor307 = xor i64 %140, %and306, !dbg !3161
    #dbg_value(i64 %xor307, !2870, !DIExpression(), !2860)
  %xor308 = xor i64 %xor269, %xor90, !dbg !3162
    #dbg_value(i64 %xor308, !2981, !DIExpression(), !2860)
  %143 = shl i64 %xor308, 28, !dbg !3163
  %144 = lshr i64 %xor308, 36, !dbg !3163
  %145 = or i64 %143, %144, !dbg !3163
    #dbg_value(i64 %145, !2920, !DIExpression(), !2860)
  %xor312 = xor i64 %xor273, %xor128, !dbg !3164
    #dbg_value(i64 %xor312, !3015, !DIExpression(), !2860)
  %146 = shl i64 %xor312, 20, !dbg !3165
  %147 = lshr i64 %xor312, 44, !dbg !3165
  %148 = or i64 %146, %147, !dbg !3165
    #dbg_value(i64 %148, !2925, !DIExpression(), !2860)
  %xor316 = xor i64 %xor257, %xor151, !dbg !3166
    #dbg_value(i64 %xor316, !3029, !DIExpression(), !2860)
  %149 = shl i64 %xor316, 3, !dbg !3167
  %150 = lshr i64 %xor316, 61, !dbg !3167
  %151 = or i64 %149, %150, !dbg !3167
    #dbg_value(i64 %151, !2930, !DIExpression(), !2860)
  %xor320 = xor i64 %xor261, %xor189, !dbg !3168
    #dbg_value(i64 %xor320, !3063, !DIExpression(), !2860)
  %152 = shl i64 %xor320, 45, !dbg !3169
  %153 = lshr i64 %xor320, 19, !dbg !3169
  %154 = or i64 %152, %153, !dbg !3169
    #dbg_value(i64 %154, !2935, !DIExpression(), !2860)
  %xor324 = xor i64 %xor265, %xor227, !dbg !3170
    #dbg_value(i64 %xor324, !3097, !DIExpression(), !2860)
  %155 = shl i64 %xor324, 61, !dbg !3171
  %156 = lshr i64 %xor324, 3, !dbg !3171
  %157 = or i64 %155, %156, !dbg !3171
    #dbg_value(i64 %157, !2940, !DIExpression(), !2860)
  %not328 = xor i64 %148, -1, !dbg !3172
  %and329 = and i64 %151, %not328, !dbg !3173
  %xor330 = xor i64 %and329, %145, !dbg !3174
    #dbg_value(i64 %xor330, !2872, !DIExpression(), !2860)
  %not331 = xor i64 %151, -1, !dbg !3175
  %and332 = and i64 %154, %not331, !dbg !3176
  %xor333 = xor i64 %148, %and332, !dbg !3177
    #dbg_value(i64 %xor333, !2874, !DIExpression(), !2860)
  %not334 = xor i64 %154, -1, !dbg !3178
  %and335 = and i64 %157, %not334, !dbg !3179
  %xor336 = xor i64 %and335, %151, !dbg !3180
    #dbg_value(i64 %xor336, !2876, !DIExpression(), !2860)
  %not337 = xor i64 %157, -1, !dbg !3181
  %and338 = and i64 %145, %not337, !dbg !3182
  %xor339 = xor i64 %154, %and338, !dbg !3183
    #dbg_value(i64 %xor339, !2878, !DIExpression(), !2860)
  %not340 = xor i64 %145, -1, !dbg !3184
  %and341 = and i64 %148, %not340, !dbg !3185
  %xor342 = xor i64 %and341, %157, !dbg !3186
    #dbg_value(i64 %xor342, !2880, !DIExpression(), !2860)
  %xor343 = xor i64 %xor261, %xor84, !dbg !3187
    #dbg_value(i64 %xor343, !2973, !DIExpression(), !2860)
  %158 = shl i64 %xor343, 1, !dbg !3188
  %159 = lshr i64 %xor343, 63, !dbg !3188
  %160 = or i64 %158, %159, !dbg !3188
    #dbg_value(i64 %160, !2920, !DIExpression(), !2860)
  %xor347 = xor i64 %xor265, %xor122, !dbg !3189
    #dbg_value(i64 %xor347, !3007, !DIExpression(), !2860)
  %161 = shl i64 %xor347, 6, !dbg !3190
  %162 = lshr i64 %xor347, 58, !dbg !3190
  %163 = or i64 %161, %162, !dbg !3190
    #dbg_value(i64 %163, !2925, !DIExpression(), !2860)
  %xor351 = xor i64 %xor269, %xor160, !dbg !3191
    #dbg_value(i64 %xor351, !3041, !DIExpression(), !2860)
  %164 = shl i64 %xor351, 25, !dbg !3192
  %165 = lshr i64 %xor351, 39, !dbg !3192
  %166 = or i64 %164, %165, !dbg !3192
    #dbg_value(i64 %166, !2930, !DIExpression(), !2860)
  %xor355 = xor i64 %xor273, %xor198, !dbg !3193
    #dbg_value(i64 %xor355, !3075, !DIExpression(), !2860)
  %167 = shl i64 %xor355, 8, !dbg !3194
  %168 = lshr i64 %xor355, 56, !dbg !3194
  %169 = or i64 %167, %168, !dbg !3194
    #dbg_value(i64 %169, !2935, !DIExpression(), !2860)
  %xor359 = xor i64 %xor257, %xor221, !dbg !3195
    #dbg_value(i64 %xor359, !3089, !DIExpression(), !2860)
  %170 = shl i64 %xor359, 18, !dbg !3196
  %171 = lshr i64 %xor359, 46, !dbg !3196
  %172 = or i64 %170, %171, !dbg !3196
    #dbg_value(i64 %172, !2940, !DIExpression(), !2860)
  %not363 = xor i64 %163, -1, !dbg !3197
  %and364 = and i64 %166, %not363, !dbg !3198
  %xor365 = xor i64 %160, %and364, !dbg !3199
    #dbg_value(i64 %xor365, !2882, !DIExpression(), !2860)
  %not366 = xor i64 %166, -1, !dbg !3200
  %and367 = and i64 %169, %not366, !dbg !3201
  %xor368 = xor i64 %and367, %163, !dbg !3202
    #dbg_value(i64 %xor368, !2884, !DIExpression(), !2860)
  %not369 = xor i64 %169, -1, !dbg !3203
  %and370 = and i64 %172, %not369, !dbg !3204
  %xor371 = xor i64 %and370, %166, !dbg !3205
    #dbg_value(i64 %xor371, !2886, !DIExpression(), !2860)
  %not372 = xor i64 %172, -1, !dbg !3206
  %and373 = and i64 %160, %not372, !dbg !3207
  %xor374 = xor i64 %169, %and373, !dbg !3208
    #dbg_value(i64 %xor374, !2888, !DIExpression(), !2860)
  %not375 = xor i64 %160, -1, !dbg !3209
  %and376 = and i64 %163, %not375, !dbg !3210
  %xor377 = xor i64 %and376, %172, !dbg !3211
    #dbg_value(i64 %xor377, !2890, !DIExpression(), !2860)
  %xor378 = xor i64 %xor273, %xor93, !dbg !3212
    #dbg_value(i64 %xor378, !2985, !DIExpression(), !2860)
  %173 = shl i64 %xor378, 27, !dbg !3213
  %174 = lshr i64 %xor378, 37, !dbg !3213
  %175 = or i64 %173, %174, !dbg !3213
    #dbg_value(i64 %175, !2920, !DIExpression(), !2860)
  %xor382 = xor i64 %xor257, %xor116, !dbg !3214
    #dbg_value(i64 %xor382, !2999, !DIExpression(), !2860)
  %176 = shl i64 %xor382, 36, !dbg !3215
  %177 = lshr i64 %xor382, 28, !dbg !3215
  %178 = or i64 %176, %177, !dbg !3215
    #dbg_value(i64 %178, !2925, !DIExpression(), !2860)
  %xor386 = xor i64 %xor261, %xor154, !dbg !3216
    #dbg_value(i64 %xor386, !3033, !DIExpression(), !2860)
  %179 = shl i64 %xor386, 10, !dbg !3217
  %180 = lshr i64 %xor386, 54, !dbg !3217
  %181 = or i64 %179, %180, !dbg !3217
    #dbg_value(i64 %181, !2930, !DIExpression(), !2860)
  %xor390 = xor i64 %xor265, %xor192, !dbg !3218
    #dbg_value(i64 %xor390, !3067, !DIExpression(), !2860)
  %182 = shl i64 %xor390, 15, !dbg !3219
  %183 = lshr i64 %xor390, 49, !dbg !3219
  %184 = or i64 %182, %183, !dbg !3219
    #dbg_value(i64 %184, !2935, !DIExpression(), !2860)
  %xor394 = xor i64 %xor269, %xor230, !dbg !3220
    #dbg_value(i64 %xor394, !3101, !DIExpression(), !2860)
  %185 = shl i64 %xor394, 56, !dbg !3221
  %186 = lshr i64 %xor394, 8, !dbg !3221
  %187 = or i64 %185, %186, !dbg !3221
    #dbg_value(i64 %187, !2940, !DIExpression(), !2860)
  %not398 = xor i64 %178, -1, !dbg !3222
  %and399 = and i64 %181, %not398, !dbg !3223
  %xor400 = xor i64 %175, %and399, !dbg !3224
    #dbg_value(i64 %xor400, !2892, !DIExpression(), !2860)
  %not401 = xor i64 %181, -1, !dbg !3225
  %and402 = and i64 %184, %not401, !dbg !3226
  %xor403 = xor i64 %and402, %178, !dbg !3227
    #dbg_value(i64 %xor403, !2894, !DIExpression(), !2860)
  %not404 = xor i64 %184, -1, !dbg !3228
  %and405 = and i64 %187, %not404, !dbg !3229
  %xor406 = xor i64 %181, %and405, !dbg !3230
    #dbg_value(i64 %xor406, !2896, !DIExpression(), !2860)
  %not407 = xor i64 %187, -1, !dbg !3231
  %and408 = and i64 %175, %not407, !dbg !3232
  %xor409 = xor i64 %and408, %184, !dbg !3233
    #dbg_value(i64 %xor409, !2898, !DIExpression(), !2860)
  %not410 = xor i64 %175, -1, !dbg !3234
  %and411 = and i64 %178, %not410, !dbg !3235
  %xor412 = xor i64 %and411, %187, !dbg !3236
    #dbg_value(i64 %xor412, !2900, !DIExpression(), !2860)
  %xor413 = xor i64 %xor265, %xor87, !dbg !3237
    #dbg_value(i64 %xor413, !2977, !DIExpression(), !2860)
  %188 = shl i64 %xor413, 62, !dbg !3238
  %189 = lshr i64 %xor413, 2, !dbg !3238
  %190 = or i64 %188, %189, !dbg !3238
    #dbg_value(i64 %190, !2920, !DIExpression(), !2860)
  %xor417 = xor i64 %xor269, %xor125, !dbg !3239
    #dbg_value(i64 %xor417, !3011, !DIExpression(), !2860)
  %191 = shl i64 %xor417, 55, !dbg !3240
  %192 = lshr i64 %xor417, 9, !dbg !3240
  %193 = or i64 %191, %192, !dbg !3240
    #dbg_value(i64 %193, !2925, !DIExpression(), !2860)
  %xor421 = xor i64 %xor273, %xor163, !dbg !3241
    #dbg_value(i64 %xor421, !3045, !DIExpression(), !2860)
  %194 = shl i64 %xor421, 39, !dbg !3242
  %195 = lshr i64 %xor421, 25, !dbg !3242
  %196 = or i64 %194, %195, !dbg !3242
    #dbg_value(i64 %196, !2930, !DIExpression(), !2860)
  %xor425 = xor i64 %xor257, %xor186, !dbg !3243
    #dbg_value(i64 %xor425, !3059, !DIExpression(), !2860)
  %197 = shl i64 %xor425, 41, !dbg !3244
  %198 = lshr i64 %xor425, 23, !dbg !3244
  %199 = or i64 %197, %198, !dbg !3244
    #dbg_value(i64 %199, !2935, !DIExpression(), !2860)
  %xor429 = xor i64 %xor261, %xor224, !dbg !3245
    #dbg_value(i64 %xor429, !3093, !DIExpression(), !2860)
  %200 = shl i64 %xor429, 2, !dbg !3246
  %201 = lshr i64 %xor429, 62, !dbg !3246
  %202 = or i64 %200, %201, !dbg !3246
    #dbg_value(i64 %202, !2940, !DIExpression(), !2860)
  %not433 = xor i64 %193, -1, !dbg !3247
  %and434 = and i64 %196, %not433, !dbg !3248
  %xor435 = xor i64 %and434, %190, !dbg !3249
    #dbg_value(i64 %xor435, !2902, !DIExpression(), !2860)
  %not436 = xor i64 %196, -1, !dbg !3250
  %and437 = and i64 %199, %not436, !dbg !3251
  %xor438 = xor i64 %and437, %193, !dbg !3252
    #dbg_value(i64 %xor438, !2904, !DIExpression(), !2860)
  %not439 = xor i64 %199, -1, !dbg !3253
  %and440 = and i64 %202, %not439, !dbg !3254
  %xor441 = xor i64 %196, %and440, !dbg !3255
    #dbg_value(i64 %xor441, !2906, !DIExpression(), !2860)
  %not442 = xor i64 %202, -1, !dbg !3256
  %and443 = and i64 %190, %not442, !dbg !3257
  %xor444 = xor i64 %and443, %199, !dbg !3258
    #dbg_value(i64 %xor444, !2908, !DIExpression(), !2860)
  %not445 = xor i64 %190, -1, !dbg !3259
  %and446 = and i64 %193, %not445, !dbg !3260
  %xor447 = xor i64 %202, %and446, !dbg !3261
    #dbg_value(i64 %xor447, !2910, !DIExpression(), !2860)
  %add448 = add nuw nsw i32 %round.0473, 2, !dbg !3262
    #dbg_value(i32 %add448, !2911, !DIExpression(), !2860)
  %cmp = icmp samesign ult i32 %round.0473, 22, !dbg !3263
  br i1 %cmp, label %for.body, label %for.end, !dbg !2912, !llvm.loop !3264

for.end:                                          ; preds = %for.body
  store i64 %xor295, ptr %state, align 8, !dbg !3266
  store i64 %xor298, ptr %arrayidx1, align 8, !dbg !3267
  store i64 %xor301, ptr %arrayidx2, align 8, !dbg !3268
  store i64 %xor304, ptr %arrayidx3, align 8, !dbg !3269
  store i64 %xor307, ptr %arrayidx4, align 8, !dbg !3270
  store i64 %xor330, ptr %arrayidx5, align 8, !dbg !3271
  store i64 %xor333, ptr %arrayidx6, align 8, !dbg !3272
  store i64 %xor336, ptr %arrayidx7, align 8, !dbg !3273
  store i64 %xor339, ptr %arrayidx8, align 8, !dbg !3274
  store i64 %xor342, ptr %arrayidx9, align 8, !dbg !3275
  store i64 %xor365, ptr %arrayidx10, align 8, !dbg !3276
  store i64 %xor368, ptr %arrayidx11, align 8, !dbg !3277
  store i64 %xor371, ptr %arrayidx12, align 8, !dbg !3278
  store i64 %xor374, ptr %arrayidx13, align 8, !dbg !3279
  store i64 %xor377, ptr %arrayidx14, align 8, !dbg !3280
  store i64 %xor400, ptr %arrayidx15, align 8, !dbg !3281
  store i64 %xor403, ptr %arrayidx16, align 8, !dbg !3282
  store i64 %xor406, ptr %arrayidx17, align 8, !dbg !3283
  store i64 %xor409, ptr %arrayidx18, align 8, !dbg !3284
  store i64 %xor412, ptr %arrayidx19, align 8, !dbg !3285
  store i64 %xor435, ptr %arrayidx20, align 8, !dbg !3286
  store i64 %xor438, ptr %arrayidx21, align 8, !dbg !3287
  store i64 %xor441, ptr %arrayidx22, align 8, !dbg !3288
  store i64 %xor444, ptr %arrayidx23, align 8, !dbg !3289
  store i64 %xor447, ptr %arrayidx24, align 8, !dbg !3290
  ret void, !dbg !3291
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_finalize(ptr nocapture noundef %state) local_unnamed_addr #6 !dbg !3292 {
entry:
    #dbg_value(ptr %state, !3293, !DIExpression(), !3294)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3295
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3295
  %conv = trunc i64 %0 to i32, !dbg !3296
    #dbg_value(ptr %state, !435, !DIExpression(), !3297)
    #dbg_value(i32 %conv, !441, !DIExpression(), !3297)
    #dbg_value(i32 168, !442, !DIExpression(), !3297)
    #dbg_value(i8 31, !443, !DIExpression(), !3297)
  %rem.i = shl i32 %conv, 3, !dbg !3299
  %mul.i = and i32 %rem.i, 56, !dbg !3299
  %sh_prom.i = zext nneg i32 %mul.i to i64, !dbg !3300
  %shl.i = shl nuw nsw i64 31, %sh_prom.i, !dbg !3300
  %div3.i = lshr i32 %conv, 3, !dbg !3301
  %arrayidx.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i, !dbg !3302
  %1 = load i64, ptr %arrayidx.i, align 8, !dbg !3303
  %xor.i = xor i64 %shl.i, %1, !dbg !3303
  store i64 %xor.i, ptr %arrayidx.i, align 8, !dbg !3303
  %arrayidx2.i = getelementptr i8, ptr %state, i32 160, !dbg !3304
  %2 = load i64, ptr %arrayidx2.i, align 8, !dbg !3305
  %xor3.i = xor i64 %2, -9223372036854775808, !dbg !3305
  store i64 %xor3.i, ptr %arrayidx2.i, align 8, !dbg !3305
  store i64 168, ptr %arrayidx, align 8, !dbg !3306
  ret void, !dbg !3307
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_squeeze(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !3308 {
entry:
    #dbg_value(ptr %out, !3309, !DIExpression(), !3310)
    #dbg_value(i32 %outlen, !3311, !DIExpression(), !3310)
    #dbg_value(ptr %state, !3312, !DIExpression(), !3310)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3313
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3313
  %conv = trunc i64 %0 to i32, !dbg !3314
  %call = tail call fastcc i32 @keccak_squeeze(ptr noundef %out, i32 noundef %outlen, ptr noundef %state, i32 noundef %conv, i32 noundef 168) #10, !dbg !3315
    #dbg_value(i32 %call, !3316, !DIExpression(), !3310)
  %conv1 = zext i32 %call to i64, !dbg !3317
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !3318
  ret void, !dbg !3319
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @keccak_squeeze(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef %s, i32 noundef %pos, i32 noundef range(i32 136, 169) %r) unnamed_addr #2 !dbg !3320 {
entry:
    #dbg_value(ptr %out, !3323, !DIExpression(), !3324)
    #dbg_value(i32 %outlen, !3325, !DIExpression(), !3324)
    #dbg_value(ptr %s, !3326, !DIExpression(), !3324)
    #dbg_value(i32 %pos, !3327, !DIExpression(), !3324)
    #dbg_value(i32 %r, !3328, !DIExpression(), !3324)
  %tobool.not20 = icmp eq i32 %outlen, 0, !dbg !3329
  br i1 %tobool.not20, label %while.end, label %while.body, !dbg !3329

while.body:                                       ; preds = %entry, %for.end
  %out.addr.023 = phi ptr [ %out.addr.1.lcssa, %for.end ], [ %out, %entry ]
  %pos.addr.022 = phi i32 [ %i.0.lcssa, %for.end ], [ %pos, %entry ]
  %outlen.addr.021 = phi i32 [ %sub3, %for.end ], [ %outlen, %entry ]
    #dbg_value(ptr %out.addr.023, !3323, !DIExpression(), !3324)
    #dbg_value(i32 %pos.addr.022, !3327, !DIExpression(), !3324)
    #dbg_value(i32 %outlen.addr.021, !3325, !DIExpression(), !3324)
  %cmp = icmp eq i32 %pos.addr.022, %r, !dbg !3330
  br i1 %cmp, label %if.then, label %if.end, !dbg !3330

if.then:                                          ; preds = %while.body
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef %s) #10, !dbg !3333
    #dbg_value(i32 0, !3327, !DIExpression(), !3324)
  br label %if.end, !dbg !3335

if.end:                                           ; preds = %if.then, %while.body
  %pos.addr.1 = phi i32 [ 0, %if.then ], [ %pos.addr.022, %while.body ]
    #dbg_value(i32 %pos.addr.1, !3327, !DIExpression(), !3324)
    #dbg_value(i32 %pos.addr.1, !3336, !DIExpression(), !3324)
  %add = add i32 %pos.addr.1, %outlen.addr.021
  %0 = icmp ult i32 %r, %add, !dbg !3337
  %1 = select i1 %0, i32 %r, i32 %add, !dbg !3337
    #dbg_value(ptr %out.addr.023, !3323, !DIExpression(), !3324)
  %or.cond16 = icmp ult i32 %pos.addr.1, %1, !dbg !3339
  br i1 %or.cond16, label %for.body, label %for.end, !dbg !3339

for.body:                                         ; preds = %if.end, %for.body
  %i.018 = phi i32 [ %inc, %for.body ], [ %pos.addr.1, %if.end ]
  %out.addr.117 = phi ptr [ %incdec.ptr, %for.body ], [ %out.addr.023, %if.end ]
    #dbg_value(i32 %i.018, !3336, !DIExpression(), !3324)
    #dbg_value(ptr %out.addr.117, !3323, !DIExpression(), !3324)
  %div15 = lshr i32 %i.018, 3, !dbg !3341
  %arrayidx = getelementptr inbounds nuw i64, ptr %s, i32 %div15, !dbg !3342
  %2 = load i64, ptr %arrayidx, align 8, !dbg !3342
  %rem = shl i32 %i.018, 3, !dbg !3343
  %mul = and i32 %rem, 56, !dbg !3343
  %sh_prom = zext nneg i32 %mul to i64, !dbg !3344
  %shr = lshr i64 %2, %sh_prom, !dbg !3344
  %conv = trunc i64 %shr to i8, !dbg !3342
  %incdec.ptr = getelementptr inbounds nuw i8, ptr %out.addr.117, i32 1, !dbg !3345
    #dbg_value(ptr %incdec.ptr, !3323, !DIExpression(), !3324)
  store i8 %conv, ptr %out.addr.117, align 1, !dbg !3346
  %inc = add nuw nsw i32 %i.018, 1, !dbg !3347
    #dbg_value(i32 %inc, !3336, !DIExpression(), !3324)
  %exitcond.not = icmp eq i32 %inc, %1, !dbg !3339
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !3339, !llvm.loop !3348

for.end:                                          ; preds = %for.body, %if.end
  %out.addr.1.lcssa = phi ptr [ %out.addr.023, %if.end ], [ %incdec.ptr, %for.body ]
  %i.0.lcssa = phi i32 [ %pos.addr.1, %if.end ], [ %1, %for.body ], !dbg !3351
  %sub3 = sub i32 %add, %i.0.lcssa, !dbg !3352
    #dbg_value(ptr %out.addr.1.lcssa, !3323, !DIExpression(), !3324)
    #dbg_value(i32 %i.0.lcssa, !3327, !DIExpression(), !3324)
    #dbg_value(i32 %sub3, !3325, !DIExpression(), !3324)
  %tobool.not = icmp eq i32 %sub3, 0, !dbg !3329
  br i1 %tobool.not, label %while.end, label %while.body, !dbg !3329, !llvm.loop !3353

while.end:                                        ; preds = %for.end, %entry
  %pos.addr.0.lcssa = phi i32 [ %pos, %entry ], [ %i.0.lcssa, %for.end ]
  ret i32 %pos.addr.0.lcssa, !dbg !3355
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_absorb_once(ptr nocapture noundef initializes((0, 200)) %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3356 {
entry:
    #dbg_value(ptr %state, !3357, !DIExpression(), !3358)
    #dbg_value(ptr %in, !3359, !DIExpression(), !3358)
    #dbg_value(i32 %inlen, !3360, !DIExpression(), !3358)
  tail call fastcc void @keccak_absorb_once(ptr noundef %state, i32 noundef 168, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3361
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3362
  store i64 168, ptr %arrayidx, align 8, !dbg !3363
  ret void, !dbg !3364
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc void @keccak_absorb_once(ptr nocapture noundef initializes((0, 200)) %s, i32 noundef range(i32 72, 169) %r, ptr nocapture noundef readonly %in, i32 noundef %inlen, i8 noundef zeroext range(i8 6, 32) %p) unnamed_addr #2 !dbg !3365 {
entry:
    #dbg_value(ptr %s, !3368, !DIExpression(), !3369)
    #dbg_value(i32 %r, !3370, !DIExpression(), !3369)
    #dbg_value(ptr %in, !3371, !DIExpression(), !3369)
    #dbg_value(i32 %inlen, !3372, !DIExpression(), !3369)
    #dbg_value(i8 %p, !3373, !DIExpression(), !3369)
    #dbg_value(i32 0, !3374, !DIExpression(), !3369)
  store i64 0, ptr %s, align 8, !dbg !3375
    #dbg_value(i32 1, !3374, !DIExpression(), !3369)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !3378
  store i64 0, ptr %arrayidx.1, align 8, !dbg !3375
    #dbg_value(i32 2, !3374, !DIExpression(), !3369)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !3378
  store i64 0, ptr %arrayidx.2, align 8, !dbg !3375
    #dbg_value(i32 3, !3374, !DIExpression(), !3369)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !3378
  store i64 0, ptr %arrayidx.3, align 8, !dbg !3375
    #dbg_value(i32 4, !3374, !DIExpression(), !3369)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %s, i32 32, !dbg !3378
  store i64 0, ptr %arrayidx.4, align 8, !dbg !3375
    #dbg_value(i32 5, !3374, !DIExpression(), !3369)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %s, i32 40, !dbg !3378
  store i64 0, ptr %arrayidx.5, align 8, !dbg !3375
    #dbg_value(i32 6, !3374, !DIExpression(), !3369)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %s, i32 48, !dbg !3378
  store i64 0, ptr %arrayidx.6, align 8, !dbg !3375
    #dbg_value(i32 7, !3374, !DIExpression(), !3369)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %s, i32 56, !dbg !3378
  store i64 0, ptr %arrayidx.7, align 8, !dbg !3375
    #dbg_value(i32 8, !3374, !DIExpression(), !3369)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %s, i32 64, !dbg !3378
  store i64 0, ptr %arrayidx.8, align 8, !dbg !3375
    #dbg_value(i32 9, !3374, !DIExpression(), !3369)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %s, i32 72, !dbg !3378
  store i64 0, ptr %arrayidx.9, align 8, !dbg !3375
    #dbg_value(i32 10, !3374, !DIExpression(), !3369)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %s, i32 80, !dbg !3378
  store i64 0, ptr %arrayidx.10, align 8, !dbg !3375
    #dbg_value(i32 11, !3374, !DIExpression(), !3369)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %s, i32 88, !dbg !3378
  store i64 0, ptr %arrayidx.11, align 8, !dbg !3375
    #dbg_value(i32 12, !3374, !DIExpression(), !3369)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %s, i32 96, !dbg !3378
  store i64 0, ptr %arrayidx.12, align 8, !dbg !3375
    #dbg_value(i32 13, !3374, !DIExpression(), !3369)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %s, i32 104, !dbg !3378
  store i64 0, ptr %arrayidx.13, align 8, !dbg !3375
    #dbg_value(i32 14, !3374, !DIExpression(), !3369)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %s, i32 112, !dbg !3378
  store i64 0, ptr %arrayidx.14, align 8, !dbg !3375
    #dbg_value(i32 15, !3374, !DIExpression(), !3369)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %s, i32 120, !dbg !3378
  store i64 0, ptr %arrayidx.15, align 8, !dbg !3375
    #dbg_value(i32 16, !3374, !DIExpression(), !3369)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %s, i32 128, !dbg !3378
  store i64 0, ptr %arrayidx.16, align 8, !dbg !3375
    #dbg_value(i32 17, !3374, !DIExpression(), !3369)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %s, i32 136, !dbg !3378
  store i64 0, ptr %arrayidx.17, align 8, !dbg !3375
    #dbg_value(i32 18, !3374, !DIExpression(), !3369)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %s, i32 144, !dbg !3378
  store i64 0, ptr %arrayidx.18, align 8, !dbg !3375
    #dbg_value(i32 19, !3374, !DIExpression(), !3369)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %s, i32 152, !dbg !3378
  store i64 0, ptr %arrayidx.19, align 8, !dbg !3375
    #dbg_value(i32 20, !3374, !DIExpression(), !3369)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %s, i32 160, !dbg !3378
  store i64 0, ptr %arrayidx.20, align 8, !dbg !3375
    #dbg_value(i32 21, !3374, !DIExpression(), !3369)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %s, i32 168, !dbg !3378
  store i64 0, ptr %arrayidx.21, align 8, !dbg !3375
    #dbg_value(i32 22, !3374, !DIExpression(), !3369)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %s, i32 176, !dbg !3378
  store i64 0, ptr %arrayidx.22, align 8, !dbg !3375
    #dbg_value(i32 23, !3374, !DIExpression(), !3369)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %s, i32 184, !dbg !3378
  store i64 0, ptr %arrayidx.23, align 8, !dbg !3375
    #dbg_value(i32 24, !3374, !DIExpression(), !3369)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %s, i32 192, !dbg !3378
  store i64 0, ptr %arrayidx.24, align 8, !dbg !3375
    #dbg_value(i32 25, !3374, !DIExpression(), !3369)
  %cmp1.not34 = icmp ult i32 %inlen, %r, !dbg !3379
  br i1 %cmp1.not34, label %for.cond10.preheader, label %for.cond2.preheader.lr.ph, !dbg !3380

for.cond2.preheader.lr.ph:                        ; preds = %entry
  %div30 = lshr i32 %r, 3
  br label %for.body4.preheader, !dbg !3380

for.body4.preheader:                              ; preds = %for.end8, %for.cond2.preheader.lr.ph
  %in.addr.036 = phi ptr [ %in, %for.cond2.preheader.lr.ph ], [ %add.ptr9, %for.end8 ]
  %inlen.addr.035 = phi i32 [ %inlen, %for.cond2.preheader.lr.ph ], [ %sub, %for.end8 ]
    #dbg_value(ptr %in.addr.036, !3371, !DIExpression(), !3369)
    #dbg_value(i32 %inlen.addr.035, !3372, !DIExpression(), !3369)
    #dbg_value(i32 0, !3374, !DIExpression(), !3369)
  br label %for.body4, !dbg !3381

for.cond10.preheader:                             ; preds = %for.end8, %entry
  %inlen.addr.0.lcssa = phi i32 [ %inlen, %entry ], [ %sub, %for.end8 ]
  %in.addr.0.lcssa = phi ptr [ %in, %entry ], [ %add.ptr9, %for.end8 ]
    #dbg_value(i32 0, !3374, !DIExpression(), !3369)
  %cmp1138.not = icmp eq i32 %inlen.addr.0.lcssa, 0, !dbg !3384
  br i1 %cmp1138.not, label %for.end20, label %for.body12, !dbg !3387

for.body4:                                        ; preds = %for.body4.preheader, %for.body4
  %i.133 = phi i32 [ %inc7, %for.body4 ], [ 0, %for.body4.preheader ]
    #dbg_value(i32 %i.133, !3374, !DIExpression(), !3369)
  %mul = shl nuw nsw i32 %i.133, 3, !dbg !3388
  %add.ptr = getelementptr inbounds nuw i8, ptr %in.addr.036, i32 %mul, !dbg !3390
    #dbg_value(ptr %add.ptr, !3391, !DIExpression(), !3395)
    #dbg_value(i64 0, !3397, !DIExpression(), !3395)
    #dbg_value(i32 0, !3398, !DIExpression(), !3395)
  %0 = load i8, ptr %add.ptr, align 1, !dbg !3399
  %conv.i = zext i8 %0 to i64, !dbg !3402
    #dbg_value(i64 %conv.i, !3397, !DIExpression(), !3395)
    #dbg_value(i32 1, !3398, !DIExpression(), !3395)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 1, !dbg !3399
  %1 = load i8, ptr %arrayidx.1.i, align 1, !dbg !3399
  %conv.1.i = zext i8 %1 to i64, !dbg !3402
  %shl.1.i = shl nuw nsw i64 %conv.1.i, 8, !dbg !3403
  %or.1.i = or disjoint i64 %shl.1.i, %conv.i, !dbg !3404
    #dbg_value(i64 %or.1.i, !3397, !DIExpression(), !3395)
    #dbg_value(i32 2, !3398, !DIExpression(), !3395)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 2, !dbg !3399
  %2 = load i8, ptr %arrayidx.2.i, align 1, !dbg !3399
  %conv.2.i = zext i8 %2 to i64, !dbg !3402
  %shl.2.i = shl nuw nsw i64 %conv.2.i, 16, !dbg !3403
  %or.2.i = or disjoint i64 %or.1.i, %shl.2.i, !dbg !3404
    #dbg_value(i64 %or.2.i, !3397, !DIExpression(), !3395)
    #dbg_value(i32 3, !3398, !DIExpression(), !3395)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 3, !dbg !3399
  %3 = load i8, ptr %arrayidx.3.i, align 1, !dbg !3399
  %conv.3.i = zext i8 %3 to i64, !dbg !3402
  %shl.3.i = shl nuw nsw i64 %conv.3.i, 24, !dbg !3403
  %or.3.i = or disjoint i64 %or.2.i, %shl.3.i, !dbg !3404
    #dbg_value(i64 %or.3.i, !3397, !DIExpression(), !3395)
    #dbg_value(i32 4, !3398, !DIExpression(), !3395)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 4, !dbg !3399
  %4 = load i8, ptr %arrayidx.4.i, align 1, !dbg !3399
  %conv.4.i = zext i8 %4 to i64, !dbg !3402
  %shl.4.i = shl nuw nsw i64 %conv.4.i, 32, !dbg !3403
  %or.4.i = or disjoint i64 %or.3.i, %shl.4.i, !dbg !3404
    #dbg_value(i64 %or.4.i, !3397, !DIExpression(), !3395)
    #dbg_value(i32 5, !3398, !DIExpression(), !3395)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 5, !dbg !3399
  %5 = load i8, ptr %arrayidx.5.i, align 1, !dbg !3399
  %conv.5.i = zext i8 %5 to i64, !dbg !3402
  %shl.5.i = shl nuw nsw i64 %conv.5.i, 40, !dbg !3403
  %or.5.i = or i64 %or.4.i, %shl.5.i, !dbg !3404
    #dbg_value(i64 %or.5.i, !3397, !DIExpression(), !3395)
    #dbg_value(i32 6, !3398, !DIExpression(), !3395)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 6, !dbg !3399
  %6 = load i8, ptr %arrayidx.6.i, align 1, !dbg !3399
  %conv.6.i = zext i8 %6 to i64, !dbg !3402
  %shl.6.i = shl nuw nsw i64 %conv.6.i, 48, !dbg !3403
  %or.6.i = or i64 %or.5.i, %shl.6.i, !dbg !3404
    #dbg_value(i64 %or.6.i, !3397, !DIExpression(), !3395)
    #dbg_value(i32 7, !3398, !DIExpression(), !3395)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 7, !dbg !3399
  %7 = load i8, ptr %arrayidx.7.i, align 1, !dbg !3399
  %conv.7.i = zext i8 %7 to i64, !dbg !3402
  %shl.7.i = shl nuw i64 %conv.7.i, 56, !dbg !3403
  %or.7.i = or i64 %or.6.i, %shl.7.i, !dbg !3404
    #dbg_value(i64 %or.7.i, !3397, !DIExpression(), !3395)
    #dbg_value(i32 8, !3398, !DIExpression(), !3395)
  %arrayidx5 = getelementptr inbounds nuw i64, ptr %s, i32 %i.133, !dbg !3405
  %8 = load i64, ptr %arrayidx5, align 8, !dbg !3406
  %xor = xor i64 %or.7.i, %8, !dbg !3406
  store i64 %xor, ptr %arrayidx5, align 8, !dbg !3406
  %inc7 = add nuw nsw i32 %i.133, 1, !dbg !3407
    #dbg_value(i32 %inc7, !3374, !DIExpression(), !3369)
  %exitcond.not = icmp eq i32 %inc7, %div30, !dbg !3408
  br i1 %exitcond.not, label %for.end8, label %for.body4, !dbg !3381, !llvm.loop !3409

for.end8:                                         ; preds = %for.body4
  %add.ptr9 = getelementptr inbounds nuw i8, ptr %in.addr.036, i32 %r, !dbg !3411
    #dbg_value(ptr %add.ptr9, !3371, !DIExpression(), !3369)
  %sub = sub i32 %inlen.addr.035, %r, !dbg !3412
    #dbg_value(i32 %sub, !3372, !DIExpression(), !3369)
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef nonnull %s) #10, !dbg !3413
  %cmp1.not = icmp ult i32 %sub, %r, !dbg !3379
  br i1 %cmp1.not, label %for.cond10.preheader, label %for.body4.preheader, !dbg !3380, !llvm.loop !3414

for.body12:                                       ; preds = %for.cond10.preheader, %for.body12
  %i.239 = phi i32 [ %inc19, %for.body12 ], [ 0, %for.cond10.preheader ]
    #dbg_value(i32 %i.239, !3374, !DIExpression(), !3369)
  %arrayidx13 = getelementptr inbounds nuw i8, ptr %in.addr.0.lcssa, i32 %i.239, !dbg !3416
  %9 = load i8, ptr %arrayidx13, align 1, !dbg !3416
  %conv = zext i8 %9 to i64, !dbg !3417
  %rem = shl i32 %i.239, 3, !dbg !3418
  %mul14 = and i32 %rem, 56, !dbg !3418
  %sh_prom = zext nneg i32 %mul14 to i64, !dbg !3419
  %shl = shl nuw i64 %conv, %sh_prom, !dbg !3419
  %div1529 = lshr i32 %i.239, 3, !dbg !3420
  %arrayidx16 = getelementptr inbounds nuw i64, ptr %s, i32 %div1529, !dbg !3421
  %10 = load i64, ptr %arrayidx16, align 8, !dbg !3422
  %xor17 = xor i64 %shl, %10, !dbg !3422
  store i64 %xor17, ptr %arrayidx16, align 8, !dbg !3422
  %inc19 = add nuw nsw i32 %i.239, 1, !dbg !3423
    #dbg_value(i32 %inc19, !3374, !DIExpression(), !3369)
  %exitcond41.not = icmp eq i32 %inc19, %inlen.addr.0.lcssa, !dbg !3384
  br i1 %exitcond41.not, label %for.end20, label %for.body12, !dbg !3387, !llvm.loop !3424

for.end20:                                        ; preds = %for.body12, %for.cond10.preheader
  %conv21 = zext nneg i8 %p to i64, !dbg !3426
  %rem22 = shl i32 %inlen.addr.0.lcssa, 3, !dbg !3427
  %mul23 = and i32 %rem22, 56, !dbg !3427
  %sh_prom24 = zext nneg i32 %mul23 to i64, !dbg !3428
  %shl25 = shl nuw nsw i64 %conv21, %sh_prom24, !dbg !3428
  %div2627 = lshr i32 %inlen.addr.0.lcssa, 3, !dbg !3429
  %arrayidx27 = getelementptr inbounds nuw i64, ptr %s, i32 %div2627, !dbg !3430
  %11 = load i64, ptr %arrayidx27, align 8, !dbg !3431
  %xor28 = xor i64 %11, %shl25, !dbg !3431
  store i64 %xor28, ptr %arrayidx27, align 8, !dbg !3431
  %sub29 = add nsw i32 %r, -1, !dbg !3432
  %div3028 = lshr i32 %sub29, 3, !dbg !3433
  %arrayidx31 = getelementptr inbounds nuw i64, ptr %s, i32 %div3028, !dbg !3434
  %12 = load i64, ptr %arrayidx31, align 8, !dbg !3435
  %xor32 = xor i64 %12, -9223372036854775808, !dbg !3435
  store i64 %xor32, ptr %arrayidx31, align 8, !dbg !3435
  ret void, !dbg !3436
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_squeezeblocks(ptr nocapture noundef writeonly %out, i32 noundef %nblocks, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !1735 {
entry:
    #dbg_value(ptr %out, !1734, !DIExpression(), !3437)
    #dbg_value(i32 %nblocks, !1738, !DIExpression(), !3437)
    #dbg_value(ptr %state, !1739, !DIExpression(), !3437)
  tail call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %nblocks, ptr noundef %state, i32 noundef 168) #10, !dbg !3438
  ret void, !dbg !3439
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc void @keccak_squeezeblocks(ptr nocapture noundef writeonly %out, i32 noundef %nblocks, ptr nocapture noundef %s, i32 noundef range(i32 136, 169) %r) unnamed_addr #2 !dbg !3440 {
entry:
    #dbg_value(ptr %out, !3443, !DIExpression(), !3444)
    #dbg_value(i32 %nblocks, !3445, !DIExpression(), !3444)
    #dbg_value(ptr %s, !3446, !DIExpression(), !3444)
    #dbg_value(i32 %r, !3447, !DIExpression(), !3444)
  %tobool.not10 = icmp eq i32 %nblocks, 0, !dbg !3448
  br i1 %tobool.not10, label %while.end, label %while.body.lr.ph, !dbg !3448

while.body.lr.ph:                                 ; preds = %entry
  %div8 = lshr i32 %r, 3
  br label %while.body, !dbg !3448

while.body:                                       ; preds = %while.body.lr.ph, %for.end
  %out.addr.012 = phi ptr [ %out, %while.body.lr.ph ], [ %add.ptr1, %for.end ]
  %nblocks.addr.011 = phi i32 [ %nblocks, %while.body.lr.ph ], [ %sub, %for.end ]
    #dbg_value(ptr %out.addr.012, !3443, !DIExpression(), !3444)
    #dbg_value(i32 %nblocks.addr.011, !3445, !DIExpression(), !3444)
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef %s) #10, !dbg !3449
    #dbg_value(i32 0, !3451, !DIExpression(), !3444)
  br label %for.body, !dbg !3452

for.body:                                         ; preds = %while.body, %for.body
  %i.09 = phi i32 [ 0, %while.body ], [ %inc, %for.body ]
    #dbg_value(i32 %i.09, !3451, !DIExpression(), !3444)
  %mul = shl nuw nsw i32 %i.09, 3, !dbg !3454
  %add.ptr = getelementptr inbounds nuw i8, ptr %out.addr.012, i32 %mul, !dbg !3456
  %arrayidx = getelementptr inbounds nuw i64, ptr %s, i32 %i.09, !dbg !3457
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3457
  tail call fastcc void @store64(ptr noundef %add.ptr, i64 noundef %0) #10, !dbg !3458
  %inc = add nuw nsw i32 %i.09, 1, !dbg !3459
    #dbg_value(i32 %inc, !3451, !DIExpression(), !3444)
  %exitcond.not = icmp eq i32 %inc, %div8, !dbg !3460
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !3452, !llvm.loop !3461

for.end:                                          ; preds = %for.body
  %add.ptr1 = getelementptr inbounds nuw i8, ptr %out.addr.012, i32 %r, !dbg !3463
    #dbg_value(ptr %add.ptr1, !3443, !DIExpression(), !3444)
  %sub = add i32 %nblocks.addr.011, -1, !dbg !3464
    #dbg_value(i32 %sub, !3445, !DIExpression(), !3444)
  %tobool.not = icmp eq i32 %sub, 0, !dbg !3448
  br i1 %tobool.not, label %while.end, label %while.body, !dbg !3448, !llvm.loop !3465

while.end:                                        ; preds = %for.end, %entry
  ret void, !dbg !3467
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define internal fastcc void @store64(ptr nocapture noundef writeonly initializes((0, 8)) %x, i64 noundef %u) unnamed_addr #5 !dbg !3468 {
entry:
    #dbg_value(ptr %x, !3471, !DIExpression(), !3472)
    #dbg_value(i64 %u, !3473, !DIExpression(), !3472)
    #dbg_value(i32 0, !3474, !DIExpression(), !3472)
    #dbg_value(i32 0, !3474, !DIExpression(), !3472)
  %conv = trunc i64 %u to i8, !dbg !3475
  store i8 %conv, ptr %x, align 1, !dbg !3478
    #dbg_value(i32 1, !3474, !DIExpression(), !3472)
  %shr.1 = lshr i64 %u, 8, !dbg !3479
  %conv.1 = trunc i64 %shr.1 to i8, !dbg !3475
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %x, i32 1, !dbg !3480
  store i8 %conv.1, ptr %arrayidx.1, align 1, !dbg !3478
    #dbg_value(i32 2, !3474, !DIExpression(), !3472)
  %shr.2 = lshr i64 %u, 16, !dbg !3479
  %conv.2 = trunc i64 %shr.2 to i8, !dbg !3475
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %x, i32 2, !dbg !3480
  store i8 %conv.2, ptr %arrayidx.2, align 1, !dbg !3478
    #dbg_value(i32 3, !3474, !DIExpression(), !3472)
  %shr.3 = lshr i64 %u, 24, !dbg !3479
  %conv.3 = trunc i64 %shr.3 to i8, !dbg !3475
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %x, i32 3, !dbg !3480
  store i8 %conv.3, ptr %arrayidx.3, align 1, !dbg !3478
    #dbg_value(i32 4, !3474, !DIExpression(), !3472)
  %shr.4 = lshr i64 %u, 32, !dbg !3479
  %conv.4 = trunc i64 %shr.4 to i8, !dbg !3475
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %x, i32 4, !dbg !3480
  store i8 %conv.4, ptr %arrayidx.4, align 1, !dbg !3478
    #dbg_value(i32 5, !3474, !DIExpression(), !3472)
  %shr.5 = lshr i64 %u, 40, !dbg !3479
  %conv.5 = trunc i64 %shr.5 to i8, !dbg !3475
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %x, i32 5, !dbg !3480
  store i8 %conv.5, ptr %arrayidx.5, align 1, !dbg !3478
    #dbg_value(i32 6, !3474, !DIExpression(), !3472)
  %shr.6 = lshr i64 %u, 48, !dbg !3479
  %conv.6 = trunc i64 %shr.6 to i8, !dbg !3475
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %x, i32 6, !dbg !3480
  store i8 %conv.6, ptr %arrayidx.6, align 1, !dbg !3478
    #dbg_value(i32 7, !3474, !DIExpression(), !3472)
  %shr.7 = lshr i64 %u, 56, !dbg !3479
  %conv.7 = trunc nuw i64 %shr.7 to i8, !dbg !3475
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %x, i32 7, !dbg !3480
  store i8 %conv.7, ptr %arrayidx.7, align 1, !dbg !3478
    #dbg_value(i32 8, !3474, !DIExpression(), !3472)
  ret void, !dbg !3481
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_init(ptr nocapture noundef writeonly initializes((0, 208)) %state) local_unnamed_addr #5 !dbg !389 {
entry:
    #dbg_value(ptr %state, !388, !DIExpression(), !3482)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !3483
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3484
  store i64 0, ptr %arrayidx, align 8, !dbg !3485
  ret void, !dbg !3486
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_absorb(ptr nocapture noundef %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !410 {
entry:
    #dbg_value(ptr %state, !409, !DIExpression(), !3487)
    #dbg_value(ptr %in, !415, !DIExpression(), !3487)
    #dbg_value(i32 %inlen, !416, !DIExpression(), !3487)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3488
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3488
  %conv = trunc i64 %0 to i32, !dbg !3489
  %call = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %conv, i32 noundef 136, ptr noundef %in, i32 noundef %inlen) #10, !dbg !3490
    #dbg_value(i32 %call, !418, !DIExpression(), !3487)
  %conv1 = zext i32 %call to i64, !dbg !3491
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !3492
  ret void, !dbg !3493
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_finalize(ptr nocapture noundef %state) local_unnamed_addr #6 !dbg !432 {
entry:
    #dbg_value(ptr %state, !431, !DIExpression(), !3494)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3495
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3495
  %conv = trunc i64 %0 to i32, !dbg !3496
    #dbg_value(ptr %state, !435, !DIExpression(), !3497)
    #dbg_value(i32 %conv, !441, !DIExpression(), !3497)
    #dbg_value(i32 136, !442, !DIExpression(), !3497)
    #dbg_value(i8 31, !443, !DIExpression(), !3497)
  %rem.i = shl i32 %conv, 3, !dbg !3499
  %mul.i = and i32 %rem.i, 56, !dbg !3499
  %sh_prom.i = zext nneg i32 %mul.i to i64, !dbg !3500
  %shl.i = shl nuw nsw i64 31, %sh_prom.i, !dbg !3500
  %div3.i = lshr i32 %conv, 3, !dbg !3501
  %arrayidx.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i, !dbg !3502
  %1 = load i64, ptr %arrayidx.i, align 8, !dbg !3503
  %xor.i = xor i64 %shl.i, %1, !dbg !3503
  store i64 %xor.i, ptr %arrayidx.i, align 8, !dbg !3503
  %arrayidx2.i = getelementptr i8, ptr %state, i32 128, !dbg !3504
  %2 = load i64, ptr %arrayidx2.i, align 8, !dbg !3505
  %xor3.i = xor i64 %2, -9223372036854775808, !dbg !3505
  store i64 %xor3.i, ptr %arrayidx2.i, align 8, !dbg !3505
  store i64 136, ptr %arrayidx, align 8, !dbg !3506
  ret void, !dbg !3507
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_squeeze(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !452 {
entry:
    #dbg_value(ptr %out, !451, !DIExpression(), !3508)
    #dbg_value(i32 %outlen, !457, !DIExpression(), !3508)
    #dbg_value(ptr %state, !458, !DIExpression(), !3508)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3509
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3509
  %conv = trunc i64 %0 to i32, !dbg !3510
  %call = tail call fastcc i32 @keccak_squeeze(ptr noundef %out, i32 noundef %outlen, ptr noundef %state, i32 noundef %conv, i32 noundef 136) #10, !dbg !3511
    #dbg_value(i32 %call, !460, !DIExpression(), !3508)
  %conv1 = zext i32 %call to i64, !dbg !3512
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !3513
  ret void, !dbg !3514
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_absorb_once(ptr nocapture noundef initializes((0, 200)) %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3515 {
entry:
    #dbg_value(ptr %state, !3516, !DIExpression(), !3517)
    #dbg_value(ptr %in, !3518, !DIExpression(), !3517)
    #dbg_value(i32 %inlen, !3519, !DIExpression(), !3517)
  tail call fastcc void @keccak_absorb_once(ptr noundef %state, i32 noundef 136, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3520
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3521
  store i64 136, ptr %arrayidx, align 8, !dbg !3522
  ret void, !dbg !3523
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_squeezeblocks(ptr nocapture noundef writeonly %out, i32 noundef %nblocks, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !1820 {
entry:
    #dbg_value(ptr %out, !1819, !DIExpression(), !3524)
    #dbg_value(i32 %nblocks, !1823, !DIExpression(), !3524)
    #dbg_value(ptr %state, !1824, !DIExpression(), !3524)
  tail call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %nblocks, ptr noundef %state, i32 noundef 136) #10, !dbg !3525
  ret void, !dbg !3526
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3527 {
entry:
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %out, !3530, !DIExpression(), !3531)
    #dbg_value(i32 %outlen, !3532, !DIExpression(), !3531)
    #dbg_value(ptr %in, !3533, !DIExpression(), !3531)
    #dbg_value(i32 %inlen, !3534, !DIExpression(), !3531)
    #dbg_declare(ptr %state, !3535, !DIExpression(), !3536)
    #dbg_value(ptr %state, !3357, !DIExpression(), !3537)
    #dbg_value(ptr %in, !3359, !DIExpression(), !3537)
    #dbg_value(i32 %inlen, !3360, !DIExpression(), !3537)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %state, i32 noundef 168, ptr noundef readonly %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3539
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3540
  store i64 168, ptr %arrayidx.i, align 8, !dbg !3541
  %div = udiv i32 %outlen, 168, !dbg !3542
    #dbg_value(i32 %div, !3543, !DIExpression(), !3531)
    #dbg_value(ptr %out, !1734, !DIExpression(), !3544)
    #dbg_value(i32 %div, !1738, !DIExpression(), !3544)
    #dbg_value(ptr %state, !1739, !DIExpression(), !3544)
  call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %div, ptr noundef nonnull %state, i32 noundef 168) #10, !dbg !3546
  %mul = mul nuw i32 %div, 168, !dbg !3547
  %sub = sub i32 %outlen, %mul, !dbg !3548
    #dbg_value(i32 %sub, !3532, !DIExpression(), !3531)
  %add.ptr = getelementptr inbounds nuw i8, ptr %out, i32 %mul, !dbg !3549
    #dbg_value(ptr %add.ptr, !3530, !DIExpression(), !3531)
    #dbg_value(ptr %add.ptr, !3309, !DIExpression(), !3550)
    #dbg_value(i32 %sub, !3311, !DIExpression(), !3550)
    #dbg_value(ptr %state, !3312, !DIExpression(), !3550)
  %0 = load i64, ptr %arrayidx.i, align 8, !dbg !3552
  %conv.i = trunc i64 %0 to i32, !dbg !3553
  %call.i = call fastcc i32 @keccak_squeeze(ptr noundef %add.ptr, i32 noundef %sub, ptr noundef nonnull %state, i32 noundef %conv.i, i32 noundef 168) #10, !dbg !3554
    #dbg_value(i32 %call.i, !3316, !DIExpression(), !3550)
  ret void, !dbg !3555
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3556 {
entry:
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %out, !3557, !DIExpression(), !3558)
    #dbg_value(i32 %outlen, !3559, !DIExpression(), !3558)
    #dbg_value(ptr %in, !3560, !DIExpression(), !3558)
    #dbg_value(i32 %inlen, !3561, !DIExpression(), !3558)
    #dbg_declare(ptr %state, !3562, !DIExpression(), !3563)
    #dbg_value(ptr %state, !3516, !DIExpression(), !3564)
    #dbg_value(ptr %in, !3518, !DIExpression(), !3564)
    #dbg_value(i32 %inlen, !3519, !DIExpression(), !3564)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %state, i32 noundef 136, ptr noundef readonly %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3566
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3567
  store i64 136, ptr %arrayidx.i, align 8, !dbg !3568
  %div = udiv i32 %outlen, 136, !dbg !3569
    #dbg_value(i32 %div, !3570, !DIExpression(), !3558)
    #dbg_value(ptr %out, !1819, !DIExpression(), !3571)
    #dbg_value(i32 %div, !1823, !DIExpression(), !3571)
    #dbg_value(ptr %state, !1824, !DIExpression(), !3571)
  call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %div, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !3573
  %mul = mul nuw i32 %div, 136, !dbg !3574
  %sub = sub i32 %outlen, %mul, !dbg !3575
    #dbg_value(i32 %sub, !3559, !DIExpression(), !3558)
  %add.ptr = getelementptr inbounds nuw i8, ptr %out, i32 %mul, !dbg !3576
    #dbg_value(ptr %add.ptr, !3557, !DIExpression(), !3558)
    #dbg_value(ptr %add.ptr, !451, !DIExpression(), !3577)
    #dbg_value(i32 %sub, !457, !DIExpression(), !3577)
    #dbg_value(ptr %state, !458, !DIExpression(), !3577)
  %0 = load i64, ptr %arrayidx.i, align 8, !dbg !3579
  %conv.i = trunc i64 %0 to i32, !dbg !3580
  %call.i = call fastcc i32 @keccak_squeeze(ptr noundef %add.ptr, i32 noundef %sub, ptr noundef nonnull %state, i32 noundef %conv.i, i32 noundef 136) #10, !dbg !3581
    #dbg_value(i32 %call.i, !460, !DIExpression(), !3577)
  ret void, !dbg !3582
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_sha3_256(ptr nocapture noundef writeonly initializes((0, 32)) %h, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3583 {
entry:
  %s = alloca [25 x i64], align 8
    #dbg_value(ptr %h, !3586, !DIExpression(), !3587)
    #dbg_value(ptr %in, !3588, !DIExpression(), !3587)
    #dbg_value(i32 %inlen, !3589, !DIExpression(), !3587)
    #dbg_declare(ptr %s, !3590, !DIExpression(), !3594)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %s, i32 noundef 136, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 6) #10, !dbg !3595
  call fastcc void @KeccakF1600_StatePermute(ptr noundef nonnull %s) #10, !dbg !3596
    #dbg_value(i32 0, !3597, !DIExpression(), !3587)
    #dbg_value(i32 0, !3597, !DIExpression(), !3587)
  %0 = load i64, ptr %s, align 8, !dbg !3598
  tail call fastcc void @store64(ptr noundef %h, i64 noundef %0) #10, !dbg !3601
    #dbg_value(i32 1, !3597, !DIExpression(), !3587)
  %add.ptr.1 = getelementptr inbounds nuw i8, ptr %h, i32 8, !dbg !3602
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !3598
  %1 = load i64, ptr %arrayidx.1, align 8, !dbg !3598
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.1, i64 noundef %1) #10, !dbg !3601
    #dbg_value(i32 2, !3597, !DIExpression(), !3587)
  %add.ptr.2 = getelementptr inbounds nuw i8, ptr %h, i32 16, !dbg !3602
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !3598
  %2 = load i64, ptr %arrayidx.2, align 8, !dbg !3598
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.2, i64 noundef %2) #10, !dbg !3601
    #dbg_value(i32 3, !3597, !DIExpression(), !3587)
  %add.ptr.3 = getelementptr inbounds nuw i8, ptr %h, i32 24, !dbg !3602
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !3598
  %3 = load i64, ptr %arrayidx.3, align 8, !dbg !3598
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.3, i64 noundef %3) #10, !dbg !3601
    #dbg_value(i32 4, !3597, !DIExpression(), !3587)
  ret void, !dbg !3603
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_sha3_512(ptr nocapture noundef writeonly initializes((0, 64)) %h, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3604 {
entry:
  %s = alloca [25 x i64], align 8
    #dbg_value(ptr %h, !3605, !DIExpression(), !3606)
    #dbg_value(ptr %in, !3607, !DIExpression(), !3606)
    #dbg_value(i32 %inlen, !3608, !DIExpression(), !3606)
    #dbg_declare(ptr %s, !3609, !DIExpression(), !3610)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %s, i32 noundef 72, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 6) #10, !dbg !3611
  call fastcc void @KeccakF1600_StatePermute(ptr noundef nonnull %s) #10, !dbg !3612
    #dbg_value(i32 0, !3613, !DIExpression(), !3606)
    #dbg_value(i32 0, !3613, !DIExpression(), !3606)
  %0 = load i64, ptr %s, align 8, !dbg !3614
  tail call fastcc void @store64(ptr noundef %h, i64 noundef %0) #10, !dbg !3617
    #dbg_value(i32 1, !3613, !DIExpression(), !3606)
  %add.ptr.1 = getelementptr inbounds nuw i8, ptr %h, i32 8, !dbg !3618
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !3614
  %1 = load i64, ptr %arrayidx.1, align 8, !dbg !3614
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.1, i64 noundef %1) #10, !dbg !3617
    #dbg_value(i32 2, !3613, !DIExpression(), !3606)
  %add.ptr.2 = getelementptr inbounds nuw i8, ptr %h, i32 16, !dbg !3618
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !3614
  %2 = load i64, ptr %arrayidx.2, align 8, !dbg !3614
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.2, i64 noundef %2) #10, !dbg !3617
    #dbg_value(i32 3, !3613, !DIExpression(), !3606)
  %add.ptr.3 = getelementptr inbounds nuw i8, ptr %h, i32 24, !dbg !3618
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !3614
  %3 = load i64, ptr %arrayidx.3, align 8, !dbg !3614
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.3, i64 noundef %3) #10, !dbg !3617
    #dbg_value(i32 4, !3613, !DIExpression(), !3606)
  %add.ptr.4 = getelementptr inbounds nuw i8, ptr %h, i32 32, !dbg !3618
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %s, i32 32, !dbg !3614
  %4 = load i64, ptr %arrayidx.4, align 8, !dbg !3614
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.4, i64 noundef %4) #10, !dbg !3617
    #dbg_value(i32 5, !3613, !DIExpression(), !3606)
  %add.ptr.5 = getelementptr inbounds nuw i8, ptr %h, i32 40, !dbg !3618
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %s, i32 40, !dbg !3614
  %5 = load i64, ptr %arrayidx.5, align 8, !dbg !3614
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.5, i64 noundef %5) #10, !dbg !3617
    #dbg_value(i32 6, !3613, !DIExpression(), !3606)
  %add.ptr.6 = getelementptr inbounds nuw i8, ptr %h, i32 48, !dbg !3618
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %s, i32 48, !dbg !3614
  %6 = load i64, ptr %arrayidx.6, align 8, !dbg !3614
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.6, i64 noundef %6) #10, !dbg !3617
    #dbg_value(i32 7, !3613, !DIExpression(), !3606)
  %add.ptr.7 = getelementptr inbounds nuw i8, ptr %h, i32 56, !dbg !3618
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %s, i32 56, !dbg !3614
  %7 = load i64, ptr %arrayidx.7, align 8, !dbg !3614
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.7, i64 noundef %7) #10, !dbg !3617
    #dbg_value(i32 8, !3613, !DIExpression(), !3606)
  ret void, !dbg !3619
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_dilithium_shake128_stream_init(ptr nocapture noundef initializes((0, 208)) %state, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !3620 {
entry:
  %t = alloca [2 x i8], align 1
    #dbg_value(ptr %state, !3624, !DIExpression(), !3625)
    #dbg_value(ptr %seed, !3626, !DIExpression(), !3625)
    #dbg_value(i16 %nonce, !3627, !DIExpression(), !3625)
    #dbg_declare(ptr %t, !3628, !DIExpression(), !3632)
  %conv = trunc i16 %nonce to i8, !dbg !3633
  store i8 %conv, ptr %t, align 1, !dbg !3634
  %0 = lshr i16 %nonce, 8, !dbg !3635
  %conv2 = trunc nuw i16 %0 to i8, !dbg !3636
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %t, i32 1, !dbg !3637
  store i8 %conv2, ptr %arrayidx3, align 1, !dbg !3638
    #dbg_value(ptr %state, !2785, !DIExpression(), !3639)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !3641
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3642
  store i64 0, ptr %arrayidx.i, align 8, !dbg !3643
    #dbg_value(ptr %state, !2796, !DIExpression(), !3644)
    #dbg_value(ptr %seed, !2798, !DIExpression(), !3644)
    #dbg_value(i32 32, !2799, !DIExpression(), !3644)
  %call.i = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef 0, i32 noundef 168, ptr noundef readonly %seed, i32 noundef 32) #10, !dbg !3646
    #dbg_value(i32 %call.i, !2803, !DIExpression(), !3644)
  %conv1.i = zext i32 %call.i to i64, !dbg !3647
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !3648
    #dbg_value(ptr %state, !2796, !DIExpression(), !3649)
    #dbg_value(ptr %t, !2798, !DIExpression(), !3649)
    #dbg_value(i32 2, !2799, !DIExpression(), !3649)
  %call.i8 = call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %call.i, i32 noundef 168, ptr noundef nonnull readonly %t, i32 noundef 2) #10, !dbg !3651
    #dbg_value(i32 %call.i8, !2803, !DIExpression(), !3649)
  %conv1.i9 = zext i32 %call.i8 to i64, !dbg !3652
  store i64 %conv1.i9, ptr %arrayidx.i, align 8, !dbg !3653
    #dbg_value(ptr %state, !3293, !DIExpression(), !3654)
    #dbg_value(ptr %state, !435, !DIExpression(), !3656)
    #dbg_value(i32 %call.i8, !441, !DIExpression(), !3656)
    #dbg_value(i32 168, !442, !DIExpression(), !3656)
    #dbg_value(i8 31, !443, !DIExpression(), !3656)
  %rem.i.i = shl i32 %call.i8, 3, !dbg !3658
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !3658
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !3659
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !3659
  %div3.i.i = lshr i32 %call.i8, 3, !dbg !3660
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !3661
  %1 = load i64, ptr %arrayidx.i.i, align 8, !dbg !3662
  %xor.i.i = xor i64 %shl.i.i, %1, !dbg !3662
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !3662
  %arrayidx2.i.i = getelementptr i8, ptr %state, i32 160, !dbg !3663
  %2 = load i64, ptr %arrayidx2.i.i, align 8, !dbg !3664
  %xor3.i.i = xor i64 %2, -9223372036854775808, !dbg !3664
  store i64 %xor3.i.i, ptr %arrayidx2.i.i, align 8, !dbg !3664
  store i64 168, ptr %arrayidx.i, align 8, !dbg !3665
  ret void, !dbg !3666
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_dilithium_shake256_stream_init(ptr nocapture noundef initializes((0, 208)) %state, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !3667 {
entry:
  %t = alloca [2 x i8], align 1
    #dbg_value(ptr %state, !3668, !DIExpression(), !3669)
    #dbg_value(ptr %seed, !3670, !DIExpression(), !3669)
    #dbg_value(i16 %nonce, !3671, !DIExpression(), !3669)
    #dbg_declare(ptr %t, !3672, !DIExpression(), !3673)
  %conv = trunc i16 %nonce to i8, !dbg !3674
  store i8 %conv, ptr %t, align 1, !dbg !3675
  %0 = lshr i16 %nonce, 8, !dbg !3676
  %conv2 = trunc nuw i16 %0 to i8, !dbg !3677
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %t, i32 1, !dbg !3678
  store i8 %conv2, ptr %arrayidx3, align 1, !dbg !3679
    #dbg_value(ptr %state, !388, !DIExpression(), !3680)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !3682
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3683
  store i64 0, ptr %arrayidx.i, align 8, !dbg !3684
    #dbg_value(ptr %state, !409, !DIExpression(), !3685)
    #dbg_value(ptr %seed, !415, !DIExpression(), !3685)
    #dbg_value(i32 64, !416, !DIExpression(), !3685)
  %call.i = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef 0, i32 noundef 136, ptr noundef readonly %seed, i32 noundef 64) #10, !dbg !3687
    #dbg_value(i32 %call.i, !418, !DIExpression(), !3685)
  %conv1.i = zext i32 %call.i to i64, !dbg !3688
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !3689
    #dbg_value(ptr %state, !409, !DIExpression(), !3690)
    #dbg_value(ptr %t, !415, !DIExpression(), !3690)
    #dbg_value(i32 2, !416, !DIExpression(), !3690)
  %call.i8 = call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %call.i, i32 noundef 136, ptr noundef nonnull readonly %t, i32 noundef 2) #10, !dbg !3692
    #dbg_value(i32 %call.i8, !418, !DIExpression(), !3690)
  %conv1.i9 = zext i32 %call.i8 to i64, !dbg !3693
  store i64 %conv1.i9, ptr %arrayidx.i, align 8, !dbg !3694
    #dbg_value(ptr %state, !431, !DIExpression(), !3695)
    #dbg_value(ptr %state, !435, !DIExpression(), !3697)
    #dbg_value(i32 %call.i8, !441, !DIExpression(), !3697)
    #dbg_value(i32 136, !442, !DIExpression(), !3697)
    #dbg_value(i8 31, !443, !DIExpression(), !3697)
  %rem.i.i = shl i32 %call.i8, 3, !dbg !3699
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !3699
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !3700
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !3700
  %div3.i.i = lshr i32 %call.i8, 3, !dbg !3701
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !3702
  %1 = load i64, ptr %arrayidx.i.i, align 8, !dbg !3703
  %xor.i.i = xor i64 %shl.i.i, %1, !dbg !3703
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !3703
  %arrayidx2.i.i = getelementptr i8, ptr %state, i32 128, !dbg !3704
  %2 = load i64, ptr %arrayidx2.i.i, align 8, !dbg !3705
  %xor3.i.i = xor i64 %2, -9223372036854775808, !dbg !3705
  store i64 %xor3.i.i, ptr %arrayidx2.i.i, align 8, !dbg !3705
  store i64 136, ptr %arrayidx.i, align 8, !dbg !3706
  ret void, !dbg !3707
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_pack_pk(ptr nocapture noundef writeonly initializes((0, 32)) %pk, ptr nocapture noundef readonly %rho, ptr nocapture noundef readonly %t1) local_unnamed_addr #2 !dbg !3708 {
entry:
    #dbg_value(ptr %pk, !3712, !DIExpression(), !3713)
    #dbg_value(ptr %rho, !3714, !DIExpression(), !3713)
    #dbg_value(ptr %t1, !3715, !DIExpression(), !3713)
    #dbg_value(i32 0, !3716, !DIExpression(), !3713)
    #dbg_value(i32 0, !3716, !DIExpression(), !3713)
  %0 = load i8, ptr %rho, align 1, !dbg !3717
  store i8 %0, ptr %pk, align 1, !dbg !3720
    #dbg_value(i32 1, !3716, !DIExpression(), !3713)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3717
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3717
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %pk, i32 1, !dbg !3721
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3720
    #dbg_value(i32 2, !3716, !DIExpression(), !3713)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3717
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3717
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %pk, i32 2, !dbg !3721
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3720
    #dbg_value(i32 3, !3716, !DIExpression(), !3713)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3717
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3717
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %pk, i32 3, !dbg !3721
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3720
    #dbg_value(i32 4, !3716, !DIExpression(), !3713)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3717
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3717
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %pk, i32 4, !dbg !3721
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3720
    #dbg_value(i32 5, !3716, !DIExpression(), !3713)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3717
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3717
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %pk, i32 5, !dbg !3721
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3720
    #dbg_value(i32 6, !3716, !DIExpression(), !3713)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3717
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3717
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %pk, i32 6, !dbg !3721
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3720
    #dbg_value(i32 7, !3716, !DIExpression(), !3713)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3717
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3717
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %pk, i32 7, !dbg !3721
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3720
    #dbg_value(i32 8, !3716, !DIExpression(), !3713)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3717
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3717
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %pk, i32 8, !dbg !3721
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3720
    #dbg_value(i32 9, !3716, !DIExpression(), !3713)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3717
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3717
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %pk, i32 9, !dbg !3721
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3720
    #dbg_value(i32 10, !3716, !DIExpression(), !3713)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3717
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3717
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %pk, i32 10, !dbg !3721
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3720
    #dbg_value(i32 11, !3716, !DIExpression(), !3713)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3717
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3717
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %pk, i32 11, !dbg !3721
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3720
    #dbg_value(i32 12, !3716, !DIExpression(), !3713)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3717
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3717
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %pk, i32 12, !dbg !3721
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3720
    #dbg_value(i32 13, !3716, !DIExpression(), !3713)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3717
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3717
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %pk, i32 13, !dbg !3721
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3720
    #dbg_value(i32 14, !3716, !DIExpression(), !3713)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3717
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3717
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %pk, i32 14, !dbg !3721
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3720
    #dbg_value(i32 15, !3716, !DIExpression(), !3713)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3717
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3717
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %pk, i32 15, !dbg !3721
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3720
    #dbg_value(i32 16, !3716, !DIExpression(), !3713)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3717
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3717
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %pk, i32 16, !dbg !3721
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3720
    #dbg_value(i32 17, !3716, !DIExpression(), !3713)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3717
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3717
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %pk, i32 17, !dbg !3721
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3720
    #dbg_value(i32 18, !3716, !DIExpression(), !3713)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3717
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3717
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %pk, i32 18, !dbg !3721
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3720
    #dbg_value(i32 19, !3716, !DIExpression(), !3713)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3717
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3717
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %pk, i32 19, !dbg !3721
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3720
    #dbg_value(i32 20, !3716, !DIExpression(), !3713)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3717
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3717
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %pk, i32 20, !dbg !3721
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3720
    #dbg_value(i32 21, !3716, !DIExpression(), !3713)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3717
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3717
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %pk, i32 21, !dbg !3721
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3720
    #dbg_value(i32 22, !3716, !DIExpression(), !3713)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3717
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3717
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %pk, i32 22, !dbg !3721
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3720
    #dbg_value(i32 23, !3716, !DIExpression(), !3713)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3717
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3717
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %pk, i32 23, !dbg !3721
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3720
    #dbg_value(i32 24, !3716, !DIExpression(), !3713)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3717
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3717
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %pk, i32 24, !dbg !3721
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3720
    #dbg_value(i32 25, !3716, !DIExpression(), !3713)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3717
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3717
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %pk, i32 25, !dbg !3721
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3720
    #dbg_value(i32 26, !3716, !DIExpression(), !3713)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3717
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3717
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %pk, i32 26, !dbg !3721
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3720
    #dbg_value(i32 27, !3716, !DIExpression(), !3713)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3717
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3717
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %pk, i32 27, !dbg !3721
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3720
    #dbg_value(i32 28, !3716, !DIExpression(), !3713)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3717
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3717
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %pk, i32 28, !dbg !3721
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3720
    #dbg_value(i32 29, !3716, !DIExpression(), !3713)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3717
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3717
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %pk, i32 29, !dbg !3721
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3720
    #dbg_value(i32 30, !3716, !DIExpression(), !3713)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3717
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3717
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %pk, i32 30, !dbg !3721
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3720
    #dbg_value(i32 31, !3716, !DIExpression(), !3713)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3717
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3717
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %pk, i32 31, !dbg !3721
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3720
    #dbg_value(i32 32, !3716, !DIExpression(), !3713)
  %add.ptr = getelementptr inbounds nuw i8, ptr %pk, i32 32, !dbg !3722
    #dbg_value(ptr %add.ptr, !3712, !DIExpression(), !3713)
    #dbg_value(i32 0, !3716, !DIExpression(), !3713)
    #dbg_value(i32 0, !3716, !DIExpression(), !3713)
  tail call void @pqcrystals_dilithium2_ref_polyt1_pack(ptr noundef nonnull %add.ptr, ptr noundef %t1) #10, !dbg !3723
    #dbg_value(i32 1, !3716, !DIExpression(), !3713)
  %add.ptr5.1 = getelementptr inbounds nuw i8, ptr %pk, i32 352, !dbg !3726
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %t1, i32 1024, !dbg !3727
  tail call void @pqcrystals_dilithium2_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.1, ptr noundef nonnull %arrayidx6.1) #10, !dbg !3723
    #dbg_value(i32 2, !3716, !DIExpression(), !3713)
  %add.ptr5.2 = getelementptr inbounds nuw i8, ptr %pk, i32 672, !dbg !3726
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %t1, i32 2048, !dbg !3727
  tail call void @pqcrystals_dilithium2_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.2, ptr noundef nonnull %arrayidx6.2) #10, !dbg !3723
    #dbg_value(i32 3, !3716, !DIExpression(), !3713)
  %add.ptr5.3 = getelementptr inbounds nuw i8, ptr %pk, i32 992, !dbg !3726
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %t1, i32 3072, !dbg !3727
  tail call void @pqcrystals_dilithium2_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.3, ptr noundef nonnull %arrayidx6.3) #10, !dbg !3723
    #dbg_value(i32 4, !3716, !DIExpression(), !3713)
  ret void, !dbg !3728
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_unpack_pk(ptr nocapture noundef writeonly initializes((0, 32)) %rho, ptr nocapture noundef writeonly %t1, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !3729 {
entry:
    #dbg_value(ptr %rho, !3732, !DIExpression(), !3733)
    #dbg_value(ptr %t1, !3734, !DIExpression(), !3733)
    #dbg_value(ptr %pk, !3735, !DIExpression(), !3733)
    #dbg_value(i32 0, !3736, !DIExpression(), !3733)
    #dbg_value(i32 0, !3736, !DIExpression(), !3733)
  %0 = load i8, ptr %pk, align 1, !dbg !3737
  store i8 %0, ptr %rho, align 1, !dbg !3740
    #dbg_value(i32 1, !3736, !DIExpression(), !3733)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %pk, i32 1, !dbg !3737
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3737
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3741
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3740
    #dbg_value(i32 2, !3736, !DIExpression(), !3733)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %pk, i32 2, !dbg !3737
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3737
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3741
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3740
    #dbg_value(i32 3, !3736, !DIExpression(), !3733)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %pk, i32 3, !dbg !3737
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3737
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3741
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3740
    #dbg_value(i32 4, !3736, !DIExpression(), !3733)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %pk, i32 4, !dbg !3737
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3737
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3741
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3740
    #dbg_value(i32 5, !3736, !DIExpression(), !3733)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %pk, i32 5, !dbg !3737
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3737
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3741
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3740
    #dbg_value(i32 6, !3736, !DIExpression(), !3733)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %pk, i32 6, !dbg !3737
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3737
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3741
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3740
    #dbg_value(i32 7, !3736, !DIExpression(), !3733)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %pk, i32 7, !dbg !3737
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3737
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3741
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3740
    #dbg_value(i32 8, !3736, !DIExpression(), !3733)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %pk, i32 8, !dbg !3737
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3737
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3741
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3740
    #dbg_value(i32 9, !3736, !DIExpression(), !3733)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %pk, i32 9, !dbg !3737
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3737
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3741
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3740
    #dbg_value(i32 10, !3736, !DIExpression(), !3733)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %pk, i32 10, !dbg !3737
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3737
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3741
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3740
    #dbg_value(i32 11, !3736, !DIExpression(), !3733)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %pk, i32 11, !dbg !3737
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3737
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3741
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3740
    #dbg_value(i32 12, !3736, !DIExpression(), !3733)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %pk, i32 12, !dbg !3737
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3737
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3741
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3740
    #dbg_value(i32 13, !3736, !DIExpression(), !3733)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %pk, i32 13, !dbg !3737
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3737
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3741
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3740
    #dbg_value(i32 14, !3736, !DIExpression(), !3733)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %pk, i32 14, !dbg !3737
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3737
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3741
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3740
    #dbg_value(i32 15, !3736, !DIExpression(), !3733)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %pk, i32 15, !dbg !3737
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3737
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3741
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3740
    #dbg_value(i32 16, !3736, !DIExpression(), !3733)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %pk, i32 16, !dbg !3737
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3737
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3741
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3740
    #dbg_value(i32 17, !3736, !DIExpression(), !3733)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %pk, i32 17, !dbg !3737
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3737
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3741
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3740
    #dbg_value(i32 18, !3736, !DIExpression(), !3733)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %pk, i32 18, !dbg !3737
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3737
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3741
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3740
    #dbg_value(i32 19, !3736, !DIExpression(), !3733)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %pk, i32 19, !dbg !3737
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3737
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3741
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3740
    #dbg_value(i32 20, !3736, !DIExpression(), !3733)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %pk, i32 20, !dbg !3737
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3737
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3741
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3740
    #dbg_value(i32 21, !3736, !DIExpression(), !3733)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %pk, i32 21, !dbg !3737
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3737
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3741
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3740
    #dbg_value(i32 22, !3736, !DIExpression(), !3733)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %pk, i32 22, !dbg !3737
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3737
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3741
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3740
    #dbg_value(i32 23, !3736, !DIExpression(), !3733)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %pk, i32 23, !dbg !3737
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3737
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3741
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3740
    #dbg_value(i32 24, !3736, !DIExpression(), !3733)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %pk, i32 24, !dbg !3737
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3737
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3741
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3740
    #dbg_value(i32 25, !3736, !DIExpression(), !3733)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %pk, i32 25, !dbg !3737
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3737
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3741
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3740
    #dbg_value(i32 26, !3736, !DIExpression(), !3733)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %pk, i32 26, !dbg !3737
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3737
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3741
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3740
    #dbg_value(i32 27, !3736, !DIExpression(), !3733)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %pk, i32 27, !dbg !3737
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3737
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3741
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3740
    #dbg_value(i32 28, !3736, !DIExpression(), !3733)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %pk, i32 28, !dbg !3737
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3737
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3741
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3740
    #dbg_value(i32 29, !3736, !DIExpression(), !3733)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %pk, i32 29, !dbg !3737
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3737
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3741
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3740
    #dbg_value(i32 30, !3736, !DIExpression(), !3733)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %pk, i32 30, !dbg !3737
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3737
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3741
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3740
    #dbg_value(i32 31, !3736, !DIExpression(), !3733)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %pk, i32 31, !dbg !3737
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3737
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3741
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3740
    #dbg_value(i32 32, !3736, !DIExpression(), !3733)
  %add.ptr = getelementptr inbounds nuw i8, ptr %pk, i32 32, !dbg !3742
    #dbg_value(ptr %add.ptr, !3735, !DIExpression(), !3733)
    #dbg_value(i32 0, !3736, !DIExpression(), !3733)
    #dbg_value(i32 0, !3736, !DIExpression(), !3733)
  tail call void @pqcrystals_dilithium2_ref_polyt1_unpack(ptr noundef %t1, ptr noundef nonnull %add.ptr) #10, !dbg !3743
    #dbg_value(i32 1, !3736, !DIExpression(), !3733)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %t1, i32 1024, !dbg !3746
  %add.ptr6.1 = getelementptr inbounds nuw i8, ptr %pk, i32 352, !dbg !3747
  tail call void @pqcrystals_dilithium2_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.1, ptr noundef nonnull %add.ptr6.1) #10, !dbg !3743
    #dbg_value(i32 2, !3736, !DIExpression(), !3733)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %t1, i32 2048, !dbg !3746
  %add.ptr6.2 = getelementptr inbounds nuw i8, ptr %pk, i32 672, !dbg !3747
  tail call void @pqcrystals_dilithium2_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.2, ptr noundef nonnull %add.ptr6.2) #10, !dbg !3743
    #dbg_value(i32 3, !3736, !DIExpression(), !3733)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %t1, i32 3072, !dbg !3746
  %add.ptr6.3 = getelementptr inbounds nuw i8, ptr %pk, i32 992, !dbg !3747
  tail call void @pqcrystals_dilithium2_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.3, ptr noundef nonnull %add.ptr6.3) #10, !dbg !3743
    #dbg_value(i32 4, !3736, !DIExpression(), !3733)
  ret void, !dbg !3748
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_pack_sk(ptr nocapture noundef writeonly initializes((0, 64)) %sk, ptr nocapture noundef readonly %rho, ptr nocapture noundef readonly %tr, ptr nocapture noundef readonly %key, ptr nocapture noundef readonly %t0, ptr nocapture noundef readonly %s1, ptr nocapture noundef readonly %s2) local_unnamed_addr #2 !dbg !3749 {
entry:
    #dbg_value(ptr %sk, !3752, !DIExpression(), !3753)
    #dbg_value(ptr %rho, !3754, !DIExpression(), !3753)
    #dbg_value(ptr %tr, !3755, !DIExpression(), !3753)
    #dbg_value(ptr %key, !3756, !DIExpression(), !3753)
    #dbg_value(ptr %t0, !3757, !DIExpression(), !3753)
    #dbg_value(ptr %s1, !3758, !DIExpression(), !3753)
    #dbg_value(ptr %s2, !3759, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
  %0 = load i8, ptr %rho, align 1, !dbg !3761
  store i8 %0, ptr %sk, align 1, !dbg !3764
    #dbg_value(i32 1, !3760, !DIExpression(), !3753)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3761
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3761
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1, !dbg !3765
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3764
    #dbg_value(i32 2, !3760, !DIExpression(), !3753)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3761
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3761
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %sk, i32 2, !dbg !3765
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3764
    #dbg_value(i32 3, !3760, !DIExpression(), !3753)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3761
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3761
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %sk, i32 3, !dbg !3765
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3764
    #dbg_value(i32 4, !3760, !DIExpression(), !3753)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3761
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3761
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %sk, i32 4, !dbg !3765
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3764
    #dbg_value(i32 5, !3760, !DIExpression(), !3753)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3761
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3761
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %sk, i32 5, !dbg !3765
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3764
    #dbg_value(i32 6, !3760, !DIExpression(), !3753)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3761
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3761
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %sk, i32 6, !dbg !3765
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3764
    #dbg_value(i32 7, !3760, !DIExpression(), !3753)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3761
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3761
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %sk, i32 7, !dbg !3765
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3764
    #dbg_value(i32 8, !3760, !DIExpression(), !3753)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3761
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3761
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %sk, i32 8, !dbg !3765
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3764
    #dbg_value(i32 9, !3760, !DIExpression(), !3753)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3761
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3761
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %sk, i32 9, !dbg !3765
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3764
    #dbg_value(i32 10, !3760, !DIExpression(), !3753)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3761
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3761
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %sk, i32 10, !dbg !3765
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3764
    #dbg_value(i32 11, !3760, !DIExpression(), !3753)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3761
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3761
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %sk, i32 11, !dbg !3765
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3764
    #dbg_value(i32 12, !3760, !DIExpression(), !3753)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3761
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3761
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %sk, i32 12, !dbg !3765
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3764
    #dbg_value(i32 13, !3760, !DIExpression(), !3753)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3761
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3761
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %sk, i32 13, !dbg !3765
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3764
    #dbg_value(i32 14, !3760, !DIExpression(), !3753)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3761
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3761
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %sk, i32 14, !dbg !3765
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3764
    #dbg_value(i32 15, !3760, !DIExpression(), !3753)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3761
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3761
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %sk, i32 15, !dbg !3765
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3764
    #dbg_value(i32 16, !3760, !DIExpression(), !3753)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3761
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3761
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %sk, i32 16, !dbg !3765
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3764
    #dbg_value(i32 17, !3760, !DIExpression(), !3753)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3761
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3761
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %sk, i32 17, !dbg !3765
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3764
    #dbg_value(i32 18, !3760, !DIExpression(), !3753)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3761
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3761
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %sk, i32 18, !dbg !3765
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3764
    #dbg_value(i32 19, !3760, !DIExpression(), !3753)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3761
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3761
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %sk, i32 19, !dbg !3765
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3764
    #dbg_value(i32 20, !3760, !DIExpression(), !3753)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3761
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3761
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %sk, i32 20, !dbg !3765
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3764
    #dbg_value(i32 21, !3760, !DIExpression(), !3753)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3761
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3761
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %sk, i32 21, !dbg !3765
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3764
    #dbg_value(i32 22, !3760, !DIExpression(), !3753)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3761
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3761
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %sk, i32 22, !dbg !3765
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3764
    #dbg_value(i32 23, !3760, !DIExpression(), !3753)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3761
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3761
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %sk, i32 23, !dbg !3765
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3764
    #dbg_value(i32 24, !3760, !DIExpression(), !3753)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3761
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3761
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %sk, i32 24, !dbg !3765
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3764
    #dbg_value(i32 25, !3760, !DIExpression(), !3753)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3761
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3761
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %sk, i32 25, !dbg !3765
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3764
    #dbg_value(i32 26, !3760, !DIExpression(), !3753)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3761
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3761
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %sk, i32 26, !dbg !3765
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3764
    #dbg_value(i32 27, !3760, !DIExpression(), !3753)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3761
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3761
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %sk, i32 27, !dbg !3765
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3764
    #dbg_value(i32 28, !3760, !DIExpression(), !3753)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3761
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3761
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %sk, i32 28, !dbg !3765
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3764
    #dbg_value(i32 29, !3760, !DIExpression(), !3753)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3761
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3761
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %sk, i32 29, !dbg !3765
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3764
    #dbg_value(i32 30, !3760, !DIExpression(), !3753)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3761
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3761
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %sk, i32 30, !dbg !3765
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3764
    #dbg_value(i32 31, !3760, !DIExpression(), !3753)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3761
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3761
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %sk, i32 31, !dbg !3765
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3764
    #dbg_value(i32 32, !3760, !DIExpression(), !3753)
  %add.ptr = getelementptr inbounds nuw i8, ptr %sk, i32 32, !dbg !3766
    #dbg_value(ptr %add.ptr, !3752, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
  %32 = load i8, ptr %key, align 1, !dbg !3767
  store i8 %32, ptr %add.ptr, align 1, !dbg !3770
    #dbg_value(i32 1, !3760, !DIExpression(), !3753)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %key, i32 1, !dbg !3767
  %33 = load i8, ptr %arrayidx5.1, align 1, !dbg !3767
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %sk, i32 33, !dbg !3771
  store i8 %33, ptr %arrayidx6.1, align 1, !dbg !3770
    #dbg_value(i32 2, !3760, !DIExpression(), !3753)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %key, i32 2, !dbg !3767
  %34 = load i8, ptr %arrayidx5.2, align 1, !dbg !3767
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %sk, i32 34, !dbg !3771
  store i8 %34, ptr %arrayidx6.2, align 1, !dbg !3770
    #dbg_value(i32 3, !3760, !DIExpression(), !3753)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %key, i32 3, !dbg !3767
  %35 = load i8, ptr %arrayidx5.3, align 1, !dbg !3767
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %sk, i32 35, !dbg !3771
  store i8 %35, ptr %arrayidx6.3, align 1, !dbg !3770
    #dbg_value(i32 4, !3760, !DIExpression(), !3753)
  %arrayidx5.4 = getelementptr inbounds nuw i8, ptr %key, i32 4, !dbg !3767
  %36 = load i8, ptr %arrayidx5.4, align 1, !dbg !3767
  %arrayidx6.4 = getelementptr inbounds nuw i8, ptr %sk, i32 36, !dbg !3771
  store i8 %36, ptr %arrayidx6.4, align 1, !dbg !3770
    #dbg_value(i32 5, !3760, !DIExpression(), !3753)
  %arrayidx5.5 = getelementptr inbounds nuw i8, ptr %key, i32 5, !dbg !3767
  %37 = load i8, ptr %arrayidx5.5, align 1, !dbg !3767
  %arrayidx6.5 = getelementptr inbounds nuw i8, ptr %sk, i32 37, !dbg !3771
  store i8 %37, ptr %arrayidx6.5, align 1, !dbg !3770
    #dbg_value(i32 6, !3760, !DIExpression(), !3753)
  %arrayidx5.6 = getelementptr inbounds nuw i8, ptr %key, i32 6, !dbg !3767
  %38 = load i8, ptr %arrayidx5.6, align 1, !dbg !3767
  %arrayidx6.6 = getelementptr inbounds nuw i8, ptr %sk, i32 38, !dbg !3771
  store i8 %38, ptr %arrayidx6.6, align 1, !dbg !3770
    #dbg_value(i32 7, !3760, !DIExpression(), !3753)
  %arrayidx5.7 = getelementptr inbounds nuw i8, ptr %key, i32 7, !dbg !3767
  %39 = load i8, ptr %arrayidx5.7, align 1, !dbg !3767
  %arrayidx6.7 = getelementptr inbounds nuw i8, ptr %sk, i32 39, !dbg !3771
  store i8 %39, ptr %arrayidx6.7, align 1, !dbg !3770
    #dbg_value(i32 8, !3760, !DIExpression(), !3753)
  %arrayidx5.8 = getelementptr inbounds nuw i8, ptr %key, i32 8, !dbg !3767
  %40 = load i8, ptr %arrayidx5.8, align 1, !dbg !3767
  %arrayidx6.8 = getelementptr inbounds nuw i8, ptr %sk, i32 40, !dbg !3771
  store i8 %40, ptr %arrayidx6.8, align 1, !dbg !3770
    #dbg_value(i32 9, !3760, !DIExpression(), !3753)
  %arrayidx5.9 = getelementptr inbounds nuw i8, ptr %key, i32 9, !dbg !3767
  %41 = load i8, ptr %arrayidx5.9, align 1, !dbg !3767
  %arrayidx6.9 = getelementptr inbounds nuw i8, ptr %sk, i32 41, !dbg !3771
  store i8 %41, ptr %arrayidx6.9, align 1, !dbg !3770
    #dbg_value(i32 10, !3760, !DIExpression(), !3753)
  %arrayidx5.10 = getelementptr inbounds nuw i8, ptr %key, i32 10, !dbg !3767
  %42 = load i8, ptr %arrayidx5.10, align 1, !dbg !3767
  %arrayidx6.10 = getelementptr inbounds nuw i8, ptr %sk, i32 42, !dbg !3771
  store i8 %42, ptr %arrayidx6.10, align 1, !dbg !3770
    #dbg_value(i32 11, !3760, !DIExpression(), !3753)
  %arrayidx5.11 = getelementptr inbounds nuw i8, ptr %key, i32 11, !dbg !3767
  %43 = load i8, ptr %arrayidx5.11, align 1, !dbg !3767
  %arrayidx6.11 = getelementptr inbounds nuw i8, ptr %sk, i32 43, !dbg !3771
  store i8 %43, ptr %arrayidx6.11, align 1, !dbg !3770
    #dbg_value(i32 12, !3760, !DIExpression(), !3753)
  %arrayidx5.12 = getelementptr inbounds nuw i8, ptr %key, i32 12, !dbg !3767
  %44 = load i8, ptr %arrayidx5.12, align 1, !dbg !3767
  %arrayidx6.12 = getelementptr inbounds nuw i8, ptr %sk, i32 44, !dbg !3771
  store i8 %44, ptr %arrayidx6.12, align 1, !dbg !3770
    #dbg_value(i32 13, !3760, !DIExpression(), !3753)
  %arrayidx5.13 = getelementptr inbounds nuw i8, ptr %key, i32 13, !dbg !3767
  %45 = load i8, ptr %arrayidx5.13, align 1, !dbg !3767
  %arrayidx6.13 = getelementptr inbounds nuw i8, ptr %sk, i32 45, !dbg !3771
  store i8 %45, ptr %arrayidx6.13, align 1, !dbg !3770
    #dbg_value(i32 14, !3760, !DIExpression(), !3753)
  %arrayidx5.14 = getelementptr inbounds nuw i8, ptr %key, i32 14, !dbg !3767
  %46 = load i8, ptr %arrayidx5.14, align 1, !dbg !3767
  %arrayidx6.14 = getelementptr inbounds nuw i8, ptr %sk, i32 46, !dbg !3771
  store i8 %46, ptr %arrayidx6.14, align 1, !dbg !3770
    #dbg_value(i32 15, !3760, !DIExpression(), !3753)
  %arrayidx5.15 = getelementptr inbounds nuw i8, ptr %key, i32 15, !dbg !3767
  %47 = load i8, ptr %arrayidx5.15, align 1, !dbg !3767
  %arrayidx6.15 = getelementptr inbounds nuw i8, ptr %sk, i32 47, !dbg !3771
  store i8 %47, ptr %arrayidx6.15, align 1, !dbg !3770
    #dbg_value(i32 16, !3760, !DIExpression(), !3753)
  %arrayidx5.16 = getelementptr inbounds nuw i8, ptr %key, i32 16, !dbg !3767
  %48 = load i8, ptr %arrayidx5.16, align 1, !dbg !3767
  %arrayidx6.16 = getelementptr inbounds nuw i8, ptr %sk, i32 48, !dbg !3771
  store i8 %48, ptr %arrayidx6.16, align 1, !dbg !3770
    #dbg_value(i32 17, !3760, !DIExpression(), !3753)
  %arrayidx5.17 = getelementptr inbounds nuw i8, ptr %key, i32 17, !dbg !3767
  %49 = load i8, ptr %arrayidx5.17, align 1, !dbg !3767
  %arrayidx6.17 = getelementptr inbounds nuw i8, ptr %sk, i32 49, !dbg !3771
  store i8 %49, ptr %arrayidx6.17, align 1, !dbg !3770
    #dbg_value(i32 18, !3760, !DIExpression(), !3753)
  %arrayidx5.18 = getelementptr inbounds nuw i8, ptr %key, i32 18, !dbg !3767
  %50 = load i8, ptr %arrayidx5.18, align 1, !dbg !3767
  %arrayidx6.18 = getelementptr inbounds nuw i8, ptr %sk, i32 50, !dbg !3771
  store i8 %50, ptr %arrayidx6.18, align 1, !dbg !3770
    #dbg_value(i32 19, !3760, !DIExpression(), !3753)
  %arrayidx5.19 = getelementptr inbounds nuw i8, ptr %key, i32 19, !dbg !3767
  %51 = load i8, ptr %arrayidx5.19, align 1, !dbg !3767
  %arrayidx6.19 = getelementptr inbounds nuw i8, ptr %sk, i32 51, !dbg !3771
  store i8 %51, ptr %arrayidx6.19, align 1, !dbg !3770
    #dbg_value(i32 20, !3760, !DIExpression(), !3753)
  %arrayidx5.20 = getelementptr inbounds nuw i8, ptr %key, i32 20, !dbg !3767
  %52 = load i8, ptr %arrayidx5.20, align 1, !dbg !3767
  %arrayidx6.20 = getelementptr inbounds nuw i8, ptr %sk, i32 52, !dbg !3771
  store i8 %52, ptr %arrayidx6.20, align 1, !dbg !3770
    #dbg_value(i32 21, !3760, !DIExpression(), !3753)
  %arrayidx5.21 = getelementptr inbounds nuw i8, ptr %key, i32 21, !dbg !3767
  %53 = load i8, ptr %arrayidx5.21, align 1, !dbg !3767
  %arrayidx6.21 = getelementptr inbounds nuw i8, ptr %sk, i32 53, !dbg !3771
  store i8 %53, ptr %arrayidx6.21, align 1, !dbg !3770
    #dbg_value(i32 22, !3760, !DIExpression(), !3753)
  %arrayidx5.22 = getelementptr inbounds nuw i8, ptr %key, i32 22, !dbg !3767
  %54 = load i8, ptr %arrayidx5.22, align 1, !dbg !3767
  %arrayidx6.22 = getelementptr inbounds nuw i8, ptr %sk, i32 54, !dbg !3771
  store i8 %54, ptr %arrayidx6.22, align 1, !dbg !3770
    #dbg_value(i32 23, !3760, !DIExpression(), !3753)
  %arrayidx5.23 = getelementptr inbounds nuw i8, ptr %key, i32 23, !dbg !3767
  %55 = load i8, ptr %arrayidx5.23, align 1, !dbg !3767
  %arrayidx6.23 = getelementptr inbounds nuw i8, ptr %sk, i32 55, !dbg !3771
  store i8 %55, ptr %arrayidx6.23, align 1, !dbg !3770
    #dbg_value(i32 24, !3760, !DIExpression(), !3753)
  %arrayidx5.24 = getelementptr inbounds nuw i8, ptr %key, i32 24, !dbg !3767
  %56 = load i8, ptr %arrayidx5.24, align 1, !dbg !3767
  %arrayidx6.24 = getelementptr inbounds nuw i8, ptr %sk, i32 56, !dbg !3771
  store i8 %56, ptr %arrayidx6.24, align 1, !dbg !3770
    #dbg_value(i32 25, !3760, !DIExpression(), !3753)
  %arrayidx5.25 = getelementptr inbounds nuw i8, ptr %key, i32 25, !dbg !3767
  %57 = load i8, ptr %arrayidx5.25, align 1, !dbg !3767
  %arrayidx6.25 = getelementptr inbounds nuw i8, ptr %sk, i32 57, !dbg !3771
  store i8 %57, ptr %arrayidx6.25, align 1, !dbg !3770
    #dbg_value(i32 26, !3760, !DIExpression(), !3753)
  %arrayidx5.26 = getelementptr inbounds nuw i8, ptr %key, i32 26, !dbg !3767
  %58 = load i8, ptr %arrayidx5.26, align 1, !dbg !3767
  %arrayidx6.26 = getelementptr inbounds nuw i8, ptr %sk, i32 58, !dbg !3771
  store i8 %58, ptr %arrayidx6.26, align 1, !dbg !3770
    #dbg_value(i32 27, !3760, !DIExpression(), !3753)
  %arrayidx5.27 = getelementptr inbounds nuw i8, ptr %key, i32 27, !dbg !3767
  %59 = load i8, ptr %arrayidx5.27, align 1, !dbg !3767
  %arrayidx6.27 = getelementptr inbounds nuw i8, ptr %sk, i32 59, !dbg !3771
  store i8 %59, ptr %arrayidx6.27, align 1, !dbg !3770
    #dbg_value(i32 28, !3760, !DIExpression(), !3753)
  %arrayidx5.28 = getelementptr inbounds nuw i8, ptr %key, i32 28, !dbg !3767
  %60 = load i8, ptr %arrayidx5.28, align 1, !dbg !3767
  %arrayidx6.28 = getelementptr inbounds nuw i8, ptr %sk, i32 60, !dbg !3771
  store i8 %60, ptr %arrayidx6.28, align 1, !dbg !3770
    #dbg_value(i32 29, !3760, !DIExpression(), !3753)
  %arrayidx5.29 = getelementptr inbounds nuw i8, ptr %key, i32 29, !dbg !3767
  %61 = load i8, ptr %arrayidx5.29, align 1, !dbg !3767
  %arrayidx6.29 = getelementptr inbounds nuw i8, ptr %sk, i32 61, !dbg !3771
  store i8 %61, ptr %arrayidx6.29, align 1, !dbg !3770
    #dbg_value(i32 30, !3760, !DIExpression(), !3753)
  %arrayidx5.30 = getelementptr inbounds nuw i8, ptr %key, i32 30, !dbg !3767
  %62 = load i8, ptr %arrayidx5.30, align 1, !dbg !3767
  %arrayidx6.30 = getelementptr inbounds nuw i8, ptr %sk, i32 62, !dbg !3771
  store i8 %62, ptr %arrayidx6.30, align 1, !dbg !3770
    #dbg_value(i32 31, !3760, !DIExpression(), !3753)
  %arrayidx5.31 = getelementptr inbounds nuw i8, ptr %key, i32 31, !dbg !3767
  %63 = load i8, ptr %arrayidx5.31, align 1, !dbg !3767
  %arrayidx6.31 = getelementptr inbounds nuw i8, ptr %sk, i32 63, !dbg !3771
  store i8 %63, ptr %arrayidx6.31, align 1, !dbg !3770
    #dbg_value(i32 32, !3760, !DIExpression(), !3753)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sk, i32 64, !dbg !3772
    #dbg_value(ptr %add.ptr10, !3752, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
  %sk43 = ptrtoint ptr %sk to i32, !dbg !3761
  %tr44 = ptrtoint ptr %tr to i32, !dbg !3761
  %64 = add i32 %sk43, 64, !dbg !3773
  %65 = sub i32 %64, %tr44, !dbg !3773
  %diff.check = icmp ult i32 %65, 4, !dbg !3773
  br i1 %diff.check, label %for.body13, label %vector.body, !dbg !3773

vector.body:                                      ; preds = %entry
  %wide.load = load <4 x i8>, ptr %tr, align 1, !dbg !3775
  store <4 x i8> %wide.load, ptr %add.ptr10, align 1, !dbg !3777
  %66 = getelementptr inbounds nuw i8, ptr %tr, i32 4, !dbg !3775
  %wide.load.1 = load <4 x i8>, ptr %66, align 1, !dbg !3775
  %67 = getelementptr inbounds nuw i8, ptr %sk, i32 68, !dbg !3778
  store <4 x i8> %wide.load.1, ptr %67, align 1, !dbg !3777
  %68 = getelementptr inbounds nuw i8, ptr %tr, i32 8, !dbg !3775
  %wide.load.2 = load <4 x i8>, ptr %68, align 1, !dbg !3775
  %69 = getelementptr inbounds nuw i8, ptr %sk, i32 72, !dbg !3778
  store <4 x i8> %wide.load.2, ptr %69, align 1, !dbg !3777
  %70 = getelementptr inbounds nuw i8, ptr %tr, i32 12, !dbg !3775
  %wide.load.3 = load <4 x i8>, ptr %70, align 1, !dbg !3775
  %71 = getelementptr inbounds nuw i8, ptr %sk, i32 76, !dbg !3778
  store <4 x i8> %wide.load.3, ptr %71, align 1, !dbg !3777
  %72 = getelementptr inbounds nuw i8, ptr %tr, i32 16, !dbg !3775
  %wide.load.4 = load <4 x i8>, ptr %72, align 1, !dbg !3775
  %73 = getelementptr inbounds nuw i8, ptr %sk, i32 80, !dbg !3778
  store <4 x i8> %wide.load.4, ptr %73, align 1, !dbg !3777
  %74 = getelementptr inbounds nuw i8, ptr %tr, i32 20, !dbg !3775
  %wide.load.5 = load <4 x i8>, ptr %74, align 1, !dbg !3775
  %75 = getelementptr inbounds nuw i8, ptr %sk, i32 84, !dbg !3778
  store <4 x i8> %wide.load.5, ptr %75, align 1, !dbg !3777
  %76 = getelementptr inbounds nuw i8, ptr %tr, i32 24, !dbg !3775
  %wide.load.6 = load <4 x i8>, ptr %76, align 1, !dbg !3775
  %77 = getelementptr inbounds nuw i8, ptr %sk, i32 88, !dbg !3778
  store <4 x i8> %wide.load.6, ptr %77, align 1, !dbg !3777
  %78 = getelementptr inbounds nuw i8, ptr %tr, i32 28, !dbg !3775
  %wide.load.7 = load <4 x i8>, ptr %78, align 1, !dbg !3775
  %79 = getelementptr inbounds nuw i8, ptr %sk, i32 92, !dbg !3778
  store <4 x i8> %wide.load.7, ptr %79, align 1, !dbg !3777
  %80 = getelementptr inbounds nuw i8, ptr %tr, i32 32, !dbg !3775
  %wide.load.8 = load <4 x i8>, ptr %80, align 1, !dbg !3775
  %81 = getelementptr inbounds nuw i8, ptr %sk, i32 96, !dbg !3778
  store <4 x i8> %wide.load.8, ptr %81, align 1, !dbg !3777
  %82 = getelementptr inbounds nuw i8, ptr %tr, i32 36, !dbg !3775
  %wide.load.9 = load <4 x i8>, ptr %82, align 1, !dbg !3775
  %83 = getelementptr inbounds nuw i8, ptr %sk, i32 100, !dbg !3778
  store <4 x i8> %wide.load.9, ptr %83, align 1, !dbg !3777
  %84 = getelementptr inbounds nuw i8, ptr %tr, i32 40, !dbg !3775
  %wide.load.10 = load <4 x i8>, ptr %84, align 1, !dbg !3775
  %85 = getelementptr inbounds nuw i8, ptr %sk, i32 104, !dbg !3778
  store <4 x i8> %wide.load.10, ptr %85, align 1, !dbg !3777
  %86 = getelementptr inbounds nuw i8, ptr %tr, i32 44, !dbg !3775
  %wide.load.11 = load <4 x i8>, ptr %86, align 1, !dbg !3775
  %87 = getelementptr inbounds nuw i8, ptr %sk, i32 108, !dbg !3778
  store <4 x i8> %wide.load.11, ptr %87, align 1, !dbg !3777
  %88 = getelementptr inbounds nuw i8, ptr %tr, i32 48, !dbg !3775
  %wide.load.12 = load <4 x i8>, ptr %88, align 1, !dbg !3775
  %89 = getelementptr inbounds nuw i8, ptr %sk, i32 112, !dbg !3778
  store <4 x i8> %wide.load.12, ptr %89, align 1, !dbg !3777
  %90 = getelementptr inbounds nuw i8, ptr %tr, i32 52, !dbg !3775
  %wide.load.13 = load <4 x i8>, ptr %90, align 1, !dbg !3775
  %91 = getelementptr inbounds nuw i8, ptr %sk, i32 116, !dbg !3778
  store <4 x i8> %wide.load.13, ptr %91, align 1, !dbg !3777
  %92 = getelementptr inbounds nuw i8, ptr %tr, i32 56, !dbg !3775
  %wide.load.14 = load <4 x i8>, ptr %92, align 1, !dbg !3775
  %93 = getelementptr inbounds nuw i8, ptr %sk, i32 120, !dbg !3778
  store <4 x i8> %wide.load.14, ptr %93, align 1, !dbg !3777
  %94 = getelementptr inbounds nuw i8, ptr %tr, i32 60, !dbg !3775
  %wide.load.15 = load <4 x i8>, ptr %94, align 1, !dbg !3775
  %95 = getelementptr inbounds nuw i8, ptr %sk, i32 124, !dbg !3778
  store <4 x i8> %wide.load.15, ptr %95, align 1, !dbg !3777
  br label %for.end18, !dbg !3779

for.body13:                                       ; preds = %entry, %for.body13
  %i.236 = phi i32 [ %inc17, %for.body13 ], [ 0, %entry ]
    #dbg_value(i32 %i.236, !3760, !DIExpression(), !3753)
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %tr, i32 %i.236, !dbg !3775
  %96 = load i8, ptr %arrayidx14, align 1, !dbg !3775
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %i.236, !dbg !3778
  store i8 %96, ptr %arrayidx15, align 1, !dbg !3777
  %inc17 = add nuw nsw i32 %i.236, 1, !dbg !3780
    #dbg_value(i32 %inc17, !3760, !DIExpression(), !3753)
  %exitcond.not = icmp eq i32 %inc17, 64, !dbg !3781
  br i1 %exitcond.not, label %for.end18, label %for.body13, !dbg !3773, !llvm.loop !3782

for.end18:                                        ; preds = %for.body13, %vector.body
  %add.ptr19 = getelementptr inbounds nuw i8, ptr %sk, i32 128, !dbg !3779
    #dbg_value(ptr %add.ptr19, !3752, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
  tail call void @pqcrystals_dilithium2_ref_polyeta_pack(ptr noundef nonnull %add.ptr19, ptr noundef %s1) #10, !dbg !3784
    #dbg_value(i32 1, !3760, !DIExpression(), !3753)
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr %sk, i32 224, !dbg !3787
  %arrayidx24.1 = getelementptr inbounds nuw i8, ptr %s1, i32 1024, !dbg !3788
  tail call void @pqcrystals_dilithium2_ref_polyeta_pack(ptr noundef nonnull %add.ptr23.1, ptr noundef nonnull %arrayidx24.1) #10, !dbg !3784
    #dbg_value(i32 2, !3760, !DIExpression(), !3753)
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr %sk, i32 320, !dbg !3787
  %arrayidx24.2 = getelementptr inbounds nuw i8, ptr %s1, i32 2048, !dbg !3788
  tail call void @pqcrystals_dilithium2_ref_polyeta_pack(ptr noundef nonnull %add.ptr23.2, ptr noundef nonnull %arrayidx24.2) #10, !dbg !3784
    #dbg_value(i32 3, !3760, !DIExpression(), !3753)
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr %sk, i32 416, !dbg !3787
  %arrayidx24.3 = getelementptr inbounds nuw i8, ptr %s1, i32 3072, !dbg !3788
  tail call void @pqcrystals_dilithium2_ref_polyeta_pack(ptr noundef nonnull %add.ptr23.3, ptr noundef nonnull %arrayidx24.3) #10, !dbg !3784
    #dbg_value(i32 4, !3760, !DIExpression(), !3753)
  %add.ptr28 = getelementptr inbounds nuw i8, ptr %sk, i32 512, !dbg !3789
    #dbg_value(ptr %add.ptr28, !3752, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
  tail call void @pqcrystals_dilithium2_ref_polyeta_pack(ptr noundef nonnull %add.ptr28, ptr noundef %s2) #10, !dbg !3790
    #dbg_value(i32 1, !3760, !DIExpression(), !3753)
  %add.ptr33.1 = getelementptr inbounds nuw i8, ptr %sk, i32 608, !dbg !3793
  %arrayidx34.1 = getelementptr inbounds nuw i8, ptr %s2, i32 1024, !dbg !3794
  tail call void @pqcrystals_dilithium2_ref_polyeta_pack(ptr noundef nonnull %add.ptr33.1, ptr noundef nonnull %arrayidx34.1) #10, !dbg !3790
    #dbg_value(i32 2, !3760, !DIExpression(), !3753)
  %add.ptr33.2 = getelementptr inbounds nuw i8, ptr %sk, i32 704, !dbg !3793
  %arrayidx34.2 = getelementptr inbounds nuw i8, ptr %s2, i32 2048, !dbg !3794
  tail call void @pqcrystals_dilithium2_ref_polyeta_pack(ptr noundef nonnull %add.ptr33.2, ptr noundef nonnull %arrayidx34.2) #10, !dbg !3790
    #dbg_value(i32 3, !3760, !DIExpression(), !3753)
  %add.ptr33.3 = getelementptr inbounds nuw i8, ptr %sk, i32 800, !dbg !3793
  %arrayidx34.3 = getelementptr inbounds nuw i8, ptr %s2, i32 3072, !dbg !3794
  tail call void @pqcrystals_dilithium2_ref_polyeta_pack(ptr noundef nonnull %add.ptr33.3, ptr noundef nonnull %arrayidx34.3) #10, !dbg !3790
    #dbg_value(i32 4, !3760, !DIExpression(), !3753)
  %add.ptr38 = getelementptr inbounds nuw i8, ptr %sk, i32 896, !dbg !3795
    #dbg_value(ptr %add.ptr38, !3752, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
    #dbg_value(i32 0, !3760, !DIExpression(), !3753)
  tail call void @pqcrystals_dilithium2_ref_polyt0_pack(ptr noundef nonnull %add.ptr38, ptr noundef %t0) #10, !dbg !3796
    #dbg_value(i32 1, !3760, !DIExpression(), !3753)
  %add.ptr43.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1312, !dbg !3799
  %arrayidx44.1 = getelementptr inbounds nuw i8, ptr %t0, i32 1024, !dbg !3800
  tail call void @pqcrystals_dilithium2_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.1, ptr noundef nonnull %arrayidx44.1) #10, !dbg !3796
    #dbg_value(i32 2, !3760, !DIExpression(), !3753)
  %add.ptr43.2 = getelementptr inbounds nuw i8, ptr %sk, i32 1728, !dbg !3799
  %arrayidx44.2 = getelementptr inbounds nuw i8, ptr %t0, i32 2048, !dbg !3800
  tail call void @pqcrystals_dilithium2_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.2, ptr noundef nonnull %arrayidx44.2) #10, !dbg !3796
    #dbg_value(i32 3, !3760, !DIExpression(), !3753)
  %add.ptr43.3 = getelementptr inbounds nuw i8, ptr %sk, i32 2144, !dbg !3799
  %arrayidx44.3 = getelementptr inbounds nuw i8, ptr %t0, i32 3072, !dbg !3800
  tail call void @pqcrystals_dilithium2_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.3, ptr noundef nonnull %arrayidx44.3) #10, !dbg !3796
    #dbg_value(i32 4, !3760, !DIExpression(), !3753)
  ret void, !dbg !3801
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_unpack_sk(ptr nocapture noundef writeonly initializes((0, 32)) %rho, ptr nocapture noundef writeonly %tr, ptr nocapture noundef writeonly initializes((0, 32)) %key, ptr nocapture noundef writeonly %t0, ptr nocapture noundef writeonly %s1, ptr nocapture noundef writeonly %s2, ptr nocapture noundef readonly %sk) local_unnamed_addr #2 !dbg !3802 {
entry:
    #dbg_value(ptr %rho, !3805, !DIExpression(), !3806)
    #dbg_value(ptr %tr, !3807, !DIExpression(), !3806)
    #dbg_value(ptr %key, !3808, !DIExpression(), !3806)
    #dbg_value(ptr %t0, !3809, !DIExpression(), !3806)
    #dbg_value(ptr %s1, !3810, !DIExpression(), !3806)
    #dbg_value(ptr %s2, !3811, !DIExpression(), !3806)
    #dbg_value(ptr %sk, !3812, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
  %0 = load i8, ptr %sk, align 1, !dbg !3814
  store i8 %0, ptr %rho, align 1, !dbg !3817
    #dbg_value(i32 1, !3813, !DIExpression(), !3806)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1, !dbg !3814
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3814
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3818
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3817
    #dbg_value(i32 2, !3813, !DIExpression(), !3806)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %sk, i32 2, !dbg !3814
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3814
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3818
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3817
    #dbg_value(i32 3, !3813, !DIExpression(), !3806)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %sk, i32 3, !dbg !3814
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3814
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3818
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3817
    #dbg_value(i32 4, !3813, !DIExpression(), !3806)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %sk, i32 4, !dbg !3814
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3814
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3818
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3817
    #dbg_value(i32 5, !3813, !DIExpression(), !3806)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %sk, i32 5, !dbg !3814
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3814
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3818
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3817
    #dbg_value(i32 6, !3813, !DIExpression(), !3806)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %sk, i32 6, !dbg !3814
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3814
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3818
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3817
    #dbg_value(i32 7, !3813, !DIExpression(), !3806)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %sk, i32 7, !dbg !3814
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3814
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3818
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3817
    #dbg_value(i32 8, !3813, !DIExpression(), !3806)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %sk, i32 8, !dbg !3814
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3814
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3818
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3817
    #dbg_value(i32 9, !3813, !DIExpression(), !3806)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %sk, i32 9, !dbg !3814
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3814
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3818
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3817
    #dbg_value(i32 10, !3813, !DIExpression(), !3806)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %sk, i32 10, !dbg !3814
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3814
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3818
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3817
    #dbg_value(i32 11, !3813, !DIExpression(), !3806)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %sk, i32 11, !dbg !3814
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3814
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3818
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3817
    #dbg_value(i32 12, !3813, !DIExpression(), !3806)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %sk, i32 12, !dbg !3814
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3814
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3818
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3817
    #dbg_value(i32 13, !3813, !DIExpression(), !3806)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %sk, i32 13, !dbg !3814
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3814
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3818
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3817
    #dbg_value(i32 14, !3813, !DIExpression(), !3806)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %sk, i32 14, !dbg !3814
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3814
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3818
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3817
    #dbg_value(i32 15, !3813, !DIExpression(), !3806)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %sk, i32 15, !dbg !3814
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3814
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3818
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3817
    #dbg_value(i32 16, !3813, !DIExpression(), !3806)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %sk, i32 16, !dbg !3814
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3814
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3818
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3817
    #dbg_value(i32 17, !3813, !DIExpression(), !3806)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %sk, i32 17, !dbg !3814
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3814
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3818
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3817
    #dbg_value(i32 18, !3813, !DIExpression(), !3806)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %sk, i32 18, !dbg !3814
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3814
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3818
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3817
    #dbg_value(i32 19, !3813, !DIExpression(), !3806)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %sk, i32 19, !dbg !3814
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3814
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3818
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3817
    #dbg_value(i32 20, !3813, !DIExpression(), !3806)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %sk, i32 20, !dbg !3814
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3814
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3818
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3817
    #dbg_value(i32 21, !3813, !DIExpression(), !3806)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %sk, i32 21, !dbg !3814
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3814
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3818
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3817
    #dbg_value(i32 22, !3813, !DIExpression(), !3806)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %sk, i32 22, !dbg !3814
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3814
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3818
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3817
    #dbg_value(i32 23, !3813, !DIExpression(), !3806)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %sk, i32 23, !dbg !3814
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3814
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3818
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3817
    #dbg_value(i32 24, !3813, !DIExpression(), !3806)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %sk, i32 24, !dbg !3814
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3814
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3818
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3817
    #dbg_value(i32 25, !3813, !DIExpression(), !3806)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %sk, i32 25, !dbg !3814
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3814
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3818
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3817
    #dbg_value(i32 26, !3813, !DIExpression(), !3806)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %sk, i32 26, !dbg !3814
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3814
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3818
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3817
    #dbg_value(i32 27, !3813, !DIExpression(), !3806)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %sk, i32 27, !dbg !3814
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3814
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3818
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3817
    #dbg_value(i32 28, !3813, !DIExpression(), !3806)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %sk, i32 28, !dbg !3814
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3814
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3818
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3817
    #dbg_value(i32 29, !3813, !DIExpression(), !3806)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %sk, i32 29, !dbg !3814
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3814
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3818
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3817
    #dbg_value(i32 30, !3813, !DIExpression(), !3806)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %sk, i32 30, !dbg !3814
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3814
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3818
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3817
    #dbg_value(i32 31, !3813, !DIExpression(), !3806)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %sk, i32 31, !dbg !3814
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3814
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3818
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3817
    #dbg_value(i32 32, !3813, !DIExpression(), !3806)
  %add.ptr = getelementptr inbounds nuw i8, ptr %sk, i32 32, !dbg !3819
    #dbg_value(ptr %add.ptr, !3812, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
  %32 = load i8, ptr %add.ptr, align 1, !dbg !3820
  store i8 %32, ptr %key, align 1, !dbg !3823
    #dbg_value(i32 1, !3813, !DIExpression(), !3806)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %sk, i32 33, !dbg !3820
  %33 = load i8, ptr %arrayidx5.1, align 1, !dbg !3820
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %key, i32 1, !dbg !3824
  store i8 %33, ptr %arrayidx6.1, align 1, !dbg !3823
    #dbg_value(i32 2, !3813, !DIExpression(), !3806)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %sk, i32 34, !dbg !3820
  %34 = load i8, ptr %arrayidx5.2, align 1, !dbg !3820
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %key, i32 2, !dbg !3824
  store i8 %34, ptr %arrayidx6.2, align 1, !dbg !3823
    #dbg_value(i32 3, !3813, !DIExpression(), !3806)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %sk, i32 35, !dbg !3820
  %35 = load i8, ptr %arrayidx5.3, align 1, !dbg !3820
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %key, i32 3, !dbg !3824
  store i8 %35, ptr %arrayidx6.3, align 1, !dbg !3823
    #dbg_value(i32 4, !3813, !DIExpression(), !3806)
  %arrayidx5.4 = getelementptr inbounds nuw i8, ptr %sk, i32 36, !dbg !3820
  %36 = load i8, ptr %arrayidx5.4, align 1, !dbg !3820
  %arrayidx6.4 = getelementptr inbounds nuw i8, ptr %key, i32 4, !dbg !3824
  store i8 %36, ptr %arrayidx6.4, align 1, !dbg !3823
    #dbg_value(i32 5, !3813, !DIExpression(), !3806)
  %arrayidx5.5 = getelementptr inbounds nuw i8, ptr %sk, i32 37, !dbg !3820
  %37 = load i8, ptr %arrayidx5.5, align 1, !dbg !3820
  %arrayidx6.5 = getelementptr inbounds nuw i8, ptr %key, i32 5, !dbg !3824
  store i8 %37, ptr %arrayidx6.5, align 1, !dbg !3823
    #dbg_value(i32 6, !3813, !DIExpression(), !3806)
  %arrayidx5.6 = getelementptr inbounds nuw i8, ptr %sk, i32 38, !dbg !3820
  %38 = load i8, ptr %arrayidx5.6, align 1, !dbg !3820
  %arrayidx6.6 = getelementptr inbounds nuw i8, ptr %key, i32 6, !dbg !3824
  store i8 %38, ptr %arrayidx6.6, align 1, !dbg !3823
    #dbg_value(i32 7, !3813, !DIExpression(), !3806)
  %arrayidx5.7 = getelementptr inbounds nuw i8, ptr %sk, i32 39, !dbg !3820
  %39 = load i8, ptr %arrayidx5.7, align 1, !dbg !3820
  %arrayidx6.7 = getelementptr inbounds nuw i8, ptr %key, i32 7, !dbg !3824
  store i8 %39, ptr %arrayidx6.7, align 1, !dbg !3823
    #dbg_value(i32 8, !3813, !DIExpression(), !3806)
  %arrayidx5.8 = getelementptr inbounds nuw i8, ptr %sk, i32 40, !dbg !3820
  %40 = load i8, ptr %arrayidx5.8, align 1, !dbg !3820
  %arrayidx6.8 = getelementptr inbounds nuw i8, ptr %key, i32 8, !dbg !3824
  store i8 %40, ptr %arrayidx6.8, align 1, !dbg !3823
    #dbg_value(i32 9, !3813, !DIExpression(), !3806)
  %arrayidx5.9 = getelementptr inbounds nuw i8, ptr %sk, i32 41, !dbg !3820
  %41 = load i8, ptr %arrayidx5.9, align 1, !dbg !3820
  %arrayidx6.9 = getelementptr inbounds nuw i8, ptr %key, i32 9, !dbg !3824
  store i8 %41, ptr %arrayidx6.9, align 1, !dbg !3823
    #dbg_value(i32 10, !3813, !DIExpression(), !3806)
  %arrayidx5.10 = getelementptr inbounds nuw i8, ptr %sk, i32 42, !dbg !3820
  %42 = load i8, ptr %arrayidx5.10, align 1, !dbg !3820
  %arrayidx6.10 = getelementptr inbounds nuw i8, ptr %key, i32 10, !dbg !3824
  store i8 %42, ptr %arrayidx6.10, align 1, !dbg !3823
    #dbg_value(i32 11, !3813, !DIExpression(), !3806)
  %arrayidx5.11 = getelementptr inbounds nuw i8, ptr %sk, i32 43, !dbg !3820
  %43 = load i8, ptr %arrayidx5.11, align 1, !dbg !3820
  %arrayidx6.11 = getelementptr inbounds nuw i8, ptr %key, i32 11, !dbg !3824
  store i8 %43, ptr %arrayidx6.11, align 1, !dbg !3823
    #dbg_value(i32 12, !3813, !DIExpression(), !3806)
  %arrayidx5.12 = getelementptr inbounds nuw i8, ptr %sk, i32 44, !dbg !3820
  %44 = load i8, ptr %arrayidx5.12, align 1, !dbg !3820
  %arrayidx6.12 = getelementptr inbounds nuw i8, ptr %key, i32 12, !dbg !3824
  store i8 %44, ptr %arrayidx6.12, align 1, !dbg !3823
    #dbg_value(i32 13, !3813, !DIExpression(), !3806)
  %arrayidx5.13 = getelementptr inbounds nuw i8, ptr %sk, i32 45, !dbg !3820
  %45 = load i8, ptr %arrayidx5.13, align 1, !dbg !3820
  %arrayidx6.13 = getelementptr inbounds nuw i8, ptr %key, i32 13, !dbg !3824
  store i8 %45, ptr %arrayidx6.13, align 1, !dbg !3823
    #dbg_value(i32 14, !3813, !DIExpression(), !3806)
  %arrayidx5.14 = getelementptr inbounds nuw i8, ptr %sk, i32 46, !dbg !3820
  %46 = load i8, ptr %arrayidx5.14, align 1, !dbg !3820
  %arrayidx6.14 = getelementptr inbounds nuw i8, ptr %key, i32 14, !dbg !3824
  store i8 %46, ptr %arrayidx6.14, align 1, !dbg !3823
    #dbg_value(i32 15, !3813, !DIExpression(), !3806)
  %arrayidx5.15 = getelementptr inbounds nuw i8, ptr %sk, i32 47, !dbg !3820
  %47 = load i8, ptr %arrayidx5.15, align 1, !dbg !3820
  %arrayidx6.15 = getelementptr inbounds nuw i8, ptr %key, i32 15, !dbg !3824
  store i8 %47, ptr %arrayidx6.15, align 1, !dbg !3823
    #dbg_value(i32 16, !3813, !DIExpression(), !3806)
  %arrayidx5.16 = getelementptr inbounds nuw i8, ptr %sk, i32 48, !dbg !3820
  %48 = load i8, ptr %arrayidx5.16, align 1, !dbg !3820
  %arrayidx6.16 = getelementptr inbounds nuw i8, ptr %key, i32 16, !dbg !3824
  store i8 %48, ptr %arrayidx6.16, align 1, !dbg !3823
    #dbg_value(i32 17, !3813, !DIExpression(), !3806)
  %arrayidx5.17 = getelementptr inbounds nuw i8, ptr %sk, i32 49, !dbg !3820
  %49 = load i8, ptr %arrayidx5.17, align 1, !dbg !3820
  %arrayidx6.17 = getelementptr inbounds nuw i8, ptr %key, i32 17, !dbg !3824
  store i8 %49, ptr %arrayidx6.17, align 1, !dbg !3823
    #dbg_value(i32 18, !3813, !DIExpression(), !3806)
  %arrayidx5.18 = getelementptr inbounds nuw i8, ptr %sk, i32 50, !dbg !3820
  %50 = load i8, ptr %arrayidx5.18, align 1, !dbg !3820
  %arrayidx6.18 = getelementptr inbounds nuw i8, ptr %key, i32 18, !dbg !3824
  store i8 %50, ptr %arrayidx6.18, align 1, !dbg !3823
    #dbg_value(i32 19, !3813, !DIExpression(), !3806)
  %arrayidx5.19 = getelementptr inbounds nuw i8, ptr %sk, i32 51, !dbg !3820
  %51 = load i8, ptr %arrayidx5.19, align 1, !dbg !3820
  %arrayidx6.19 = getelementptr inbounds nuw i8, ptr %key, i32 19, !dbg !3824
  store i8 %51, ptr %arrayidx6.19, align 1, !dbg !3823
    #dbg_value(i32 20, !3813, !DIExpression(), !3806)
  %arrayidx5.20 = getelementptr inbounds nuw i8, ptr %sk, i32 52, !dbg !3820
  %52 = load i8, ptr %arrayidx5.20, align 1, !dbg !3820
  %arrayidx6.20 = getelementptr inbounds nuw i8, ptr %key, i32 20, !dbg !3824
  store i8 %52, ptr %arrayidx6.20, align 1, !dbg !3823
    #dbg_value(i32 21, !3813, !DIExpression(), !3806)
  %arrayidx5.21 = getelementptr inbounds nuw i8, ptr %sk, i32 53, !dbg !3820
  %53 = load i8, ptr %arrayidx5.21, align 1, !dbg !3820
  %arrayidx6.21 = getelementptr inbounds nuw i8, ptr %key, i32 21, !dbg !3824
  store i8 %53, ptr %arrayidx6.21, align 1, !dbg !3823
    #dbg_value(i32 22, !3813, !DIExpression(), !3806)
  %arrayidx5.22 = getelementptr inbounds nuw i8, ptr %sk, i32 54, !dbg !3820
  %54 = load i8, ptr %arrayidx5.22, align 1, !dbg !3820
  %arrayidx6.22 = getelementptr inbounds nuw i8, ptr %key, i32 22, !dbg !3824
  store i8 %54, ptr %arrayidx6.22, align 1, !dbg !3823
    #dbg_value(i32 23, !3813, !DIExpression(), !3806)
  %arrayidx5.23 = getelementptr inbounds nuw i8, ptr %sk, i32 55, !dbg !3820
  %55 = load i8, ptr %arrayidx5.23, align 1, !dbg !3820
  %arrayidx6.23 = getelementptr inbounds nuw i8, ptr %key, i32 23, !dbg !3824
  store i8 %55, ptr %arrayidx6.23, align 1, !dbg !3823
    #dbg_value(i32 24, !3813, !DIExpression(), !3806)
  %arrayidx5.24 = getelementptr inbounds nuw i8, ptr %sk, i32 56, !dbg !3820
  %56 = load i8, ptr %arrayidx5.24, align 1, !dbg !3820
  %arrayidx6.24 = getelementptr inbounds nuw i8, ptr %key, i32 24, !dbg !3824
  store i8 %56, ptr %arrayidx6.24, align 1, !dbg !3823
    #dbg_value(i32 25, !3813, !DIExpression(), !3806)
  %arrayidx5.25 = getelementptr inbounds nuw i8, ptr %sk, i32 57, !dbg !3820
  %57 = load i8, ptr %arrayidx5.25, align 1, !dbg !3820
  %arrayidx6.25 = getelementptr inbounds nuw i8, ptr %key, i32 25, !dbg !3824
  store i8 %57, ptr %arrayidx6.25, align 1, !dbg !3823
    #dbg_value(i32 26, !3813, !DIExpression(), !3806)
  %arrayidx5.26 = getelementptr inbounds nuw i8, ptr %sk, i32 58, !dbg !3820
  %58 = load i8, ptr %arrayidx5.26, align 1, !dbg !3820
  %arrayidx6.26 = getelementptr inbounds nuw i8, ptr %key, i32 26, !dbg !3824
  store i8 %58, ptr %arrayidx6.26, align 1, !dbg !3823
    #dbg_value(i32 27, !3813, !DIExpression(), !3806)
  %arrayidx5.27 = getelementptr inbounds nuw i8, ptr %sk, i32 59, !dbg !3820
  %59 = load i8, ptr %arrayidx5.27, align 1, !dbg !3820
  %arrayidx6.27 = getelementptr inbounds nuw i8, ptr %key, i32 27, !dbg !3824
  store i8 %59, ptr %arrayidx6.27, align 1, !dbg !3823
    #dbg_value(i32 28, !3813, !DIExpression(), !3806)
  %arrayidx5.28 = getelementptr inbounds nuw i8, ptr %sk, i32 60, !dbg !3820
  %60 = load i8, ptr %arrayidx5.28, align 1, !dbg !3820
  %arrayidx6.28 = getelementptr inbounds nuw i8, ptr %key, i32 28, !dbg !3824
  store i8 %60, ptr %arrayidx6.28, align 1, !dbg !3823
    #dbg_value(i32 29, !3813, !DIExpression(), !3806)
  %arrayidx5.29 = getelementptr inbounds nuw i8, ptr %sk, i32 61, !dbg !3820
  %61 = load i8, ptr %arrayidx5.29, align 1, !dbg !3820
  %arrayidx6.29 = getelementptr inbounds nuw i8, ptr %key, i32 29, !dbg !3824
  store i8 %61, ptr %arrayidx6.29, align 1, !dbg !3823
    #dbg_value(i32 30, !3813, !DIExpression(), !3806)
  %arrayidx5.30 = getelementptr inbounds nuw i8, ptr %sk, i32 62, !dbg !3820
  %62 = load i8, ptr %arrayidx5.30, align 1, !dbg !3820
  %arrayidx6.30 = getelementptr inbounds nuw i8, ptr %key, i32 30, !dbg !3824
  store i8 %62, ptr %arrayidx6.30, align 1, !dbg !3823
    #dbg_value(i32 31, !3813, !DIExpression(), !3806)
  %arrayidx5.31 = getelementptr inbounds nuw i8, ptr %sk, i32 63, !dbg !3820
  %63 = load i8, ptr %arrayidx5.31, align 1, !dbg !3820
  %arrayidx6.31 = getelementptr inbounds nuw i8, ptr %key, i32 31, !dbg !3824
  store i8 %63, ptr %arrayidx6.31, align 1, !dbg !3823
    #dbg_value(i32 32, !3813, !DIExpression(), !3806)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sk, i32 64, !dbg !3825
    #dbg_value(ptr %add.ptr10, !3812, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
  %tr43 = ptrtoint ptr %tr to i32, !dbg !3814
  %sk44 = ptrtoint ptr %sk to i32, !dbg !3814
  %64 = add i32 %tr43, -64, !dbg !3826
  %65 = sub i32 %64, %sk44, !dbg !3826
  %diff.check = icmp ult i32 %65, 4, !dbg !3826
  br i1 %diff.check, label %for.body13, label %vector.body, !dbg !3826

vector.body:                                      ; preds = %entry
  %wide.load = load <4 x i8>, ptr %add.ptr10, align 1, !dbg !3828
  store <4 x i8> %wide.load, ptr %tr, align 1, !dbg !3830
  %66 = getelementptr inbounds nuw i8, ptr %sk, i32 68, !dbg !3828
  %wide.load.1 = load <4 x i8>, ptr %66, align 1, !dbg !3828
  %67 = getelementptr inbounds nuw i8, ptr %tr, i32 4, !dbg !3831
  store <4 x i8> %wide.load.1, ptr %67, align 1, !dbg !3830
  %68 = getelementptr inbounds nuw i8, ptr %sk, i32 72, !dbg !3828
  %wide.load.2 = load <4 x i8>, ptr %68, align 1, !dbg !3828
  %69 = getelementptr inbounds nuw i8, ptr %tr, i32 8, !dbg !3831
  store <4 x i8> %wide.load.2, ptr %69, align 1, !dbg !3830
  %70 = getelementptr inbounds nuw i8, ptr %sk, i32 76, !dbg !3828
  %wide.load.3 = load <4 x i8>, ptr %70, align 1, !dbg !3828
  %71 = getelementptr inbounds nuw i8, ptr %tr, i32 12, !dbg !3831
  store <4 x i8> %wide.load.3, ptr %71, align 1, !dbg !3830
  %72 = getelementptr inbounds nuw i8, ptr %sk, i32 80, !dbg !3828
  %wide.load.4 = load <4 x i8>, ptr %72, align 1, !dbg !3828
  %73 = getelementptr inbounds nuw i8, ptr %tr, i32 16, !dbg !3831
  store <4 x i8> %wide.load.4, ptr %73, align 1, !dbg !3830
  %74 = getelementptr inbounds nuw i8, ptr %sk, i32 84, !dbg !3828
  %wide.load.5 = load <4 x i8>, ptr %74, align 1, !dbg !3828
  %75 = getelementptr inbounds nuw i8, ptr %tr, i32 20, !dbg !3831
  store <4 x i8> %wide.load.5, ptr %75, align 1, !dbg !3830
  %76 = getelementptr inbounds nuw i8, ptr %sk, i32 88, !dbg !3828
  %wide.load.6 = load <4 x i8>, ptr %76, align 1, !dbg !3828
  %77 = getelementptr inbounds nuw i8, ptr %tr, i32 24, !dbg !3831
  store <4 x i8> %wide.load.6, ptr %77, align 1, !dbg !3830
  %78 = getelementptr inbounds nuw i8, ptr %sk, i32 92, !dbg !3828
  %wide.load.7 = load <4 x i8>, ptr %78, align 1, !dbg !3828
  %79 = getelementptr inbounds nuw i8, ptr %tr, i32 28, !dbg !3831
  store <4 x i8> %wide.load.7, ptr %79, align 1, !dbg !3830
  %80 = getelementptr inbounds nuw i8, ptr %sk, i32 96, !dbg !3828
  %wide.load.8 = load <4 x i8>, ptr %80, align 1, !dbg !3828
  %81 = getelementptr inbounds nuw i8, ptr %tr, i32 32, !dbg !3831
  store <4 x i8> %wide.load.8, ptr %81, align 1, !dbg !3830
  %82 = getelementptr inbounds nuw i8, ptr %sk, i32 100, !dbg !3828
  %wide.load.9 = load <4 x i8>, ptr %82, align 1, !dbg !3828
  %83 = getelementptr inbounds nuw i8, ptr %tr, i32 36, !dbg !3831
  store <4 x i8> %wide.load.9, ptr %83, align 1, !dbg !3830
  %84 = getelementptr inbounds nuw i8, ptr %sk, i32 104, !dbg !3828
  %wide.load.10 = load <4 x i8>, ptr %84, align 1, !dbg !3828
  %85 = getelementptr inbounds nuw i8, ptr %tr, i32 40, !dbg !3831
  store <4 x i8> %wide.load.10, ptr %85, align 1, !dbg !3830
  %86 = getelementptr inbounds nuw i8, ptr %sk, i32 108, !dbg !3828
  %wide.load.11 = load <4 x i8>, ptr %86, align 1, !dbg !3828
  %87 = getelementptr inbounds nuw i8, ptr %tr, i32 44, !dbg !3831
  store <4 x i8> %wide.load.11, ptr %87, align 1, !dbg !3830
  %88 = getelementptr inbounds nuw i8, ptr %sk, i32 112, !dbg !3828
  %wide.load.12 = load <4 x i8>, ptr %88, align 1, !dbg !3828
  %89 = getelementptr inbounds nuw i8, ptr %tr, i32 48, !dbg !3831
  store <4 x i8> %wide.load.12, ptr %89, align 1, !dbg !3830
  %90 = getelementptr inbounds nuw i8, ptr %sk, i32 116, !dbg !3828
  %wide.load.13 = load <4 x i8>, ptr %90, align 1, !dbg !3828
  %91 = getelementptr inbounds nuw i8, ptr %tr, i32 52, !dbg !3831
  store <4 x i8> %wide.load.13, ptr %91, align 1, !dbg !3830
  %92 = getelementptr inbounds nuw i8, ptr %sk, i32 120, !dbg !3828
  %wide.load.14 = load <4 x i8>, ptr %92, align 1, !dbg !3828
  %93 = getelementptr inbounds nuw i8, ptr %tr, i32 56, !dbg !3831
  store <4 x i8> %wide.load.14, ptr %93, align 1, !dbg !3830
  %94 = getelementptr inbounds nuw i8, ptr %sk, i32 124, !dbg !3828
  %wide.load.15 = load <4 x i8>, ptr %94, align 1, !dbg !3828
  %95 = getelementptr inbounds nuw i8, ptr %tr, i32 60, !dbg !3831
  store <4 x i8> %wide.load.15, ptr %95, align 1, !dbg !3830
  br label %for.end18, !dbg !3832

for.body13:                                       ; preds = %entry, %for.body13
  %i.236 = phi i32 [ %inc17, %for.body13 ], [ 0, %entry ]
    #dbg_value(i32 %i.236, !3813, !DIExpression(), !3806)
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %i.236, !dbg !3828
  %96 = load i8, ptr %arrayidx14, align 1, !dbg !3828
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %tr, i32 %i.236, !dbg !3831
  store i8 %96, ptr %arrayidx15, align 1, !dbg !3830
  %inc17 = add nuw nsw i32 %i.236, 1, !dbg !3833
    #dbg_value(i32 %inc17, !3813, !DIExpression(), !3806)
  %exitcond.not = icmp eq i32 %inc17, 64, !dbg !3834
  br i1 %exitcond.not, label %for.end18, label %for.body13, !dbg !3826, !llvm.loop !3835

for.end18:                                        ; preds = %for.body13, %vector.body
  %add.ptr19 = getelementptr inbounds nuw i8, ptr %sk, i32 128, !dbg !3832
    #dbg_value(ptr %add.ptr19, !3812, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
  tail call void @pqcrystals_dilithium2_ref_polyeta_unpack(ptr noundef %s1, ptr noundef nonnull %add.ptr19) #10, !dbg !3837
    #dbg_value(i32 1, !3813, !DIExpression(), !3806)
  %arrayidx23.1 = getelementptr inbounds nuw i8, ptr %s1, i32 1024, !dbg !3840
  %add.ptr24.1 = getelementptr inbounds nuw i8, ptr %sk, i32 224, !dbg !3841
  tail call void @pqcrystals_dilithium2_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.1, ptr noundef nonnull %add.ptr24.1) #10, !dbg !3837
    #dbg_value(i32 2, !3813, !DIExpression(), !3806)
  %arrayidx23.2 = getelementptr inbounds nuw i8, ptr %s1, i32 2048, !dbg !3840
  %add.ptr24.2 = getelementptr inbounds nuw i8, ptr %sk, i32 320, !dbg !3841
  tail call void @pqcrystals_dilithium2_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.2, ptr noundef nonnull %add.ptr24.2) #10, !dbg !3837
    #dbg_value(i32 3, !3813, !DIExpression(), !3806)
  %arrayidx23.3 = getelementptr inbounds nuw i8, ptr %s1, i32 3072, !dbg !3840
  %add.ptr24.3 = getelementptr inbounds nuw i8, ptr %sk, i32 416, !dbg !3841
  tail call void @pqcrystals_dilithium2_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.3, ptr noundef nonnull %add.ptr24.3) #10, !dbg !3837
    #dbg_value(i32 4, !3813, !DIExpression(), !3806)
  %add.ptr28 = getelementptr inbounds nuw i8, ptr %sk, i32 512, !dbg !3842
    #dbg_value(ptr %add.ptr28, !3812, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
  tail call void @pqcrystals_dilithium2_ref_polyeta_unpack(ptr noundef %s2, ptr noundef nonnull %add.ptr28) #10, !dbg !3843
    #dbg_value(i32 1, !3813, !DIExpression(), !3806)
  %arrayidx32.1 = getelementptr inbounds nuw i8, ptr %s2, i32 1024, !dbg !3846
  %add.ptr34.1 = getelementptr inbounds nuw i8, ptr %sk, i32 608, !dbg !3847
  tail call void @pqcrystals_dilithium2_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.1, ptr noundef nonnull %add.ptr34.1) #10, !dbg !3843
    #dbg_value(i32 2, !3813, !DIExpression(), !3806)
  %arrayidx32.2 = getelementptr inbounds nuw i8, ptr %s2, i32 2048, !dbg !3846
  %add.ptr34.2 = getelementptr inbounds nuw i8, ptr %sk, i32 704, !dbg !3847
  tail call void @pqcrystals_dilithium2_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.2, ptr noundef nonnull %add.ptr34.2) #10, !dbg !3843
    #dbg_value(i32 3, !3813, !DIExpression(), !3806)
  %arrayidx32.3 = getelementptr inbounds nuw i8, ptr %s2, i32 3072, !dbg !3846
  %add.ptr34.3 = getelementptr inbounds nuw i8, ptr %sk, i32 800, !dbg !3847
  tail call void @pqcrystals_dilithium2_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.3, ptr noundef nonnull %add.ptr34.3) #10, !dbg !3843
    #dbg_value(i32 4, !3813, !DIExpression(), !3806)
  %add.ptr38 = getelementptr inbounds nuw i8, ptr %sk, i32 896, !dbg !3848
    #dbg_value(ptr %add.ptr38, !3812, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
    #dbg_value(i32 0, !3813, !DIExpression(), !3806)
  tail call void @pqcrystals_dilithium2_ref_polyt0_unpack(ptr noundef %t0, ptr noundef nonnull %add.ptr38) #10, !dbg !3849
    #dbg_value(i32 1, !3813, !DIExpression(), !3806)
  %arrayidx42.1 = getelementptr inbounds nuw i8, ptr %t0, i32 1024, !dbg !3852
  %add.ptr44.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1312, !dbg !3853
  tail call void @pqcrystals_dilithium2_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.1, ptr noundef nonnull %add.ptr44.1) #10, !dbg !3849
    #dbg_value(i32 2, !3813, !DIExpression(), !3806)
  %arrayidx42.2 = getelementptr inbounds nuw i8, ptr %t0, i32 2048, !dbg !3852
  %add.ptr44.2 = getelementptr inbounds nuw i8, ptr %sk, i32 1728, !dbg !3853
  tail call void @pqcrystals_dilithium2_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.2, ptr noundef nonnull %add.ptr44.2) #10, !dbg !3849
    #dbg_value(i32 3, !3813, !DIExpression(), !3806)
  %arrayidx42.3 = getelementptr inbounds nuw i8, ptr %t0, i32 3072, !dbg !3852
  %add.ptr44.3 = getelementptr inbounds nuw i8, ptr %sk, i32 2144, !dbg !3853
  tail call void @pqcrystals_dilithium2_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.3, ptr noundef nonnull %add.ptr44.3) #10, !dbg !3849
    #dbg_value(i32 4, !3813, !DIExpression(), !3806)
  ret void, !dbg !3854
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium2_ref_pack_sig(ptr nocapture noundef writeonly initializes((0, 32)) %sig, ptr nocapture noundef readonly %c, ptr nocapture noundef readonly %z, ptr nocapture noundef readonly %h) local_unnamed_addr #2 !dbg !3855 {
entry:
    #dbg_value(ptr %sig, !3858, !DIExpression(), !3859)
    #dbg_value(ptr %c, !3860, !DIExpression(), !3859)
    #dbg_value(ptr %z, !3861, !DIExpression(), !3859)
    #dbg_value(ptr %h, !3862, !DIExpression(), !3859)
    #dbg_value(i32 0, !3863, !DIExpression(), !3859)
    #dbg_value(i32 0, !3863, !DIExpression(), !3859)
  %0 = load i8, ptr %c, align 1, !dbg !3864
  store i8 %0, ptr %sig, align 1, !dbg !3867
    #dbg_value(i32 1, !3863, !DIExpression(), !3859)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %c, i32 1, !dbg !3864
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3864
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %sig, i32 1, !dbg !3868
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3867
    #dbg_value(i32 2, !3863, !DIExpression(), !3859)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %c, i32 2, !dbg !3864
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3864
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %sig, i32 2, !dbg !3868
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3867
    #dbg_value(i32 3, !3863, !DIExpression(), !3859)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %c, i32 3, !dbg !3864
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3864
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %sig, i32 3, !dbg !3868
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3867
    #dbg_value(i32 4, !3863, !DIExpression(), !3859)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %c, i32 4, !dbg !3864
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3864
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %sig, i32 4, !dbg !3868
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3867
    #dbg_value(i32 5, !3863, !DIExpression(), !3859)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %c, i32 5, !dbg !3864
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3864
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %sig, i32 5, !dbg !3868
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3867
    #dbg_value(i32 6, !3863, !DIExpression(), !3859)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %c, i32 6, !dbg !3864
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3864
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %sig, i32 6, !dbg !3868
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3867
    #dbg_value(i32 7, !3863, !DIExpression(), !3859)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %c, i32 7, !dbg !3864
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3864
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %sig, i32 7, !dbg !3868
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3867
    #dbg_value(i32 8, !3863, !DIExpression(), !3859)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %c, i32 8, !dbg !3864
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3864
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %sig, i32 8, !dbg !3868
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3867
    #dbg_value(i32 9, !3863, !DIExpression(), !3859)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %c, i32 9, !dbg !3864
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3864
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %sig, i32 9, !dbg !3868
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3867
    #dbg_value(i32 10, !3863, !DIExpression(), !3859)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %c, i32 10, !dbg !3864
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3864
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %sig, i32 10, !dbg !3868
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3867
    #dbg_value(i32 11, !3863, !DIExpression(), !3859)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %c, i32 11, !dbg !3864
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3864
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %sig, i32 11, !dbg !3868
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3867
    #dbg_value(i32 12, !3863, !DIExpression(), !3859)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %c, i32 12, !dbg !3864
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3864
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %sig, i32 12, !dbg !3868
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3867
    #dbg_value(i32 13, !3863, !DIExpression(), !3859)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %c, i32 13, !dbg !3864
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3864
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %sig, i32 13, !dbg !3868
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3867
    #dbg_value(i32 14, !3863, !DIExpression(), !3859)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %c, i32 14, !dbg !3864
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3864
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %sig, i32 14, !dbg !3868
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3867
    #dbg_value(i32 15, !3863, !DIExpression(), !3859)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %c, i32 15, !dbg !3864
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3864
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %sig, i32 15, !dbg !3868
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3867
    #dbg_value(i32 16, !3863, !DIExpression(), !3859)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %c, i32 16, !dbg !3864
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3864
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %sig, i32 16, !dbg !3868
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3867
    #dbg_value(i32 17, !3863, !DIExpression(), !3859)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %c, i32 17, !dbg !3864
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3864
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %sig, i32 17, !dbg !3868
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3867
    #dbg_value(i32 18, !3863, !DIExpression(), !3859)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %c, i32 18, !dbg !3864
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3864
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %sig, i32 18, !dbg !3868
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3867
    #dbg_value(i32 19, !3863, !DIExpression(), !3859)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %c, i32 19, !dbg !3864
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3864
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %sig, i32 19, !dbg !3868
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3867
    #dbg_value(i32 20, !3863, !DIExpression(), !3859)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %c, i32 20, !dbg !3864
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3864
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %sig, i32 20, !dbg !3868
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3867
    #dbg_value(i32 21, !3863, !DIExpression(), !3859)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %c, i32 21, !dbg !3864
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3864
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %sig, i32 21, !dbg !3868
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3867
    #dbg_value(i32 22, !3863, !DIExpression(), !3859)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %c, i32 22, !dbg !3864
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3864
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %sig, i32 22, !dbg !3868
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3867
    #dbg_value(i32 23, !3863, !DIExpression(), !3859)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %c, i32 23, !dbg !3864
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3864
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %sig, i32 23, !dbg !3868
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3867
    #dbg_value(i32 24, !3863, !DIExpression(), !3859)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %c, i32 24, !dbg !3864
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3864
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %sig, i32 24, !dbg !3868
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3867
    #dbg_value(i32 25, !3863, !DIExpression(), !3859)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %c, i32 25, !dbg !3864
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3864
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %sig, i32 25, !dbg !3868
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3867
    #dbg_value(i32 26, !3863, !DIExpression(), !3859)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %c, i32 26, !dbg !3864
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3864
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %sig, i32 26, !dbg !3868
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3867
    #dbg_value(i32 27, !3863, !DIExpression(), !3859)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %c, i32 27, !dbg !3864
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3864
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %sig, i32 27, !dbg !3868
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3867
    #dbg_value(i32 28, !3863, !DIExpression(), !3859)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %c, i32 28, !dbg !3864
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3864
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %sig, i32 28, !dbg !3868
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3867
    #dbg_value(i32 29, !3863, !DIExpression(), !3859)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %c, i32 29, !dbg !3864
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3864
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %sig, i32 29, !dbg !3868
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3867
    #dbg_value(i32 30, !3863, !DIExpression(), !3859)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %c, i32 30, !dbg !3864
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3864
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %sig, i32 30, !dbg !3868
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3867
    #dbg_value(i32 31, !3863, !DIExpression(), !3859)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %c, i32 31, !dbg !3864
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3864
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %sig, i32 31, !dbg !3868
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3867
    #dbg_value(i32 32, !3863, !DIExpression(), !3859)
  %add.ptr = getelementptr inbounds nuw i8, ptr %sig, i32 32, !dbg !3869
    #dbg_value(ptr %add.ptr, !3858, !DIExpression(), !3859)
    #dbg_value(i32 0, !3863, !DIExpression(), !3859)
    #dbg_value(i32 0, !3863, !DIExpression(), !3859)
  tail call void @pqcrystals_dilithium2_ref_polyz_pack(ptr noundef nonnull %add.ptr, ptr noundef %z) #10, !dbg !3870
    #dbg_value(i32 1, !3863, !DIExpression(), !3859)
  %add.ptr5.1 = getelementptr inbounds nuw i8, ptr %sig, i32 608, !dbg !3873
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %z, i32 1024, !dbg !3874
  tail call void @pqcrystals_dilithium2_ref_polyz_pack(ptr noundef nonnull %add.ptr5.1, ptr noundef nonnull %arrayidx6.1) #10, !dbg !3870
    #dbg_value(i32 2, !3863, !DIExpression(), !3859)
  %add.ptr5.2 = getelementptr inbounds nuw i8, ptr %sig, i32 1184, !dbg !3873
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %z, i32 2048, !dbg !3874
  tail call void @pqcrystals_dilithium2_ref_polyz_pack(ptr noundef nonnull %add.ptr5.2, ptr noundef nonnull %arrayidx6.2) #10, !dbg !3870
    #dbg_value(i32 3, !3863, !DIExpression(), !3859)
  %add.ptr5.3 = getelementptr inbounds nuw i8, ptr %sig, i32 1760, !dbg !3873
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %z, i32 3072, !dbg !3874
  tail call void @pqcrystals_dilithium2_ref_polyz_pack(ptr noundef nonnull %add.ptr5.3, ptr noundef nonnull %arrayidx6.3) #10, !dbg !3870
    #dbg_value(i32 4, !3863, !DIExpression(), !3859)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sig, i32 2336, !dbg !3875
    #dbg_value(ptr %add.ptr10, !3858, !DIExpression(), !3859)
    #dbg_value(i32 0, !3863, !DIExpression(), !3859)
  store <4 x i8> zeroinitializer, ptr %add.ptr10, align 1, !dbg !3876
  %32 = getelementptr inbounds nuw i8, ptr %sig, i32 2340, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %32, align 1, !dbg !3876
  %33 = getelementptr inbounds nuw i8, ptr %sig, i32 2344, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %33, align 1, !dbg !3876
  %34 = getelementptr inbounds nuw i8, ptr %sig, i32 2348, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %34, align 1, !dbg !3876
  %35 = getelementptr inbounds nuw i8, ptr %sig, i32 2352, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %35, align 1, !dbg !3876
  %36 = getelementptr inbounds nuw i8, ptr %sig, i32 2356, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %36, align 1, !dbg !3876
  %37 = getelementptr inbounds nuw i8, ptr %sig, i32 2360, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %37, align 1, !dbg !3876
  %38 = getelementptr inbounds nuw i8, ptr %sig, i32 2364, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %38, align 1, !dbg !3876
  %39 = getelementptr inbounds nuw i8, ptr %sig, i32 2368, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %39, align 1, !dbg !3876
  %40 = getelementptr inbounds nuw i8, ptr %sig, i32 2372, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %40, align 1, !dbg !3876
  %41 = getelementptr inbounds nuw i8, ptr %sig, i32 2376, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %41, align 1, !dbg !3876
  %42 = getelementptr inbounds nuw i8, ptr %sig, i32 2380, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %42, align 1, !dbg !3876
  %43 = getelementptr inbounds nuw i8, ptr %sig, i32 2384, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %43, align 1, !dbg !3876
  %44 = getelementptr inbounds nuw i8, ptr %sig, i32 2388, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %44, align 1, !dbg !3876
  %45 = getelementptr inbounds nuw i8, ptr %sig, i32 2392, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %45, align 1, !dbg !3876
  %46 = getelementptr inbounds nuw i8, ptr %sig, i32 2396, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %46, align 1, !dbg !3876
  %47 = getelementptr inbounds nuw i8, ptr %sig, i32 2400, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %47, align 1, !dbg !3876
  %48 = getelementptr inbounds nuw i8, ptr %sig, i32 2404, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %48, align 1, !dbg !3876
  %49 = getelementptr inbounds nuw i8, ptr %sig, i32 2408, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %49, align 1, !dbg !3876
  %50 = getelementptr inbounds nuw i8, ptr %sig, i32 2412, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %50, align 1, !dbg !3876
  %51 = getelementptr inbounds nuw i8, ptr %sig, i32 2416, !dbg !3879
  store <4 x i8> zeroinitializer, ptr %51, align 1, !dbg !3876
  br label %for.body23, !dbg !3880

for.body23:                                       ; preds = %entry, %for.inc29
  %k.129 = phi i32 [ %k.2, %for.inc29 ], [ 0, %entry ]
  %j.028 = phi i32 [ %inc30, %for.inc29 ], [ 0, %entry ]
    #dbg_value(i32 %k.129, !3885, !DIExpression(), !3859)
    #dbg_value(i32 %j.028, !3886, !DIExpression(), !3859)
  %arrayidx25 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 0, i32 %j.028, !dbg !3887
  %52 = load i32, ptr %arrayidx25, align 4, !dbg !3887
  %cmp26.not = icmp eq i32 %52, 0, !dbg !3890
  br i1 %cmp26.not, label %for.inc29, label %if.then, !dbg !3890

if.then:                                          ; preds = %for.body23
  %conv = trunc nuw i32 %j.028 to i8, !dbg !3891
  %inc27 = add i32 %k.129, 1, !dbg !3892
    #dbg_value(i32 %inc27, !3885, !DIExpression(), !3859)
  %arrayidx28 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129, !dbg !3893
  store i8 %conv, ptr %arrayidx28, align 1, !dbg !3894
  br label %for.inc29, !dbg !3893

for.inc29:                                        ; preds = %for.body23, %if.then
  %k.2 = phi i32 [ %inc27, %if.then ], [ %k.129, %for.body23 ], !dbg !3859
    #dbg_value(i32 %k.2, !3885, !DIExpression(), !3859)
  %inc30 = add nuw nsw i32 %j.028, 1, !dbg !3895
    #dbg_value(i32 %inc30, !3886, !DIExpression(), !3859)
  %exitcond32.not = icmp eq i32 %inc30, 256, !dbg !3896
  br i1 %exitcond32.not, label %for.end31, label %for.body23, !dbg !3880, !llvm.loop !3897

for.end31:                                        ; preds = %for.inc29
  %conv32 = trunc i32 %k.2 to i8, !dbg !3899
  %arrayidx33 = getelementptr inbounds nuw i8, ptr %sig, i32 2416, !dbg !3900
  store i8 %conv32, ptr %arrayidx33, align 1, !dbg !3901
    #dbg_value(i32 %k.2, !3885, !DIExpression(), !3859)
    #dbg_value(i32 1, !3863, !DIExpression(), !3859)
    #dbg_value(i32 0, !3886, !DIExpression(), !3859)
  br label %for.body23.1, !dbg !3880

for.body23.1:                                     ; preds = %for.inc29.1, %for.end31
  %k.129.1 = phi i32 [ %k.2, %for.end31 ], [ %k.2.1, %for.inc29.1 ]
  %j.028.1 = phi i32 [ 0, %for.end31 ], [ %inc30.1, %for.inc29.1 ]
    #dbg_value(i32 %k.129.1, !3885, !DIExpression(), !3859)
    #dbg_value(i32 %j.028.1, !3886, !DIExpression(), !3859)
  %arrayidx25.1 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 1, i32 %j.028.1, !dbg !3887
  %53 = load i32, ptr %arrayidx25.1, align 4, !dbg !3887
  %cmp26.not.1 = icmp eq i32 %53, 0, !dbg !3890
  br i1 %cmp26.not.1, label %for.inc29.1, label %if.then.1, !dbg !3890

if.then.1:                                        ; preds = %for.body23.1
  %conv.1 = trunc nuw i32 %j.028.1 to i8, !dbg !3891
  %inc27.1 = add i32 %k.129.1, 1, !dbg !3892
    #dbg_value(i32 %inc27.1, !3885, !DIExpression(), !3859)
  %arrayidx28.1 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.1, !dbg !3893
  store i8 %conv.1, ptr %arrayidx28.1, align 1, !dbg !3894
  br label %for.inc29.1, !dbg !3893

for.inc29.1:                                      ; preds = %if.then.1, %for.body23.1
  %k.2.1 = phi i32 [ %inc27.1, %if.then.1 ], [ %k.129.1, %for.body23.1 ], !dbg !3859
    #dbg_value(i32 %k.2.1, !3885, !DIExpression(), !3859)
  %inc30.1 = add nuw nsw i32 %j.028.1, 1, !dbg !3895
    #dbg_value(i32 %inc30.1, !3886, !DIExpression(), !3859)
  %exitcond32.1.not = icmp eq i32 %inc30.1, 256, !dbg !3896
  br i1 %exitcond32.1.not, label %for.end31.1, label %for.body23.1, !dbg !3880, !llvm.loop !3897

for.end31.1:                                      ; preds = %for.inc29.1
  %conv32.1 = trunc i32 %k.2.1 to i8, !dbg !3899
  %arrayidx33.1 = getelementptr inbounds nuw i8, ptr %sig, i32 2417, !dbg !3900
  store i8 %conv32.1, ptr %arrayidx33.1, align 1, !dbg !3901
    #dbg_value(i32 %k.2.1, !3885, !DIExpression(), !3859)
    #dbg_value(i32 2, !3863, !DIExpression(), !3859)
    #dbg_value(i32 0, !3886, !DIExpression(), !3859)
  br label %for.body23.2, !dbg !3880

for.body23.2:                                     ; preds = %for.inc29.2, %for.end31.1
  %k.129.2 = phi i32 [ %k.2.1, %for.end31.1 ], [ %k.2.2, %for.inc29.2 ]
  %j.028.2 = phi i32 [ 0, %for.end31.1 ], [ %inc30.2, %for.inc29.2 ]
    #dbg_value(i32 %k.129.2, !3885, !DIExpression(), !3859)
    #dbg_value(i32 %j.028.2, !3886, !DIExpression(), !3859)
  %arrayidx25.2 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 2, i32 %j.028.2, !dbg !3887
  %54 = load i32, ptr %arrayidx25.2, align 4, !dbg !3887
  %cmp26.not.2 = icmp eq i32 %54, 0, !dbg !3890
  br i1 %cmp26.not.2, label %for.inc29.2, label %if.then.2, !dbg !3890

if.then.2:                                        ; preds = %for.body23.2
  %conv.2 = trunc nuw i32 %j.028.2 to i8, !dbg !3891
  %inc27.2 = add i32 %k.129.2, 1, !dbg !3892
    #dbg_value(i32 %inc27.2, !3885, !DIExpression(), !3859)
  %arrayidx28.2 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.2, !dbg !3893
  store i8 %conv.2, ptr %arrayidx28.2, align 1, !dbg !3894
  br label %for.inc29.2, !dbg !3893

for.inc29.2:                                      ; preds = %if.then.2, %for.body23.2
  %k.2.2 = phi i32 [ %inc27.2, %if.then.2 ], [ %k.129.2, %for.body23.2 ], !dbg !3859
    #dbg_value(i32 %k.2.2, !3885, !DIExpression(), !3859)
  %inc30.2 = add nuw nsw i32 %j.028.2, 1, !dbg !3895
    #dbg_value(i32 %inc30.2, !3886, !DIExpression(), !3859)
  %exitcond32.2.not = icmp eq i32 %inc30.2, 256, !dbg !3896
  br i1 %exitcond32.2.not, label %for.end31.2, label %for.body23.2, !dbg !3880, !llvm.loop !3897

for.end31.2:                                      ; preds = %for.inc29.2
  %conv32.2 = trunc i32 %k.2.2 to i8, !dbg !3899
  %arrayidx33.2 = getelementptr inbounds nuw i8, ptr %sig, i32 2418, !dbg !3900
  store i8 %conv32.2, ptr %arrayidx33.2, align 1, !dbg !3901
    #dbg_value(i32 %k.2.2, !3885, !DIExpression(), !3859)
    #dbg_value(i32 3, !3863, !DIExpression(), !3859)
    #dbg_value(i32 0, !3886, !DIExpression(), !3859)
  br label %for.body23.3, !dbg !3880

for.body23.3:                                     ; preds = %for.inc29.3, %for.end31.2
  %k.129.3 = phi i32 [ %k.2.2, %for.end31.2 ], [ %k.2.3, %for.inc29.3 ]
  %j.028.3 = phi i32 [ 0, %for.end31.2 ], [ %inc30.3, %for.inc29.3 ]
    #dbg_value(i32 %k.129.3, !3885, !DIExpression(), !3859)
    #dbg_value(i32 %j.028.3, !3886, !DIExpression(), !3859)
  %arrayidx25.3 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 3, i32 %j.028.3, !dbg !3887
  %55 = load i32, ptr %arrayidx25.3, align 4, !dbg !3887
  %cmp26.not.3 = icmp eq i32 %55, 0, !dbg !3890
  br i1 %cmp26.not.3, label %for.inc29.3, label %if.then.3, !dbg !3890

if.then.3:                                        ; preds = %for.body23.3
  %conv.3 = trunc nuw i32 %j.028.3 to i8, !dbg !3891
  %inc27.3 = add i32 %k.129.3, 1, !dbg !3892
    #dbg_value(i32 %inc27.3, !3885, !DIExpression(), !3859)
  %arrayidx28.3 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.3, !dbg !3893
  store i8 %conv.3, ptr %arrayidx28.3, align 1, !dbg !3894
  br label %for.inc29.3, !dbg !3893

for.inc29.3:                                      ; preds = %if.then.3, %for.body23.3
  %k.2.3 = phi i32 [ %inc27.3, %if.then.3 ], [ %k.129.3, %for.body23.3 ], !dbg !3859
    #dbg_value(i32 %k.2.3, !3885, !DIExpression(), !3859)
  %inc30.3 = add nuw nsw i32 %j.028.3, 1, !dbg !3895
    #dbg_value(i32 %inc30.3, !3886, !DIExpression(), !3859)
  %exitcond32.3.not = icmp eq i32 %inc30.3, 256, !dbg !3896
  br i1 %exitcond32.3.not, label %for.end31.3, label %for.body23.3, !dbg !3880, !llvm.loop !3897

for.end31.3:                                      ; preds = %for.inc29.3
  %conv32.3 = trunc i32 %k.2.3 to i8, !dbg !3899
  %arrayidx33.3 = getelementptr inbounds nuw i8, ptr %sig, i32 2419, !dbg !3900
  store i8 %conv32.3, ptr %arrayidx33.3, align 1, !dbg !3901
    #dbg_value(i32 %k.2.3, !3885, !DIExpression(), !3859)
    #dbg_value(i32 4, !3863, !DIExpression(), !3859)
  ret void, !dbg !3902
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium2_ref_unpack_sig(ptr nocapture noundef writeonly initializes((0, 32)) %c, ptr nocapture noundef writeonly %z, ptr nocapture noundef writeonly %h, ptr nocapture noundef readonly %sig) local_unnamed_addr #2 !dbg !3903 {
entry:
    #dbg_value(ptr %c, !3906, !DIExpression(), !3907)
    #dbg_value(ptr %z, !3908, !DIExpression(), !3907)
    #dbg_value(ptr %h, !3909, !DIExpression(), !3907)
    #dbg_value(ptr %sig, !3910, !DIExpression(), !3907)
    #dbg_value(i32 0, !3911, !DIExpression(), !3907)
  %0 = load i8, ptr %sig, align 1, !dbg !3912
  store i8 %0, ptr %c, align 1, !dbg !3915
    #dbg_value(i32 1, !3911, !DIExpression(), !3907)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %sig, i32 1, !dbg !3912
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3912
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %c, i32 1, !dbg !3916
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3915
    #dbg_value(i32 2, !3911, !DIExpression(), !3907)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %sig, i32 2, !dbg !3912
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3912
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %c, i32 2, !dbg !3916
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3915
    #dbg_value(i32 3, !3911, !DIExpression(), !3907)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %sig, i32 3, !dbg !3912
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3912
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %c, i32 3, !dbg !3916
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3915
    #dbg_value(i32 4, !3911, !DIExpression(), !3907)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %sig, i32 4, !dbg !3912
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3912
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %c, i32 4, !dbg !3916
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3915
    #dbg_value(i32 5, !3911, !DIExpression(), !3907)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %sig, i32 5, !dbg !3912
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3912
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %c, i32 5, !dbg !3916
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3915
    #dbg_value(i32 6, !3911, !DIExpression(), !3907)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %sig, i32 6, !dbg !3912
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3912
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %c, i32 6, !dbg !3916
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3915
    #dbg_value(i32 7, !3911, !DIExpression(), !3907)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %sig, i32 7, !dbg !3912
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3912
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %c, i32 7, !dbg !3916
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3915
    #dbg_value(i32 8, !3911, !DIExpression(), !3907)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %sig, i32 8, !dbg !3912
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3912
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %c, i32 8, !dbg !3916
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3915
    #dbg_value(i32 9, !3911, !DIExpression(), !3907)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %sig, i32 9, !dbg !3912
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3912
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %c, i32 9, !dbg !3916
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3915
    #dbg_value(i32 10, !3911, !DIExpression(), !3907)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %sig, i32 10, !dbg !3912
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3912
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %c, i32 10, !dbg !3916
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3915
    #dbg_value(i32 11, !3911, !DIExpression(), !3907)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %sig, i32 11, !dbg !3912
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3912
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %c, i32 11, !dbg !3916
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3915
    #dbg_value(i32 12, !3911, !DIExpression(), !3907)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %sig, i32 12, !dbg !3912
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3912
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %c, i32 12, !dbg !3916
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3915
    #dbg_value(i32 13, !3911, !DIExpression(), !3907)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %sig, i32 13, !dbg !3912
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3912
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %c, i32 13, !dbg !3916
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3915
    #dbg_value(i32 14, !3911, !DIExpression(), !3907)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %sig, i32 14, !dbg !3912
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3912
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %c, i32 14, !dbg !3916
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3915
    #dbg_value(i32 15, !3911, !DIExpression(), !3907)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %sig, i32 15, !dbg !3912
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3912
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %c, i32 15, !dbg !3916
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3915
    #dbg_value(i32 16, !3911, !DIExpression(), !3907)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %sig, i32 16, !dbg !3912
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3912
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %c, i32 16, !dbg !3916
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3915
    #dbg_value(i32 17, !3911, !DIExpression(), !3907)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %sig, i32 17, !dbg !3912
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3912
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %c, i32 17, !dbg !3916
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3915
    #dbg_value(i32 18, !3911, !DIExpression(), !3907)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %sig, i32 18, !dbg !3912
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3912
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %c, i32 18, !dbg !3916
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3915
    #dbg_value(i32 19, !3911, !DIExpression(), !3907)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %sig, i32 19, !dbg !3912
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3912
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %c, i32 19, !dbg !3916
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3915
    #dbg_value(i32 20, !3911, !DIExpression(), !3907)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %sig, i32 20, !dbg !3912
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3912
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %c, i32 20, !dbg !3916
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3915
    #dbg_value(i32 21, !3911, !DIExpression(), !3907)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %sig, i32 21, !dbg !3912
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3912
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %c, i32 21, !dbg !3916
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3915
    #dbg_value(i32 22, !3911, !DIExpression(), !3907)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %sig, i32 22, !dbg !3912
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3912
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %c, i32 22, !dbg !3916
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3915
    #dbg_value(i32 23, !3911, !DIExpression(), !3907)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %sig, i32 23, !dbg !3912
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3912
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %c, i32 23, !dbg !3916
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3915
    #dbg_value(i32 24, !3911, !DIExpression(), !3907)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %sig, i32 24, !dbg !3912
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3912
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %c, i32 24, !dbg !3916
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3915
    #dbg_value(i32 25, !3911, !DIExpression(), !3907)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %sig, i32 25, !dbg !3912
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3912
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %c, i32 25, !dbg !3916
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3915
    #dbg_value(i32 26, !3911, !DIExpression(), !3907)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %sig, i32 26, !dbg !3912
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3912
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %c, i32 26, !dbg !3916
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3915
    #dbg_value(i32 27, !3911, !DIExpression(), !3907)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %sig, i32 27, !dbg !3912
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3912
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %c, i32 27, !dbg !3916
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3915
    #dbg_value(i32 28, !3911, !DIExpression(), !3907)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %sig, i32 28, !dbg !3912
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3912
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %c, i32 28, !dbg !3916
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3915
    #dbg_value(i32 29, !3911, !DIExpression(), !3907)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %sig, i32 29, !dbg !3912
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3912
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %c, i32 29, !dbg !3916
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3915
    #dbg_value(i32 30, !3911, !DIExpression(), !3907)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %sig, i32 30, !dbg !3912
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3912
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %c, i32 30, !dbg !3916
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3915
    #dbg_value(i32 31, !3911, !DIExpression(), !3907)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %sig, i32 31, !dbg !3912
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3912
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %c, i32 31, !dbg !3916
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3915
    #dbg_value(i32 32, !3911, !DIExpression(), !3907)
  %add.ptr = getelementptr inbounds nuw i8, ptr %sig, i32 32, !dbg !3917
    #dbg_value(ptr %add.ptr, !3910, !DIExpression(), !3907)
    #dbg_value(i32 0, !3911, !DIExpression(), !3907)
  tail call void @pqcrystals_dilithium2_ref_polyz_unpack(ptr noundef %z, ptr noundef nonnull %add.ptr) #10, !dbg !3918
    #dbg_value(i32 1, !3911, !DIExpression(), !3907)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %z, i32 1024, !dbg !3921
  %add.ptr6.1 = getelementptr inbounds nuw i8, ptr %sig, i32 608, !dbg !3922
  tail call void @pqcrystals_dilithium2_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.1, ptr noundef nonnull %add.ptr6.1) #10, !dbg !3918
    #dbg_value(i32 2, !3911, !DIExpression(), !3907)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %z, i32 2048, !dbg !3921
  %add.ptr6.2 = getelementptr inbounds nuw i8, ptr %sig, i32 1184, !dbg !3922
  tail call void @pqcrystals_dilithium2_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.2, ptr noundef nonnull %add.ptr6.2) #10, !dbg !3918
    #dbg_value(i32 3, !3911, !DIExpression(), !3907)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %z, i32 3072, !dbg !3921
  %add.ptr6.3 = getelementptr inbounds nuw i8, ptr %sig, i32 1760, !dbg !3922
  tail call void @pqcrystals_dilithium2_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.3, ptr noundef nonnull %add.ptr6.3) #10, !dbg !3918
    #dbg_value(i32 4, !3911, !DIExpression(), !3907)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sig, i32 2336, !dbg !3923
    #dbg_value(ptr %add.ptr10, !3910, !DIExpression(), !3907)
    #dbg_value(i32 0, !3924, !DIExpression(), !3907)
    #dbg_value(i32 0, !3911, !DIExpression(), !3907)
  br label %for.cond14.preheader, !dbg !3925

for.cond14.preheader:                             ; preds = %entry, %for.end52
  %k.054 = phi i32 [ 0, %entry ], [ %conv33.lcssa, %for.end52 ]
  %i.253 = phi i32 [ 0, %entry ], [ %inc57, %for.end52 ]
    #dbg_value(i32 %k.054, !3924, !DIExpression(), !3907)
    #dbg_value(i32 %i.253, !3911, !DIExpression(), !3907)
    #dbg_value(i32 0, !3927, !DIExpression(), !3907)
  br label %for.body16, !dbg !3928

for.cond59.preheader:                             ; preds = %for.end52
    #dbg_value(i32 %conv33.lcssa, !3927, !DIExpression(), !3907)
  %cmp6055 = icmp samesign ult i32 %conv33.lcssa, 80, !dbg !3932
  br i1 %cmp6055, label %for.body62, label %return, !dbg !3935

for.body16:                                       ; preds = %for.cond14.preheader, %for.body16
  %j.049 = phi i32 [ 0, %for.cond14.preheader ], [ %inc20, %for.body16 ]
    #dbg_value(i32 %j.049, !3927, !DIExpression(), !3907)
  %arrayidx18 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 %i.253, i32 %j.049, !dbg !3936
  store i32 0, ptr %arrayidx18, align 4, !dbg !3938
  %inc20 = add nuw nsw i32 %j.049, 1, !dbg !3939
    #dbg_value(i32 %inc20, !3927, !DIExpression(), !3907)
  %exitcond.not = icmp eq i32 %inc20, 256, !dbg !3940
  br i1 %exitcond.not, label %for.end21, label %for.body16, !dbg !3928, !llvm.loop !3941

for.end21:                                        ; preds = %for.body16
  %add = or disjoint i32 %i.253, 80, !dbg !3943
  %arrayidx22 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %add, !dbg !3945
  %32 = load i8, ptr %arrayidx22, align 1, !dbg !3945
  %conv = zext i8 %32 to i32, !dbg !3945
  %cmp23 = icmp samesign ugt i32 %k.054, %conv, !dbg !3946
  %cmp28 = icmp ugt i8 %32, 80
  %or.cond = or i1 %cmp28, %cmp23, !dbg !3947
  br i1 %or.cond, label %return, label %for.cond30.preheader, !dbg !3947

for.cond30.preheader:                             ; preds = %for.end21
    #dbg_value(i32 %k.054, !3927, !DIExpression(), !3907)
  %cmp3451 = icmp samesign ult i32 %k.054, %conv, !dbg !3948
  br i1 %cmp3451, label %if.end46.peel, label %for.end52, !dbg !3951

if.end46.peel:                                    ; preds = %for.cond30.preheader
    #dbg_value(i32 %k.054, !3927, !DIExpression(), !3907)
  %arrayidx48.peel.phi.trans.insert = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.054
  %.pre = load i8, ptr %arrayidx48.peel.phi.trans.insert, align 1, !dbg !3952
  %idxprom.peel = zext i8 %.pre to i32, !dbg !3954
  %arrayidx49.peel = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 %i.253, i32 %idxprom.peel, !dbg !3954
  store i32 1, ptr %arrayidx49.peel, align 4, !dbg !3955
  %inc51.peel = add nuw nsw i32 %k.054, 1, !dbg !3956
    #dbg_value(i32 %inc51.peel, !3927, !DIExpression(), !3907)
  %33 = load i8, ptr %arrayidx22, align 1, !dbg !3957
  %conv33.peel = zext i8 %33 to i32, !dbg !3957
  %cmp34.peel = icmp samesign ult i32 %inc51.peel, %conv33.peel, !dbg !3948
  br i1 %cmp34.peel, label %for.body36, label %for.end52, !dbg !3951

for.body36:                                       ; preds = %if.end46.peel, %if.end46
  %j.152 = phi i32 [ %inc51, %if.end46 ], [ %inc51.peel, %if.end46.peel ]
    #dbg_value(i32 %j.152, !3927, !DIExpression(), !3907)
  %cmp37 = icmp samesign ugt i32 %j.152, %k.054, !dbg !3958
  %arrayidx39 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %j.152
  %34 = load i8, ptr %arrayidx39, align 1, !dbg !3960
  br i1 %cmp37, label %land.lhs.true, label %if.end46, !dbg !3961

land.lhs.true:                                    ; preds = %for.body36
  %arrayidx41 = getelementptr i8, ptr %arrayidx39, i32 -1, !dbg !3962
  %35 = load i8, ptr %arrayidx41, align 1, !dbg !3962
  %cmp43.not = icmp ugt i8 %34, %35, !dbg !3963
  br i1 %cmp43.not, label %if.end46, label %return, !dbg !3961

if.end46:                                         ; preds = %for.body36, %land.lhs.true
  %idxprom = zext i8 %34 to i32, !dbg !3954
  %arrayidx49 = getelementptr inbounds nuw [4 x [256 x i32]], ptr %h, i32 0, i32 %i.253, i32 %idxprom, !dbg !3954
  store i32 1, ptr %arrayidx49, align 4, !dbg !3955
  %inc51 = add nuw nsw i32 %j.152, 1, !dbg !3956
    #dbg_value(i32 %inc51, !3927, !DIExpression(), !3907)
  %36 = load i8, ptr %arrayidx22, align 1, !dbg !3957
  %conv33 = zext i8 %36 to i32, !dbg !3957
  %cmp34 = icmp samesign ult i32 %inc51, %conv33, !dbg !3948
  br i1 %cmp34, label %for.body36, label %for.end52, !dbg !3951, !llvm.loop !3964

for.end52:                                        ; preds = %if.end46, %if.end46.peel, %for.cond30.preheader
  %conv33.lcssa = phi i32 [ %conv, %for.cond30.preheader ], [ %conv33.peel, %if.end46.peel ], [ %conv33, %if.end46 ], !dbg !3957
    #dbg_value(i32 %conv33.lcssa, !3924, !DIExpression(), !3907)
  %inc57 = add nuw nsw i32 %i.253, 1, !dbg !3967
    #dbg_value(i32 %inc57, !3911, !DIExpression(), !3907)
  %exitcond64.not = icmp eq i32 %inc57, 4, !dbg !3968
  br i1 %exitcond64.not, label %for.cond59.preheader, label %for.cond14.preheader, !dbg !3925, !llvm.loop !3969

for.cond59:                                       ; preds = %for.body62
  %inc67 = add nuw nsw i32 %j.256, 1, !dbg !3971
    #dbg_value(i32 %inc67, !3927, !DIExpression(), !3907)
  %exitcond65.not = icmp eq i32 %inc67, 80, !dbg !3932
  br i1 %exitcond65.not, label %return, label %for.body62, !dbg !3935, !llvm.loop !3972

for.body62:                                       ; preds = %for.cond59.preheader, %for.cond59
  %j.256 = phi i32 [ %inc67, %for.cond59 ], [ %conv33.lcssa, %for.cond59.preheader ]
    #dbg_value(i32 %j.256, !3927, !DIExpression(), !3907)
  %arrayidx63 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %j.256, !dbg !3974
  %37 = load i8, ptr %arrayidx63, align 1, !dbg !3974
  %tobool.not = icmp eq i8 %37, 0, !dbg !3974
    #dbg_value(i32 %j.256, !3927, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3907)
  br i1 %tobool.not, label %for.cond59, label %return, !dbg !3974

return:                                           ; preds = %for.end21, %land.lhs.true, %for.body62, %for.cond59, %for.cond59.preheader
  %retval.0 = phi i32 [ 0, %for.cond59.preheader ], [ 1, %for.body62 ], [ 0, %for.cond59 ], [ 1, %land.lhs.true ], [ 1, %for.end21 ], !dbg !3907
  ret i32 %retval.0, !dbg !3976
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local range(i32 -262144, 262144) i32 @pqcrystals_dilithium2_ref_power2round(ptr nocapture noundef writeonly initializes((0, 4)) %a0, i32 noundef %a) local_unnamed_addr #5 !dbg !1401 {
entry:
    #dbg_value(ptr %a0, !1400, !DIExpression(), !3977)
    #dbg_value(i32 %a, !1408, !DIExpression(), !3977)
  %sub = add nsw i32 %a, 4095, !dbg !3978
  %shr = ashr i32 %sub, 13, !dbg !3979
    #dbg_value(i32 %shr, !1411, !DIExpression(), !3977)
  %shl = and i32 %sub, -8192, !dbg !3980
  %sub1 = sub nsw i32 %a, %shl, !dbg !3981
  store i32 %sub1, ptr %a0, align 4, !dbg !3982
  ret i32 %shr, !dbg !3983
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local range(i32 -128, 128) i32 @pqcrystals_dilithium2_ref_decompose(ptr nocapture noundef writeonly initializes((0, 4)) %a0, i32 noundef %a) local_unnamed_addr #5 !dbg !1645 {
entry:
    #dbg_value(ptr %a0, !1644, !DIExpression(), !3984)
    #dbg_value(i32 %a, !1648, !DIExpression(), !3984)
  %add = add nsw i32 %a, 127, !dbg !3985
  %shr = ashr i32 %add, 7, !dbg !3986
    #dbg_value(i32 %shr, !1651, !DIExpression(), !3984)
  %mul = mul nsw i32 %shr, 11275, !dbg !3987
  %add1 = add nsw i32 %mul, 8388608, !dbg !3988
  %shr2 = ashr i32 %add1, 24, !dbg !3989
    #dbg_value(i32 %shr2, !1651, !DIExpression(), !3984)
  %0 = icmp sgt i32 %shr2, 43, !dbg !3990
  %xor = select i1 %0, i32 0, i32 %shr2, !dbg !3991
    #dbg_value(i32 %xor, !1651, !DIExpression(), !3984)
  %mul5.neg = mul nsw i32 %xor, -190464, !dbg !3992
  %sub6 = add i32 %mul5.neg, %a, !dbg !3993
  %1 = icmp sgt i32 %sub6, 4190208, !dbg !3994
  %and9.neg = select i1 %1, i32 -8380417, i32 0, !dbg !3995
  %sub10 = add i32 %and9.neg, %sub6, !dbg !3996
  store i32 %sub10, ptr %a0, align 4, !dbg !3996
  ret i32 %xor, !dbg !3997
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium2_ref_make_hint(i32 noundef %a0, i32 noundef %a1) local_unnamed_addr #4 !dbg !1460 {
entry:
    #dbg_value(i32 %a0, !1459, !DIExpression(), !3998)
    #dbg_value(i32 %a1, !1465, !DIExpression(), !3998)
  %0 = add i32 %a0, -95233, !dbg !3999
  %or.cond = icmp ult i32 %0, -190465, !dbg !3999
  %cmp3 = icmp eq i32 %a0, -95232, !dbg !3999
  %cmp4 = icmp ne i32 %a1, 0, !dbg !3999
  %or.cond1 = and i1 %cmp3, %cmp4, !dbg !3999
  %narrow = or i1 %or.cond, %or.cond1, !dbg !3999
  %retval.0 = zext i1 %narrow to i32, !dbg !3999
  ret i32 %retval.0, !dbg !4000
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 -129, 129) i32 @pqcrystals_dilithium2_ref_use_hint(i32 noundef %a, i32 noundef %hint) local_unnamed_addr #4 !dbg !4001 {
entry:
    #dbg_value(i32 %a, !4004, !DIExpression(), !4005)
    #dbg_value(i32 %hint, !4006, !DIExpression(), !4005)
    #dbg_value(ptr undef, !1644, !DIExpression(), !4007)
    #dbg_value(i32 %a, !1648, !DIExpression(), !4007)
  %add.i = add nsw i32 %a, 127, !dbg !4009
  %shr.i = ashr i32 %add.i, 7, !dbg !4010
    #dbg_value(i32 %shr.i, !1651, !DIExpression(), !4007)
  %mul.i = mul nsw i32 %shr.i, 11275, !dbg !4011
  %add1.i = add nsw i32 %mul.i, 8388608, !dbg !4012
  %shr2.i = ashr i32 %add1.i, 24, !dbg !4013
    #dbg_value(i32 %shr2.i, !1651, !DIExpression(), !4007)
  %0 = icmp sgt i32 %shr2.i, 43, !dbg !4014
  %xor.i = select i1 %0, i32 0, i32 %shr2.i, !dbg !4015
    #dbg_value(i32 %xor.i, !1651, !DIExpression(), !4007)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !4016, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !4005)
    #dbg_value(i32 %xor.i, !4017, !DIExpression(), !4005)
  %cmp = icmp eq i32 %hint, 0, !dbg !4018
  br i1 %cmp, label %return, label %if.end, !dbg !4018

if.end:                                           ; preds = %entry
  %mul5.neg.i = mul nsw i32 %xor.i, -190464, !dbg !4020
  %sub6.i = add i32 %mul5.neg.i, %a, !dbg !4021
  %1 = icmp sgt i32 %sub6.i, 4190208, !dbg !4022
  %and9.neg.i = select i1 %1, i32 -8380417, i32 0, !dbg !4023
    #dbg_value(!DIArgList(i32 %and9.neg.i, i32 %sub6.i), !4016, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !4005)
  %sub10.i = add i32 %and9.neg.i, %sub6.i, !dbg !4024
    #dbg_value(i32 %sub10.i, !4016, !DIExpression(), !4005)
    #dbg_value(i32 %sub10.i, !4016, !DIExpression(), !4005)
  %cmp1 = icmp sgt i32 %sub10.i, 0, !dbg !4025
  br i1 %cmp1, label %if.then2, label %if.else, !dbg !4025

if.then2:                                         ; preds = %if.end
  %cmp3 = icmp eq i32 %xor.i, 43, !dbg !4027
  %add = add nsw i32 %xor.i, 1, !dbg !4028
  %cond = select i1 %cmp3, i32 0, i32 %add, !dbg !4028
  br label %return, !dbg !4029

if.else:                                          ; preds = %if.end
  %cmp4 = icmp eq i32 %xor.i, 0, !dbg !4030
  %sub = add nsw i32 %xor.i, -1, !dbg !4031
  %cond8 = select i1 %cmp4, i32 43, i32 %sub, !dbg !4031
  br label %return, !dbg !4032

return:                                           ; preds = %entry, %if.else, %if.then2
  %retval.0 = phi i32 [ %cond, %if.then2 ], [ %cond8, %if.else ], [ %xor.i, %entry ], !dbg !4005
  ret i32 %retval.0, !dbg !4033
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: write)
define dso_local void @dilithium_memset(ptr nocapture noundef writeonly %dst, i8 noundef zeroext %val, i32 noundef %len) local_unnamed_addr #7 !dbg !4034 {
entry:
    #dbg_value(ptr %dst, !4039, !DIExpression(), !4040)
    #dbg_value(i8 %val, !4041, !DIExpression(), !4040)
    #dbg_value(i32 %len, !4042, !DIExpression(), !4040)
    #dbg_value(ptr %dst, !4043, !DIExpression(), !4040)
    #dbg_value(i32 0, !4044, !DIExpression(), !4046)
  %cmp3.not = icmp eq i32 %len, 0, !dbg !4047
  br i1 %cmp3.not, label %for.end, label %for.body.preheader, !dbg !4049

for.body.preheader:                               ; preds = %entry
  %min.iters.check = icmp ult i32 %len, 4, !dbg !4049
  br i1 %min.iters.check, label %for.body.preheader5, label %vector.ph, !dbg !4049

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %len, -4, !dbg !4049
  %broadcast.splatinsert = insertelement <4 x i8> poison, i8 %val, i64 0, !dbg !4049
  %broadcast.splat = shufflevector <4 x i8> %broadcast.splatinsert, <4 x i8> poison, <4 x i32> zeroinitializer, !dbg !4049
  br label %vector.body, !dbg !4049

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !4050
  %0 = getelementptr inbounds nuw i8, ptr %dst, i32 %index, !dbg !4051
  store <4 x i8> %broadcast.splat, ptr %0, align 1, !dbg !4052
  %index.next = add nuw i32 %index, 4, !dbg !4050
  %1 = icmp eq i32 %index.next, %n.vec, !dbg !4050
  br i1 %1, label %middle.block, label %vector.body, !dbg !4050, !llvm.loop !4053

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %len, %n.vec, !dbg !4049
  br i1 %cmp.n, label %for.end, label %for.body.preheader5, !dbg !4049

for.body.preheader5:                              ; preds = %for.body.preheader, %middle.block
  %i.04.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !4049

for.body:                                         ; preds = %for.body.preheader5, %for.body
  %i.04 = phi i32 [ %inc, %for.body ], [ %i.04.ph, %for.body.preheader5 ]
    #dbg_value(i32 %i.04, !4044, !DIExpression(), !4046)
  %arrayidx = getelementptr inbounds nuw i8, ptr %dst, i32 %i.04, !dbg !4051
  store i8 %val, ptr %arrayidx, align 1, !dbg !4052
  %inc = add nuw i32 %i.04, 1, !dbg !4050
    #dbg_value(i32 %inc, !4044, !DIExpression(), !4046)
  %exitcond.not = icmp eq i32 %inc, %len, !dbg !4047
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !4049, !llvm.loop !4055

for.end:                                          ; preds = %for.body, %middle.block, %entry
  ret void, !dbg !4056
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @dilithium_memcpy(ptr nocapture noundef writeonly %dst, ptr nocapture noundef readonly %src, i32 noundef %len) local_unnamed_addr #2 !dbg !4057 {
entry:
    #dbg_value(ptr %dst, !4062, !DIExpression(), !4063)
    #dbg_value(ptr %src, !4064, !DIExpression(), !4063)
    #dbg_value(i32 %len, !4065, !DIExpression(), !4063)
    #dbg_value(ptr %dst, !4066, !DIExpression(), !4063)
    #dbg_value(ptr %src, !4067, !DIExpression(), !4063)
    #dbg_value(i32 0, !4068, !DIExpression(), !4070)
  %cmp4.not = icmp eq i32 %len, 0, !dbg !4071
  br i1 %cmp4.not, label %for.end, label %for.body.preheader, !dbg !4073

for.body.preheader:                               ; preds = %entry
  %dst6 = ptrtoint ptr %dst to i32, !dbg !4071
  %src7 = ptrtoint ptr %src to i32, !dbg !4071
  %min.iters.check = icmp ult i32 %len, 4, !dbg !4073
  %0 = sub i32 %dst6, %src7, !dbg !4073
  %diff.check = icmp ult i32 %0, 4, !dbg !4073
  %or.cond = or i1 %min.iters.check, %diff.check, !dbg !4073
  br i1 %or.cond, label %for.body.preheader8, label %vector.ph, !dbg !4073

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %len, -4, !dbg !4073
  br label %vector.body, !dbg !4073

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !4074
  %1 = getelementptr inbounds nuw i8, ptr %src, i32 %index, !dbg !4075
  %wide.load = load <4 x i8>, ptr %1, align 1, !dbg !4075
  %2 = getelementptr inbounds nuw i8, ptr %dst, i32 %index, !dbg !4076
  store <4 x i8> %wide.load, ptr %2, align 1, !dbg !4077
  %index.next = add nuw i32 %index, 4, !dbg !4074
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !4074
  br i1 %3, label %middle.block, label %vector.body, !dbg !4074, !llvm.loop !4078

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %len, %n.vec, !dbg !4073
  br i1 %cmp.n, label %for.end, label %for.body.preheader8, !dbg !4073

for.body.preheader8:                              ; preds = %for.body.preheader, %middle.block
  %i.05.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !4073

for.body:                                         ; preds = %for.body.preheader8, %for.body
  %i.05 = phi i32 [ %inc, %for.body ], [ %i.05.ph, %for.body.preheader8 ]
    #dbg_value(i32 %i.05, !4068, !DIExpression(), !4070)
  %arrayidx = getelementptr inbounds nuw i8, ptr %src, i32 %i.05, !dbg !4075
  %4 = load i8, ptr %arrayidx, align 1, !dbg !4075
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %dst, i32 %i.05, !dbg !4076
  store i8 %4, ptr %arrayidx1, align 1, !dbg !4077
  %inc = add nuw i32 %i.05, 1, !dbg !4074
    #dbg_value(i32 %inc, !4068, !DIExpression(), !4070)
  %exitcond.not = icmp eq i32 %inc, %len, !dbg !4071
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !4073, !llvm.loop !4080

for.end:                                          ; preds = %for.body, %middle.block, %entry
  ret void, !dbg !4081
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
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 19832, elements: !125)
!125 = !{!126}
!126 = !DISubrange(count: 2479)
!127 = !DILocation(line: 18, column: 11, scope: !117)
!128 = !DILocalVariable(name: "m2", scope: !117, file: !2, line: 19, type: !124)
!129 = !DILocation(line: 19, column: 11, scope: !117)
!130 = !DILocalVariable(name: "sm", scope: !117, file: !2, line: 20, type: !124)
!131 = !DILocation(line: 20, column: 11, scope: !117)
!132 = !DILocalVariable(name: "pk", scope: !117, file: !2, line: 21, type: !133)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 10496, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 1312)
!136 = !DILocation(line: 21, column: 11, scope: !117)
!137 = !DILocalVariable(name: "sk", scope: !117, file: !2, line: 22, type: !138)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 20480, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 2560)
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
!265 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_keypair", scope: !266, file: !266, line: 24, type: !267, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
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
!283 = !DICompositeType(tag: DW_TAG_array_type, baseType: !284, size: 131072, elements: !290)
!284 = !DIDerivedType(tag: DW_TAG_typedef, name: "polyvecl", file: !285, line: 13, baseType: !286)
!285 = !DIFile(filename: "../../../ref/polyvec.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!286 = !DICompositeType(tag: DW_TAG_array_type, baseType: !287, size: 32768, elements: !290)
!287 = !DIDerivedType(tag: DW_TAG_typedef, name: "poly", file: !288, line: 11, baseType: !289)
!288 = !DIFile(filename: "../../../ref/poly.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 8192, elements: !79)
!290 = !{!291}
!291 = !DISubrange(count: 4)
!292 = !DILocation(line: 28, column: 12, scope: !265)
!293 = !DILocalVariable(name: "s1", scope: !265, file: !266, line: 29, type: !284)
!294 = !DILocation(line: 29, column: 12, scope: !265)
!295 = !DILocalVariable(name: "s1hat", scope: !265, file: !266, line: 29, type: !284)
!296 = !DILocation(line: 29, column: 16, scope: !265)
!297 = !DILocalVariable(name: "s2", scope: !265, file: !266, line: 30, type: !298)
!298 = !DIDerivedType(tag: DW_TAG_typedef, name: "polyveck", file: !285, line: 49, baseType: !286)
!299 = !DILocation(line: 30, column: 12, scope: !265)
!300 = !DILocalVariable(name: "t1", scope: !265, file: !266, line: 30, type: !298)
!301 = !DILocation(line: 30, column: 16, scope: !265)
!302 = !DILocalVariable(name: "t0", scope: !265, file: !266, line: 30, type: !298)
!303 = !DILocation(line: 30, column: 20, scope: !265)
!304 = !DILocation(line: 33, column: 3, scope: !265)
!305 = !DILocation(line: 34, column: 3, scope: !265)
!306 = !DILocation(line: 34, column: 26, scope: !265)
!307 = !DILocation(line: 35, column: 3, scope: !265)
!308 = !DILocation(line: 35, column: 26, scope: !265)
!309 = !DILocation(line: 36, column: 3, scope: !265)
!310 = !DILocalVariable(name: "rho", scope: !265, file: !266, line: 27, type: !311)
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !312, size: 32)
!312 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !48)
!313 = !DILocalVariable(name: "rhoprime", scope: !265, file: !266, line: 27, type: !311)
!314 = !DILocation(line: 39, column: 18, scope: !265)
!315 = !DILocalVariable(name: "key", scope: !265, file: !266, line: 27, type: !311)
!316 = !DILocation(line: 42, column: 3, scope: !265)
!317 = !DILocation(line: 45, column: 3, scope: !265)
!318 = !DILocation(line: 46, column: 3, scope: !265)
!319 = !DILocation(line: 49, column: 3, scope: !265)
!320 = !DILocation(line: 50, column: 3, scope: !265)
!321 = !DILocation(line: 51, column: 3, scope: !265)
!322 = !DILocation(line: 52, column: 3, scope: !265)
!323 = !DILocation(line: 53, column: 3, scope: !265)
!324 = !DILocation(line: 56, column: 3, scope: !265)
!325 = !DILocation(line: 59, column: 3, scope: !265)
!326 = !DILocation(line: 60, column: 3, scope: !265)
!327 = !DILocation(line: 61, column: 3, scope: !265)
!328 = !DILocation(line: 64, column: 3, scope: !265)
!329 = !DILocation(line: 65, column: 3, scope: !265)
!330 = !DILocation(line: 67, column: 3, scope: !265)
!331 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_signature_internal", scope: !266, file: !266, line: 87, type: !332, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!332 = !DISubroutineType(types: !333)
!333 = !{!65, !47, !334, !311, !53, !311, !53, !311, !311}
!334 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!335 = !DILocalVariable(name: "sig", arg: 1, scope: !331, file: !266, line: 87, type: !47)
!336 = !DILocation(line: 0, scope: !331)
!337 = !DILocalVariable(name: "siglen", arg: 2, scope: !331, file: !266, line: 87, type: !334)
!338 = !DILocalVariable(name: "m", arg: 3, scope: !331, file: !266, line: 88, type: !311)
!339 = !DILocalVariable(name: "mlen", arg: 4, scope: !331, file: !266, line: 88, type: !53)
!340 = !DILocalVariable(name: "pre", arg: 5, scope: !331, file: !266, line: 89, type: !311)
!341 = !DILocalVariable(name: "prelen", arg: 6, scope: !331, file: !266, line: 89, type: !53)
!342 = !DILocalVariable(name: "rnd", arg: 7, scope: !331, file: !266, line: 90, type: !311)
!343 = !DILocalVariable(name: "sk", arg: 8, scope: !331, file: !266, line: 91, type: !311)
!344 = !DILocalVariable(name: "seedbuf", scope: !331, file: !266, line: 93, type: !345)
!345 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 2048, elements: !79)
!346 = !DILocation(line: 93, column: 11, scope: !331)
!347 = !DILocalVariable(name: "nonce", scope: !331, file: !266, line: 95, type: !348)
!348 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint16_t", file: !49, line: 36, baseType: !349)
!349 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint16_t", file: !51, line: 57, baseType: !350)
!350 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!351 = !DILocalVariable(name: "mat", scope: !331, file: !266, line: 96, type: !283)
!352 = !DILocation(line: 96, column: 12, scope: !331)
!353 = !DILocalVariable(name: "s1", scope: !331, file: !266, line: 96, type: !284)
!354 = !DILocation(line: 96, column: 20, scope: !331)
!355 = !DILocalVariable(name: "y", scope: !331, file: !266, line: 96, type: !284)
!356 = !DILocation(line: 96, column: 24, scope: !331)
!357 = !DILocalVariable(name: "z", scope: !331, file: !266, line: 96, type: !284)
!358 = !DILocation(line: 96, column: 27, scope: !331)
!359 = !DILocalVariable(name: "t0", scope: !331, file: !266, line: 97, type: !298)
!360 = !DILocation(line: 97, column: 12, scope: !331)
!361 = !DILocalVariable(name: "s2", scope: !331, file: !266, line: 97, type: !298)
!362 = !DILocation(line: 97, column: 16, scope: !331)
!363 = !DILocalVariable(name: "w1", scope: !331, file: !266, line: 97, type: !298)
!364 = !DILocation(line: 97, column: 20, scope: !331)
!365 = !DILocalVariable(name: "w0", scope: !331, file: !266, line: 97, type: !298)
!366 = !DILocation(line: 97, column: 24, scope: !331)
!367 = !DILocalVariable(name: "h", scope: !331, file: !266, line: 97, type: !298)
!368 = !DILocation(line: 97, column: 28, scope: !331)
!369 = !DILocalVariable(name: "cp", scope: !331, file: !266, line: 98, type: !287)
!370 = !DILocation(line: 98, column: 8, scope: !331)
!371 = !DILocalVariable(name: "state", scope: !331, file: !266, line: 99, type: !372)
!372 = !DIDerivedType(tag: DW_TAG_typedef, name: "keccak_state", file: !373, line: 15, baseType: !374)
!373 = !DIFile(filename: "../../../ref/fips202.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!374 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 1664, elements: !375)
!375 = !{!376}
!376 = !DISubrange(count: 26)
!377 = !DILocation(line: 99, column: 16, scope: !331)
!378 = !DILocalVariable(name: "rho", scope: !331, file: !266, line: 94, type: !47)
!379 = !DILocation(line: 102, column: 12, scope: !331)
!380 = !DILocalVariable(name: "tr", scope: !331, file: !266, line: 94, type: !47)
!381 = !DILocation(line: 103, column: 12, scope: !331)
!382 = !DILocalVariable(name: "key", scope: !331, file: !266, line: 94, type: !47)
!383 = !DILocation(line: 104, column: 12, scope: !331)
!384 = !DILocalVariable(name: "mu", scope: !331, file: !266, line: 94, type: !47)
!385 = !DILocation(line: 105, column: 17, scope: !331)
!386 = !DILocalVariable(name: "rhoprime", scope: !331, file: !266, line: 94, type: !47)
!387 = !DILocation(line: 106, column: 3, scope: !331)
!388 = !DILocalVariable(name: "state", arg: 1, scope: !389, file: !89, line: 591, type: !392)
!389 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_init", scope: !89, file: !89, line: 591, type: !390, scopeLine: 591, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!390 = !DISubroutineType(types: !391)
!391 = !{null, !392}
!392 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !372, size: 32)
!393 = !DILocation(line: 0, scope: !389, inlinedAt: !394)
!394 = distinct !DILocation(line: 109, column: 3, scope: !331)
!395 = !DILocalVariable(name: "s", arg: 1, scope: !396, file: !89, line: 340, type: !399)
!396 = distinct !DISubprogram(name: "keccak_init", scope: !89, file: !89, line: 340, type: !397, scopeLine: 340, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!397 = !DISubroutineType(types: !398)
!398 = !{null, !399}
!399 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!400 = !DILocation(line: 0, scope: !396, inlinedAt: !401)
!401 = distinct !DILocation(line: 592, column: 3, scope: !389, inlinedAt: !394)
!402 = !DILocalVariable(name: "i", scope: !396, file: !89, line: 341, type: !55)
!403 = !DILocation(line: 343, column: 10, scope: !404, inlinedAt: !401)
!404 = distinct !DILexicalBlock(scope: !405, file: !89, line: 342, column: 3)
!405 = distinct !DILexicalBlock(scope: !396, file: !89, line: 342, column: 3)
!406 = !DILocation(line: 343, column: 5, scope: !404, inlinedAt: !401)
!407 = !DILocation(line: 593, column: 3, scope: !389, inlinedAt: !394)
!408 = !DILocation(line: 593, column: 29, scope: !389, inlinedAt: !394)
!409 = !DILocalVariable(name: "state", arg: 1, scope: !410, file: !89, line: 606, type: !392)
!410 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_absorb", scope: !89, file: !89, line: 606, type: !411, scopeLine: 606, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!411 = !DISubroutineType(types: !412)
!412 = !{null, !392, !311, !53}
!413 = !DILocation(line: 0, scope: !410, inlinedAt: !414)
!414 = distinct !DILocation(line: 110, column: 3, scope: !331)
!415 = !DILocalVariable(name: "in", arg: 2, scope: !410, file: !89, line: 606, type: !311)
!416 = !DILocalVariable(name: "inlen", arg: 3, scope: !410, file: !89, line: 606, type: !53)
!417 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !414)
!418 = !DILocalVariable(name: "pos", scope: !410, file: !89, line: 607, type: !55)
!419 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !414)
!420 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !414)
!421 = !DILocation(line: 0, scope: !410, inlinedAt: !422)
!422 = distinct !DILocation(line: 111, column: 3, scope: !331)
!423 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !422)
!424 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !422)
!425 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !422)
!426 = !DILocation(line: 0, scope: !410, inlinedAt: !427)
!427 = distinct !DILocation(line: 112, column: 3, scope: !331)
!428 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !427)
!429 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !427)
!430 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !427)
!431 = !DILocalVariable(name: "state", arg: 1, scope: !432, file: !89, line: 620, type: !392)
!432 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_finalize", scope: !89, file: !89, line: 620, type: !390, scopeLine: 620, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!433 = !DILocation(line: 0, scope: !432, inlinedAt: !434)
!434 = distinct !DILocation(line: 113, column: 3, scope: !331)
!435 = !DILocalVariable(name: "s", arg: 1, scope: !436, file: !89, line: 388, type: !399)
!436 = distinct !DISubprogram(name: "keccak_finalize", scope: !89, file: !89, line: 388, type: !437, scopeLine: 389, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!437 = !DISubroutineType(types: !438)
!438 = !{null, !399, !55, !55, !48}
!439 = !DILocation(line: 0, scope: !436, inlinedAt: !440)
!440 = distinct !DILocation(line: 621, column: 3, scope: !432, inlinedAt: !434)
!441 = !DILocalVariable(name: "pos", arg: 2, scope: !436, file: !89, line: 388, type: !55)
!442 = !DILocalVariable(name: "r", arg: 3, scope: !436, file: !89, line: 388, type: !55)
!443 = !DILocalVariable(name: "p", arg: 4, scope: !436, file: !89, line: 389, type: !48)
!444 = !DILocation(line: 390, column: 34, scope: !436, inlinedAt: !440)
!445 = !DILocation(line: 390, column: 29, scope: !436, inlinedAt: !440)
!446 = !DILocation(line: 390, column: 9, scope: !436, inlinedAt: !440)
!447 = !DILocation(line: 390, column: 3, scope: !436, inlinedAt: !440)
!448 = !DILocation(line: 390, column: 14, scope: !436, inlinedAt: !440)
!449 = !DILocation(line: 391, column: 16, scope: !436, inlinedAt: !440)
!450 = !DILocation(line: 623, column: 29, scope: !432, inlinedAt: !434)
!451 = !DILocalVariable(name: "out", arg: 1, scope: !452, file: !89, line: 637, type: !47)
!452 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_squeeze", scope: !89, file: !89, line: 637, type: !453, scopeLine: 637, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!453 = !DISubroutineType(types: !454)
!454 = !{null, !47, !53, !392}
!455 = !DILocation(line: 0, scope: !452, inlinedAt: !456)
!456 = distinct !DILocation(line: 114, column: 3, scope: !331)
!457 = !DILocalVariable(name: "outlen", arg: 2, scope: !452, file: !89, line: 637, type: !53)
!458 = !DILocalVariable(name: "state", arg: 3, scope: !452, file: !89, line: 637, type: !392)
!459 = !DILocation(line: 639, column: 7, scope: !452, inlinedAt: !456)
!460 = !DILocalVariable(name: "pos", scope: !452, file: !89, line: 638, type: !55)
!461 = !DILocation(line: 0, scope: !389, inlinedAt: !462)
!462 = distinct !DILocation(line: 117, column: 3, scope: !331)
!463 = !DILocation(line: 0, scope: !396, inlinedAt: !464)
!464 = distinct !DILocation(line: 592, column: 3, scope: !389, inlinedAt: !462)
!465 = !DILocation(line: 343, column: 10, scope: !404, inlinedAt: !464)
!466 = !DILocation(line: 593, column: 29, scope: !389, inlinedAt: !462)
!467 = !DILocation(line: 0, scope: !410, inlinedAt: !468)
!468 = distinct !DILocation(line: 118, column: 3, scope: !331)
!469 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !468)
!470 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !468)
!471 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !468)
!472 = !DILocation(line: 0, scope: !410, inlinedAt: !473)
!473 = distinct !DILocation(line: 119, column: 3, scope: !331)
!474 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !473)
!475 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !473)
!476 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !473)
!477 = !DILocation(line: 0, scope: !410, inlinedAt: !478)
!478 = distinct !DILocation(line: 120, column: 3, scope: !331)
!479 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !478)
!480 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !478)
!481 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !478)
!482 = !DILocation(line: 0, scope: !432, inlinedAt: !483)
!483 = distinct !DILocation(line: 121, column: 3, scope: !331)
!484 = !DILocation(line: 0, scope: !436, inlinedAt: !485)
!485 = distinct !DILocation(line: 621, column: 3, scope: !432, inlinedAt: !483)
!486 = !DILocation(line: 390, column: 34, scope: !436, inlinedAt: !485)
!487 = !DILocation(line: 390, column: 29, scope: !436, inlinedAt: !485)
!488 = !DILocation(line: 390, column: 9, scope: !436, inlinedAt: !485)
!489 = !DILocation(line: 390, column: 3, scope: !436, inlinedAt: !485)
!490 = !DILocation(line: 390, column: 14, scope: !436, inlinedAt: !485)
!491 = !DILocation(line: 391, column: 16, scope: !436, inlinedAt: !485)
!492 = !DILocation(line: 623, column: 29, scope: !432, inlinedAt: !483)
!493 = !DILocation(line: 0, scope: !452, inlinedAt: !494)
!494 = distinct !DILocation(line: 122, column: 3, scope: !331)
!495 = !DILocation(line: 639, column: 7, scope: !452, inlinedAt: !494)
!496 = !DILocation(line: 641, column: 31, scope: !452, inlinedAt: !494)
!497 = !DILocation(line: 641, column: 29, scope: !452, inlinedAt: !494)
!498 = !DILocation(line: 125, column: 3, scope: !331)
!499 = !DILocation(line: 126, column: 3, scope: !331)
!500 = !DILocation(line: 127, column: 3, scope: !331)
!501 = !DILocation(line: 128, column: 3, scope: !331)
!502 = !DILabel(scope: !331, name: "rej", file: !266, line: 130)
!503 = !DILocation(line: 130, column: 1, scope: !331)
!504 = !DILocation(line: 132, column: 46, scope: !331)
!505 = !DILocation(line: 132, column: 3, scope: !331)
!506 = !DILocation(line: 135, column: 3, scope: !331)
!507 = !DILocation(line: 136, column: 3, scope: !331)
!508 = !DILocation(line: 137, column: 3, scope: !331)
!509 = !DILocation(line: 138, column: 3, scope: !331)
!510 = !DILocation(line: 139, column: 3, scope: !331)
!511 = !DILocation(line: 142, column: 3, scope: !331)
!512 = !DILocation(line: 143, column: 3, scope: !331)
!513 = !DILocation(line: 144, column: 3, scope: !331)
!514 = !DILocation(line: 0, scope: !389, inlinedAt: !515)
!515 = distinct !DILocation(line: 146, column: 3, scope: !331)
!516 = !DILocation(line: 0, scope: !396, inlinedAt: !517)
!517 = distinct !DILocation(line: 592, column: 3, scope: !389, inlinedAt: !515)
!518 = !DILocation(line: 343, column: 10, scope: !404, inlinedAt: !517)
!519 = !DILocation(line: 593, column: 29, scope: !389, inlinedAt: !515)
!520 = !DILocation(line: 0, scope: !410, inlinedAt: !521)
!521 = distinct !DILocation(line: 147, column: 3, scope: !331)
!522 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !521)
!523 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !521)
!524 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !521)
!525 = !DILocation(line: 0, scope: !410, inlinedAt: !526)
!526 = distinct !DILocation(line: 148, column: 3, scope: !331)
!527 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !526)
!528 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !526)
!529 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !526)
!530 = !DILocation(line: 0, scope: !432, inlinedAt: !531)
!531 = distinct !DILocation(line: 149, column: 3, scope: !331)
!532 = !DILocation(line: 0, scope: !436, inlinedAt: !533)
!533 = distinct !DILocation(line: 621, column: 3, scope: !432, inlinedAt: !531)
!534 = !DILocation(line: 390, column: 34, scope: !436, inlinedAt: !533)
!535 = !DILocation(line: 390, column: 29, scope: !436, inlinedAt: !533)
!536 = !DILocation(line: 390, column: 9, scope: !436, inlinedAt: !533)
!537 = !DILocation(line: 390, column: 3, scope: !436, inlinedAt: !533)
!538 = !DILocation(line: 390, column: 14, scope: !436, inlinedAt: !533)
!539 = !DILocation(line: 391, column: 16, scope: !436, inlinedAt: !533)
!540 = !DILocation(line: 623, column: 29, scope: !432, inlinedAt: !531)
!541 = !DILocation(line: 0, scope: !452, inlinedAt: !542)
!542 = distinct !DILocation(line: 150, column: 3, scope: !331)
!543 = !DILocation(line: 639, column: 7, scope: !452, inlinedAt: !542)
!544 = !DILocation(line: 641, column: 31, scope: !452, inlinedAt: !542)
!545 = !DILocation(line: 641, column: 29, scope: !452, inlinedAt: !542)
!546 = !DILocation(line: 151, column: 3, scope: !331)
!547 = !DILocalVariable(name: "a", arg: 1, scope: !548, file: !549, line: 122, type: !552)
!548 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_ntt", scope: !549, file: !549, line: 122, type: !550, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!549 = !DIFile(filename: "../../../ref/poly.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!550 = !DISubroutineType(types: !551)
!551 = !{null, !552}
!552 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 32)
!553 = !DILocation(line: 0, scope: !548, inlinedAt: !554)
!554 = distinct !DILocation(line: 152, column: 3, scope: !331)
!555 = !DILocation(line: 125, column: 3, scope: !548, inlinedAt: !554)
!556 = !DILocation(line: 155, column: 3, scope: !331)
!557 = !DILocation(line: 156, column: 3, scope: !331)
!558 = !DILocation(line: 157, column: 3, scope: !331)
!559 = !DILocation(line: 158, column: 3, scope: !331)
!560 = !DILocation(line: 159, column: 7, scope: !561)
!561 = distinct !DILexicalBlock(scope: !331, file: !266, line: 159, column: 7)
!562 = !DILocation(line: 164, column: 3, scope: !331)
!563 = !DILocation(line: 165, column: 3, scope: !331)
!564 = !DILocation(line: 166, column: 3, scope: !331)
!565 = !DILocation(line: 167, column: 3, scope: !331)
!566 = !DILocation(line: 168, column: 7, scope: !567)
!567 = distinct !DILexicalBlock(scope: !331, file: !266, line: 168, column: 7)
!568 = !DILocation(line: 172, column: 3, scope: !331)
!569 = !DILocation(line: 173, column: 3, scope: !331)
!570 = !DILocation(line: 174, column: 3, scope: !331)
!571 = !DILocation(line: 175, column: 7, scope: !572)
!572 = distinct !DILexicalBlock(scope: !331, file: !266, line: 175, column: 7)
!573 = !DILocation(line: 178, column: 3, scope: !331)
!574 = !DILocation(line: 179, column: 7, scope: !331)
!575 = !DILocalVariable(name: "n", scope: !331, file: !266, line: 92, type: !55)
!576 = !DILocation(line: 180, column: 9, scope: !577)
!577 = distinct !DILexicalBlock(scope: !331, file: !266, line: 180, column: 7)
!578 = !DILocation(line: 184, column: 3, scope: !331)
!579 = !DILocation(line: 185, column: 11, scope: !331)
!580 = !DILocation(line: 186, column: 3, scope: !331)
!581 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_signature", scope: !266, file: !266, line: 205, type: !582, scopeLine: 207, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!582 = !DISubroutineType(types: !583)
!583 = !{!65, !47, !334, !311, !53, !311, !53, !311}
!584 = !DILocalVariable(name: "sig", arg: 1, scope: !581, file: !266, line: 205, type: !47)
!585 = !DILocation(line: 0, scope: !581)
!586 = !DILocalVariable(name: "siglen", arg: 2, scope: !581, file: !266, line: 205, type: !334)
!587 = !DILocalVariable(name: "m", arg: 3, scope: !581, file: !266, line: 205, type: !311)
!588 = !DILocalVariable(name: "mlen", arg: 4, scope: !581, file: !266, line: 206, type: !53)
!589 = !DILocalVariable(name: "ctx", arg: 5, scope: !581, file: !266, line: 206, type: !311)
!590 = !DILocalVariable(name: "ctxlen", arg: 6, scope: !581, file: !266, line: 206, type: !53)
!591 = !DILocalVariable(name: "sk", arg: 7, scope: !581, file: !266, line: 207, type: !311)
!592 = !DILocalVariable(name: "pre", scope: !581, file: !266, line: 209, type: !593)
!593 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 2056, elements: !594)
!594 = !{!595}
!595 = !DISubrange(count: 257)
!596 = !DILocation(line: 209, column: 11, scope: !581)
!597 = !DILocalVariable(name: "rnd", scope: !581, file: !266, line: 210, type: !598)
!598 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 256, elements: !599)
!599 = !{!600}
!600 = !DISubrange(count: 32)
!601 = !DILocation(line: 210, column: 11, scope: !581)
!602 = !DILocation(line: 212, column: 14, scope: !603)
!603 = distinct !DILexicalBlock(scope: !581, file: !266, line: 212, column: 7)
!604 = !DILocation(line: 216, column: 10, scope: !581)
!605 = !DILocation(line: 217, column: 12, scope: !581)
!606 = !DILocation(line: 217, column: 3, scope: !581)
!607 = !DILocation(line: 217, column: 10, scope: !581)
!608 = !DILocalVariable(name: "i", scope: !581, file: !266, line: 208, type: !53)
!609 = !DILocation(line: 218, column: 17, scope: !610)
!610 = distinct !DILexicalBlock(scope: !611, file: !266, line: 218, column: 3)
!611 = distinct !DILexicalBlock(scope: !581, file: !266, line: 218, column: 3)
!612 = !DILocation(line: 218, column: 3, scope: !611)
!613 = !DILocation(line: 218, column: 28, scope: !610)
!614 = !DILocation(line: 219, column: 18, scope: !610)
!615 = !DILocation(line: 219, column: 11, scope: !610)
!616 = !DILocation(line: 219, column: 5, scope: !610)
!617 = !DILocation(line: 219, column: 16, scope: !610)
!618 = distinct !{!618, !612, !619, !152, !620, !621}
!619 = !DILocation(line: 219, column: 23, scope: !611)
!620 = !{!"llvm.loop.isvectorized", i32 1}
!621 = !{!"llvm.loop.unroll.runtime.disable"}
!622 = distinct !{!622, !612, !619, !152, !621, !620}
!623 = !DILocation(line: 222, column: 3, scope: !581)
!624 = !DILocation(line: 228, column: 63, scope: !581)
!625 = !DILocation(line: 228, column: 3, scope: !581)
!626 = !DILocation(line: 230, column: 3, scope: !581)
!627 = !DILocation(line: 231, column: 1, scope: !581)
!628 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref", scope: !266, file: !266, line: 251, type: !582, scopeLine: 252, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!629 = !DILocalVariable(name: "sm", arg: 1, scope: !628, file: !266, line: 251, type: !47)
!630 = !DILocation(line: 0, scope: !628)
!631 = !DILocalVariable(name: "smlen", arg: 2, scope: !628, file: !266, line: 251, type: !334)
!632 = !DILocalVariable(name: "m", arg: 3, scope: !628, file: !266, line: 251, type: !311)
!633 = !DILocalVariable(name: "mlen", arg: 4, scope: !628, file: !266, line: 251, type: !53)
!634 = !DILocalVariable(name: "ctx", arg: 5, scope: !628, file: !266, line: 252, type: !311)
!635 = !DILocalVariable(name: "ctxlen", arg: 6, scope: !628, file: !266, line: 252, type: !53)
!636 = !DILocalVariable(name: "sk", arg: 7, scope: !628, file: !266, line: 252, type: !311)
!637 = !DILocalVariable(name: "i", scope: !628, file: !266, line: 254, type: !53)
!638 = !DILocation(line: 256, column: 17, scope: !639)
!639 = distinct !DILexicalBlock(scope: !640, file: !266, line: 256, column: 3)
!640 = distinct !DILexicalBlock(scope: !628, file: !266, line: 256, column: 3)
!641 = !DILocation(line: 256, column: 3, scope: !640)
!642 = !DILocation(line: 256, column: 25, scope: !639)
!643 = !DILocation(line: 257, column: 50, scope: !639)
!644 = !DILocation(line: 257, column: 39, scope: !639)
!645 = !DILocation(line: 257, column: 32, scope: !639)
!646 = !DILocation(line: 257, column: 37, scope: !639)
!647 = distinct !{!647, !641, !648, !152, !620, !621}
!648 = !DILocation(line: 257, column: 53, scope: !640)
!649 = !DILocation(line: 257, column: 5, scope: !639)
!650 = distinct !{!650, !641, !648, !152, !620}
!651 = !DILocation(line: 258, column: 45, scope: !628)
!652 = !DILocation(line: 258, column: 9, scope: !628)
!653 = !DILocalVariable(name: "ret", scope: !628, file: !266, line: 253, type: !65)
!654 = !DILocation(line: 260, column: 10, scope: !628)
!655 = !DILocation(line: 261, column: 3, scope: !628)
!656 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_verify_internal", scope: !266, file: !266, line: 279, type: !657, scopeLine: 282, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!657 = !DISubroutineType(types: !658)
!658 = !{!65, !311, !53, !311, !53, !311, !53, !311}
!659 = !DILocalVariable(name: "sig", arg: 1, scope: !656, file: !266, line: 279, type: !311)
!660 = !DILocation(line: 0, scope: !656)
!661 = !DILocalVariable(name: "siglen", arg: 2, scope: !656, file: !266, line: 279, type: !53)
!662 = !DILocalVariable(name: "m", arg: 3, scope: !656, file: !266, line: 280, type: !311)
!663 = !DILocalVariable(name: "mlen", arg: 4, scope: !656, file: !266, line: 280, type: !53)
!664 = !DILocalVariable(name: "pre", arg: 5, scope: !656, file: !266, line: 281, type: !311)
!665 = !DILocalVariable(name: "prelen", arg: 6, scope: !656, file: !266, line: 281, type: !53)
!666 = !DILocalVariable(name: "pk", arg: 7, scope: !656, file: !266, line: 282, type: !311)
!667 = !DILocalVariable(name: "buf", scope: !656, file: !266, line: 284, type: !668)
!668 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 6144, elements: !669)
!669 = !{!670}
!670 = !DISubrange(count: 768)
!671 = !DILocation(line: 284, column: 11, scope: !656)
!672 = !DILocalVariable(name: "rho", scope: !656, file: !266, line: 285, type: !598)
!673 = !DILocation(line: 285, column: 11, scope: !656)
!674 = !DILocalVariable(name: "mu", scope: !656, file: !266, line: 286, type: !278)
!675 = !DILocation(line: 286, column: 11, scope: !656)
!676 = !DILocalVariable(name: "c", scope: !656, file: !266, line: 287, type: !598)
!677 = !DILocation(line: 287, column: 11, scope: !656)
!678 = !DILocalVariable(name: "c2", scope: !656, file: !266, line: 288, type: !598)
!679 = !DILocation(line: 288, column: 11, scope: !656)
!680 = !DILocalVariable(name: "cp", scope: !656, file: !266, line: 289, type: !287)
!681 = !DILocation(line: 289, column: 8, scope: !656)
!682 = !DILocalVariable(name: "mat", scope: !656, file: !266, line: 290, type: !283)
!683 = !DILocation(line: 290, column: 12, scope: !656)
!684 = !DILocalVariable(name: "z", scope: !656, file: !266, line: 290, type: !284)
!685 = !DILocation(line: 290, column: 20, scope: !656)
!686 = !DILocalVariable(name: "t1", scope: !656, file: !266, line: 291, type: !298)
!687 = !DILocation(line: 291, column: 12, scope: !656)
!688 = !DILocalVariable(name: "w1", scope: !656, file: !266, line: 291, type: !298)
!689 = !DILocation(line: 291, column: 16, scope: !656)
!690 = !DILocalVariable(name: "h", scope: !656, file: !266, line: 291, type: !298)
!691 = !DILocation(line: 291, column: 20, scope: !656)
!692 = !DILocalVariable(name: "state", scope: !656, file: !266, line: 292, type: !372)
!693 = !DILocation(line: 292, column: 16, scope: !656)
!694 = !DILocation(line: 294, column: 14, scope: !695)
!695 = distinct !DILexicalBlock(scope: !656, file: !266, line: 294, column: 7)
!696 = !DILocation(line: 297, column: 3, scope: !656)
!697 = !DILocation(line: 298, column: 7, scope: !698)
!698 = distinct !DILexicalBlock(scope: !656, file: !266, line: 298, column: 7)
!699 = !DILocation(line: 300, column: 7, scope: !700)
!700 = distinct !DILexicalBlock(scope: !656, file: !266, line: 300, column: 7)
!701 = !DILocation(line: 304, column: 3, scope: !656)
!702 = !DILocation(line: 0, scope: !389, inlinedAt: !703)
!703 = distinct !DILocation(line: 305, column: 3, scope: !656)
!704 = !DILocation(line: 0, scope: !396, inlinedAt: !705)
!705 = distinct !DILocation(line: 592, column: 3, scope: !389, inlinedAt: !703)
!706 = !DILocation(line: 343, column: 10, scope: !404, inlinedAt: !705)
!707 = !DILocation(line: 343, column: 5, scope: !404, inlinedAt: !705)
!708 = !DILocation(line: 593, column: 3, scope: !389, inlinedAt: !703)
!709 = !DILocation(line: 593, column: 29, scope: !389, inlinedAt: !703)
!710 = !DILocation(line: 0, scope: !410, inlinedAt: !711)
!711 = distinct !DILocation(line: 306, column: 3, scope: !656)
!712 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !711)
!713 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !711)
!714 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !711)
!715 = !DILocation(line: 0, scope: !410, inlinedAt: !716)
!716 = distinct !DILocation(line: 307, column: 3, scope: !656)
!717 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !716)
!718 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !716)
!719 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !716)
!720 = !DILocation(line: 0, scope: !410, inlinedAt: !721)
!721 = distinct !DILocation(line: 308, column: 3, scope: !656)
!722 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !721)
!723 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !721)
!724 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !721)
!725 = !DILocation(line: 0, scope: !432, inlinedAt: !726)
!726 = distinct !DILocation(line: 309, column: 3, scope: !656)
!727 = !DILocation(line: 0, scope: !436, inlinedAt: !728)
!728 = distinct !DILocation(line: 621, column: 3, scope: !432, inlinedAt: !726)
!729 = !DILocation(line: 390, column: 34, scope: !436, inlinedAt: !728)
!730 = !DILocation(line: 390, column: 29, scope: !436, inlinedAt: !728)
!731 = !DILocation(line: 390, column: 9, scope: !436, inlinedAt: !728)
!732 = !DILocation(line: 390, column: 3, scope: !436, inlinedAt: !728)
!733 = !DILocation(line: 390, column: 14, scope: !436, inlinedAt: !728)
!734 = !DILocation(line: 391, column: 16, scope: !436, inlinedAt: !728)
!735 = !DILocation(line: 623, column: 29, scope: !432, inlinedAt: !726)
!736 = !DILocation(line: 0, scope: !452, inlinedAt: !737)
!737 = distinct !DILocation(line: 310, column: 3, scope: !656)
!738 = !DILocation(line: 639, column: 7, scope: !452, inlinedAt: !737)
!739 = !DILocation(line: 313, column: 3, scope: !656)
!740 = !DILocation(line: 314, column: 3, scope: !656)
!741 = !DILocation(line: 316, column: 3, scope: !656)
!742 = !DILocation(line: 317, column: 3, scope: !656)
!743 = !DILocation(line: 0, scope: !548, inlinedAt: !744)
!744 = distinct !DILocation(line: 319, column: 3, scope: !656)
!745 = !DILocation(line: 125, column: 3, scope: !548, inlinedAt: !744)
!746 = !DILocation(line: 320, column: 3, scope: !656)
!747 = !DILocation(line: 321, column: 3, scope: !656)
!748 = !DILocation(line: 322, column: 3, scope: !656)
!749 = !DILocation(line: 324, column: 3, scope: !656)
!750 = !DILocation(line: 325, column: 3, scope: !656)
!751 = !DILocation(line: 326, column: 3, scope: !656)
!752 = !DILocation(line: 329, column: 3, scope: !656)
!753 = !DILocation(line: 330, column: 3, scope: !656)
!754 = !DILocation(line: 331, column: 3, scope: !656)
!755 = !DILocation(line: 0, scope: !389, inlinedAt: !756)
!756 = distinct !DILocation(line: 334, column: 3, scope: !656)
!757 = !DILocation(line: 0, scope: !396, inlinedAt: !758)
!758 = distinct !DILocation(line: 592, column: 3, scope: !389, inlinedAt: !756)
!759 = !DILocation(line: 343, column: 10, scope: !404, inlinedAt: !758)
!760 = !DILocation(line: 593, column: 29, scope: !389, inlinedAt: !756)
!761 = !DILocation(line: 0, scope: !410, inlinedAt: !762)
!762 = distinct !DILocation(line: 335, column: 3, scope: !656)
!763 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !762)
!764 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !762)
!765 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !762)
!766 = !DILocation(line: 0, scope: !410, inlinedAt: !767)
!767 = distinct !DILocation(line: 336, column: 3, scope: !656)
!768 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !767)
!769 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !767)
!770 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !767)
!771 = !DILocation(line: 0, scope: !432, inlinedAt: !772)
!772 = distinct !DILocation(line: 337, column: 3, scope: !656)
!773 = !DILocation(line: 0, scope: !436, inlinedAt: !774)
!774 = distinct !DILocation(line: 621, column: 3, scope: !432, inlinedAt: !772)
!775 = !DILocation(line: 390, column: 34, scope: !436, inlinedAt: !774)
!776 = !DILocation(line: 390, column: 29, scope: !436, inlinedAt: !774)
!777 = !DILocation(line: 390, column: 9, scope: !436, inlinedAt: !774)
!778 = !DILocation(line: 390, column: 3, scope: !436, inlinedAt: !774)
!779 = !DILocation(line: 390, column: 14, scope: !436, inlinedAt: !774)
!780 = !DILocation(line: 391, column: 16, scope: !436, inlinedAt: !774)
!781 = !DILocation(line: 623, column: 29, scope: !432, inlinedAt: !772)
!782 = !DILocation(line: 0, scope: !452, inlinedAt: !783)
!783 = distinct !DILocation(line: 338, column: 3, scope: !656)
!784 = !DILocation(line: 639, column: 7, scope: !452, inlinedAt: !783)
!785 = !DILocalVariable(name: "i", scope: !656, file: !266, line: 283, type: !55)
!786 = !DILocation(line: 339, column: 3, scope: !787)
!787 = distinct !DILexicalBlock(scope: !656, file: !266, line: 339, column: 3)
!788 = !DILocation(line: 339, column: 32, scope: !789)
!789 = distinct !DILexicalBlock(scope: !787, file: !266, line: 339, column: 3)
!790 = !DILocation(line: 339, column: 17, scope: !789)
!791 = distinct !{!791, !786, !792, !152}
!792 = !DILocation(line: 341, column: 15, scope: !787)
!793 = !DILocation(line: 340, column: 9, scope: !794)
!794 = distinct !DILexicalBlock(scope: !789, file: !266, line: 340, column: 9)
!795 = !DILocation(line: 340, column: 17, scope: !794)
!796 = !DILocation(line: 340, column: 14, scope: !794)
!797 = !DILocation(line: 344, column: 1, scope: !656)
!798 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_verify", scope: !266, file: !266, line: 361, type: !657, scopeLine: 363, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!799 = !DILocalVariable(name: "sig", arg: 1, scope: !798, file: !266, line: 361, type: !311)
!800 = !DILocation(line: 0, scope: !798)
!801 = !DILocalVariable(name: "siglen", arg: 2, scope: !798, file: !266, line: 361, type: !53)
!802 = !DILocalVariable(name: "m", arg: 3, scope: !798, file: !266, line: 361, type: !311)
!803 = !DILocalVariable(name: "mlen", arg: 4, scope: !798, file: !266, line: 362, type: !53)
!804 = !DILocalVariable(name: "ctx", arg: 5, scope: !798, file: !266, line: 362, type: !311)
!805 = !DILocalVariable(name: "ctxlen", arg: 6, scope: !798, file: !266, line: 362, type: !53)
!806 = !DILocalVariable(name: "pk", arg: 7, scope: !798, file: !266, line: 363, type: !311)
!807 = !DILocalVariable(name: "pre", scope: !798, file: !266, line: 365, type: !593)
!808 = !DILocation(line: 365, column: 11, scope: !798)
!809 = !DILocation(line: 367, column: 14, scope: !810)
!810 = distinct !DILexicalBlock(scope: !798, file: !266, line: 367, column: 7)
!811 = !DILocation(line: 370, column: 10, scope: !798)
!812 = !DILocation(line: 371, column: 12, scope: !798)
!813 = !DILocation(line: 371, column: 3, scope: !798)
!814 = !DILocation(line: 371, column: 10, scope: !798)
!815 = !DILocalVariable(name: "i", scope: !798, file: !266, line: 364, type: !53)
!816 = !DILocation(line: 372, column: 17, scope: !817)
!817 = distinct !DILexicalBlock(scope: !818, file: !266, line: 372, column: 3)
!818 = distinct !DILexicalBlock(scope: !798, file: !266, line: 372, column: 3)
!819 = !DILocation(line: 372, column: 3, scope: !818)
!820 = !DILocation(line: 372, column: 28, scope: !817)
!821 = !DILocation(line: 373, column: 18, scope: !817)
!822 = !DILocation(line: 373, column: 11, scope: !817)
!823 = !DILocation(line: 373, column: 5, scope: !817)
!824 = !DILocation(line: 373, column: 16, scope: !817)
!825 = distinct !{!825, !819, !826, !152, !620, !621}
!826 = !DILocation(line: 373, column: 23, scope: !818)
!827 = distinct !{!827, !819, !826, !152, !621, !620}
!828 = !DILocation(line: 375, column: 67, scope: !798)
!829 = !DILocation(line: 375, column: 10, scope: !798)
!830 = !DILocation(line: 375, column: 3, scope: !798)
!831 = !DILocation(line: 376, column: 1, scope: !798)
!832 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_open", scope: !266, file: !266, line: 394, type: !582, scopeLine: 395, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!833 = !DILocalVariable(name: "m", arg: 1, scope: !832, file: !266, line: 394, type: !47)
!834 = !DILocation(line: 0, scope: !832)
!835 = !DILocalVariable(name: "mlen", arg: 2, scope: !832, file: !266, line: 394, type: !334)
!836 = !DILocalVariable(name: "sm", arg: 3, scope: !832, file: !266, line: 394, type: !311)
!837 = !DILocalVariable(name: "smlen", arg: 4, scope: !832, file: !266, line: 394, type: !53)
!838 = !DILocalVariable(name: "ctx", arg: 5, scope: !832, file: !266, line: 395, type: !311)
!839 = !DILocalVariable(name: "ctxlen", arg: 6, scope: !832, file: !266, line: 395, type: !53)
!840 = !DILocalVariable(name: "pk", arg: 7, scope: !832, file: !266, line: 395, type: !311)
!841 = !DILocation(line: 398, column: 13, scope: !842)
!842 = distinct !DILexicalBlock(scope: !832, file: !266, line: 398, column: 7)
!843 = !DILocation(line: 401, column: 17, scope: !832)
!844 = !DILocation(line: 401, column: 9, scope: !832)
!845 = !DILocation(line: 402, column: 47, scope: !846)
!846 = distinct !DILexicalBlock(scope: !832, file: !266, line: 402, column: 7)
!847 = !DILocation(line: 402, column: 7, scope: !846)
!848 = !DILabel(scope: !832, name: "badsig", file: !266, line: 412)
!849 = !DILocation(line: 412, column: 1, scope: !832)
!850 = !DILocation(line: 414, column: 9, scope: !832)
!851 = !DILocalVariable(name: "i", scope: !832, file: !266, line: 396, type: !53)
!852 = !DILocation(line: 415, column: 3, scope: !853)
!853 = distinct !DILexicalBlock(scope: !832, file: !266, line: 415, column: 3)
!854 = !DILocation(line: 407, column: 19, scope: !855)
!855 = distinct !DILexicalBlock(scope: !856, file: !266, line: 407, column: 5)
!856 = distinct !DILexicalBlock(scope: !857, file: !266, line: 407, column: 5)
!857 = distinct !DILexicalBlock(scope: !846, file: !266, line: 405, column: 8)
!858 = !DILocation(line: 407, column: 5, scope: !856)
!859 = !DILocation(line: 408, column: 14, scope: !855)
!860 = !DILocation(line: 408, column: 7, scope: !855)
!861 = !DILocation(line: 408, column: 12, scope: !855)
!862 = !DILocation(line: 407, column: 28, scope: !855)
!863 = !DILocation(line: 407, column: 21, scope: !855)
!864 = distinct !{!864, !858, !865, !152}
!865 = !DILocation(line: 408, column: 33, scope: !856)
!866 = !DILocation(line: 415, column: 17, scope: !867)
!867 = distinct !DILexicalBlock(scope: !853, file: !266, line: 415, column: 3)
!868 = !DILocation(line: 415, column: 26, scope: !867)
!869 = !DILocation(line: 416, column: 5, scope: !867)
!870 = !DILocation(line: 416, column: 10, scope: !867)
!871 = distinct !{!871, !852, !872, !152, !620, !621}
!872 = !DILocation(line: 416, column: 12, scope: !853)
!873 = distinct !{!873, !852, !872, !152, !621, !620}
!874 = !DILocation(line: 419, column: 1, scope: !832)
!875 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvec_matrix_expand", scope: !876, file: !876, line: 16, type: !877, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!876 = !DIFile(filename: "../../../ref/polyvec.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!877 = !DISubroutineType(types: !878)
!878 = !{null, !879, !311}
!879 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !284, size: 32)
!880 = !DILocalVariable(name: "mat", arg: 1, scope: !875, file: !876, line: 16, type: !879)
!881 = !DILocation(line: 0, scope: !875)
!882 = !DILocalVariable(name: "rho", arg: 2, scope: !875, file: !876, line: 16, type: !311)
!883 = !DILocalVariable(name: "i", scope: !875, file: !876, line: 17, type: !55)
!884 = !DILocalVariable(name: "j", scope: !875, file: !876, line: 17, type: !55)
!885 = !DILocation(line: 21, column: 7, scope: !886)
!886 = distinct !DILexicalBlock(scope: !887, file: !876, line: 20, column: 5)
!887 = distinct !DILexicalBlock(scope: !888, file: !876, line: 20, column: 5)
!888 = distinct !DILexicalBlock(scope: !889, file: !876, line: 19, column: 3)
!889 = distinct !DILexicalBlock(scope: !875, file: !876, line: 19, column: 3)
!890 = !DILocation(line: 21, column: 21, scope: !886)
!891 = !DILocation(line: 22, column: 1, scope: !875)
!892 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvec_matrix_pointwise_montgomery", scope: !876, file: !876, line: 24, type: !893, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!893 = !DISubroutineType(types: !894)
!894 = !{null, !895, !896, !896}
!895 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !298, size: 32)
!896 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !897, size: 32)
!897 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !284)
!898 = !DILocalVariable(name: "t", arg: 1, scope: !892, file: !876, line: 24, type: !895)
!899 = !DILocation(line: 0, scope: !892)
!900 = !DILocalVariable(name: "mat", arg: 2, scope: !892, file: !876, line: 24, type: !896)
!901 = !DILocalVariable(name: "v", arg: 3, scope: !892, file: !876, line: 25, type: !896)
!902 = !DILocalVariable(name: "i", scope: !892, file: !876, line: 26, type: !55)
!903 = !DILocation(line: 29, column: 5, scope: !904)
!904 = distinct !DILexicalBlock(scope: !905, file: !876, line: 28, column: 3)
!905 = distinct !DILexicalBlock(scope: !892, file: !876, line: 28, column: 3)
!906 = !DILocation(line: 29, column: 40, scope: !904)
!907 = !DILocation(line: 29, column: 50, scope: !904)
!908 = !DILocation(line: 30, column: 1, scope: !892)
!909 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvecl_pointwise_acc_montgomery", scope: !876, file: !876, line: 117, type: !910, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!910 = !DISubroutineType(types: !911)
!911 = !{null, !552, !896, !896}
!912 = !DILocalVariable(name: "w", arg: 1, scope: !909, file: !876, line: 117, type: !552)
!913 = !DILocation(line: 0, scope: !909)
!914 = !DILocalVariable(name: "u", arg: 2, scope: !909, file: !876, line: 117, type: !896)
!915 = !DILocalVariable(name: "v", arg: 3, scope: !909, file: !876, line: 118, type: !896)
!916 = !DILocalVariable(name: "t", scope: !909, file: !876, line: 120, type: !287)
!917 = !DILocation(line: 120, column: 8, scope: !909)
!918 = !DILocalVariable(name: "c", arg: 1, scope: !919, file: !549, line: 158, type: !552)
!919 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_pointwise_montgomery", scope: !549, file: !549, line: 158, type: !920, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!920 = !DISubroutineType(types: !921)
!921 = !{null, !552, !922, !922}
!922 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !923, size: 32)
!923 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !287)
!924 = !DILocation(line: 0, scope: !919, inlinedAt: !925)
!925 = distinct !DILocation(line: 122, column: 3, scope: !909)
!926 = !DILocalVariable(name: "a", arg: 2, scope: !919, file: !549, line: 158, type: !922)
!927 = !DILocalVariable(name: "b", arg: 3, scope: !919, file: !549, line: 158, type: !922)
!928 = !DILocalVariable(name: "i", scope: !919, file: !549, line: 159, type: !55)
!929 = !DILocation(line: 162, column: 3, scope: !930, inlinedAt: !925)
!930 = distinct !DILexicalBlock(scope: !919, file: !549, line: 162, column: 3)
!931 = !DILocation(line: 163, column: 42, scope: !932, inlinedAt: !925)
!932 = distinct !DILexicalBlock(scope: !930, file: !549, line: 162, column: 3)
!933 = !DILocation(line: 163, column: 33, scope: !932, inlinedAt: !925)
!934 = !DILocation(line: 163, column: 52, scope: !932, inlinedAt: !925)
!935 = !DILocation(line: 163, column: 50, scope: !932, inlinedAt: !925)
!936 = !DILocalVariable(name: "a", arg: 1, scope: !937, file: !938, line: 15, type: !70)
!937 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_montgomery_reduce", scope: !938, file: !938, line: 15, type: !939, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!938 = !DIFile(filename: "../../../ref/reduce.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!939 = !DISubroutineType(types: !940)
!940 = !{!77, !70}
!941 = !DILocation(line: 0, scope: !937, inlinedAt: !942)
!942 = distinct !DILocation(line: 163, column: 15, scope: !932, inlinedAt: !925)
!943 = !DILocation(line: 18, column: 7, scope: !937, inlinedAt: !942)
!944 = !DILocalVariable(name: "t", scope: !937, file: !938, line: 16, type: !77)
!945 = !DILocation(line: 19, column: 12, scope: !937, inlinedAt: !942)
!946 = !DILocation(line: 19, column: 22, scope: !937, inlinedAt: !942)
!947 = !DILocation(line: 19, column: 10, scope: !937, inlinedAt: !942)
!948 = !DILocation(line: 19, column: 26, scope: !937, inlinedAt: !942)
!949 = !DILocation(line: 19, column: 7, scope: !937, inlinedAt: !942)
!950 = !DILocation(line: 163, column: 5, scope: !932, inlinedAt: !925)
!951 = !DILocation(line: 163, column: 13, scope: !932, inlinedAt: !925)
!952 = !DILocation(line: 162, column: 22, scope: !932, inlinedAt: !925)
!953 = !DILocation(line: 162, column: 17, scope: !932, inlinedAt: !925)
!954 = distinct !{!954, !929, !955, !152}
!955 = !DILocation(line: 163, column: 59, scope: !930, inlinedAt: !925)
!956 = !DILocation(line: 0, scope: !919, inlinedAt: !957)
!957 = distinct !DILocation(line: 124, column: 5, scope: !958)
!958 = distinct !DILexicalBlock(scope: !959, file: !876, line: 123, column: 27)
!959 = distinct !DILexicalBlock(scope: !960, file: !876, line: 123, column: 3)
!960 = distinct !DILexicalBlock(scope: !909, file: !876, line: 123, column: 3)
!961 = !DILocation(line: 163, column: 42, scope: !932, inlinedAt: !957)
!962 = !DILocation(line: 163, column: 33, scope: !932, inlinedAt: !957)
!963 = !DILocation(line: 163, column: 52, scope: !932, inlinedAt: !957)
!964 = !DILocation(line: 163, column: 50, scope: !932, inlinedAt: !957)
!965 = !DILocation(line: 0, scope: !937, inlinedAt: !966)
!966 = distinct !DILocation(line: 163, column: 15, scope: !932, inlinedAt: !957)
!967 = !DILocation(line: 18, column: 7, scope: !937, inlinedAt: !966)
!968 = !DILocation(line: 19, column: 12, scope: !937, inlinedAt: !966)
!969 = !DILocation(line: 19, column: 22, scope: !937, inlinedAt: !966)
!970 = !DILocation(line: 19, column: 10, scope: !937, inlinedAt: !966)
!971 = !DILocation(line: 19, column: 26, scope: !937, inlinedAt: !966)
!972 = !DILocation(line: 19, column: 7, scope: !937, inlinedAt: !966)
!973 = !DILocation(line: 163, column: 5, scope: !932, inlinedAt: !957)
!974 = !DILocation(line: 163, column: 13, scope: !932, inlinedAt: !957)
!975 = !DILocation(line: 162, column: 22, scope: !932, inlinedAt: !957)
!976 = !DILocation(line: 162, column: 17, scope: !932, inlinedAt: !957)
!977 = !DILocation(line: 162, column: 3, scope: !930, inlinedAt: !957)
!978 = distinct !{!978, !977, !979, !152}
!979 = !DILocation(line: 163, column: 59, scope: !930, inlinedAt: !957)
!980 = !DILocalVariable(name: "i", scope: !981, file: !549, line: 66, type: !55)
!981 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_add", scope: !549, file: !549, line: 65, type: !920, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!982 = !DILocation(line: 0, scope: !981, inlinedAt: !983)
!983 = distinct !DILocation(line: 125, column: 5, scope: !958)
!984 = !DILocation(line: 70, column: 15, scope: !985, inlinedAt: !983)
!985 = distinct !DILexicalBlock(scope: !986, file: !549, line: 69, column: 3)
!986 = distinct !DILexicalBlock(scope: !981, file: !549, line: 69, column: 3)
!987 = !DILocation(line: 70, column: 25, scope: !985, inlinedAt: !983)
!988 = !DILocation(line: 70, column: 23, scope: !985, inlinedAt: !983)
!989 = !DILocation(line: 70, column: 13, scope: !985, inlinedAt: !983)
!990 = !DILocation(line: 69, column: 22, scope: !985, inlinedAt: !983)
!991 = !DILocation(line: 69, column: 17, scope: !985, inlinedAt: !983)
!992 = !DILocation(line: 69, column: 3, scope: !986, inlinedAt: !983)
!993 = distinct !{!993, !992, !994, !152}
!994 = !DILocation(line: 70, column: 31, scope: !986, inlinedAt: !983)
!995 = !DILocalVariable(name: "i", scope: !909, file: !876, line: 119, type: !55)
!996 = !DILocation(line: 127, column: 1, scope: !909)
!997 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvecl_uniform_eta", scope: !876, file: !876, line: 36, type: !998, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!998 = !DISubroutineType(types: !999)
!999 = !{null, !879, !311, !348}
!1000 = !DILocalVariable(name: "v", arg: 1, scope: !997, file: !876, line: 36, type: !879)
!1001 = !DILocation(line: 0, scope: !997)
!1002 = !DILocalVariable(name: "seed", arg: 2, scope: !997, file: !876, line: 36, type: !311)
!1003 = !DILocalVariable(name: "nonce", arg: 3, scope: !997, file: !876, line: 37, type: !348)
!1004 = !DILocalVariable(name: "i", scope: !997, file: !876, line: 38, type: !55)
!1005 = !DILocation(line: 41, column: 43, scope: !1006)
!1006 = distinct !DILexicalBlock(scope: !1007, file: !876, line: 40, column: 3)
!1007 = distinct !DILexicalBlock(scope: !997, file: !876, line: 40, column: 3)
!1008 = !DILocation(line: 41, column: 5, scope: !1006)
!1009 = !DILocation(line: 41, column: 23, scope: !1006)
!1010 = !DILocation(line: 42, column: 1, scope: !997)
!1011 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvecl_uniform_gamma1", scope: !876, file: !876, line: 44, type: !998, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1012 = !DILocalVariable(name: "v", arg: 1, scope: !1011, file: !876, line: 44, type: !879)
!1013 = !DILocation(line: 0, scope: !1011)
!1014 = !DILocalVariable(name: "seed", arg: 2, scope: !1011, file: !876, line: 44, type: !311)
!1015 = !DILocalVariable(name: "nonce", arg: 3, scope: !1011, file: !876, line: 45, type: !348)
!1016 = !DILocalVariable(name: "i", scope: !1011, file: !876, line: 46, type: !55)
!1017 = !DILocation(line: 49, column: 41, scope: !1018)
!1018 = distinct !DILexicalBlock(scope: !1019, file: !876, line: 48, column: 3)
!1019 = distinct !DILexicalBlock(scope: !1011, file: !876, line: 48, column: 3)
!1020 = !DILocation(line: 49, column: 5, scope: !1018)
!1021 = !DILocation(line: 49, column: 26, scope: !1018)
!1022 = !DILocation(line: 50, column: 1, scope: !1011)
!1023 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvecl_reduce", scope: !876, file: !876, line: 52, type: !1024, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1024 = !DISubroutineType(types: !1025)
!1025 = !{null, !879}
!1026 = !DILocalVariable(name: "v", arg: 1, scope: !1023, file: !876, line: 52, type: !879)
!1027 = !DILocation(line: 0, scope: !1023)
!1028 = !DILocalVariable(name: "i", scope: !1023, file: !876, line: 53, type: !55)
!1029 = !DILocation(line: 32, column: 3, scope: !1030, inlinedAt: !1032)
!1030 = distinct !DILexicalBlock(scope: !1031, file: !549, line: 32, column: 3)
!1031 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_reduce", scope: !549, file: !549, line: 28, type: !550, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1032 = distinct !DILocation(line: 56, column: 5, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !1034, file: !876, line: 55, column: 3)
!1034 = distinct !DILexicalBlock(scope: !1023, file: !876, line: 55, column: 3)
!1035 = !DILocalVariable(name: "i", scope: !1031, file: !549, line: 29, type: !55)
!1036 = !DILocation(line: 0, scope: !1031, inlinedAt: !1032)
!1037 = !DILocation(line: 33, column: 24, scope: !1038, inlinedAt: !1032)
!1038 = distinct !DILexicalBlock(scope: !1030, file: !549, line: 32, column: 3)
!1039 = !DILocalVariable(name: "a", arg: 1, scope: !1040, file: !938, line: 33, type: !77)
!1040 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_reduce32", scope: !938, file: !938, line: 33, type: !1041, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!1041 = !DISubroutineType(types: !1042)
!1042 = !{!77, !77}
!1043 = !DILocation(line: 0, scope: !1040, inlinedAt: !1044)
!1044 = distinct !DILocation(line: 33, column: 15, scope: !1038, inlinedAt: !1032)
!1045 = !DILocation(line: 36, column: 10, scope: !1040, inlinedAt: !1044)
!1046 = !DILocation(line: 36, column: 23, scope: !1040, inlinedAt: !1044)
!1047 = !DILocalVariable(name: "t", scope: !1040, file: !938, line: 34, type: !77)
!1048 = !DILocation(line: 37, column: 12, scope: !1040, inlinedAt: !1044)
!1049 = !DILocation(line: 37, column: 9, scope: !1040, inlinedAt: !1044)
!1050 = !DILocation(line: 33, column: 13, scope: !1038, inlinedAt: !1032)
!1051 = !DILocation(line: 32, column: 22, scope: !1038, inlinedAt: !1032)
!1052 = !DILocation(line: 32, column: 17, scope: !1038, inlinedAt: !1032)
!1053 = distinct !{!1053, !1029, !1054, !152}
!1054 = !DILocation(line: 33, column: 31, scope: !1030, inlinedAt: !1032)
!1055 = !DILocation(line: 57, column: 1, scope: !1023)
!1056 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvecl_add", scope: !876, file: !876, line: 69, type: !1057, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1057 = !DISubroutineType(types: !1058)
!1058 = !{null, !879, !896, !896}
!1059 = !DILocalVariable(name: "w", arg: 1, scope: !1056, file: !876, line: 69, type: !879)
!1060 = !DILocation(line: 0, scope: !1056)
!1061 = !DILocalVariable(name: "u", arg: 2, scope: !1056, file: !876, line: 69, type: !896)
!1062 = !DILocalVariable(name: "v", arg: 3, scope: !1056, file: !876, line: 69, type: !896)
!1063 = !DILocalVariable(name: "i", scope: !1056, file: !876, line: 70, type: !55)
!1064 = !DILocation(line: 69, column: 3, scope: !986, inlinedAt: !1065)
!1065 = distinct !DILocation(line: 73, column: 5, scope: !1066)
!1066 = distinct !DILexicalBlock(scope: !1067, file: !876, line: 72, column: 3)
!1067 = distinct !DILexicalBlock(scope: !1056, file: !876, line: 72, column: 3)
!1068 = !DILocation(line: 0, scope: !981, inlinedAt: !1065)
!1069 = !DILocation(line: 70, column: 15, scope: !985, inlinedAt: !1065)
!1070 = !DILocation(line: 70, column: 25, scope: !985, inlinedAt: !1065)
!1071 = !DILocation(line: 70, column: 23, scope: !985, inlinedAt: !1065)
!1072 = !DILocation(line: 70, column: 5, scope: !985, inlinedAt: !1065)
!1073 = !DILocation(line: 70, column: 13, scope: !985, inlinedAt: !1065)
!1074 = !DILocation(line: 69, column: 22, scope: !985, inlinedAt: !1065)
!1075 = !DILocation(line: 69, column: 17, scope: !985, inlinedAt: !1065)
!1076 = distinct !{!1076, !1064, !1077, !152}
!1077 = !DILocation(line: 70, column: 31, scope: !986, inlinedAt: !1065)
!1078 = !DILocation(line: 74, column: 1, scope: !1056)
!1079 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvecl_ntt", scope: !876, file: !876, line: 84, type: !1024, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1080 = !DILocalVariable(name: "v", arg: 1, scope: !1079, file: !876, line: 84, type: !879)
!1081 = !DILocation(line: 0, scope: !1079)
!1082 = !DILocalVariable(name: "i", scope: !1079, file: !876, line: 85, type: !55)
!1083 = !DILocation(line: 0, scope: !548, inlinedAt: !1084)
!1084 = distinct !DILocation(line: 88, column: 5, scope: !1085)
!1085 = distinct !DILexicalBlock(scope: !1086, file: !876, line: 87, column: 3)
!1086 = distinct !DILexicalBlock(scope: !1079, file: !876, line: 87, column: 3)
!1087 = !DILocation(line: 125, column: 3, scope: !548, inlinedAt: !1084)
!1088 = !DILocation(line: 88, column: 15, scope: !1085)
!1089 = !DILocation(line: 89, column: 1, scope: !1079)
!1090 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvecl_invntt_tomont", scope: !876, file: !876, line: 91, type: !1024, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1091 = !DILocalVariable(name: "v", arg: 1, scope: !1090, file: !876, line: 91, type: !879)
!1092 = !DILocation(line: 0, scope: !1090)
!1093 = !DILocalVariable(name: "i", scope: !1090, file: !876, line: 92, type: !55)
!1094 = !DILocalVariable(name: "a", arg: 1, scope: !1095, file: !549, line: 139, type: !552)
!1095 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_invntt_tomont", scope: !549, file: !549, line: 139, type: !550, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1096 = !DILocation(line: 0, scope: !1095, inlinedAt: !1097)
!1097 = distinct !DILocation(line: 95, column: 5, scope: !1098)
!1098 = distinct !DILexicalBlock(scope: !1099, file: !876, line: 94, column: 3)
!1099 = distinct !DILexicalBlock(scope: !1090, file: !876, line: 94, column: 3)
!1100 = !DILocation(line: 142, column: 3, scope: !1095, inlinedAt: !1097)
!1101 = !DILocation(line: 95, column: 25, scope: !1098)
!1102 = !DILocation(line: 96, column: 1, scope: !1090)
!1103 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvecl_pointwise_poly_montgomery", scope: !876, file: !876, line: 98, type: !1104, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1104 = !DISubroutineType(types: !1105)
!1105 = !{null, !879, !922, !896}
!1106 = !DILocalVariable(name: "r", arg: 1, scope: !1103, file: !876, line: 98, type: !879)
!1107 = !DILocation(line: 0, scope: !1103)
!1108 = !DILocalVariable(name: "a", arg: 2, scope: !1103, file: !876, line: 98, type: !922)
!1109 = !DILocalVariable(name: "v", arg: 3, scope: !1103, file: !876, line: 99, type: !896)
!1110 = !DILocalVariable(name: "i", scope: !1103, file: !876, line: 100, type: !55)
!1111 = !DILocation(line: 162, column: 3, scope: !930, inlinedAt: !1112)
!1112 = distinct !DILocation(line: 103, column: 5, scope: !1113)
!1113 = distinct !DILexicalBlock(scope: !1114, file: !876, line: 102, column: 3)
!1114 = distinct !DILexicalBlock(scope: !1103, file: !876, line: 102, column: 3)
!1115 = !DILocation(line: 0, scope: !919, inlinedAt: !1112)
!1116 = !DILocation(line: 163, column: 42, scope: !932, inlinedAt: !1112)
!1117 = !DILocation(line: 163, column: 33, scope: !932, inlinedAt: !1112)
!1118 = !DILocation(line: 163, column: 52, scope: !932, inlinedAt: !1112)
!1119 = !DILocation(line: 163, column: 50, scope: !932, inlinedAt: !1112)
!1120 = !DILocation(line: 0, scope: !937, inlinedAt: !1121)
!1121 = distinct !DILocation(line: 163, column: 15, scope: !932, inlinedAt: !1112)
!1122 = !DILocation(line: 18, column: 7, scope: !937, inlinedAt: !1121)
!1123 = !DILocation(line: 19, column: 12, scope: !937, inlinedAt: !1121)
!1124 = !DILocation(line: 19, column: 22, scope: !937, inlinedAt: !1121)
!1125 = !DILocation(line: 19, column: 10, scope: !937, inlinedAt: !1121)
!1126 = !DILocation(line: 19, column: 26, scope: !937, inlinedAt: !1121)
!1127 = !DILocation(line: 19, column: 7, scope: !937, inlinedAt: !1121)
!1128 = !DILocation(line: 163, column: 5, scope: !932, inlinedAt: !1112)
!1129 = !DILocation(line: 163, column: 13, scope: !932, inlinedAt: !1112)
!1130 = !DILocation(line: 162, column: 22, scope: !932, inlinedAt: !1112)
!1131 = !DILocation(line: 162, column: 17, scope: !932, inlinedAt: !1112)
!1132 = distinct !{!1132, !1111, !1133, !152}
!1133 = !DILocation(line: 163, column: 59, scope: !930, inlinedAt: !1112)
!1134 = !DILocation(line: 104, column: 1, scope: !1103)
!1135 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyvecl_chknorm", scope: !876, file: !876, line: 141, type: !1136, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1136 = !DISubroutineType(types: !1137)
!1137 = !{!65, !896, !77}
!1138 = !DILocalVariable(name: "v", arg: 1, scope: !1135, file: !876, line: 141, type: !896)
!1139 = !DILocation(line: 0, scope: !1135)
!1140 = !DILocalVariable(name: "bound", arg: 2, scope: !1135, file: !876, line: 141, type: !77)
!1141 = !DILocalVariable(name: "i", scope: !1135, file: !876, line: 142, type: !55)
!1142 = !DILocation(line: 274, column: 9, scope: !1143, inlinedAt: !1147)
!1143 = distinct !DILexicalBlock(scope: !1144, file: !549, line: 274, column: 7)
!1144 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_chknorm", scope: !549, file: !549, line: 269, type: !1145, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1145 = !DISubroutineType(types: !1146)
!1146 = !{!65, !922, !77}
!1147 = distinct !DILocation(line: 145, column: 9, scope: !1148)
!1148 = distinct !DILexicalBlock(scope: !1149, file: !876, line: 145, column: 9)
!1149 = distinct !DILexicalBlock(scope: !1150, file: !876, line: 144, column: 3)
!1150 = distinct !DILexicalBlock(scope: !1135, file: !876, line: 144, column: 3)
!1151 = !DILocation(line: 280, column: 22, scope: !1152, inlinedAt: !1147)
!1152 = distinct !DILexicalBlock(scope: !1153, file: !549, line: 280, column: 3)
!1153 = distinct !DILexicalBlock(scope: !1144, file: !549, line: 280, column: 3)
!1154 = !DILocalVariable(name: "i", scope: !1144, file: !549, line: 270, type: !55)
!1155 = !DILocation(line: 0, scope: !1144, inlinedAt: !1147)
!1156 = !DILocation(line: 280, column: 17, scope: !1152, inlinedAt: !1147)
!1157 = !DILocation(line: 280, column: 3, scope: !1153, inlinedAt: !1147)
!1158 = distinct !{!1158, !1157, !1159, !152}
!1159 = !DILocation(line: 289, column: 3, scope: !1153, inlinedAt: !1147)
!1160 = !DILocation(line: 282, column: 9, scope: !1161, inlinedAt: !1147)
!1161 = distinct !DILexicalBlock(scope: !1152, file: !549, line: 280, column: 27)
!1162 = !DILocalVariable(name: "t", scope: !1144, file: !549, line: 271, type: !77)
!1163 = !DILocation(line: 283, column: 22, scope: !1161, inlinedAt: !1147)
!1164 = !DILocation(line: 283, column: 17, scope: !1161, inlinedAt: !1147)
!1165 = !DILocation(line: 285, column: 11, scope: !1166, inlinedAt: !1147)
!1166 = distinct !DILexicalBlock(scope: !1161, file: !549, line: 285, column: 9)
!1167 = !DILocation(line: 149, column: 1, scope: !1135)
!1168 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_uniform_eta", scope: !876, file: !876, line: 155, type: !1169, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1169 = !DISubroutineType(types: !1170)
!1170 = !{null, !895, !311, !348}
!1171 = !DILocalVariable(name: "v", arg: 1, scope: !1168, file: !876, line: 155, type: !895)
!1172 = !DILocation(line: 0, scope: !1168)
!1173 = !DILocalVariable(name: "seed", arg: 2, scope: !1168, file: !876, line: 155, type: !311)
!1174 = !DILocalVariable(name: "nonce", arg: 3, scope: !1168, file: !876, line: 156, type: !348)
!1175 = !DILocalVariable(name: "i", scope: !1168, file: !876, line: 157, type: !55)
!1176 = !DILocation(line: 160, column: 43, scope: !1177)
!1177 = distinct !DILexicalBlock(scope: !1178, file: !876, line: 159, column: 3)
!1178 = distinct !DILexicalBlock(scope: !1168, file: !876, line: 159, column: 3)
!1179 = !DILocation(line: 160, column: 5, scope: !1177)
!1180 = !DILocation(line: 160, column: 23, scope: !1177)
!1181 = !DILocation(line: 161, column: 1, scope: !1168)
!1182 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_reduce", scope: !876, file: !876, line: 171, type: !1183, scopeLine: 171, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1183 = !DISubroutineType(types: !1184)
!1184 = !{null, !895}
!1185 = !DILocalVariable(name: "v", arg: 1, scope: !1182, file: !876, line: 171, type: !895)
!1186 = !DILocation(line: 0, scope: !1182)
!1187 = !DILocalVariable(name: "i", scope: !1182, file: !876, line: 172, type: !55)
!1188 = !DILocation(line: 32, column: 3, scope: !1030, inlinedAt: !1189)
!1189 = distinct !DILocation(line: 175, column: 5, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !1191, file: !876, line: 174, column: 3)
!1191 = distinct !DILexicalBlock(scope: !1182, file: !876, line: 174, column: 3)
!1192 = !DILocation(line: 0, scope: !1031, inlinedAt: !1189)
!1193 = !DILocation(line: 33, column: 24, scope: !1038, inlinedAt: !1189)
!1194 = !DILocation(line: 0, scope: !1040, inlinedAt: !1195)
!1195 = distinct !DILocation(line: 33, column: 15, scope: !1038, inlinedAt: !1189)
!1196 = !DILocation(line: 36, column: 10, scope: !1040, inlinedAt: !1195)
!1197 = !DILocation(line: 36, column: 23, scope: !1040, inlinedAt: !1195)
!1198 = !DILocation(line: 37, column: 12, scope: !1040, inlinedAt: !1195)
!1199 = !DILocation(line: 37, column: 9, scope: !1040, inlinedAt: !1195)
!1200 = !DILocation(line: 33, column: 13, scope: !1038, inlinedAt: !1189)
!1201 = !DILocation(line: 32, column: 22, scope: !1038, inlinedAt: !1189)
!1202 = !DILocation(line: 32, column: 17, scope: !1038, inlinedAt: !1189)
!1203 = distinct !{!1203, !1188, !1204, !152}
!1204 = !DILocation(line: 33, column: 31, scope: !1030, inlinedAt: !1189)
!1205 = !DILocation(line: 176, column: 1, scope: !1182)
!1206 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_caddq", scope: !876, file: !876, line: 186, type: !1183, scopeLine: 186, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1207 = !DILocalVariable(name: "v", arg: 1, scope: !1206, file: !876, line: 186, type: !895)
!1208 = !DILocation(line: 0, scope: !1206)
!1209 = !DILocalVariable(name: "i", scope: !1206, file: !876, line: 187, type: !55)
!1210 = !DILocation(line: 50, column: 3, scope: !1211, inlinedAt: !1213)
!1211 = distinct !DILexicalBlock(scope: !1212, file: !549, line: 50, column: 3)
!1212 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_caddq", scope: !549, file: !549, line: 46, type: !550, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1213 = distinct !DILocation(line: 190, column: 5, scope: !1214)
!1214 = distinct !DILexicalBlock(scope: !1215, file: !876, line: 189, column: 3)
!1215 = distinct !DILexicalBlock(scope: !1206, file: !876, line: 189, column: 3)
!1216 = !DILocalVariable(name: "i", scope: !1212, file: !549, line: 47, type: !55)
!1217 = !DILocation(line: 0, scope: !1212, inlinedAt: !1213)
!1218 = !DILocation(line: 51, column: 21, scope: !1219, inlinedAt: !1213)
!1219 = distinct !DILexicalBlock(scope: !1211, file: !549, line: 50, column: 3)
!1220 = !DILocalVariable(name: "a", arg: 1, scope: !1221, file: !938, line: 50, type: !77)
!1221 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_caddq", scope: !938, file: !938, line: 50, type: !1041, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!1222 = !DILocation(line: 0, scope: !1221, inlinedAt: !1223)
!1223 = distinct !DILocation(line: 51, column: 15, scope: !1219, inlinedAt: !1213)
!1224 = !DILocation(line: 51, column: 18, scope: !1221, inlinedAt: !1223)
!1225 = !DILocation(line: 51, column: 5, scope: !1221, inlinedAt: !1223)
!1226 = !DILocation(line: 51, column: 13, scope: !1219, inlinedAt: !1213)
!1227 = !DILocation(line: 50, column: 22, scope: !1219, inlinedAt: !1213)
!1228 = !DILocation(line: 50, column: 17, scope: !1219, inlinedAt: !1213)
!1229 = distinct !{!1229, !1210, !1230, !152}
!1230 = !DILocation(line: 51, column: 28, scope: !1211, inlinedAt: !1213)
!1231 = !DILocation(line: 191, column: 1, scope: !1206)
!1232 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_add", scope: !876, file: !876, line: 203, type: !1233, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1233 = !DISubroutineType(types: !1234)
!1234 = !{null, !895, !1235, !1235}
!1235 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1236, size: 32)
!1236 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !298)
!1237 = !DILocalVariable(name: "w", arg: 1, scope: !1232, file: !876, line: 203, type: !895)
!1238 = !DILocation(line: 0, scope: !1232)
!1239 = !DILocalVariable(name: "u", arg: 2, scope: !1232, file: !876, line: 203, type: !1235)
!1240 = !DILocalVariable(name: "v", arg: 3, scope: !1232, file: !876, line: 203, type: !1235)
!1241 = !DILocalVariable(name: "i", scope: !1232, file: !876, line: 204, type: !55)
!1242 = !DILocation(line: 69, column: 3, scope: !986, inlinedAt: !1243)
!1243 = distinct !DILocation(line: 207, column: 5, scope: !1244)
!1244 = distinct !DILexicalBlock(scope: !1245, file: !876, line: 206, column: 3)
!1245 = distinct !DILexicalBlock(scope: !1232, file: !876, line: 206, column: 3)
!1246 = !DILocation(line: 0, scope: !981, inlinedAt: !1243)
!1247 = !DILocation(line: 70, column: 15, scope: !985, inlinedAt: !1243)
!1248 = !DILocation(line: 70, column: 25, scope: !985, inlinedAt: !1243)
!1249 = !DILocation(line: 70, column: 23, scope: !985, inlinedAt: !1243)
!1250 = !DILocation(line: 70, column: 5, scope: !985, inlinedAt: !1243)
!1251 = !DILocation(line: 70, column: 13, scope: !985, inlinedAt: !1243)
!1252 = !DILocation(line: 69, column: 22, scope: !985, inlinedAt: !1243)
!1253 = !DILocation(line: 69, column: 17, scope: !985, inlinedAt: !1243)
!1254 = distinct !{!1254, !1242, !1255, !152}
!1255 = !DILocation(line: 70, column: 31, scope: !986, inlinedAt: !1243)
!1256 = !DILocation(line: 208, column: 1, scope: !1232)
!1257 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_sub", scope: !876, file: !876, line: 221, type: !1233, scopeLine: 221, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1258 = !DILocalVariable(name: "w", arg: 1, scope: !1257, file: !876, line: 221, type: !895)
!1259 = !DILocation(line: 0, scope: !1257)
!1260 = !DILocalVariable(name: "u", arg: 2, scope: !1257, file: !876, line: 221, type: !1235)
!1261 = !DILocalVariable(name: "v", arg: 3, scope: !1257, file: !876, line: 221, type: !1235)
!1262 = !DILocalVariable(name: "i", scope: !1257, file: !876, line: 222, type: !55)
!1263 = !DILocation(line: 90, column: 3, scope: !1264, inlinedAt: !1266)
!1264 = distinct !DILexicalBlock(scope: !1265, file: !549, line: 90, column: 3)
!1265 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_sub", scope: !549, file: !549, line: 86, type: !920, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1266 = distinct !DILocation(line: 225, column: 5, scope: !1267)
!1267 = distinct !DILexicalBlock(scope: !1268, file: !876, line: 224, column: 3)
!1268 = distinct !DILexicalBlock(scope: !1257, file: !876, line: 224, column: 3)
!1269 = !DILocalVariable(name: "i", scope: !1265, file: !549, line: 87, type: !55)
!1270 = !DILocation(line: 0, scope: !1265, inlinedAt: !1266)
!1271 = !DILocation(line: 91, column: 15, scope: !1272, inlinedAt: !1266)
!1272 = distinct !DILexicalBlock(scope: !1264, file: !549, line: 90, column: 3)
!1273 = !DILocation(line: 91, column: 25, scope: !1272, inlinedAt: !1266)
!1274 = !DILocation(line: 91, column: 23, scope: !1272, inlinedAt: !1266)
!1275 = !DILocation(line: 91, column: 5, scope: !1272, inlinedAt: !1266)
!1276 = !DILocation(line: 91, column: 13, scope: !1272, inlinedAt: !1266)
!1277 = !DILocation(line: 90, column: 22, scope: !1272, inlinedAt: !1266)
!1278 = !DILocation(line: 90, column: 17, scope: !1272, inlinedAt: !1266)
!1279 = distinct !{!1279, !1263, !1280, !152}
!1280 = !DILocation(line: 91, column: 31, scope: !1264, inlinedAt: !1266)
!1281 = !DILocation(line: 226, column: 1, scope: !1257)
!1282 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_shiftl", scope: !876, file: !876, line: 236, type: !1183, scopeLine: 236, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1283 = !DILocalVariable(name: "v", arg: 1, scope: !1282, file: !876, line: 236, type: !895)
!1284 = !DILocation(line: 0, scope: !1282)
!1285 = !DILocalVariable(name: "i", scope: !1282, file: !876, line: 237, type: !55)
!1286 = !DILocation(line: 108, column: 3, scope: !1287, inlinedAt: !1289)
!1287 = distinct !DILexicalBlock(scope: !1288, file: !549, line: 108, column: 3)
!1288 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_shiftl", scope: !549, file: !549, line: 104, type: !550, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1289 = distinct !DILocation(line: 240, column: 5, scope: !1290)
!1290 = distinct !DILexicalBlock(scope: !1291, file: !876, line: 239, column: 3)
!1291 = distinct !DILexicalBlock(scope: !1282, file: !876, line: 239, column: 3)
!1292 = !DILocalVariable(name: "i", scope: !1288, file: !549, line: 105, type: !55)
!1293 = !DILocation(line: 0, scope: !1288, inlinedAt: !1289)
!1294 = !DILocation(line: 109, column: 5, scope: !1295, inlinedAt: !1289)
!1295 = distinct !DILexicalBlock(scope: !1287, file: !549, line: 108, column: 3)
!1296 = !DILocation(line: 109, column: 13, scope: !1295, inlinedAt: !1289)
!1297 = !DILocation(line: 108, column: 22, scope: !1295, inlinedAt: !1289)
!1298 = !DILocation(line: 108, column: 17, scope: !1295, inlinedAt: !1289)
!1299 = distinct !{!1299, !1286, !1300, !152}
!1300 = !DILocation(line: 109, column: 17, scope: !1287, inlinedAt: !1289)
!1301 = !DILocation(line: 241, column: 1, scope: !1282)
!1302 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_ntt", scope: !876, file: !876, line: 251, type: !1183, scopeLine: 251, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1303 = !DILocalVariable(name: "v", arg: 1, scope: !1302, file: !876, line: 251, type: !895)
!1304 = !DILocation(line: 0, scope: !1302)
!1305 = !DILocalVariable(name: "i", scope: !1302, file: !876, line: 252, type: !55)
!1306 = !DILocation(line: 0, scope: !548, inlinedAt: !1307)
!1307 = distinct !DILocation(line: 255, column: 5, scope: !1308)
!1308 = distinct !DILexicalBlock(scope: !1309, file: !876, line: 254, column: 3)
!1309 = distinct !DILexicalBlock(scope: !1302, file: !876, line: 254, column: 3)
!1310 = !DILocation(line: 125, column: 3, scope: !548, inlinedAt: !1307)
!1311 = !DILocation(line: 255, column: 15, scope: !1308)
!1312 = !DILocation(line: 256, column: 1, scope: !1302)
!1313 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_invntt_tomont", scope: !876, file: !876, line: 267, type: !1183, scopeLine: 267, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1314 = !DILocalVariable(name: "v", arg: 1, scope: !1313, file: !876, line: 267, type: !895)
!1315 = !DILocation(line: 0, scope: !1313)
!1316 = !DILocalVariable(name: "i", scope: !1313, file: !876, line: 268, type: !55)
!1317 = !DILocation(line: 0, scope: !1095, inlinedAt: !1318)
!1318 = distinct !DILocation(line: 271, column: 5, scope: !1319)
!1319 = distinct !DILexicalBlock(scope: !1320, file: !876, line: 270, column: 3)
!1320 = distinct !DILexicalBlock(scope: !1313, file: !876, line: 270, column: 3)
!1321 = !DILocation(line: 142, column: 3, scope: !1095, inlinedAt: !1318)
!1322 = !DILocation(line: 271, column: 25, scope: !1319)
!1323 = !DILocation(line: 272, column: 1, scope: !1313)
!1324 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_pointwise_poly_montgomery", scope: !876, file: !876, line: 274, type: !1325, scopeLine: 275, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1325 = !DISubroutineType(types: !1326)
!1326 = !{null, !895, !922, !1235}
!1327 = !DILocalVariable(name: "r", arg: 1, scope: !1324, file: !876, line: 274, type: !895)
!1328 = !DILocation(line: 0, scope: !1324)
!1329 = !DILocalVariable(name: "a", arg: 2, scope: !1324, file: !876, line: 274, type: !922)
!1330 = !DILocalVariable(name: "v", arg: 3, scope: !1324, file: !876, line: 275, type: !1235)
!1331 = !DILocalVariable(name: "i", scope: !1324, file: !876, line: 276, type: !55)
!1332 = !DILocation(line: 162, column: 3, scope: !930, inlinedAt: !1333)
!1333 = distinct !DILocation(line: 279, column: 5, scope: !1334)
!1334 = distinct !DILexicalBlock(scope: !1335, file: !876, line: 278, column: 3)
!1335 = distinct !DILexicalBlock(scope: !1324, file: !876, line: 278, column: 3)
!1336 = !DILocation(line: 0, scope: !919, inlinedAt: !1333)
!1337 = !DILocation(line: 163, column: 42, scope: !932, inlinedAt: !1333)
!1338 = !DILocation(line: 163, column: 33, scope: !932, inlinedAt: !1333)
!1339 = !DILocation(line: 163, column: 52, scope: !932, inlinedAt: !1333)
!1340 = !DILocation(line: 163, column: 50, scope: !932, inlinedAt: !1333)
!1341 = !DILocation(line: 0, scope: !937, inlinedAt: !1342)
!1342 = distinct !DILocation(line: 163, column: 15, scope: !932, inlinedAt: !1333)
!1343 = !DILocation(line: 18, column: 7, scope: !937, inlinedAt: !1342)
!1344 = !DILocation(line: 19, column: 12, scope: !937, inlinedAt: !1342)
!1345 = !DILocation(line: 19, column: 22, scope: !937, inlinedAt: !1342)
!1346 = !DILocation(line: 19, column: 10, scope: !937, inlinedAt: !1342)
!1347 = !DILocation(line: 19, column: 26, scope: !937, inlinedAt: !1342)
!1348 = !DILocation(line: 19, column: 7, scope: !937, inlinedAt: !1342)
!1349 = !DILocation(line: 163, column: 5, scope: !932, inlinedAt: !1333)
!1350 = !DILocation(line: 163, column: 13, scope: !932, inlinedAt: !1333)
!1351 = !DILocation(line: 162, column: 22, scope: !932, inlinedAt: !1333)
!1352 = !DILocation(line: 162, column: 17, scope: !932, inlinedAt: !1333)
!1353 = distinct !{!1353, !1332, !1354, !152}
!1354 = !DILocation(line: 163, column: 59, scope: !930, inlinedAt: !1333)
!1355 = !DILocation(line: 280, column: 1, scope: !1324)
!1356 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_chknorm", scope: !876, file: !876, line: 294, type: !1357, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1357 = !DISubroutineType(types: !1358)
!1358 = !{!65, !1235, !77}
!1359 = !DILocalVariable(name: "v", arg: 1, scope: !1356, file: !876, line: 294, type: !1235)
!1360 = !DILocation(line: 0, scope: !1356)
!1361 = !DILocalVariable(name: "bound", arg: 2, scope: !1356, file: !876, line: 294, type: !77)
!1362 = !DILocalVariable(name: "i", scope: !1356, file: !876, line: 295, type: !55)
!1363 = !DILocation(line: 274, column: 9, scope: !1143, inlinedAt: !1364)
!1364 = distinct !DILocation(line: 298, column: 9, scope: !1365)
!1365 = distinct !DILexicalBlock(scope: !1366, file: !876, line: 298, column: 9)
!1366 = distinct !DILexicalBlock(scope: !1367, file: !876, line: 297, column: 3)
!1367 = distinct !DILexicalBlock(scope: !1356, file: !876, line: 297, column: 3)
!1368 = !DILocation(line: 280, column: 22, scope: !1152, inlinedAt: !1364)
!1369 = !DILocation(line: 0, scope: !1144, inlinedAt: !1364)
!1370 = !DILocation(line: 280, column: 17, scope: !1152, inlinedAt: !1364)
!1371 = !DILocation(line: 280, column: 3, scope: !1153, inlinedAt: !1364)
!1372 = distinct !{!1372, !1371, !1373, !152}
!1373 = !DILocation(line: 289, column: 3, scope: !1153, inlinedAt: !1364)
!1374 = !DILocation(line: 282, column: 9, scope: !1161, inlinedAt: !1364)
!1375 = !DILocation(line: 283, column: 22, scope: !1161, inlinedAt: !1364)
!1376 = !DILocation(line: 283, column: 17, scope: !1161, inlinedAt: !1364)
!1377 = !DILocation(line: 285, column: 11, scope: !1166, inlinedAt: !1364)
!1378 = !DILocation(line: 302, column: 1, scope: !1356)
!1379 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_power2round", scope: !876, file: !876, line: 318, type: !1380, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1380 = !DISubroutineType(types: !1381)
!1381 = !{null, !895, !895, !1235}
!1382 = !DILocalVariable(name: "v1", arg: 1, scope: !1379, file: !876, line: 318, type: !895)
!1383 = !DILocation(line: 0, scope: !1379)
!1384 = !DILocalVariable(name: "v0", arg: 2, scope: !1379, file: !876, line: 318, type: !895)
!1385 = !DILocalVariable(name: "v", arg: 3, scope: !1379, file: !876, line: 318, type: !1235)
!1386 = !DILocalVariable(name: "i", scope: !1379, file: !876, line: 319, type: !55)
!1387 = !DILocation(line: 184, column: 3, scope: !1388, inlinedAt: !1392)
!1388 = distinct !DILexicalBlock(scope: !1389, file: !549, line: 184, column: 3)
!1389 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_power2round", scope: !549, file: !549, line: 180, type: !1390, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1390 = !DISubroutineType(types: !1391)
!1391 = !{null, !552, !552, !922}
!1392 = distinct !DILocation(line: 322, column: 5, scope: !1393)
!1393 = distinct !DILexicalBlock(scope: !1394, file: !876, line: 321, column: 3)
!1394 = distinct !DILexicalBlock(scope: !1379, file: !876, line: 321, column: 3)
!1395 = !DILocalVariable(name: "i", scope: !1389, file: !549, line: 181, type: !55)
!1396 = !DILocation(line: 0, scope: !1389, inlinedAt: !1392)
!1397 = !DILocation(line: 185, column: 29, scope: !1398, inlinedAt: !1392)
!1398 = distinct !DILexicalBlock(scope: !1388, file: !549, line: 184, column: 3)
!1399 = !DILocation(line: 185, column: 39, scope: !1398, inlinedAt: !1392)
!1400 = !DILocalVariable(name: "a0", arg: 1, scope: !1401, file: !1402, line: 17, type: !1405)
!1401 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_power2round", scope: !1402, file: !1402, line: 17, type: !1403, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!1402 = !DIFile(filename: "../../../ref/rounding.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!1403 = !DISubroutineType(types: !1404)
!1404 = !{!77, !1405, !77}
!1405 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!1406 = !DILocation(line: 0, scope: !1401, inlinedAt: !1407)
!1407 = distinct !DILocation(line: 185, column: 16, scope: !1398, inlinedAt: !1392)
!1408 = !DILocalVariable(name: "a", arg: 2, scope: !1401, file: !1402, line: 17, type: !77)
!1409 = !DILocation(line: 20, column: 26, scope: !1401, inlinedAt: !1407)
!1410 = !DILocation(line: 20, column: 31, scope: !1401, inlinedAt: !1407)
!1411 = !DILocalVariable(name: "a1", scope: !1401, file: !1402, line: 18, type: !77)
!1412 = !DILocation(line: 21, column: 17, scope: !1401, inlinedAt: !1407)
!1413 = !DILocation(line: 21, column: 11, scope: !1401, inlinedAt: !1407)
!1414 = !DILocation(line: 21, column: 7, scope: !1401, inlinedAt: !1407)
!1415 = !DILocation(line: 185, column: 5, scope: !1398, inlinedAt: !1392)
!1416 = !DILocation(line: 185, column: 14, scope: !1398, inlinedAt: !1392)
!1417 = !DILocation(line: 184, column: 22, scope: !1398, inlinedAt: !1392)
!1418 = !DILocation(line: 184, column: 17, scope: !1398, inlinedAt: !1392)
!1419 = distinct !{!1419, !1387, !1420, !152}
!1420 = !DILocation(line: 185, column: 46, scope: !1388, inlinedAt: !1392)
!1421 = !DILocation(line: 323, column: 1, scope: !1379)
!1422 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_decompose", scope: !876, file: !876, line: 340, type: !1380, scopeLine: 340, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1423 = !DILocalVariable(name: "v1", arg: 1, scope: !1422, file: !876, line: 340, type: !895)
!1424 = !DILocation(line: 0, scope: !1422)
!1425 = !DILocalVariable(name: "v0", arg: 2, scope: !1422, file: !876, line: 340, type: !895)
!1426 = !DILocalVariable(name: "v", arg: 3, scope: !1422, file: !876, line: 340, type: !1235)
!1427 = !DILocalVariable(name: "i", scope: !1422, file: !876, line: 341, type: !55)
!1428 = !DILocation(line: 344, column: 5, scope: !1429)
!1429 = distinct !DILexicalBlock(scope: !1430, file: !876, line: 343, column: 3)
!1430 = distinct !DILexicalBlock(scope: !1422, file: !876, line: 343, column: 3)
!1431 = !DILocation(line: 344, column: 21, scope: !1429)
!1432 = !DILocation(line: 344, column: 32, scope: !1429)
!1433 = !DILocation(line: 344, column: 43, scope: !1429)
!1434 = !DILocation(line: 345, column: 1, scope: !1422)
!1435 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_make_hint", scope: !876, file: !876, line: 358, type: !1436, scopeLine: 359, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1436 = !DISubroutineType(types: !1437)
!1437 = !{!55, !895, !1235, !1235}
!1438 = !DILocalVariable(name: "h", arg: 1, scope: !1435, file: !876, line: 358, type: !895)
!1439 = !DILocation(line: 0, scope: !1435)
!1440 = !DILocalVariable(name: "v0", arg: 2, scope: !1435, file: !876, line: 358, type: !1235)
!1441 = !DILocalVariable(name: "v1", arg: 3, scope: !1435, file: !876, line: 359, type: !1235)
!1442 = !DILocalVariable(name: "s", scope: !1435, file: !876, line: 360, type: !55)
!1443 = !DILocalVariable(name: "i", scope: !1435, file: !876, line: 360, type: !55)
!1444 = !DILocation(line: 230, column: 3, scope: !1445, inlinedAt: !1449)
!1445 = distinct !DILexicalBlock(scope: !1446, file: !549, line: 230, column: 3)
!1446 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_make_hint", scope: !549, file: !549, line: 226, type: !1447, scopeLine: 226, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1447 = !DISubroutineType(types: !1448)
!1448 = !{!55, !552, !922, !922}
!1449 = distinct !DILocation(line: 363, column: 10, scope: !1450)
!1450 = distinct !DILexicalBlock(scope: !1451, file: !876, line: 362, column: 3)
!1451 = distinct !DILexicalBlock(scope: !1435, file: !876, line: 362, column: 3)
!1452 = !DILocalVariable(name: "s", scope: !1446, file: !549, line: 227, type: !55)
!1453 = !DILocation(line: 0, scope: !1446, inlinedAt: !1449)
!1454 = !DILocalVariable(name: "i", scope: !1446, file: !549, line: 227, type: !55)
!1455 = !DILocation(line: 231, column: 25, scope: !1456, inlinedAt: !1449)
!1456 = distinct !DILexicalBlock(scope: !1457, file: !549, line: 230, column: 27)
!1457 = distinct !DILexicalBlock(scope: !1445, file: !549, line: 230, column: 3)
!1458 = !DILocation(line: 231, column: 35, scope: !1456, inlinedAt: !1449)
!1459 = !DILocalVariable(name: "a0", arg: 1, scope: !1460, file: !1402, line: 67, type: !77)
!1460 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_make_hint", scope: !1402, file: !1402, line: 67, type: !1461, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!1461 = !DISubroutineType(types: !1462)
!1462 = !{!55, !77, !77}
!1463 = !DILocation(line: 0, scope: !1460, inlinedAt: !1464)
!1464 = distinct !DILocation(line: 231, column: 15, scope: !1456, inlinedAt: !1449)
!1465 = !DILocalVariable(name: "a1", arg: 2, scope: !1460, file: !1402, line: 67, type: !77)
!1466 = !DILocation(line: 68, column: 18, scope: !1467, inlinedAt: !1464)
!1467 = distinct !DILexicalBlock(scope: !1460, file: !1402, line: 68, column: 6)
!1468 = !DILocation(line: 231, column: 5, scope: !1456, inlinedAt: !1449)
!1469 = !DILocation(line: 231, column: 13, scope: !1456, inlinedAt: !1449)
!1470 = !DILocation(line: 232, column: 7, scope: !1456, inlinedAt: !1449)
!1471 = !DILocation(line: 230, column: 22, scope: !1457, inlinedAt: !1449)
!1472 = !DILocation(line: 230, column: 17, scope: !1457, inlinedAt: !1449)
!1473 = distinct !{!1473, !1444, !1474, !152}
!1474 = !DILocation(line: 233, column: 3, scope: !1445, inlinedAt: !1449)
!1475 = !DILocation(line: 363, column: 7, scope: !1450)
!1476 = !DILocation(line: 365, column: 3, scope: !1435)
!1477 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_use_hint", scope: !876, file: !876, line: 378, type: !1233, scopeLine: 378, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1478 = !DILocalVariable(name: "w", arg: 1, scope: !1477, file: !876, line: 378, type: !895)
!1479 = !DILocation(line: 0, scope: !1477)
!1480 = !DILocalVariable(name: "u", arg: 2, scope: !1477, file: !876, line: 378, type: !1235)
!1481 = !DILocalVariable(name: "h", arg: 3, scope: !1477, file: !876, line: 378, type: !1235)
!1482 = !DILocalVariable(name: "i", scope: !1477, file: !876, line: 379, type: !55)
!1483 = !DILocation(line: 252, column: 3, scope: !1484, inlinedAt: !1486)
!1484 = distinct !DILexicalBlock(scope: !1485, file: !549, line: 252, column: 3)
!1485 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_use_hint", scope: !549, file: !549, line: 248, type: !920, scopeLine: 248, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1486 = distinct !DILocation(line: 382, column: 5, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1488, file: !876, line: 381, column: 3)
!1488 = distinct !DILexicalBlock(scope: !1477, file: !876, line: 381, column: 3)
!1489 = !DILocalVariable(name: "i", scope: !1485, file: !549, line: 249, type: !55)
!1490 = !DILocation(line: 0, scope: !1485, inlinedAt: !1486)
!1491 = !DILocation(line: 253, column: 24, scope: !1492, inlinedAt: !1486)
!1492 = distinct !DILexicalBlock(scope: !1484, file: !549, line: 252, column: 3)
!1493 = !DILocation(line: 253, column: 33, scope: !1492, inlinedAt: !1486)
!1494 = !DILocation(line: 253, column: 15, scope: !1492, inlinedAt: !1486)
!1495 = !DILocation(line: 253, column: 5, scope: !1492, inlinedAt: !1486)
!1496 = !DILocation(line: 253, column: 13, scope: !1492, inlinedAt: !1486)
!1497 = !DILocation(line: 252, column: 22, scope: !1492, inlinedAt: !1486)
!1498 = !DILocation(line: 252, column: 17, scope: !1492, inlinedAt: !1486)
!1499 = distinct !{!1499, !1483, !1500, !152}
!1500 = !DILocation(line: 253, column: 40, scope: !1484, inlinedAt: !1486)
!1501 = !DILocation(line: 383, column: 1, scope: !1477)
!1502 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyveck_pack_w1", scope: !876, file: !876, line: 385, type: !1503, scopeLine: 385, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1503 = !DISubroutineType(types: !1504)
!1504 = !{null, !47, !1235}
!1505 = !DILocalVariable(name: "r", arg: 1, scope: !1502, file: !876, line: 385, type: !47)
!1506 = !DILocation(line: 0, scope: !1502)
!1507 = !DILocalVariable(name: "w1", arg: 2, scope: !1502, file: !876, line: 385, type: !1235)
!1508 = !DILocalVariable(name: "i", scope: !1502, file: !876, line: 386, type: !55)
!1509 = !DILocation(line: 389, column: 5, scope: !1510)
!1510 = distinct !DILexicalBlock(scope: !1511, file: !876, line: 388, column: 3)
!1511 = distinct !DILexicalBlock(scope: !1502, file: !876, line: 388, column: 3)
!1512 = !DILocation(line: 389, column: 18, scope: !1510)
!1513 = !DILocation(line: 389, column: 46, scope: !1510)
!1514 = !DILocation(line: 390, column: 1, scope: !1502)
!1515 = !DILocalVariable(name: "a", arg: 1, scope: !1031, file: !549, line: 28, type: !552)
!1516 = !DILocation(line: 0, scope: !1031)
!1517 = !DILocation(line: 32, column: 3, scope: !1030)
!1518 = !DILocation(line: 33, column: 24, scope: !1038)
!1519 = !DILocation(line: 0, scope: !1040, inlinedAt: !1520)
!1520 = distinct !DILocation(line: 33, column: 15, scope: !1038)
!1521 = !DILocation(line: 36, column: 10, scope: !1040, inlinedAt: !1520)
!1522 = !DILocation(line: 36, column: 23, scope: !1040, inlinedAt: !1520)
!1523 = !DILocation(line: 37, column: 12, scope: !1040, inlinedAt: !1520)
!1524 = !DILocation(line: 37, column: 9, scope: !1040, inlinedAt: !1520)
!1525 = !DILocation(line: 33, column: 13, scope: !1038)
!1526 = !DILocation(line: 32, column: 22, scope: !1038)
!1527 = !DILocation(line: 32, column: 17, scope: !1038)
!1528 = distinct !{!1528, !1517, !1529, !152}
!1529 = !DILocation(line: 33, column: 31, scope: !1030)
!1530 = !DILocation(line: 36, column: 1, scope: !1031)
!1531 = !DILocalVariable(name: "a", arg: 1, scope: !1212, file: !549, line: 46, type: !552)
!1532 = !DILocation(line: 0, scope: !1212)
!1533 = !DILocation(line: 50, column: 3, scope: !1211)
!1534 = !DILocation(line: 51, column: 21, scope: !1219)
!1535 = !DILocation(line: 0, scope: !1221, inlinedAt: !1536)
!1536 = distinct !DILocation(line: 51, column: 15, scope: !1219)
!1537 = !DILocation(line: 51, column: 18, scope: !1221, inlinedAt: !1536)
!1538 = !DILocation(line: 51, column: 5, scope: !1221, inlinedAt: !1536)
!1539 = !DILocation(line: 51, column: 13, scope: !1219)
!1540 = !DILocation(line: 50, column: 22, scope: !1219)
!1541 = !DILocation(line: 50, column: 17, scope: !1219)
!1542 = distinct !{!1542, !1533, !1543, !152}
!1543 = !DILocation(line: 51, column: 28, scope: !1211)
!1544 = !DILocation(line: 54, column: 1, scope: !1212)
!1545 = !DILocalVariable(name: "c", arg: 1, scope: !981, file: !549, line: 65, type: !552)
!1546 = !DILocation(line: 0, scope: !981)
!1547 = !DILocalVariable(name: "a", arg: 2, scope: !981, file: !549, line: 65, type: !922)
!1548 = !DILocalVariable(name: "b", arg: 3, scope: !981, file: !549, line: 65, type: !922)
!1549 = !DILocation(line: 69, column: 3, scope: !986)
!1550 = !DILocation(line: 70, column: 15, scope: !985)
!1551 = !DILocation(line: 70, column: 25, scope: !985)
!1552 = !DILocation(line: 70, column: 23, scope: !985)
!1553 = !DILocation(line: 70, column: 5, scope: !985)
!1554 = !DILocation(line: 70, column: 13, scope: !985)
!1555 = !DILocation(line: 69, column: 22, scope: !985)
!1556 = !DILocation(line: 69, column: 17, scope: !985)
!1557 = distinct !{!1557, !1549, !1558, !152}
!1558 = !DILocation(line: 70, column: 31, scope: !986)
!1559 = !DILocation(line: 73, column: 1, scope: !981)
!1560 = !DILocalVariable(name: "c", arg: 1, scope: !1265, file: !549, line: 86, type: !552)
!1561 = !DILocation(line: 0, scope: !1265)
!1562 = !DILocalVariable(name: "a", arg: 2, scope: !1265, file: !549, line: 86, type: !922)
!1563 = !DILocalVariable(name: "b", arg: 3, scope: !1265, file: !549, line: 86, type: !922)
!1564 = !DILocation(line: 90, column: 3, scope: !1264)
!1565 = !DILocation(line: 91, column: 15, scope: !1272)
!1566 = !DILocation(line: 91, column: 25, scope: !1272)
!1567 = !DILocation(line: 91, column: 23, scope: !1272)
!1568 = !DILocation(line: 91, column: 5, scope: !1272)
!1569 = !DILocation(line: 91, column: 13, scope: !1272)
!1570 = !DILocation(line: 90, column: 22, scope: !1272)
!1571 = !DILocation(line: 90, column: 17, scope: !1272)
!1572 = distinct !{!1572, !1564, !1573, !152}
!1573 = !DILocation(line: 91, column: 31, scope: !1264)
!1574 = !DILocation(line: 94, column: 1, scope: !1265)
!1575 = !DILocalVariable(name: "a", arg: 1, scope: !1288, file: !549, line: 104, type: !552)
!1576 = !DILocation(line: 0, scope: !1288)
!1577 = !DILocation(line: 108, column: 3, scope: !1287)
!1578 = !DILocation(line: 109, column: 5, scope: !1295)
!1579 = !DILocation(line: 109, column: 13, scope: !1295)
!1580 = !DILocation(line: 108, column: 22, scope: !1295)
!1581 = !DILocation(line: 108, column: 17, scope: !1295)
!1582 = distinct !{!1582, !1577, !1583, !152}
!1583 = !DILocation(line: 109, column: 17, scope: !1287)
!1584 = !DILocation(line: 112, column: 1, scope: !1288)
!1585 = !DILocation(line: 0, scope: !548)
!1586 = !DILocation(line: 125, column: 3, scope: !548)
!1587 = !DILocation(line: 128, column: 1, scope: !548)
!1588 = !DILocation(line: 0, scope: !1095)
!1589 = !DILocation(line: 142, column: 3, scope: !1095)
!1590 = !DILocation(line: 145, column: 1, scope: !1095)
!1591 = !DILocation(line: 0, scope: !919)
!1592 = !DILocation(line: 162, column: 3, scope: !930)
!1593 = !DILocation(line: 163, column: 42, scope: !932)
!1594 = !DILocation(line: 163, column: 33, scope: !932)
!1595 = !DILocation(line: 163, column: 52, scope: !932)
!1596 = !DILocation(line: 163, column: 50, scope: !932)
!1597 = !DILocation(line: 0, scope: !937, inlinedAt: !1598)
!1598 = distinct !DILocation(line: 163, column: 15, scope: !932)
!1599 = !DILocation(line: 18, column: 7, scope: !937, inlinedAt: !1598)
!1600 = !DILocation(line: 19, column: 12, scope: !937, inlinedAt: !1598)
!1601 = !DILocation(line: 19, column: 22, scope: !937, inlinedAt: !1598)
!1602 = !DILocation(line: 19, column: 10, scope: !937, inlinedAt: !1598)
!1603 = !DILocation(line: 19, column: 26, scope: !937, inlinedAt: !1598)
!1604 = !DILocation(line: 19, column: 7, scope: !937, inlinedAt: !1598)
!1605 = !DILocation(line: 163, column: 5, scope: !932)
!1606 = !DILocation(line: 163, column: 13, scope: !932)
!1607 = !DILocation(line: 162, column: 22, scope: !932)
!1608 = !DILocation(line: 162, column: 17, scope: !932)
!1609 = distinct !{!1609, !1592, !1610, !152}
!1610 = !DILocation(line: 163, column: 59, scope: !930)
!1611 = !DILocation(line: 166, column: 1, scope: !919)
!1612 = !DILocalVariable(name: "a1", arg: 1, scope: !1389, file: !549, line: 180, type: !552)
!1613 = !DILocation(line: 0, scope: !1389)
!1614 = !DILocalVariable(name: "a0", arg: 2, scope: !1389, file: !549, line: 180, type: !552)
!1615 = !DILocalVariable(name: "a", arg: 3, scope: !1389, file: !549, line: 180, type: !922)
!1616 = !DILocation(line: 184, column: 3, scope: !1388)
!1617 = !DILocation(line: 185, column: 29, scope: !1398)
!1618 = !DILocation(line: 185, column: 39, scope: !1398)
!1619 = !DILocation(line: 0, scope: !1401, inlinedAt: !1620)
!1620 = distinct !DILocation(line: 185, column: 16, scope: !1398)
!1621 = !DILocation(line: 20, column: 26, scope: !1401, inlinedAt: !1620)
!1622 = !DILocation(line: 20, column: 31, scope: !1401, inlinedAt: !1620)
!1623 = !DILocation(line: 21, column: 17, scope: !1401, inlinedAt: !1620)
!1624 = !DILocation(line: 21, column: 11, scope: !1401, inlinedAt: !1620)
!1625 = !DILocation(line: 21, column: 7, scope: !1401, inlinedAt: !1620)
!1626 = !DILocation(line: 185, column: 5, scope: !1398)
!1627 = !DILocation(line: 185, column: 14, scope: !1398)
!1628 = !DILocation(line: 184, column: 22, scope: !1398)
!1629 = !DILocation(line: 184, column: 17, scope: !1398)
!1630 = distinct !{!1630, !1616, !1631, !152}
!1631 = !DILocation(line: 185, column: 46, scope: !1388)
!1632 = !DILocation(line: 188, column: 1, scope: !1389)
!1633 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_decompose", scope: !549, file: !549, line: 203, type: !1390, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1634 = !DILocalVariable(name: "a1", arg: 1, scope: !1633, file: !549, line: 203, type: !552)
!1635 = !DILocation(line: 0, scope: !1633)
!1636 = !DILocalVariable(name: "a0", arg: 2, scope: !1633, file: !549, line: 203, type: !552)
!1637 = !DILocalVariable(name: "a", arg: 3, scope: !1633, file: !549, line: 203, type: !922)
!1638 = !DILocalVariable(name: "i", scope: !1633, file: !549, line: 204, type: !55)
!1639 = !DILocation(line: 207, column: 3, scope: !1640)
!1640 = distinct !DILexicalBlock(scope: !1633, file: !549, line: 207, column: 3)
!1641 = !DILocation(line: 208, column: 27, scope: !1642)
!1642 = distinct !DILexicalBlock(scope: !1640, file: !549, line: 207, column: 3)
!1643 = !DILocation(line: 208, column: 37, scope: !1642)
!1644 = !DILocalVariable(name: "a0", arg: 1, scope: !1645, file: !1402, line: 39, type: !1405)
!1645 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_decompose", scope: !1402, file: !1402, line: 39, type: !1403, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!1646 = !DILocation(line: 0, scope: !1645, inlinedAt: !1647)
!1647 = distinct !DILocation(line: 208, column: 16, scope: !1642)
!1648 = !DILocalVariable(name: "a", arg: 2, scope: !1645, file: !1402, line: 39, type: !77)
!1649 = !DILocation(line: 42, column: 12, scope: !1645, inlinedAt: !1647)
!1650 = !DILocation(line: 42, column: 19, scope: !1645, inlinedAt: !1647)
!1651 = !DILocalVariable(name: "a1", scope: !1645, file: !1402, line: 40, type: !77)
!1652 = !DILocation(line: 47, column: 12, scope: !1645, inlinedAt: !1647)
!1653 = !DILocation(line: 47, column: 19, scope: !1645, inlinedAt: !1647)
!1654 = !DILocation(line: 47, column: 32, scope: !1645, inlinedAt: !1647)
!1655 = !DILocation(line: 48, column: 20, scope: !1645, inlinedAt: !1647)
!1656 = !DILocation(line: 48, column: 6, scope: !1645, inlinedAt: !1647)
!1657 = !DILocation(line: 51, column: 18, scope: !1645, inlinedAt: !1647)
!1658 = !DILocation(line: 51, column: 12, scope: !1645, inlinedAt: !1647)
!1659 = !DILocation(line: 52, column: 27, scope: !1645, inlinedAt: !1647)
!1660 = !DILocation(line: 52, column: 34, scope: !1645, inlinedAt: !1647)
!1661 = !DILocation(line: 52, column: 7, scope: !1645, inlinedAt: !1647)
!1662 = !DILocation(line: 208, column: 5, scope: !1642)
!1663 = !DILocation(line: 208, column: 14, scope: !1642)
!1664 = !DILocation(line: 207, column: 22, scope: !1642)
!1665 = !DILocation(line: 207, column: 17, scope: !1642)
!1666 = distinct !{!1666, !1639, !1667, !152}
!1667 = !DILocation(line: 208, column: 44, scope: !1640)
!1668 = !DILocation(line: 211, column: 1, scope: !1633)
!1669 = !DILocalVariable(name: "h", arg: 1, scope: !1446, file: !549, line: 226, type: !552)
!1670 = !DILocation(line: 0, scope: !1446)
!1671 = !DILocalVariable(name: "a0", arg: 2, scope: !1446, file: !549, line: 226, type: !922)
!1672 = !DILocalVariable(name: "a1", arg: 3, scope: !1446, file: !549, line: 226, type: !922)
!1673 = !DILocation(line: 230, column: 3, scope: !1445)
!1674 = !DILocation(line: 231, column: 25, scope: !1456)
!1675 = !DILocation(line: 231, column: 35, scope: !1456)
!1676 = !DILocation(line: 0, scope: !1460, inlinedAt: !1677)
!1677 = distinct !DILocation(line: 231, column: 15, scope: !1456)
!1678 = !DILocation(line: 68, column: 18, scope: !1467, inlinedAt: !1677)
!1679 = !DILocation(line: 231, column: 5, scope: !1456)
!1680 = !DILocation(line: 231, column: 13, scope: !1456)
!1681 = !DILocation(line: 232, column: 7, scope: !1456)
!1682 = !DILocation(line: 230, column: 22, scope: !1457)
!1683 = !DILocation(line: 230, column: 17, scope: !1457)
!1684 = distinct !{!1684, !1673, !1685, !152}
!1685 = !DILocation(line: 233, column: 3, scope: !1445)
!1686 = !DILocation(line: 236, column: 3, scope: !1446)
!1687 = !DILocalVariable(name: "b", arg: 1, scope: !1485, file: !549, line: 248, type: !552)
!1688 = !DILocation(line: 0, scope: !1485)
!1689 = !DILocalVariable(name: "a", arg: 2, scope: !1485, file: !549, line: 248, type: !922)
!1690 = !DILocalVariable(name: "h", arg: 3, scope: !1485, file: !549, line: 248, type: !922)
!1691 = !DILocation(line: 252, column: 3, scope: !1484)
!1692 = !DILocation(line: 253, column: 24, scope: !1492)
!1693 = !DILocation(line: 253, column: 33, scope: !1492)
!1694 = !DILocation(line: 253, column: 15, scope: !1492)
!1695 = !DILocation(line: 253, column: 5, scope: !1492)
!1696 = !DILocation(line: 253, column: 13, scope: !1492)
!1697 = !DILocation(line: 252, column: 22, scope: !1492)
!1698 = !DILocation(line: 252, column: 17, scope: !1492)
!1699 = distinct !{!1699, !1691, !1700, !152}
!1700 = !DILocation(line: 253, column: 40, scope: !1484)
!1701 = !DILocation(line: 256, column: 1, scope: !1485)
!1702 = !DILocalVariable(name: "a", arg: 1, scope: !1144, file: !549, line: 269, type: !922)
!1703 = !DILocation(line: 0, scope: !1144)
!1704 = !DILocalVariable(name: "B", arg: 2, scope: !1144, file: !549, line: 269, type: !77)
!1705 = !DILocation(line: 274, column: 9, scope: !1143)
!1706 = !DILocation(line: 280, column: 22, scope: !1152)
!1707 = !DILocation(line: 280, column: 17, scope: !1152)
!1708 = !DILocation(line: 280, column: 3, scope: !1153)
!1709 = distinct !{!1709, !1708, !1710, !152}
!1710 = !DILocation(line: 289, column: 3, scope: !1153)
!1711 = !DILocation(line: 282, column: 9, scope: !1161)
!1712 = !DILocation(line: 283, column: 22, scope: !1161)
!1713 = !DILocation(line: 283, column: 17, scope: !1161)
!1714 = !DILocation(line: 285, column: 11, scope: !1166)
!1715 = !DILocation(line: 293, column: 1, scope: !1144)
!1716 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_uniform", scope: !549, file: !549, line: 343, type: !1717, scopeLine: 343, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1717 = !DISubroutineType(types: !1718)
!1718 = !{null, !552, !311, !348}
!1719 = !DILocalVariable(name: "a", arg: 1, scope: !1716, file: !549, line: 343, type: !552)
!1720 = !DILocation(line: 0, scope: !1716)
!1721 = !DILocalVariable(name: "seed", arg: 2, scope: !1716, file: !549, line: 343, type: !311)
!1722 = !DILocalVariable(name: "nonce", arg: 3, scope: !1716, file: !549, line: 343, type: !348)
!1723 = !DILocalVariable(name: "buflen", scope: !1716, file: !549, line: 345, type: !55)
!1724 = !DILocalVariable(name: "buf", scope: !1716, file: !549, line: 346, type: !1725)
!1725 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 6736, elements: !1726)
!1726 = !{!1727}
!1727 = !DISubrange(count: 842)
!1728 = !DILocation(line: 346, column: 11, scope: !1716)
!1729 = !DILocalVariable(name: "state", scope: !1716, file: !549, line: 347, type: !1730)
!1730 = !DIDerivedType(tag: DW_TAG_typedef, name: "stream128_state", file: !1731, line: 9, baseType: !372)
!1731 = !DIFile(filename: "../../../ref/symmetric.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!1732 = !DILocation(line: 347, column: 19, scope: !1716)
!1733 = !DILocation(line: 349, column: 3, scope: !1716)
!1734 = !DILocalVariable(name: "out", arg: 1, scope: !1735, file: !89, line: 580, type: !47)
!1735 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_squeezeblocks", scope: !89, file: !89, line: 580, type: !453, scopeLine: 580, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!1736 = !DILocation(line: 0, scope: !1735, inlinedAt: !1737)
!1737 = distinct !DILocation(line: 350, column: 3, scope: !1716)
!1738 = !DILocalVariable(name: "nblocks", arg: 2, scope: !1735, file: !89, line: 580, type: !53)
!1739 = !DILocalVariable(name: "state", arg: 3, scope: !1735, file: !89, line: 580, type: !392)
!1740 = !DILocation(line: 581, column: 3, scope: !1735, inlinedAt: !1737)
!1741 = !DILocation(line: 352, column: 9, scope: !1716)
!1742 = !DILocalVariable(name: "ctr", scope: !1716, file: !549, line: 344, type: !55)
!1743 = !DILocation(line: 354, column: 14, scope: !1716)
!1744 = !DILocation(line: 354, column: 3, scope: !1716)
!1745 = !DILocation(line: 355, column: 18, scope: !1746)
!1746 = distinct !DILexicalBlock(scope: !1716, file: !549, line: 354, column: 19)
!1747 = !DILocalVariable(name: "off", scope: !1716, file: !549, line: 344, type: !55)
!1748 = !DILocalVariable(name: "i", scope: !1716, file: !549, line: 344, type: !55)
!1749 = !DILocation(line: 356, column: 19, scope: !1750)
!1750 = distinct !DILexicalBlock(scope: !1751, file: !549, line: 356, column: 5)
!1751 = distinct !DILexicalBlock(scope: !1746, file: !549, line: 356, column: 5)
!1752 = !DILocation(line: 356, column: 5, scope: !1751)
!1753 = !DILocation(line: 357, column: 33, scope: !1750)
!1754 = !DILocation(line: 357, column: 16, scope: !1750)
!1755 = !DILocation(line: 357, column: 7, scope: !1750)
!1756 = !DILocation(line: 357, column: 14, scope: !1750)
!1757 = !DILocation(line: 356, column: 26, scope: !1750)
!1758 = distinct !{!1758, !1752, !1759, !152, !620}
!1759 = !DILocation(line: 357, column: 36, scope: !1751)
!1760 = !DILocation(line: 359, column: 5, scope: !1746)
!1761 = !DILocation(line: 0, scope: !1735, inlinedAt: !1762)
!1762 = distinct !DILocation(line: 359, column: 5, scope: !1746)
!1763 = !DILocation(line: 581, column: 3, scope: !1735, inlinedAt: !1762)
!1764 = !DILocation(line: 360, column: 35, scope: !1746)
!1765 = !DILocation(line: 361, column: 29, scope: !1746)
!1766 = !DILocation(line: 361, column: 38, scope: !1746)
!1767 = !DILocation(line: 361, column: 12, scope: !1746)
!1768 = !DILocation(line: 361, column: 9, scope: !1746)
!1769 = distinct !{!1769, !1744, !1770, !152}
!1770 = !DILocation(line: 362, column: 3, scope: !1716)
!1771 = !DILocation(line: 363, column: 1, scope: !1716)
!1772 = distinct !DISubprogram(name: "rej_uniform", scope: !549, file: !549, line: 309, type: !1773, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1773 = !DISubroutineType(types: !1774)
!1774 = !{!55, !1405, !55, !311, !55}
!1775 = !DILocalVariable(name: "a", arg: 1, scope: !1772, file: !549, line: 309, type: !1405)
!1776 = !DILocation(line: 0, scope: !1772)
!1777 = !DILocalVariable(name: "len", arg: 2, scope: !1772, file: !549, line: 309, type: !55)
!1778 = !DILocalVariable(name: "buf", arg: 3, scope: !1772, file: !549, line: 310, type: !311)
!1779 = !DILocalVariable(name: "buflen", arg: 4, scope: !1772, file: !549, line: 310, type: !55)
!1780 = !DILocalVariable(name: "pos", scope: !1772, file: !549, line: 311, type: !55)
!1781 = !DILocalVariable(name: "ctr", scope: !1772, file: !549, line: 311, type: !55)
!1782 = !DILocation(line: 316, column: 3, scope: !1772)
!1783 = !DILocation(line: 317, column: 9, scope: !1784)
!1784 = distinct !DILexicalBlock(scope: !1772, file: !549, line: 316, column: 42)
!1785 = !DILocalVariable(name: "t", scope: !1772, file: !549, line: 312, type: !103)
!1786 = !DILocation(line: 318, column: 20, scope: !1784)
!1787 = !DILocation(line: 318, column: 10, scope: !1784)
!1788 = !DILocation(line: 318, column: 31, scope: !1784)
!1789 = !DILocation(line: 318, column: 7, scope: !1784)
!1790 = !DILocation(line: 319, column: 20, scope: !1784)
!1791 = !DILocation(line: 319, column: 10, scope: !1784)
!1792 = !DILocation(line: 319, column: 31, scope: !1784)
!1793 = !DILocation(line: 320, column: 7, scope: !1784)
!1794 = !DILocation(line: 322, column: 11, scope: !1795)
!1795 = distinct !DILexicalBlock(scope: !1784, file: !549, line: 322, column: 9)
!1796 = !DILocation(line: 323, column: 12, scope: !1795)
!1797 = !DILocation(line: 323, column: 7, scope: !1795)
!1798 = !DILocation(line: 323, column: 16, scope: !1795)
!1799 = !DILocation(line: 316, column: 14, scope: !1772)
!1800 = !DILocation(line: 316, column: 20, scope: !1772)
!1801 = distinct !{!1801, !1782, !1802, !152}
!1802 = !DILocation(line: 324, column: 3, scope: !1772)
!1803 = !DILocation(line: 327, column: 3, scope: !1772)
!1804 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_uniform_eta", scope: !549, file: !549, line: 429, type: !1717, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1805 = !DILocalVariable(name: "a", arg: 1, scope: !1804, file: !549, line: 429, type: !552)
!1806 = !DILocation(line: 0, scope: !1804)
!1807 = !DILocalVariable(name: "seed", arg: 2, scope: !1804, file: !549, line: 429, type: !311)
!1808 = !DILocalVariable(name: "nonce", arg: 3, scope: !1804, file: !549, line: 429, type: !348)
!1809 = !DILocalVariable(name: "buflen", scope: !1804, file: !549, line: 431, type: !55)
!1810 = !DILocalVariable(name: "buf", scope: !1804, file: !549, line: 432, type: !1811)
!1811 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 1088, elements: !1812)
!1812 = !{!1813}
!1813 = !DISubrange(count: 136)
!1814 = !DILocation(line: 432, column: 11, scope: !1804)
!1815 = !DILocalVariable(name: "state", scope: !1804, file: !549, line: 433, type: !1816)
!1816 = !DIDerivedType(tag: DW_TAG_typedef, name: "stream256_state", file: !1731, line: 10, baseType: !372)
!1817 = !DILocation(line: 433, column: 19, scope: !1804)
!1818 = !DILocation(line: 435, column: 3, scope: !1804)
!1819 = !DILocalVariable(name: "out", arg: 1, scope: !1820, file: !89, line: 674, type: !47)
!1820 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_squeezeblocks", scope: !89, file: !89, line: 674, type: !453, scopeLine: 674, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!1821 = !DILocation(line: 0, scope: !1820, inlinedAt: !1822)
!1822 = distinct !DILocation(line: 436, column: 3, scope: !1804)
!1823 = !DILocalVariable(name: "nblocks", arg: 2, scope: !1820, file: !89, line: 674, type: !53)
!1824 = !DILocalVariable(name: "state", arg: 3, scope: !1820, file: !89, line: 674, type: !392)
!1825 = !DILocation(line: 675, column: 3, scope: !1820, inlinedAt: !1822)
!1826 = !DILocation(line: 438, column: 9, scope: !1804)
!1827 = !DILocalVariable(name: "ctr", scope: !1804, file: !549, line: 430, type: !55)
!1828 = !DILocation(line: 440, column: 14, scope: !1804)
!1829 = !DILocation(line: 440, column: 3, scope: !1804)
!1830 = !DILocation(line: 0, scope: !1820, inlinedAt: !1831)
!1831 = distinct !DILocation(line: 441, column: 5, scope: !1832)
!1832 = distinct !DILexicalBlock(scope: !1804, file: !549, line: 440, column: 19)
!1833 = !DILocation(line: 675, column: 3, scope: !1820, inlinedAt: !1831)
!1834 = !DILocation(line: 442, column: 25, scope: !1832)
!1835 = !DILocation(line: 442, column: 34, scope: !1832)
!1836 = !DILocation(line: 442, column: 12, scope: !1832)
!1837 = !DILocation(line: 442, column: 9, scope: !1832)
!1838 = distinct !{!1838, !1829, !1839, !152}
!1839 = !DILocation(line: 443, column: 3, scope: !1804)
!1840 = !DILocation(line: 444, column: 1, scope: !1804)
!1841 = distinct !DISubprogram(name: "rej_eta", scope: !549, file: !549, line: 379, type: !1842, scopeLine: 380, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1842 = !DISubroutineType(cc: DW_CC_nocall, types: !1774)
!1843 = !DILocalVariable(name: "a", arg: 1, scope: !1841, file: !549, line: 379, type: !1405)
!1844 = !DILocation(line: 0, scope: !1841)
!1845 = !DILocalVariable(name: "len", arg: 2, scope: !1841, file: !549, line: 379, type: !55)
!1846 = !DILocalVariable(name: "buf", arg: 3, scope: !1841, file: !549, line: 379, type: !311)
!1847 = !DILocalVariable(name: "buflen", arg: 4, scope: !1841, file: !549, line: 380, type: !55)
!1848 = !DILocalVariable(name: "pos", scope: !1841, file: !549, line: 381, type: !55)
!1849 = !DILocalVariable(name: "ctr", scope: !1841, file: !549, line: 381, type: !55)
!1850 = !DILocation(line: 386, column: 3, scope: !1841)
!1851 = !DILocation(line: 387, column: 10, scope: !1852)
!1852 = distinct !DILexicalBlock(scope: !1841, file: !549, line: 386, column: 37)
!1853 = !DILocation(line: 387, column: 19, scope: !1852)
!1854 = !DILocalVariable(name: "t0", scope: !1841, file: !549, line: 382, type: !103)
!1855 = !DILocation(line: 388, column: 17, scope: !1852)
!1856 = !DILocation(line: 388, column: 21, scope: !1852)
!1857 = !DILocalVariable(name: "t1", scope: !1841, file: !549, line: 382, type: !103)
!1858 = !DILocation(line: 391, column: 12, scope: !1859)
!1859 = distinct !DILexicalBlock(scope: !1852, file: !549, line: 391, column: 9)
!1860 = !DILocation(line: 392, column: 22, scope: !1861)
!1861 = distinct !DILexicalBlock(scope: !1859, file: !549, line: 391, column: 18)
!1862 = !DILocation(line: 392, column: 27, scope: !1861)
!1863 = !DILocation(line: 393, column: 20, scope: !1861)
!1864 = !DILocation(line: 393, column: 12, scope: !1861)
!1865 = !DILocation(line: 393, column: 7, scope: !1861)
!1866 = !DILocation(line: 393, column: 16, scope: !1861)
!1867 = !DILocation(line: 394, column: 5, scope: !1861)
!1868 = !DILocation(line: 395, column: 12, scope: !1869)
!1869 = distinct !DILexicalBlock(scope: !1852, file: !549, line: 395, column: 9)
!1870 = !DILocation(line: 395, column: 17, scope: !1869)
!1871 = !DILocation(line: 396, column: 22, scope: !1872)
!1872 = distinct !DILexicalBlock(scope: !1869, file: !549, line: 395, column: 31)
!1873 = !DILocation(line: 396, column: 27, scope: !1872)
!1874 = !DILocation(line: 397, column: 20, scope: !1872)
!1875 = !DILocation(line: 397, column: 12, scope: !1872)
!1876 = !DILocation(line: 397, column: 7, scope: !1872)
!1877 = !DILocation(line: 397, column: 16, scope: !1872)
!1878 = !DILocation(line: 398, column: 5, scope: !1872)
!1879 = !DILocation(line: 0, scope: !1852)
!1880 = !DILocation(line: 386, column: 14, scope: !1841)
!1881 = !DILocation(line: 386, column: 20, scope: !1841)
!1882 = distinct !{!1882, !1850, !1883, !152}
!1883 = !DILocation(line: 405, column: 3, scope: !1841)
!1884 = !DILocation(line: 408, column: 3, scope: !1841)
!1885 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_uniform_gamma1", scope: !549, file: !549, line: 459, type: !1717, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1886 = !DILocalVariable(name: "a", arg: 1, scope: !1885, file: !549, line: 459, type: !552)
!1887 = !DILocation(line: 0, scope: !1885)
!1888 = !DILocalVariable(name: "seed", arg: 2, scope: !1885, file: !549, line: 459, type: !311)
!1889 = !DILocalVariable(name: "nonce", arg: 3, scope: !1885, file: !549, line: 460, type: !348)
!1890 = !DILocalVariable(name: "buf", scope: !1885, file: !549, line: 461, type: !1891)
!1891 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 5440, elements: !1892)
!1892 = !{!1893}
!1893 = !DISubrange(count: 680)
!1894 = !DILocation(line: 461, column: 11, scope: !1885)
!1895 = !DILocalVariable(name: "state", scope: !1885, file: !549, line: 462, type: !1816)
!1896 = !DILocation(line: 462, column: 19, scope: !1885)
!1897 = !DILocation(line: 464, column: 3, scope: !1885)
!1898 = !DILocation(line: 0, scope: !1820, inlinedAt: !1899)
!1899 = distinct !DILocation(line: 465, column: 3, scope: !1885)
!1900 = !DILocation(line: 675, column: 3, scope: !1820, inlinedAt: !1899)
!1901 = !DILocation(line: 466, column: 3, scope: !1885)
!1902 = !DILocation(line: 467, column: 1, scope: !1885)
!1903 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyz_unpack", scope: !549, file: !549, line: 822, type: !1904, scopeLine: 822, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1904 = !DISubroutineType(types: !1905)
!1905 = !{null, !552, !311}
!1906 = !DILocalVariable(name: "r", arg: 1, scope: !1903, file: !549, line: 822, type: !552)
!1907 = !DILocation(line: 0, scope: !1903)
!1908 = !DILocalVariable(name: "a", arg: 2, scope: !1903, file: !549, line: 822, type: !311)
!1909 = !DILocalVariable(name: "i", scope: !1903, file: !549, line: 823, type: !55)
!1910 = !DILocation(line: 827, column: 3, scope: !1911)
!1911 = distinct !DILexicalBlock(scope: !1903, file: !549, line: 827, column: 3)
!1912 = !DILocation(line: 828, column: 27, scope: !1913)
!1913 = distinct !DILexicalBlock(scope: !1914, file: !549, line: 827, column: 31)
!1914 = distinct !DILexicalBlock(scope: !1911, file: !549, line: 827, column: 3)
!1915 = !DILocation(line: 828, column: 23, scope: !1913)
!1916 = !DILocation(line: 828, column: 12, scope: !1913)
!1917 = !DILocation(line: 828, column: 5, scope: !1913)
!1918 = !DILocation(line: 828, column: 21, scope: !1913)
!1919 = !DILocation(line: 829, column: 34, scope: !1913)
!1920 = !DILocation(line: 829, column: 24, scope: !1913)
!1921 = !DILocation(line: 829, column: 47, scope: !1913)
!1922 = !DILocation(line: 829, column: 21, scope: !1913)
!1923 = !DILocation(line: 830, column: 34, scope: !1913)
!1924 = !DILocation(line: 830, column: 24, scope: !1913)
!1925 = !DILocation(line: 830, column: 47, scope: !1913)
!1926 = !DILocation(line: 831, column: 21, scope: !1913)
!1927 = !DILocation(line: 833, column: 23, scope: !1913)
!1928 = !DILocation(line: 833, column: 36, scope: !1913)
!1929 = !DILocation(line: 833, column: 16, scope: !1913)
!1930 = !DILocation(line: 833, column: 5, scope: !1913)
!1931 = !DILocation(line: 833, column: 21, scope: !1913)
!1932 = !DILocation(line: 834, column: 34, scope: !1913)
!1933 = !DILocation(line: 834, column: 24, scope: !1913)
!1934 = !DILocation(line: 834, column: 47, scope: !1913)
!1935 = !DILocation(line: 834, column: 21, scope: !1913)
!1936 = !DILocation(line: 835, column: 34, scope: !1913)
!1937 = !DILocation(line: 835, column: 24, scope: !1913)
!1938 = !DILocation(line: 835, column: 47, scope: !1913)
!1939 = !DILocation(line: 836, column: 21, scope: !1913)
!1940 = !DILocation(line: 838, column: 23, scope: !1913)
!1941 = !DILocation(line: 838, column: 36, scope: !1913)
!1942 = !DILocation(line: 838, column: 16, scope: !1913)
!1943 = !DILocation(line: 838, column: 5, scope: !1913)
!1944 = !DILocation(line: 838, column: 21, scope: !1913)
!1945 = !DILocation(line: 839, column: 34, scope: !1913)
!1946 = !DILocation(line: 839, column: 24, scope: !1913)
!1947 = !DILocation(line: 839, column: 47, scope: !1913)
!1948 = !DILocation(line: 839, column: 21, scope: !1913)
!1949 = !DILocation(line: 840, column: 34, scope: !1913)
!1950 = !DILocation(line: 840, column: 24, scope: !1913)
!1951 = !DILocation(line: 840, column: 47, scope: !1913)
!1952 = !DILocation(line: 841, column: 21, scope: !1913)
!1953 = !DILocation(line: 843, column: 23, scope: !1913)
!1954 = !DILocation(line: 843, column: 36, scope: !1913)
!1955 = !DILocation(line: 843, column: 16, scope: !1913)
!1956 = !DILocation(line: 843, column: 5, scope: !1913)
!1957 = !DILocation(line: 843, column: 21, scope: !1913)
!1958 = !DILocation(line: 844, column: 34, scope: !1913)
!1959 = !DILocation(line: 844, column: 24, scope: !1913)
!1960 = !DILocation(line: 844, column: 47, scope: !1913)
!1961 = !DILocation(line: 844, column: 21, scope: !1913)
!1962 = !DILocation(line: 845, column: 34, scope: !1913)
!1963 = !DILocation(line: 845, column: 24, scope: !1913)
!1964 = !DILocation(line: 845, column: 47, scope: !1913)
!1965 = !DILocation(line: 845, column: 21, scope: !1913)
!1966 = !DILocation(line: 848, column: 30, scope: !1913)
!1967 = !DILocation(line: 848, column: 21, scope: !1913)
!1968 = !DILocation(line: 849, column: 30, scope: !1913)
!1969 = !DILocation(line: 849, column: 21, scope: !1913)
!1970 = !DILocation(line: 850, column: 30, scope: !1913)
!1971 = !DILocation(line: 850, column: 21, scope: !1913)
!1972 = !DILocation(line: 851, column: 30, scope: !1913)
!1973 = !DILocation(line: 851, column: 21, scope: !1913)
!1974 = !DILocation(line: 827, column: 26, scope: !1914)
!1975 = !DILocation(line: 827, column: 17, scope: !1914)
!1976 = distinct !{!1976, !1910, !1977, !152}
!1977 = !DILocation(line: 852, column: 3, scope: !1911)
!1978 = !DILocation(line: 872, column: 1, scope: !1903)
!1979 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_poly_challenge", scope: !549, file: !549, line: 480, type: !1904, scopeLine: 480, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1980 = !DILocalVariable(name: "c", arg: 1, scope: !1979, file: !549, line: 480, type: !552)
!1981 = !DILocation(line: 0, scope: !1979)
!1982 = !DILocalVariable(name: "seed", arg: 2, scope: !1979, file: !549, line: 480, type: !311)
!1983 = !DILocalVariable(name: "buf", scope: !1979, file: !549, line: 483, type: !1811)
!1984 = !DILocation(line: 483, column: 11, scope: !1979)
!1985 = !DILocalVariable(name: "state", scope: !1979, file: !549, line: 484, type: !372)
!1986 = !DILocation(line: 484, column: 16, scope: !1979)
!1987 = !DILocation(line: 0, scope: !389, inlinedAt: !1988)
!1988 = distinct !DILocation(line: 486, column: 3, scope: !1979)
!1989 = !DILocation(line: 0, scope: !396, inlinedAt: !1990)
!1990 = distinct !DILocation(line: 592, column: 3, scope: !389, inlinedAt: !1988)
!1991 = !DILocation(line: 343, column: 10, scope: !404, inlinedAt: !1990)
!1992 = !DILocation(line: 343, column: 5, scope: !404, inlinedAt: !1990)
!1993 = !DILocation(line: 593, column: 3, scope: !389, inlinedAt: !1988)
!1994 = !DILocation(line: 593, column: 29, scope: !389, inlinedAt: !1988)
!1995 = !DILocation(line: 0, scope: !410, inlinedAt: !1996)
!1996 = distinct !DILocation(line: 487, column: 3, scope: !1979)
!1997 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !1996)
!1998 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !1996)
!1999 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !1996)
!2000 = !DILocation(line: 0, scope: !432, inlinedAt: !2001)
!2001 = distinct !DILocation(line: 488, column: 3, scope: !1979)
!2002 = !DILocation(line: 0, scope: !436, inlinedAt: !2003)
!2003 = distinct !DILocation(line: 621, column: 3, scope: !432, inlinedAt: !2001)
!2004 = !DILocation(line: 390, column: 34, scope: !436, inlinedAt: !2003)
!2005 = !DILocation(line: 390, column: 29, scope: !436, inlinedAt: !2003)
!2006 = !DILocation(line: 390, column: 9, scope: !436, inlinedAt: !2003)
!2007 = !DILocation(line: 390, column: 3, scope: !436, inlinedAt: !2003)
!2008 = !DILocation(line: 390, column: 14, scope: !436, inlinedAt: !2003)
!2009 = !DILocation(line: 391, column: 16, scope: !436, inlinedAt: !2003)
!2010 = !DILocation(line: 623, column: 29, scope: !432, inlinedAt: !2001)
!2011 = !DILocation(line: 0, scope: !1820, inlinedAt: !2012)
!2012 = distinct !DILocation(line: 489, column: 3, scope: !1979)
!2013 = !DILocation(line: 675, column: 3, scope: !1820, inlinedAt: !2012)
!2014 = !DILocalVariable(name: "signs", scope: !1979, file: !549, line: 482, type: !85)
!2015 = !DILocalVariable(name: "i", scope: !1979, file: !549, line: 481, type: !55)
!2016 = !DILocation(line: 493, column: 24, scope: !2017)
!2017 = distinct !DILexicalBlock(scope: !2018, file: !549, line: 492, column: 3)
!2018 = distinct !DILexicalBlock(scope: !1979, file: !549, line: 492, column: 3)
!2019 = !DILocation(line: 493, column: 14, scope: !2017)
!2020 = !DILocation(line: 493, column: 31, scope: !2017)
!2021 = !DILocation(line: 496, column: 3, scope: !2022)
!2022 = distinct !DILexicalBlock(scope: !1979, file: !549, line: 496, column: 3)
!2023 = !DILocation(line: 497, column: 5, scope: !2024)
!2024 = distinct !DILexicalBlock(scope: !2022, file: !549, line: 496, column: 3)
!2025 = !DILocation(line: 497, column: 13, scope: !2024)
!2026 = !DILocation(line: 496, column: 22, scope: !2024)
!2027 = !DILocation(line: 496, column: 17, scope: !2024)
!2028 = distinct !{!2028, !2021, !2029, !152}
!2029 = !DILocation(line: 497, column: 15, scope: !2022)
!2030 = !DILocation(line: 493, column: 11, scope: !2017)
!2031 = !DILocation(line: 498, column: 3, scope: !2032)
!2032 = distinct !DILexicalBlock(scope: !1979, file: !549, line: 498, column: 3)
!2033 = !DILocalVariable(name: "pos", scope: !1979, file: !549, line: 481, type: !55)
!2034 = !DILocation(line: 499, column: 5, scope: !2035)
!2035 = distinct !DILexicalBlock(scope: !2036, file: !549, line: 498, column: 33)
!2036 = distinct !DILexicalBlock(scope: !2032, file: !549, line: 498, column: 3)
!2037 = !DILocation(line: 500, column: 15, scope: !2038)
!2038 = distinct !DILexicalBlock(scope: !2039, file: !549, line: 500, column: 11)
!2039 = distinct !DILexicalBlock(scope: !2035, file: !549, line: 499, column: 8)
!2040 = !DILocation(line: 0, scope: !1820, inlinedAt: !2041)
!2041 = distinct !DILocation(line: 501, column: 9, scope: !2042)
!2042 = distinct !DILexicalBlock(scope: !2038, file: !549, line: 500, column: 33)
!2043 = !DILocation(line: 675, column: 3, scope: !1820, inlinedAt: !2041)
!2044 = !DILocation(line: 503, column: 7, scope: !2042)
!2045 = !DILocation(line: 505, column: 18, scope: !2039)
!2046 = !DILocation(line: 505, column: 11, scope: !2039)
!2047 = !DILocalVariable(name: "b", scope: !1979, file: !549, line: 481, type: !55)
!2048 = !DILocation(line: 506, column: 16, scope: !2035)
!2049 = !DILocation(line: 506, column: 5, scope: !2039)
!2050 = distinct !{!2050, !2034, !2051, !152}
!2051 = !DILocation(line: 506, column: 19, scope: !2035)
!2052 = !DILocation(line: 508, column: 15, scope: !2035)
!2053 = !DILocation(line: 508, column: 5, scope: !2035)
!2054 = !DILocation(line: 508, column: 13, scope: !2035)
!2055 = !DILocation(line: 509, column: 15, scope: !2035)
!2056 = !DILocation(line: 509, column: 13, scope: !2035)
!2057 = !DILocation(line: 510, column: 11, scope: !2035)
!2058 = !DILocation(line: 498, column: 28, scope: !2036)
!2059 = !DILocation(line: 498, column: 23, scope: !2036)
!2060 = distinct !{!2060, !2031, !2061, !152}
!2061 = !DILocation(line: 511, column: 3, scope: !2032)
!2062 = !DILocation(line: 512, column: 1, scope: !1979)
!2063 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyeta_pack", scope: !549, file: !549, line: 523, type: !2064, scopeLine: 523, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2064 = !DISubroutineType(types: !2065)
!2065 = !{null, !47, !922}
!2066 = !DILocalVariable(name: "r", arg: 1, scope: !2063, file: !549, line: 523, type: !47)
!2067 = !DILocation(line: 0, scope: !2063)
!2068 = !DILocalVariable(name: "a", arg: 2, scope: !2063, file: !549, line: 523, type: !922)
!2069 = !DILocalVariable(name: "i", scope: !2063, file: !549, line: 524, type: !55)
!2070 = !DILocation(line: 529, column: 3, scope: !2071)
!2071 = distinct !DILexicalBlock(scope: !2063, file: !549, line: 529, column: 3)
!2072 = !DILocation(line: 530, column: 25, scope: !2073)
!2073 = distinct !DILexicalBlock(scope: !2074, file: !549, line: 529, column: 31)
!2074 = distinct !DILexicalBlock(scope: !2071, file: !549, line: 529, column: 3)
!2075 = !DILocation(line: 530, column: 18, scope: !2073)
!2076 = !DILocation(line: 530, column: 12, scope: !2073)
!2077 = !DILocalVariable(name: "t", scope: !2063, file: !549, line: 525, type: !2078)
!2078 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 64, elements: !2079)
!2079 = !{!2080}
!2080 = !DISubrange(count: 8)
!2081 = !DILocation(line: 531, column: 29, scope: !2073)
!2082 = !DILocation(line: 531, column: 18, scope: !2073)
!2083 = !DILocation(line: 532, column: 29, scope: !2073)
!2084 = !DILocation(line: 532, column: 18, scope: !2073)
!2085 = !DILocation(line: 532, column: 12, scope: !2073)
!2086 = !DILocation(line: 533, column: 29, scope: !2073)
!2087 = !DILocation(line: 533, column: 18, scope: !2073)
!2088 = !DILocation(line: 534, column: 29, scope: !2073)
!2089 = !DILocation(line: 534, column: 18, scope: !2073)
!2090 = !DILocation(line: 535, column: 29, scope: !2073)
!2091 = !DILocation(line: 535, column: 18, scope: !2073)
!2092 = !DILocation(line: 535, column: 12, scope: !2073)
!2093 = !DILocation(line: 536, column: 29, scope: !2073)
!2094 = !DILocation(line: 536, column: 18, scope: !2073)
!2095 = !DILocation(line: 537, column: 29, scope: !2073)
!2096 = !DILocation(line: 537, column: 18, scope: !2073)
!2097 = !DILocation(line: 539, column: 40, scope: !2073)
!2098 = !DILocation(line: 539, column: 32, scope: !2073)
!2099 = !DILocation(line: 539, column: 49, scope: !2073)
!2100 = !DILocation(line: 539, column: 54, scope: !2073)
!2101 = !DILocation(line: 539, column: 46, scope: !2073)
!2102 = !DILocation(line: 539, column: 20, scope: !2073)
!2103 = !DILocation(line: 539, column: 9, scope: !2073)
!2104 = !DILocation(line: 539, column: 5, scope: !2073)
!2105 = !DILocation(line: 539, column: 18, scope: !2073)
!2106 = !DILocation(line: 540, column: 26, scope: !2073)
!2107 = !DILocation(line: 540, column: 40, scope: !2073)
!2108 = !DILocation(line: 540, column: 32, scope: !2073)
!2109 = !DILocation(line: 540, column: 54, scope: !2073)
!2110 = !DILocation(line: 540, column: 46, scope: !2073)
!2111 = !DILocation(line: 540, column: 63, scope: !2073)
!2112 = !DILocation(line: 540, column: 68, scope: !2073)
!2113 = !DILocation(line: 540, column: 60, scope: !2073)
!2114 = !DILocation(line: 540, column: 20, scope: !2073)
!2115 = !DILocation(line: 540, column: 5, scope: !2073)
!2116 = !DILocation(line: 540, column: 18, scope: !2073)
!2117 = !DILocation(line: 541, column: 26, scope: !2073)
!2118 = !DILocation(line: 541, column: 40, scope: !2073)
!2119 = !DILocation(line: 541, column: 32, scope: !2073)
!2120 = !DILocation(line: 541, column: 54, scope: !2073)
!2121 = !DILocation(line: 541, column: 46, scope: !2073)
!2122 = !DILocation(line: 541, column: 20, scope: !2073)
!2123 = !DILocation(line: 541, column: 5, scope: !2073)
!2124 = !DILocation(line: 541, column: 18, scope: !2073)
!2125 = !DILocation(line: 529, column: 26, scope: !2074)
!2126 = !DILocation(line: 529, column: 17, scope: !2074)
!2127 = distinct !{!2127, !2070, !2128, !152}
!2128 = !DILocation(line: 542, column: 3, scope: !2071)
!2129 = !DILocation(line: 552, column: 1, scope: !2063)
!2130 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyeta_unpack", scope: !549, file: !549, line: 562, type: !1904, scopeLine: 562, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2131 = !DILocalVariable(name: "r", arg: 1, scope: !2130, file: !549, line: 562, type: !552)
!2132 = !DILocation(line: 0, scope: !2130)
!2133 = !DILocalVariable(name: "a", arg: 2, scope: !2130, file: !549, line: 562, type: !311)
!2134 = !DILocalVariable(name: "i", scope: !2130, file: !549, line: 563, type: !55)
!2135 = !DILocation(line: 567, column: 3, scope: !2136)
!2136 = distinct !DILexicalBlock(scope: !2130, file: !549, line: 567, column: 3)
!2137 = !DILocation(line: 568, column: 28, scope: !2138)
!2138 = distinct !DILexicalBlock(scope: !2139, file: !549, line: 567, column: 31)
!2139 = distinct !DILexicalBlock(scope: !2136, file: !549, line: 567, column: 3)
!2140 = !DILocation(line: 568, column: 24, scope: !2138)
!2141 = !DILocation(line: 568, column: 43, scope: !2138)
!2142 = !DILocation(line: 568, column: 12, scope: !2138)
!2143 = !DILocation(line: 568, column: 5, scope: !2138)
!2144 = !DILocation(line: 568, column: 21, scope: !2138)
!2145 = !DILocation(line: 569, column: 24, scope: !2138)
!2146 = !DILocation(line: 569, column: 37, scope: !2138)
!2147 = !DILocation(line: 569, column: 43, scope: !2138)
!2148 = !DILocation(line: 569, column: 16, scope: !2138)
!2149 = !DILocation(line: 569, column: 5, scope: !2138)
!2150 = !DILocation(line: 569, column: 21, scope: !2138)
!2151 = !DILocation(line: 570, column: 25, scope: !2138)
!2152 = !DILocation(line: 570, column: 38, scope: !2138)
!2153 = !DILocation(line: 570, column: 47, scope: !2138)
!2154 = !DILocation(line: 570, column: 60, scope: !2138)
!2155 = !DILocation(line: 570, column: 67, scope: !2138)
!2156 = !DILocation(line: 570, column: 16, scope: !2138)
!2157 = !DILocation(line: 570, column: 5, scope: !2138)
!2158 = !DILocation(line: 570, column: 21, scope: !2138)
!2159 = !DILocation(line: 571, column: 24, scope: !2138)
!2160 = !DILocation(line: 571, column: 37, scope: !2138)
!2161 = !DILocation(line: 571, column: 43, scope: !2138)
!2162 = !DILocation(line: 571, column: 16, scope: !2138)
!2163 = !DILocation(line: 571, column: 5, scope: !2138)
!2164 = !DILocation(line: 571, column: 21, scope: !2138)
!2165 = !DILocation(line: 572, column: 24, scope: !2138)
!2166 = !DILocation(line: 572, column: 37, scope: !2138)
!2167 = !DILocation(line: 572, column: 43, scope: !2138)
!2168 = !DILocation(line: 572, column: 16, scope: !2138)
!2169 = !DILocation(line: 572, column: 5, scope: !2138)
!2170 = !DILocation(line: 572, column: 21, scope: !2138)
!2171 = !DILocation(line: 573, column: 25, scope: !2138)
!2172 = !DILocation(line: 573, column: 38, scope: !2138)
!2173 = !DILocation(line: 573, column: 47, scope: !2138)
!2174 = !DILocation(line: 573, column: 60, scope: !2138)
!2175 = !DILocation(line: 573, column: 67, scope: !2138)
!2176 = !DILocation(line: 573, column: 16, scope: !2138)
!2177 = !DILocation(line: 573, column: 5, scope: !2138)
!2178 = !DILocation(line: 573, column: 21, scope: !2138)
!2179 = !DILocation(line: 574, column: 24, scope: !2138)
!2180 = !DILocation(line: 574, column: 37, scope: !2138)
!2181 = !DILocation(line: 574, column: 43, scope: !2138)
!2182 = !DILocation(line: 574, column: 16, scope: !2138)
!2183 = !DILocation(line: 574, column: 5, scope: !2138)
!2184 = !DILocation(line: 574, column: 21, scope: !2138)
!2185 = !DILocation(line: 575, column: 24, scope: !2138)
!2186 = !DILocation(line: 575, column: 37, scope: !2138)
!2187 = !DILocation(line: 575, column: 16, scope: !2138)
!2188 = !DILocation(line: 575, column: 5, scope: !2138)
!2189 = !DILocation(line: 577, column: 27, scope: !2138)
!2190 = !DILocation(line: 577, column: 21, scope: !2138)
!2191 = !DILocation(line: 578, column: 27, scope: !2138)
!2192 = !DILocation(line: 578, column: 21, scope: !2138)
!2193 = !DILocation(line: 579, column: 27, scope: !2138)
!2194 = !DILocation(line: 579, column: 21, scope: !2138)
!2195 = !DILocation(line: 580, column: 27, scope: !2138)
!2196 = !DILocation(line: 580, column: 21, scope: !2138)
!2197 = !DILocation(line: 581, column: 27, scope: !2138)
!2198 = !DILocation(line: 581, column: 21, scope: !2138)
!2199 = !DILocation(line: 582, column: 27, scope: !2138)
!2200 = !DILocation(line: 582, column: 21, scope: !2138)
!2201 = !DILocation(line: 583, column: 27, scope: !2138)
!2202 = !DILocation(line: 583, column: 21, scope: !2138)
!2203 = !DILocation(line: 584, column: 27, scope: !2138)
!2204 = !DILocation(line: 584, column: 21, scope: !2138)
!2205 = !DILocation(line: 567, column: 26, scope: !2139)
!2206 = !DILocation(line: 567, column: 17, scope: !2139)
!2207 = distinct !{!2207, !2135, !2208, !152}
!2208 = !DILocation(line: 585, column: 3, scope: !2136)
!2209 = !DILocation(line: 596, column: 1, scope: !2130)
!2210 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyt1_pack", scope: !549, file: !549, line: 608, type: !2064, scopeLine: 608, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2211 = !DILocalVariable(name: "r", arg: 1, scope: !2210, file: !549, line: 608, type: !47)
!2212 = !DILocation(line: 0, scope: !2210)
!2213 = !DILocalVariable(name: "a", arg: 2, scope: !2210, file: !549, line: 608, type: !922)
!2214 = !DILocalVariable(name: "i", scope: !2210, file: !549, line: 609, type: !55)
!2215 = !DILocation(line: 612, column: 3, scope: !2216)
!2216 = distinct !DILexicalBlock(scope: !2210, file: !549, line: 612, column: 3)
!2217 = !DILocation(line: 613, column: 28, scope: !2218)
!2218 = distinct !DILexicalBlock(scope: !2219, file: !549, line: 612, column: 31)
!2219 = distinct !DILexicalBlock(scope: !2216, file: !549, line: 612, column: 3)
!2220 = !DILocation(line: 613, column: 21, scope: !2218)
!2221 = !DILocation(line: 613, column: 20, scope: !2218)
!2222 = !DILocation(line: 613, column: 9, scope: !2218)
!2223 = !DILocation(line: 613, column: 5, scope: !2218)
!2224 = !DILocation(line: 613, column: 18, scope: !2218)
!2225 = !DILocation(line: 614, column: 21, scope: !2218)
!2226 = !DILocation(line: 614, column: 37, scope: !2218)
!2227 = !DILocation(line: 614, column: 57, scope: !2218)
!2228 = !DILocation(line: 614, column: 46, scope: !2218)
!2229 = !DILocation(line: 614, column: 62, scope: !2218)
!2230 = !DILocation(line: 614, column: 43, scope: !2218)
!2231 = !DILocation(line: 614, column: 20, scope: !2218)
!2232 = !DILocation(line: 614, column: 5, scope: !2218)
!2233 = !DILocation(line: 614, column: 18, scope: !2218)
!2234 = !DILocation(line: 615, column: 21, scope: !2218)
!2235 = !DILocation(line: 615, column: 37, scope: !2218)
!2236 = !DILocation(line: 615, column: 57, scope: !2218)
!2237 = !DILocation(line: 615, column: 46, scope: !2218)
!2238 = !DILocation(line: 615, column: 62, scope: !2218)
!2239 = !DILocation(line: 615, column: 43, scope: !2218)
!2240 = !DILocation(line: 615, column: 20, scope: !2218)
!2241 = !DILocation(line: 615, column: 5, scope: !2218)
!2242 = !DILocation(line: 615, column: 18, scope: !2218)
!2243 = !DILocation(line: 616, column: 21, scope: !2218)
!2244 = !DILocation(line: 616, column: 37, scope: !2218)
!2245 = !DILocation(line: 616, column: 57, scope: !2218)
!2246 = !DILocation(line: 616, column: 46, scope: !2218)
!2247 = !DILocation(line: 616, column: 62, scope: !2218)
!2248 = !DILocation(line: 616, column: 43, scope: !2218)
!2249 = !DILocation(line: 616, column: 20, scope: !2218)
!2250 = !DILocation(line: 616, column: 5, scope: !2218)
!2251 = !DILocation(line: 616, column: 18, scope: !2218)
!2252 = !DILocation(line: 617, column: 21, scope: !2218)
!2253 = !DILocation(line: 617, column: 37, scope: !2218)
!2254 = !DILocation(line: 617, column: 20, scope: !2218)
!2255 = !DILocation(line: 617, column: 5, scope: !2218)
!2256 = !DILocation(line: 617, column: 18, scope: !2218)
!2257 = !DILocation(line: 612, column: 26, scope: !2219)
!2258 = !DILocation(line: 612, column: 17, scope: !2219)
!2259 = distinct !{!2259, !2215, !2260, !152}
!2260 = !DILocation(line: 618, column: 3, scope: !2216)
!2261 = !DILocation(line: 621, column: 1, scope: !2210)
!2262 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyt1_unpack", scope: !549, file: !549, line: 632, type: !1904, scopeLine: 632, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2263 = !DILocalVariable(name: "r", arg: 1, scope: !2262, file: !549, line: 632, type: !552)
!2264 = !DILocation(line: 0, scope: !2262)
!2265 = !DILocalVariable(name: "a", arg: 2, scope: !2262, file: !549, line: 632, type: !311)
!2266 = !DILocalVariable(name: "i", scope: !2262, file: !549, line: 633, type: !55)
!2267 = !DILocation(line: 636, column: 3, scope: !2268)
!2268 = distinct !DILexicalBlock(scope: !2262, file: !549, line: 636, column: 3)
!2269 = !DILocation(line: 638, column: 15, scope: !2270)
!2270 = distinct !DILexicalBlock(scope: !2271, file: !549, line: 636, column: 31)
!2271 = distinct !DILexicalBlock(scope: !2268, file: !549, line: 636, column: 3)
!2272 = !DILocation(line: 638, column: 11, scope: !2270)
!2273 = !DILocation(line: 638, column: 43, scope: !2270)
!2274 = !DILocation(line: 638, column: 33, scope: !2270)
!2275 = !DILocation(line: 638, column: 56, scope: !2270)
!2276 = !DILocation(line: 638, column: 63, scope: !2270)
!2277 = !DILocation(line: 637, column: 12, scope: !2270)
!2278 = !DILocation(line: 637, column: 5, scope: !2270)
!2279 = !DILocation(line: 637, column: 21, scope: !2270)
!2280 = !DILocation(line: 640, column: 11, scope: !2270)
!2281 = !DILocation(line: 640, column: 24, scope: !2270)
!2282 = !DILocation(line: 640, column: 43, scope: !2270)
!2283 = !DILocation(line: 640, column: 33, scope: !2270)
!2284 = !DILocation(line: 640, column: 56, scope: !2270)
!2285 = !DILocation(line: 640, column: 63, scope: !2270)
!2286 = !DILocation(line: 639, column: 16, scope: !2270)
!2287 = !DILocation(line: 639, column: 5, scope: !2270)
!2288 = !DILocation(line: 639, column: 21, scope: !2270)
!2289 = !DILocation(line: 642, column: 11, scope: !2270)
!2290 = !DILocation(line: 642, column: 24, scope: !2270)
!2291 = !DILocation(line: 642, column: 43, scope: !2270)
!2292 = !DILocation(line: 642, column: 33, scope: !2270)
!2293 = !DILocation(line: 642, column: 56, scope: !2270)
!2294 = !DILocation(line: 642, column: 63, scope: !2270)
!2295 = !DILocation(line: 641, column: 16, scope: !2270)
!2296 = !DILocation(line: 641, column: 5, scope: !2270)
!2297 = !DILocation(line: 641, column: 21, scope: !2270)
!2298 = !DILocation(line: 644, column: 11, scope: !2270)
!2299 = !DILocation(line: 644, column: 24, scope: !2270)
!2300 = !DILocation(line: 644, column: 43, scope: !2270)
!2301 = !DILocation(line: 644, column: 33, scope: !2270)
!2302 = !DILocation(line: 644, column: 56, scope: !2270)
!2303 = !DILocation(line: 644, column: 30, scope: !2270)
!2304 = !DILocation(line: 643, column: 16, scope: !2270)
!2305 = !DILocation(line: 643, column: 5, scope: !2270)
!2306 = !DILocation(line: 643, column: 21, scope: !2270)
!2307 = !DILocation(line: 636, column: 26, scope: !2271)
!2308 = !DILocation(line: 636, column: 17, scope: !2271)
!2309 = distinct !{!2309, !2267, !2310, !152}
!2310 = !DILocation(line: 645, column: 3, scope: !2268)
!2311 = !DILocation(line: 648, column: 1, scope: !2262)
!2312 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyt0_pack", scope: !549, file: !549, line: 659, type: !2064, scopeLine: 659, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2313 = !DILocalVariable(name: "r", arg: 1, scope: !2312, file: !549, line: 659, type: !47)
!2314 = !DILocation(line: 0, scope: !2312)
!2315 = !DILocalVariable(name: "a", arg: 2, scope: !2312, file: !549, line: 659, type: !922)
!2316 = !DILocalVariable(name: "i", scope: !2312, file: !549, line: 660, type: !55)
!2317 = !DILocation(line: 664, column: 3, scope: !2318)
!2318 = distinct !DILexicalBlock(scope: !2312, file: !549, line: 664, column: 3)
!2319 = !DILocation(line: 665, column: 36, scope: !2320)
!2320 = distinct !DILexicalBlock(scope: !2321, file: !549, line: 664, column: 31)
!2321 = distinct !DILexicalBlock(scope: !2318, file: !549, line: 664, column: 3)
!2322 = !DILocation(line: 665, column: 29, scope: !2320)
!2323 = !DILocation(line: 665, column: 27, scope: !2320)
!2324 = !DILocalVariable(name: "t", scope: !2312, file: !549, line: 661, type: !2325)
!2325 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 256, elements: !2079)
!2326 = !DILocation(line: 666, column: 40, scope: !2320)
!2327 = !DILocation(line: 666, column: 29, scope: !2320)
!2328 = !DILocation(line: 666, column: 27, scope: !2320)
!2329 = !DILocation(line: 667, column: 40, scope: !2320)
!2330 = !DILocation(line: 667, column: 29, scope: !2320)
!2331 = !DILocation(line: 667, column: 27, scope: !2320)
!2332 = !DILocation(line: 668, column: 40, scope: !2320)
!2333 = !DILocation(line: 668, column: 29, scope: !2320)
!2334 = !DILocation(line: 668, column: 27, scope: !2320)
!2335 = !DILocation(line: 669, column: 40, scope: !2320)
!2336 = !DILocation(line: 669, column: 29, scope: !2320)
!2337 = !DILocation(line: 669, column: 27, scope: !2320)
!2338 = !DILocation(line: 670, column: 40, scope: !2320)
!2339 = !DILocation(line: 670, column: 29, scope: !2320)
!2340 = !DILocation(line: 670, column: 27, scope: !2320)
!2341 = !DILocation(line: 671, column: 40, scope: !2320)
!2342 = !DILocation(line: 671, column: 29, scope: !2320)
!2343 = !DILocation(line: 671, column: 27, scope: !2320)
!2344 = !DILocation(line: 672, column: 40, scope: !2320)
!2345 = !DILocation(line: 672, column: 29, scope: !2320)
!2346 = !DILocation(line: 672, column: 27, scope: !2320)
!2347 = !DILocation(line: 674, column: 21, scope: !2320)
!2348 = !DILocation(line: 674, column: 10, scope: !2320)
!2349 = !DILocation(line: 674, column: 5, scope: !2320)
!2350 = !DILocation(line: 674, column: 19, scope: !2320)
!2351 = !DILocation(line: 675, column: 26, scope: !2320)
!2352 = !DILocation(line: 675, column: 5, scope: !2320)
!2353 = !DILocation(line: 676, column: 27, scope: !2320)
!2354 = !DILocation(line: 676, column: 19, scope: !2320)
!2355 = !DILocation(line: 677, column: 26, scope: !2320)
!2356 = !DILocation(line: 677, column: 21, scope: !2320)
!2357 = !DILocation(line: 677, column: 5, scope: !2320)
!2358 = !DILocation(line: 677, column: 19, scope: !2320)
!2359 = !DILocation(line: 678, column: 26, scope: !2320)
!2360 = !DILocation(line: 678, column: 5, scope: !2320)
!2361 = !DILocation(line: 679, column: 27, scope: !2320)
!2362 = !DILocation(line: 679, column: 19, scope: !2320)
!2363 = !DILocation(line: 680, column: 26, scope: !2320)
!2364 = !DILocation(line: 680, column: 5, scope: !2320)
!2365 = !DILocation(line: 681, column: 27, scope: !2320)
!2366 = !DILocation(line: 681, column: 19, scope: !2320)
!2367 = !DILocation(line: 682, column: 26, scope: !2320)
!2368 = !DILocation(line: 682, column: 21, scope: !2320)
!2369 = !DILocation(line: 682, column: 5, scope: !2320)
!2370 = !DILocation(line: 682, column: 19, scope: !2320)
!2371 = !DILocation(line: 683, column: 26, scope: !2320)
!2372 = !DILocation(line: 683, column: 5, scope: !2320)
!2373 = !DILocation(line: 684, column: 27, scope: !2320)
!2374 = !DILocation(line: 684, column: 19, scope: !2320)
!2375 = !DILocation(line: 685, column: 26, scope: !2320)
!2376 = !DILocation(line: 685, column: 21, scope: !2320)
!2377 = !DILocation(line: 685, column: 5, scope: !2320)
!2378 = !DILocation(line: 685, column: 19, scope: !2320)
!2379 = !DILocation(line: 686, column: 26, scope: !2320)
!2380 = !DILocation(line: 686, column: 5, scope: !2320)
!2381 = !DILocation(line: 687, column: 27, scope: !2320)
!2382 = !DILocation(line: 687, column: 19, scope: !2320)
!2383 = !DILocation(line: 688, column: 26, scope: !2320)
!2384 = !DILocation(line: 688, column: 5, scope: !2320)
!2385 = !DILocation(line: 689, column: 27, scope: !2320)
!2386 = !DILocation(line: 689, column: 19, scope: !2320)
!2387 = !DILocation(line: 690, column: 27, scope: !2320)
!2388 = !DILocation(line: 690, column: 22, scope: !2320)
!2389 = !DILocation(line: 690, column: 5, scope: !2320)
!2390 = !DILocation(line: 690, column: 20, scope: !2320)
!2391 = !DILocation(line: 691, column: 27, scope: !2320)
!2392 = !DILocation(line: 691, column: 5, scope: !2320)
!2393 = !DILocation(line: 692, column: 28, scope: !2320)
!2394 = !DILocation(line: 692, column: 20, scope: !2320)
!2395 = !DILocation(line: 693, column: 27, scope: !2320)
!2396 = !DILocation(line: 693, column: 22, scope: !2320)
!2397 = !DILocation(line: 693, column: 5, scope: !2320)
!2398 = !DILocation(line: 693, column: 20, scope: !2320)
!2399 = !DILocation(line: 664, column: 26, scope: !2321)
!2400 = !DILocation(line: 664, column: 17, scope: !2321)
!2401 = distinct !{!2401, !2317, !2402, !152}
!2402 = !DILocation(line: 694, column: 3, scope: !2318)
!2403 = !DILocation(line: 697, column: 1, scope: !2312)
!2404 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyt0_unpack", scope: !549, file: !549, line: 707, type: !1904, scopeLine: 707, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2405 = !DILocalVariable(name: "r", arg: 1, scope: !2404, file: !549, line: 707, type: !552)
!2406 = !DILocation(line: 0, scope: !2404)
!2407 = !DILocalVariable(name: "a", arg: 2, scope: !2404, file: !549, line: 707, type: !311)
!2408 = !DILocalVariable(name: "i", scope: !2404, file: !549, line: 708, type: !55)
!2409 = !DILocation(line: 711, column: 3, scope: !2410)
!2410 = distinct !DILexicalBlock(scope: !2404, file: !549, line: 711, column: 3)
!2411 = !DILocation(line: 712, column: 28, scope: !2412)
!2412 = distinct !DILexicalBlock(scope: !2413, file: !549, line: 711, column: 31)
!2413 = distinct !DILexicalBlock(scope: !2410, file: !549, line: 711, column: 3)
!2414 = !DILocation(line: 712, column: 23, scope: !2412)
!2415 = !DILocation(line: 712, column: 12, scope: !2412)
!2416 = !DILocation(line: 712, column: 5, scope: !2412)
!2417 = !DILocation(line: 712, column: 21, scope: !2412)
!2418 = !DILocation(line: 713, column: 34, scope: !2412)
!2419 = !DILocation(line: 713, column: 24, scope: !2412)
!2420 = !DILocation(line: 713, column: 48, scope: !2412)
!2421 = !DILocation(line: 714, column: 21, scope: !2412)
!2422 = !DILocation(line: 716, column: 23, scope: !2412)
!2423 = !DILocation(line: 716, column: 37, scope: !2412)
!2424 = !DILocation(line: 716, column: 16, scope: !2412)
!2425 = !DILocation(line: 716, column: 5, scope: !2412)
!2426 = !DILocation(line: 716, column: 21, scope: !2412)
!2427 = !DILocation(line: 717, column: 34, scope: !2412)
!2428 = !DILocation(line: 717, column: 24, scope: !2412)
!2429 = !DILocation(line: 717, column: 48, scope: !2412)
!2430 = !DILocation(line: 717, column: 21, scope: !2412)
!2431 = !DILocation(line: 718, column: 34, scope: !2412)
!2432 = !DILocation(line: 718, column: 24, scope: !2412)
!2433 = !DILocation(line: 718, column: 48, scope: !2412)
!2434 = !DILocation(line: 719, column: 21, scope: !2412)
!2435 = !DILocation(line: 721, column: 23, scope: !2412)
!2436 = !DILocation(line: 721, column: 37, scope: !2412)
!2437 = !DILocation(line: 721, column: 16, scope: !2412)
!2438 = !DILocation(line: 721, column: 5, scope: !2412)
!2439 = !DILocation(line: 721, column: 21, scope: !2412)
!2440 = !DILocation(line: 722, column: 34, scope: !2412)
!2441 = !DILocation(line: 722, column: 24, scope: !2412)
!2442 = !DILocation(line: 722, column: 48, scope: !2412)
!2443 = !DILocation(line: 723, column: 21, scope: !2412)
!2444 = !DILocation(line: 725, column: 23, scope: !2412)
!2445 = !DILocation(line: 725, column: 37, scope: !2412)
!2446 = !DILocation(line: 725, column: 16, scope: !2412)
!2447 = !DILocation(line: 725, column: 5, scope: !2412)
!2448 = !DILocation(line: 725, column: 21, scope: !2412)
!2449 = !DILocation(line: 726, column: 34, scope: !2412)
!2450 = !DILocation(line: 726, column: 24, scope: !2412)
!2451 = !DILocation(line: 726, column: 48, scope: !2412)
!2452 = !DILocation(line: 726, column: 21, scope: !2412)
!2453 = !DILocation(line: 727, column: 34, scope: !2412)
!2454 = !DILocation(line: 727, column: 24, scope: !2412)
!2455 = !DILocation(line: 727, column: 48, scope: !2412)
!2456 = !DILocation(line: 728, column: 21, scope: !2412)
!2457 = !DILocation(line: 730, column: 23, scope: !2412)
!2458 = !DILocation(line: 730, column: 37, scope: !2412)
!2459 = !DILocation(line: 730, column: 16, scope: !2412)
!2460 = !DILocation(line: 730, column: 5, scope: !2412)
!2461 = !DILocation(line: 730, column: 21, scope: !2412)
!2462 = !DILocation(line: 731, column: 34, scope: !2412)
!2463 = !DILocation(line: 731, column: 24, scope: !2412)
!2464 = !DILocation(line: 731, column: 48, scope: !2412)
!2465 = !DILocation(line: 731, column: 21, scope: !2412)
!2466 = !DILocation(line: 732, column: 34, scope: !2412)
!2467 = !DILocation(line: 732, column: 24, scope: !2412)
!2468 = !DILocation(line: 732, column: 48, scope: !2412)
!2469 = !DILocation(line: 733, column: 21, scope: !2412)
!2470 = !DILocation(line: 735, column: 23, scope: !2412)
!2471 = !DILocation(line: 735, column: 37, scope: !2412)
!2472 = !DILocation(line: 735, column: 16, scope: !2412)
!2473 = !DILocation(line: 735, column: 5, scope: !2412)
!2474 = !DILocation(line: 735, column: 21, scope: !2412)
!2475 = !DILocation(line: 736, column: 34, scope: !2412)
!2476 = !DILocation(line: 736, column: 24, scope: !2412)
!2477 = !DILocation(line: 736, column: 48, scope: !2412)
!2478 = !DILocation(line: 737, column: 21, scope: !2412)
!2479 = !DILocation(line: 739, column: 23, scope: !2412)
!2480 = !DILocation(line: 739, column: 37, scope: !2412)
!2481 = !DILocation(line: 739, column: 16, scope: !2412)
!2482 = !DILocation(line: 739, column: 5, scope: !2412)
!2483 = !DILocation(line: 739, column: 21, scope: !2412)
!2484 = !DILocation(line: 740, column: 34, scope: !2412)
!2485 = !DILocation(line: 740, column: 24, scope: !2412)
!2486 = !DILocation(line: 740, column: 49, scope: !2412)
!2487 = !DILocation(line: 740, column: 21, scope: !2412)
!2488 = !DILocation(line: 741, column: 34, scope: !2412)
!2489 = !DILocation(line: 741, column: 24, scope: !2412)
!2490 = !DILocation(line: 741, column: 49, scope: !2412)
!2491 = !DILocation(line: 742, column: 21, scope: !2412)
!2492 = !DILocation(line: 744, column: 23, scope: !2412)
!2493 = !DILocation(line: 744, column: 38, scope: !2412)
!2494 = !DILocation(line: 744, column: 16, scope: !2412)
!2495 = !DILocation(line: 744, column: 5, scope: !2412)
!2496 = !DILocation(line: 744, column: 21, scope: !2412)
!2497 = !DILocation(line: 745, column: 34, scope: !2412)
!2498 = !DILocation(line: 745, column: 24, scope: !2412)
!2499 = !DILocation(line: 745, column: 49, scope: !2412)
!2500 = !DILocation(line: 745, column: 21, scope: !2412)
!2501 = !DILocation(line: 748, column: 38, scope: !2412)
!2502 = !DILocation(line: 748, column: 21, scope: !2412)
!2503 = !DILocation(line: 749, column: 38, scope: !2412)
!2504 = !DILocation(line: 749, column: 21, scope: !2412)
!2505 = !DILocation(line: 750, column: 38, scope: !2412)
!2506 = !DILocation(line: 750, column: 21, scope: !2412)
!2507 = !DILocation(line: 751, column: 38, scope: !2412)
!2508 = !DILocation(line: 751, column: 21, scope: !2412)
!2509 = !DILocation(line: 752, column: 38, scope: !2412)
!2510 = !DILocation(line: 752, column: 21, scope: !2412)
!2511 = !DILocation(line: 753, column: 38, scope: !2412)
!2512 = !DILocation(line: 753, column: 21, scope: !2412)
!2513 = !DILocation(line: 754, column: 38, scope: !2412)
!2514 = !DILocation(line: 754, column: 21, scope: !2412)
!2515 = !DILocation(line: 755, column: 38, scope: !2412)
!2516 = !DILocation(line: 755, column: 21, scope: !2412)
!2517 = !DILocation(line: 711, column: 26, scope: !2413)
!2518 = !DILocation(line: 711, column: 17, scope: !2413)
!2519 = distinct !{!2519, !2409, !2520, !152}
!2520 = !DILocation(line: 756, column: 3, scope: !2410)
!2521 = !DILocation(line: 759, column: 1, scope: !2404)
!2522 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyz_pack", scope: !549, file: !549, line: 771, type: !2064, scopeLine: 771, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2523 = !DILocalVariable(name: "r", arg: 1, scope: !2522, file: !549, line: 771, type: !47)
!2524 = !DILocation(line: 0, scope: !2522)
!2525 = !DILocalVariable(name: "a", arg: 2, scope: !2522, file: !549, line: 771, type: !922)
!2526 = !DILocalVariable(name: "i", scope: !2522, file: !549, line: 772, type: !55)
!2527 = !DILocation(line: 777, column: 3, scope: !2528)
!2528 = distinct !DILexicalBlock(scope: !2522, file: !549, line: 777, column: 3)
!2529 = !DILocation(line: 778, column: 28, scope: !2530)
!2530 = distinct !DILexicalBlock(scope: !2531, file: !549, line: 777, column: 31)
!2531 = distinct !DILexicalBlock(scope: !2528, file: !549, line: 777, column: 3)
!2532 = !DILocation(line: 778, column: 21, scope: !2530)
!2533 = !DILocation(line: 778, column: 19, scope: !2530)
!2534 = !DILocalVariable(name: "t", scope: !2522, file: !549, line: 773, type: !2535)
!2535 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 128, elements: !290)
!2536 = !DILocation(line: 779, column: 32, scope: !2530)
!2537 = !DILocation(line: 779, column: 21, scope: !2530)
!2538 = !DILocation(line: 779, column: 19, scope: !2530)
!2539 = !DILocation(line: 780, column: 32, scope: !2530)
!2540 = !DILocation(line: 780, column: 21, scope: !2530)
!2541 = !DILocation(line: 780, column: 19, scope: !2530)
!2542 = !DILocation(line: 781, column: 32, scope: !2530)
!2543 = !DILocation(line: 781, column: 21, scope: !2530)
!2544 = !DILocation(line: 781, column: 19, scope: !2530)
!2545 = !DILocation(line: 783, column: 20, scope: !2530)
!2546 = !DILocation(line: 783, column: 9, scope: !2530)
!2547 = !DILocation(line: 783, column: 5, scope: !2530)
!2548 = !DILocation(line: 783, column: 18, scope: !2530)
!2549 = !DILocation(line: 784, column: 25, scope: !2530)
!2550 = !DILocation(line: 784, column: 20, scope: !2530)
!2551 = !DILocation(line: 784, column: 5, scope: !2530)
!2552 = !DILocation(line: 784, column: 18, scope: !2530)
!2553 = !DILocation(line: 785, column: 25, scope: !2530)
!2554 = !DILocation(line: 785, column: 5, scope: !2530)
!2555 = !DILocation(line: 786, column: 26, scope: !2530)
!2556 = !DILocation(line: 786, column: 18, scope: !2530)
!2557 = !DILocation(line: 787, column: 25, scope: !2530)
!2558 = !DILocation(line: 787, column: 20, scope: !2530)
!2559 = !DILocation(line: 787, column: 5, scope: !2530)
!2560 = !DILocation(line: 787, column: 18, scope: !2530)
!2561 = !DILocation(line: 788, column: 25, scope: !2530)
!2562 = !DILocation(line: 788, column: 5, scope: !2530)
!2563 = !DILocation(line: 789, column: 26, scope: !2530)
!2564 = !DILocation(line: 789, column: 18, scope: !2530)
!2565 = !DILocation(line: 790, column: 25, scope: !2530)
!2566 = !DILocation(line: 790, column: 20, scope: !2530)
!2567 = !DILocation(line: 790, column: 5, scope: !2530)
!2568 = !DILocation(line: 790, column: 18, scope: !2530)
!2569 = !DILocation(line: 791, column: 25, scope: !2530)
!2570 = !DILocation(line: 791, column: 5, scope: !2530)
!2571 = !DILocation(line: 792, column: 26, scope: !2530)
!2572 = !DILocation(line: 792, column: 18, scope: !2530)
!2573 = !DILocation(line: 793, column: 25, scope: !2530)
!2574 = !DILocation(line: 793, column: 20, scope: !2530)
!2575 = !DILocation(line: 793, column: 5, scope: !2530)
!2576 = !DILocation(line: 793, column: 18, scope: !2530)
!2577 = !DILocation(line: 794, column: 25, scope: !2530)
!2578 = !DILocation(line: 794, column: 20, scope: !2530)
!2579 = !DILocation(line: 794, column: 5, scope: !2530)
!2580 = !DILocation(line: 794, column: 18, scope: !2530)
!2581 = !DILocation(line: 777, column: 26, scope: !2531)
!2582 = !DILocation(line: 777, column: 17, scope: !2531)
!2583 = distinct !{!2583, !2527, !2584, !152}
!2584 = !DILocation(line: 795, column: 3, scope: !2528)
!2585 = !DILocation(line: 811, column: 1, scope: !2522)
!2586 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_polyw1_pack", scope: !549, file: !549, line: 884, type: !2064, scopeLine: 884, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2587 = !DILocalVariable(name: "r", arg: 1, scope: !2586, file: !549, line: 884, type: !47)
!2588 = !DILocation(line: 0, scope: !2586)
!2589 = !DILocalVariable(name: "a", arg: 2, scope: !2586, file: !549, line: 884, type: !922)
!2590 = !DILocalVariable(name: "i", scope: !2586, file: !549, line: 885, type: !55)
!2591 = !DILocation(line: 889, column: 3, scope: !2592)
!2592 = distinct !DILexicalBlock(scope: !2586, file: !549, line: 889, column: 3)
!2593 = !DILocation(line: 890, column: 27, scope: !2594)
!2594 = distinct !DILexicalBlock(scope: !2595, file: !549, line: 889, column: 31)
!2595 = distinct !DILexicalBlock(scope: !2592, file: !549, line: 889, column: 3)
!2596 = !DILocation(line: 890, column: 20, scope: !2594)
!2597 = !DILocation(line: 890, column: 9, scope: !2594)
!2598 = !DILocation(line: 890, column: 5, scope: !2594)
!2599 = !DILocation(line: 890, column: 18, scope: !2594)
!2600 = !DILocation(line: 891, column: 32, scope: !2594)
!2601 = !DILocation(line: 891, column: 21, scope: !2594)
!2602 = !DILocation(line: 891, column: 37, scope: !2594)
!2603 = !DILocation(line: 891, column: 18, scope: !2594)
!2604 = !DILocation(line: 892, column: 20, scope: !2594)
!2605 = !DILocation(line: 892, column: 36, scope: !2594)
!2606 = !DILocation(line: 892, column: 5, scope: !2594)
!2607 = !DILocation(line: 892, column: 18, scope: !2594)
!2608 = !DILocation(line: 893, column: 32, scope: !2594)
!2609 = !DILocation(line: 893, column: 21, scope: !2594)
!2610 = !DILocation(line: 893, column: 37, scope: !2594)
!2611 = !DILocation(line: 893, column: 18, scope: !2594)
!2612 = !DILocation(line: 894, column: 20, scope: !2594)
!2613 = !DILocation(line: 894, column: 36, scope: !2594)
!2614 = !DILocation(line: 894, column: 5, scope: !2594)
!2615 = !DILocation(line: 894, column: 18, scope: !2594)
!2616 = !DILocation(line: 895, column: 32, scope: !2594)
!2617 = !DILocation(line: 895, column: 21, scope: !2594)
!2618 = !DILocation(line: 895, column: 37, scope: !2594)
!2619 = !DILocation(line: 895, column: 18, scope: !2594)
!2620 = !DILocation(line: 889, column: 26, scope: !2595)
!2621 = !DILocation(line: 889, column: 17, scope: !2595)
!2622 = distinct !{!2622, !2591, !2623, !152}
!2623 = !DILocation(line: 896, column: 3, scope: !2592)
!2624 = !DILocation(line: 903, column: 1, scope: !2586)
!2625 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_ntt", scope: !74, file: !74, line: 49, type: !2626, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !68, retainedNodes: !64)
!2626 = !DISubroutineType(types: !2627)
!2627 = !{null, !1405}
!2628 = !DILocalVariable(name: "a", arg: 1, scope: !2625, file: !74, line: 49, type: !1405)
!2629 = !DILocation(line: 0, scope: !2625)
!2630 = !DILocalVariable(name: "k", scope: !2625, file: !74, line: 50, type: !55)
!2631 = !DILocalVariable(name: "len", scope: !2625, file: !74, line: 50, type: !55)
!2632 = !DILocation(line: 54, column: 3, scope: !2633)
!2633 = distinct !DILexicalBlock(scope: !2625, file: !74, line: 54, column: 3)
!2634 = !DILocalVariable(name: "start", scope: !2625, file: !74, line: 50, type: !55)
!2635 = !DILocation(line: 55, column: 5, scope: !2636)
!2636 = distinct !DILexicalBlock(scope: !2637, file: !74, line: 55, column: 5)
!2637 = distinct !DILexicalBlock(scope: !2638, file: !74, line: 54, column: 38)
!2638 = distinct !DILexicalBlock(scope: !2633, file: !74, line: 54, column: 3)
!2639 = !DILocation(line: 56, column: 20, scope: !2640)
!2640 = distinct !DILexicalBlock(scope: !2641, file: !74, line: 55, column: 48)
!2641 = distinct !DILexicalBlock(scope: !2636, file: !74, line: 55, column: 5)
!2642 = !DILocation(line: 56, column: 14, scope: !2640)
!2643 = !DILocalVariable(name: "zeta", scope: !2625, file: !74, line: 51, type: !77)
!2644 = !DILocalVariable(name: "j", scope: !2625, file: !74, line: 50, type: !55)
!2645 = !DILocation(line: 57, column: 7, scope: !2646)
!2646 = distinct !DILexicalBlock(scope: !2640, file: !74, line: 57, column: 7)
!2647 = !DILocation(line: 58, column: 47, scope: !2648)
!2648 = distinct !DILexicalBlock(scope: !2649, file: !74, line: 57, column: 44)
!2649 = distinct !DILexicalBlock(scope: !2646, file: !74, line: 57, column: 7)
!2650 = !DILocation(line: 58, column: 45, scope: !2648)
!2651 = !DILocation(line: 0, scope: !937, inlinedAt: !2652)
!2652 = distinct !DILocation(line: 58, column: 13, scope: !2648)
!2653 = !DILocation(line: 18, column: 7, scope: !937, inlinedAt: !2652)
!2654 = !DILocation(line: 19, column: 12, scope: !937, inlinedAt: !2652)
!2655 = !DILocation(line: 19, column: 22, scope: !937, inlinedAt: !2652)
!2656 = !DILocation(line: 19, column: 10, scope: !937, inlinedAt: !2652)
!2657 = !DILocation(line: 19, column: 26, scope: !937, inlinedAt: !2652)
!2658 = !DILocation(line: 19, column: 7, scope: !937, inlinedAt: !2652)
!2659 = !DILocalVariable(name: "t", scope: !2625, file: !74, line: 51, type: !77)
!2660 = !DILocation(line: 59, column: 22, scope: !2648)
!2661 = !DILocation(line: 59, column: 27, scope: !2648)
!2662 = !DILocation(line: 59, column: 20, scope: !2648)
!2663 = !DILocation(line: 60, column: 16, scope: !2648)
!2664 = !DILocation(line: 60, column: 21, scope: !2648)
!2665 = !DILocation(line: 60, column: 14, scope: !2648)
!2666 = !DILocation(line: 57, column: 39, scope: !2649)
!2667 = !DILocation(line: 57, column: 24, scope: !2649)
!2668 = distinct !{!2668, !2645, !2669, !152}
!2669 = !DILocation(line: 61, column: 7, scope: !2646)
!2670 = !DILocation(line: 55, column: 41, scope: !2641)
!2671 = !DILocation(line: 55, column: 26, scope: !2641)
!2672 = distinct !{!2672, !2635, !2673, !152}
!2673 = !DILocation(line: 62, column: 5, scope: !2636)
!2674 = !DILocation(line: 54, column: 31, scope: !2638)
!2675 = !DILocation(line: 54, column: 22, scope: !2638)
!2676 = distinct !{!2676, !2632, !2677, !152}
!2677 = !DILocation(line: 63, column: 3, scope: !2633)
!2678 = !DILocation(line: 64, column: 1, scope: !2625)
!2679 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_invntt_tomont", scope: !74, file: !74, line: 77, type: !2626, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !68, retainedNodes: !64)
!2680 = !DILocalVariable(name: "a", arg: 1, scope: !2679, file: !74, line: 77, type: !1405)
!2681 = !DILocation(line: 0, scope: !2679)
!2682 = !DILocalVariable(name: "f", scope: !2679, file: !74, line: 80, type: !76)
!2683 = !DILocalVariable(name: "k", scope: !2679, file: !74, line: 78, type: !55)
!2684 = !DILocalVariable(name: "len", scope: !2679, file: !74, line: 78, type: !55)
!2685 = !DILocation(line: 83, column: 3, scope: !2686)
!2686 = distinct !DILexicalBlock(scope: !2679, file: !74, line: 83, column: 3)
!2687 = !DILocalVariable(name: "start", scope: !2679, file: !74, line: 78, type: !55)
!2688 = !DILocation(line: 84, column: 5, scope: !2689)
!2689 = distinct !DILexicalBlock(scope: !2690, file: !74, line: 84, column: 5)
!2690 = distinct !DILexicalBlock(scope: !2691, file: !74, line: 83, column: 36)
!2691 = distinct !DILexicalBlock(scope: !2686, file: !74, line: 83, column: 3)
!2692 = !DILocation(line: 85, column: 21, scope: !2693)
!2693 = distinct !DILexicalBlock(scope: !2694, file: !74, line: 84, column: 48)
!2694 = distinct !DILexicalBlock(scope: !2689, file: !74, line: 84, column: 5)
!2695 = !DILocation(line: 85, column: 15, scope: !2693)
!2696 = !DILocation(line: 85, column: 14, scope: !2693)
!2697 = !DILocalVariable(name: "zeta", scope: !2679, file: !74, line: 79, type: !77)
!2698 = !DILocalVariable(name: "j", scope: !2679, file: !74, line: 78, type: !55)
!2699 = !DILocation(line: 86, column: 7, scope: !2700)
!2700 = distinct !DILexicalBlock(scope: !2693, file: !74, line: 86, column: 7)
!2701 = !DILocation(line: 87, column: 13, scope: !2702)
!2702 = distinct !DILexicalBlock(scope: !2703, file: !74, line: 86, column: 44)
!2703 = distinct !DILexicalBlock(scope: !2700, file: !74, line: 86, column: 7)
!2704 = !DILocalVariable(name: "t", scope: !2679, file: !74, line: 79, type: !77)
!2705 = !DILocation(line: 88, column: 20, scope: !2702)
!2706 = !DILocation(line: 88, column: 18, scope: !2702)
!2707 = !DILocation(line: 88, column: 14, scope: !2702)
!2708 = !DILocation(line: 89, column: 24, scope: !2702)
!2709 = !DILocation(line: 90, column: 56, scope: !2702)
!2710 = !DILocation(line: 90, column: 54, scope: !2702)
!2711 = !DILocation(line: 0, scope: !937, inlinedAt: !2712)
!2712 = distinct !DILocation(line: 90, column: 22, scope: !2702)
!2713 = !DILocation(line: 18, column: 7, scope: !937, inlinedAt: !2712)
!2714 = !DILocation(line: 19, column: 12, scope: !937, inlinedAt: !2712)
!2715 = !DILocation(line: 19, column: 22, scope: !937, inlinedAt: !2712)
!2716 = !DILocation(line: 19, column: 10, scope: !937, inlinedAt: !2712)
!2717 = !DILocation(line: 19, column: 26, scope: !937, inlinedAt: !2712)
!2718 = !DILocation(line: 19, column: 7, scope: !937, inlinedAt: !2712)
!2719 = !DILocation(line: 90, column: 20, scope: !2702)
!2720 = !DILocation(line: 86, column: 39, scope: !2703)
!2721 = !DILocation(line: 86, column: 24, scope: !2703)
!2722 = distinct !{!2722, !2699, !2723, !152}
!2723 = !DILocation(line: 91, column: 7, scope: !2700)
!2724 = !DILocation(line: 84, column: 41, scope: !2694)
!2725 = !DILocation(line: 84, column: 26, scope: !2694)
!2726 = distinct !{!2726, !2688, !2727, !152}
!2727 = !DILocation(line: 92, column: 5, scope: !2689)
!2728 = !DILocation(line: 83, column: 29, scope: !2691)
!2729 = !DILocation(line: 83, column: 20, scope: !2691)
!2730 = distinct !{!2730, !2685, !2731, !152}
!2731 = !DILocation(line: 93, column: 3, scope: !2686)
!2732 = !DILocation(line: 96, column: 43, scope: !2733)
!2733 = distinct !DILexicalBlock(scope: !2734, file: !74, line: 95, column: 26)
!2734 = distinct !DILexicalBlock(scope: !2735, file: !74, line: 95, column: 3)
!2735 = distinct !DILexicalBlock(scope: !2679, file: !74, line: 95, column: 3)
!2736 = !DILocation(line: 96, column: 41, scope: !2733)
!2737 = !DILocation(line: 0, scope: !937, inlinedAt: !2738)
!2738 = distinct !DILocation(line: 96, column: 12, scope: !2733)
!2739 = !DILocation(line: 18, column: 7, scope: !937, inlinedAt: !2738)
!2740 = !DILocation(line: 19, column: 12, scope: !937, inlinedAt: !2738)
!2741 = !DILocation(line: 19, column: 22, scope: !937, inlinedAt: !2738)
!2742 = !DILocation(line: 19, column: 10, scope: !937, inlinedAt: !2738)
!2743 = !DILocation(line: 19, column: 26, scope: !937, inlinedAt: !2738)
!2744 = !DILocation(line: 19, column: 7, scope: !937, inlinedAt: !2738)
!2745 = !DILocation(line: 96, column: 10, scope: !2733)
!2746 = !DILocation(line: 95, column: 21, scope: !2734)
!2747 = !DILocation(line: 95, column: 16, scope: !2734)
!2748 = !DILocation(line: 95, column: 3, scope: !2735)
!2749 = distinct !{!2749, !2748, !2750, !152}
!2750 = !DILocation(line: 97, column: 3, scope: !2735)
!2751 = !DILocation(line: 98, column: 1, scope: !2679)
!2752 = !DILocation(line: 0, scope: !937)
!2753 = !DILocation(line: 18, column: 7, scope: !937)
!2754 = !DILocation(line: 19, column: 12, scope: !937)
!2755 = !DILocation(line: 19, column: 22, scope: !937)
!2756 = !DILocation(line: 19, column: 10, scope: !937)
!2757 = !DILocation(line: 19, column: 26, scope: !937)
!2758 = !DILocation(line: 19, column: 7, scope: !937)
!2759 = !DILocation(line: 20, column: 3, scope: !937)
!2760 = !DILocation(line: 0, scope: !1040)
!2761 = !DILocation(line: 36, column: 10, scope: !1040)
!2762 = !DILocation(line: 36, column: 23, scope: !1040)
!2763 = !DILocation(line: 37, column: 12, scope: !1040)
!2764 = !DILocation(line: 37, column: 9, scope: !1040)
!2765 = !DILocation(line: 38, column: 3, scope: !1040)
!2766 = !DILocation(line: 0, scope: !1221)
!2767 = !DILocation(line: 51, column: 18, scope: !1221)
!2768 = !DILocation(line: 51, column: 5, scope: !1221)
!2769 = !DILocation(line: 52, column: 3, scope: !1221)
!2770 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_freeze", scope: !938, file: !938, line: 65, type: !1041, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!2771 = !DILocalVariable(name: "a", arg: 1, scope: !2770, file: !938, line: 65, type: !77)
!2772 = !DILocation(line: 0, scope: !2770)
!2773 = !DILocation(line: 0, scope: !1040, inlinedAt: !2774)
!2774 = distinct !DILocation(line: 66, column: 7, scope: !2770)
!2775 = !DILocation(line: 36, column: 10, scope: !1040, inlinedAt: !2774)
!2776 = !DILocation(line: 36, column: 23, scope: !1040, inlinedAt: !2774)
!2777 = !DILocation(line: 37, column: 12, scope: !1040, inlinedAt: !2774)
!2778 = !DILocation(line: 37, column: 9, scope: !1040, inlinedAt: !2774)
!2779 = !DILocation(line: 0, scope: !1221, inlinedAt: !2780)
!2780 = distinct !DILocation(line: 67, column: 7, scope: !2770)
!2781 = !DILocation(line: 51, column: 18, scope: !1221, inlinedAt: !2780)
!2782 = !DILocation(line: 51, column: 5, scope: !1221, inlinedAt: !2780)
!2783 = !DILocation(line: 68, column: 3, scope: !2770)
!2784 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_init", scope: !89, file: !89, line: 497, type: !390, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2785 = !DILocalVariable(name: "state", arg: 1, scope: !2784, file: !89, line: 497, type: !392)
!2786 = !DILocation(line: 0, scope: !2784)
!2787 = !DILocation(line: 498, column: 3, scope: !2784)
!2788 = !DILocation(line: 499, column: 3, scope: !2784)
!2789 = !DILocation(line: 499, column: 29, scope: !2784)
!2790 = !DILocation(line: 500, column: 1, scope: !2784)
!2791 = !DILocation(line: 0, scope: !396)
!2792 = !DILocation(line: 343, column: 10, scope: !404)
!2793 = !DILocation(line: 343, column: 5, scope: !404)
!2794 = !DILocation(line: 344, column: 1, scope: !396)
!2795 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_absorb", scope: !89, file: !89, line: 512, type: !411, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2796 = !DILocalVariable(name: "state", arg: 1, scope: !2795, file: !89, line: 512, type: !392)
!2797 = !DILocation(line: 0, scope: !2795)
!2798 = !DILocalVariable(name: "in", arg: 2, scope: !2795, file: !89, line: 512, type: !311)
!2799 = !DILocalVariable(name: "inlen", arg: 3, scope: !2795, file: !89, line: 512, type: !53)
!2800 = !DILocation(line: 514, column: 43, scope: !2795)
!2801 = !DILocation(line: 514, column: 29, scope: !2795)
!2802 = !DILocation(line: 514, column: 7, scope: !2795)
!2803 = !DILocalVariable(name: "pos", scope: !2795, file: !89, line: 513, type: !55)
!2804 = !DILocation(line: 516, column: 31, scope: !2795)
!2805 = !DILocation(line: 516, column: 29, scope: !2795)
!2806 = !DILocation(line: 517, column: 1, scope: !2795)
!2807 = distinct !DISubprogram(name: "keccak_absorb", scope: !89, file: !89, line: 359, type: !2808, scopeLine: 361, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2808 = !DISubroutineType(types: !2809)
!2809 = !{!55, !399, !55, !55, !311, !53}
!2810 = !DILocalVariable(name: "s", arg: 1, scope: !2807, file: !89, line: 359, type: !399)
!2811 = !DILocation(line: 0, scope: !2807)
!2812 = !DILocalVariable(name: "pos", arg: 2, scope: !2807, file: !89, line: 359, type: !55)
!2813 = !DILocalVariable(name: "r", arg: 3, scope: !2807, file: !89, line: 360, type: !55)
!2814 = !DILocalVariable(name: "in", arg: 4, scope: !2807, file: !89, line: 360, type: !311)
!2815 = !DILocalVariable(name: "inlen", arg: 5, scope: !2807, file: !89, line: 361, type: !53)
!2816 = !DILocation(line: 364, column: 14, scope: !2807)
!2817 = !DILocation(line: 364, column: 22, scope: !2807)
!2818 = !DILocation(line: 364, column: 3, scope: !2807)
!2819 = !DILocalVariable(name: "i", scope: !2807, file: !89, line: 362, type: !55)
!2820 = !DILocation(line: 365, column: 21, scope: !2821)
!2821 = distinct !DILexicalBlock(scope: !2822, file: !89, line: 365, column: 5)
!2822 = distinct !DILexicalBlock(scope: !2823, file: !89, line: 365, column: 5)
!2823 = distinct !DILexicalBlock(scope: !2807, file: !89, line: 364, column: 28)
!2824 = !DILocation(line: 365, column: 5, scope: !2822)
!2825 = !DILocation(line: 372, column: 19, scope: !2826)
!2826 = distinct !DILexicalBlock(scope: !2827, file: !89, line: 372, column: 3)
!2827 = distinct !DILexicalBlock(scope: !2807, file: !89, line: 372, column: 3)
!2828 = !DILocation(line: 372, column: 3, scope: !2827)
!2829 = !DILocation(line: 366, column: 32, scope: !2821)
!2830 = !DILocation(line: 366, column: 29, scope: !2821)
!2831 = !DILocation(line: 366, column: 19, scope: !2821)
!2832 = !DILocation(line: 366, column: 40, scope: !2821)
!2833 = !DILocation(line: 366, column: 35, scope: !2821)
!2834 = !DILocation(line: 366, column: 11, scope: !2821)
!2835 = !DILocation(line: 366, column: 7, scope: !2821)
!2836 = !DILocation(line: 366, column: 16, scope: !2821)
!2837 = !DILocation(line: 365, column: 27, scope: !2821)
!2838 = distinct !{!2838, !2824, !2839, !152}
!2839 = !DILocation(line: 366, column: 48, scope: !2822)
!2840 = !DILocation(line: 367, column: 16, scope: !2823)
!2841 = !DILocation(line: 367, column: 11, scope: !2823)
!2842 = !DILocation(line: 368, column: 5, scope: !2823)
!2843 = distinct !{!2843, !2818, !2844, !152}
!2844 = !DILocation(line: 370, column: 3, scope: !2807)
!2845 = !DILocation(line: 373, column: 30, scope: !2826)
!2846 = !DILocation(line: 373, column: 27, scope: !2826)
!2847 = !DILocation(line: 373, column: 17, scope: !2826)
!2848 = !DILocation(line: 373, column: 38, scope: !2826)
!2849 = !DILocation(line: 373, column: 33, scope: !2826)
!2850 = !DILocation(line: 373, column: 9, scope: !2826)
!2851 = !DILocation(line: 373, column: 5, scope: !2826)
!2852 = !DILocation(line: 373, column: 14, scope: !2826)
!2853 = !DILocation(line: 372, column: 35, scope: !2826)
!2854 = distinct !{!2854, !2828, !2855, !152}
!2855 = !DILocation(line: 373, column: 46, scope: !2827)
!2856 = !DILocation(line: 372, scope: !2827)
!2857 = !DILocation(line: 375, column: 3, scope: !2807)
!2858 = distinct !DISubprogram(name: "KeccakF1600_StatePermute", scope: !89, file: !89, line: 70, type: !397, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2859 = !DILocalVariable(name: "state", arg: 1, scope: !2858, file: !89, line: 70, type: !399)
!2860 = !DILocation(line: 0, scope: !2858)
!2861 = !DILocation(line: 87, column: 9, scope: !2858)
!2862 = !DILocalVariable(name: "Aba", scope: !2858, file: !89, line: 73, type: !85)
!2863 = !DILocation(line: 88, column: 9, scope: !2858)
!2864 = !DILocalVariable(name: "Abe", scope: !2858, file: !89, line: 73, type: !85)
!2865 = !DILocation(line: 89, column: 9, scope: !2858)
!2866 = !DILocalVariable(name: "Abi", scope: !2858, file: !89, line: 73, type: !85)
!2867 = !DILocation(line: 90, column: 9, scope: !2858)
!2868 = !DILocalVariable(name: "Abo", scope: !2858, file: !89, line: 73, type: !85)
!2869 = !DILocation(line: 91, column: 9, scope: !2858)
!2870 = !DILocalVariable(name: "Abu", scope: !2858, file: !89, line: 73, type: !85)
!2871 = !DILocation(line: 92, column: 9, scope: !2858)
!2872 = !DILocalVariable(name: "Aga", scope: !2858, file: !89, line: 74, type: !85)
!2873 = !DILocation(line: 93, column: 9, scope: !2858)
!2874 = !DILocalVariable(name: "Age", scope: !2858, file: !89, line: 74, type: !85)
!2875 = !DILocation(line: 94, column: 9, scope: !2858)
!2876 = !DILocalVariable(name: "Agi", scope: !2858, file: !89, line: 74, type: !85)
!2877 = !DILocation(line: 95, column: 9, scope: !2858)
!2878 = !DILocalVariable(name: "Ago", scope: !2858, file: !89, line: 74, type: !85)
!2879 = !DILocation(line: 96, column: 9, scope: !2858)
!2880 = !DILocalVariable(name: "Agu", scope: !2858, file: !89, line: 74, type: !85)
!2881 = !DILocation(line: 97, column: 9, scope: !2858)
!2882 = !DILocalVariable(name: "Aka", scope: !2858, file: !89, line: 75, type: !85)
!2883 = !DILocation(line: 98, column: 9, scope: !2858)
!2884 = !DILocalVariable(name: "Ake", scope: !2858, file: !89, line: 75, type: !85)
!2885 = !DILocation(line: 99, column: 9, scope: !2858)
!2886 = !DILocalVariable(name: "Aki", scope: !2858, file: !89, line: 75, type: !85)
!2887 = !DILocation(line: 100, column: 9, scope: !2858)
!2888 = !DILocalVariable(name: "Ako", scope: !2858, file: !89, line: 75, type: !85)
!2889 = !DILocation(line: 101, column: 9, scope: !2858)
!2890 = !DILocalVariable(name: "Aku", scope: !2858, file: !89, line: 75, type: !85)
!2891 = !DILocation(line: 102, column: 9, scope: !2858)
!2892 = !DILocalVariable(name: "Ama", scope: !2858, file: !89, line: 76, type: !85)
!2893 = !DILocation(line: 103, column: 9, scope: !2858)
!2894 = !DILocalVariable(name: "Ame", scope: !2858, file: !89, line: 76, type: !85)
!2895 = !DILocation(line: 104, column: 9, scope: !2858)
!2896 = !DILocalVariable(name: "Ami", scope: !2858, file: !89, line: 76, type: !85)
!2897 = !DILocation(line: 105, column: 9, scope: !2858)
!2898 = !DILocalVariable(name: "Amo", scope: !2858, file: !89, line: 76, type: !85)
!2899 = !DILocation(line: 106, column: 9, scope: !2858)
!2900 = !DILocalVariable(name: "Amu", scope: !2858, file: !89, line: 76, type: !85)
!2901 = !DILocation(line: 107, column: 9, scope: !2858)
!2902 = !DILocalVariable(name: "Asa", scope: !2858, file: !89, line: 77, type: !85)
!2903 = !DILocation(line: 108, column: 9, scope: !2858)
!2904 = !DILocalVariable(name: "Ase", scope: !2858, file: !89, line: 77, type: !85)
!2905 = !DILocation(line: 109, column: 9, scope: !2858)
!2906 = !DILocalVariable(name: "Asi", scope: !2858, file: !89, line: 77, type: !85)
!2907 = !DILocation(line: 110, column: 9, scope: !2858)
!2908 = !DILocalVariable(name: "Aso", scope: !2858, file: !89, line: 77, type: !85)
!2909 = !DILocation(line: 111, column: 9, scope: !2858)
!2910 = !DILocalVariable(name: "Asu", scope: !2858, file: !89, line: 77, type: !85)
!2911 = !DILocalVariable(name: "round", scope: !2858, file: !89, line: 71, type: !65)
!2912 = !DILocation(line: 113, column: 3, scope: !2913)
!2913 = distinct !DILexicalBlock(scope: !2858, file: !89, line: 113, column: 3)
!2914 = !DILocation(line: 115, column: 15, scope: !2915)
!2915 = distinct !DILexicalBlock(scope: !2916, file: !89, line: 113, column: 48)
!2916 = distinct !DILexicalBlock(scope: !2913, file: !89, line: 113, column: 3)
!2917 = !DILocation(line: 115, column: 21, scope: !2915)
!2918 = !DILocation(line: 115, column: 27, scope: !2915)
!2919 = !DILocation(line: 115, column: 33, scope: !2915)
!2920 = !DILocalVariable(name: "BCa", scope: !2858, file: !89, line: 78, type: !85)
!2921 = !DILocation(line: 116, column: 15, scope: !2915)
!2922 = !DILocation(line: 116, column: 21, scope: !2915)
!2923 = !DILocation(line: 116, column: 27, scope: !2915)
!2924 = !DILocation(line: 116, column: 33, scope: !2915)
!2925 = !DILocalVariable(name: "BCe", scope: !2858, file: !89, line: 78, type: !85)
!2926 = !DILocation(line: 117, column: 15, scope: !2915)
!2927 = !DILocation(line: 117, column: 21, scope: !2915)
!2928 = !DILocation(line: 117, column: 27, scope: !2915)
!2929 = !DILocation(line: 117, column: 33, scope: !2915)
!2930 = !DILocalVariable(name: "BCi", scope: !2858, file: !89, line: 78, type: !85)
!2931 = !DILocation(line: 118, column: 15, scope: !2915)
!2932 = !DILocation(line: 118, column: 21, scope: !2915)
!2933 = !DILocation(line: 118, column: 27, scope: !2915)
!2934 = !DILocation(line: 118, column: 33, scope: !2915)
!2935 = !DILocalVariable(name: "BCo", scope: !2858, file: !89, line: 78, type: !85)
!2936 = !DILocation(line: 119, column: 15, scope: !2915)
!2937 = !DILocation(line: 119, column: 21, scope: !2915)
!2938 = !DILocation(line: 119, column: 27, scope: !2915)
!2939 = !DILocation(line: 119, column: 33, scope: !2915)
!2940 = !DILocalVariable(name: "BCu", scope: !2858, file: !89, line: 78, type: !85)
!2941 = !DILocation(line: 122, column: 16, scope: !2915)
!2942 = !DILocation(line: 122, column: 14, scope: !2915)
!2943 = !DILocalVariable(name: "Da", scope: !2858, file: !89, line: 79, type: !85)
!2944 = !DILocation(line: 123, column: 16, scope: !2915)
!2945 = !DILocation(line: 123, column: 14, scope: !2915)
!2946 = !DILocalVariable(name: "De", scope: !2858, file: !89, line: 79, type: !85)
!2947 = !DILocation(line: 124, column: 16, scope: !2915)
!2948 = !DILocation(line: 124, column: 14, scope: !2915)
!2949 = !DILocalVariable(name: "Di", scope: !2858, file: !89, line: 79, type: !85)
!2950 = !DILocation(line: 125, column: 16, scope: !2915)
!2951 = !DILocation(line: 125, column: 14, scope: !2915)
!2952 = !DILocalVariable(name: "Do", scope: !2858, file: !89, line: 79, type: !85)
!2953 = !DILocation(line: 126, column: 16, scope: !2915)
!2954 = !DILocation(line: 126, column: 14, scope: !2915)
!2955 = !DILocalVariable(name: "Du", scope: !2858, file: !89, line: 79, type: !85)
!2956 = !DILocation(line: 128, column: 9, scope: !2915)
!2957 = !DILocation(line: 130, column: 9, scope: !2915)
!2958 = !DILocation(line: 131, column: 11, scope: !2915)
!2959 = !DILocation(line: 132, column: 9, scope: !2915)
!2960 = !DILocation(line: 133, column: 11, scope: !2915)
!2961 = !DILocation(line: 134, column: 9, scope: !2915)
!2962 = !DILocation(line: 135, column: 11, scope: !2915)
!2963 = !DILocation(line: 136, column: 9, scope: !2915)
!2964 = !DILocation(line: 137, column: 11, scope: !2915)
!2965 = !DILocation(line: 138, column: 19, scope: !2915)
!2966 = !DILocation(line: 138, column: 25, scope: !2915)
!2967 = !DILocalVariable(name: "Eba", scope: !2858, file: !89, line: 80, type: !85)
!2968 = !DILocation(line: 139, column: 22, scope: !2915)
!2969 = !DILocation(line: 139, column: 9, scope: !2915)
!2970 = !DILocation(line: 140, column: 19, scope: !2915)
!2971 = !DILocation(line: 140, column: 25, scope: !2915)
!2972 = !DILocation(line: 140, column: 15, scope: !2915)
!2973 = !DILocalVariable(name: "Ebe", scope: !2858, file: !89, line: 80, type: !85)
!2974 = !DILocation(line: 141, column: 19, scope: !2915)
!2975 = !DILocation(line: 141, column: 25, scope: !2915)
!2976 = !DILocation(line: 141, column: 15, scope: !2915)
!2977 = !DILocalVariable(name: "Ebi", scope: !2858, file: !89, line: 80, type: !85)
!2978 = !DILocation(line: 142, column: 19, scope: !2915)
!2979 = !DILocation(line: 142, column: 25, scope: !2915)
!2980 = !DILocation(line: 142, column: 15, scope: !2915)
!2981 = !DILocalVariable(name: "Ebo", scope: !2858, file: !89, line: 80, type: !85)
!2982 = !DILocation(line: 143, column: 19, scope: !2915)
!2983 = !DILocation(line: 143, column: 25, scope: !2915)
!2984 = !DILocation(line: 143, column: 15, scope: !2915)
!2985 = !DILocalVariable(name: "Ebu", scope: !2858, file: !89, line: 80, type: !85)
!2986 = !DILocation(line: 145, column: 9, scope: !2915)
!2987 = !DILocation(line: 146, column: 11, scope: !2915)
!2988 = !DILocation(line: 147, column: 9, scope: !2915)
!2989 = !DILocation(line: 148, column: 11, scope: !2915)
!2990 = !DILocation(line: 149, column: 9, scope: !2915)
!2991 = !DILocation(line: 150, column: 11, scope: !2915)
!2992 = !DILocation(line: 151, column: 9, scope: !2915)
!2993 = !DILocation(line: 152, column: 11, scope: !2915)
!2994 = !DILocation(line: 153, column: 9, scope: !2915)
!2995 = !DILocation(line: 154, column: 11, scope: !2915)
!2996 = !DILocation(line: 155, column: 19, scope: !2915)
!2997 = !DILocation(line: 155, column: 25, scope: !2915)
!2998 = !DILocation(line: 155, column: 15, scope: !2915)
!2999 = !DILocalVariable(name: "Ega", scope: !2858, file: !89, line: 81, type: !85)
!3000 = !DILocation(line: 156, column: 19, scope: !2915)
!3001 = !DILocation(line: 156, column: 25, scope: !2915)
!3002 = !DILocation(line: 156, column: 15, scope: !2915)
!3003 = !DILocalVariable(name: "Ege", scope: !2858, file: !89, line: 81, type: !85)
!3004 = !DILocation(line: 157, column: 19, scope: !2915)
!3005 = !DILocation(line: 157, column: 25, scope: !2915)
!3006 = !DILocation(line: 157, column: 15, scope: !2915)
!3007 = !DILocalVariable(name: "Egi", scope: !2858, file: !89, line: 81, type: !85)
!3008 = !DILocation(line: 158, column: 19, scope: !2915)
!3009 = !DILocation(line: 158, column: 25, scope: !2915)
!3010 = !DILocation(line: 158, column: 15, scope: !2915)
!3011 = !DILocalVariable(name: "Ego", scope: !2858, file: !89, line: 81, type: !85)
!3012 = !DILocation(line: 159, column: 19, scope: !2915)
!3013 = !DILocation(line: 159, column: 25, scope: !2915)
!3014 = !DILocation(line: 159, column: 15, scope: !2915)
!3015 = !DILocalVariable(name: "Egu", scope: !2858, file: !89, line: 81, type: !85)
!3016 = !DILocation(line: 161, column: 9, scope: !2915)
!3017 = !DILocation(line: 162, column: 11, scope: !2915)
!3018 = !DILocation(line: 163, column: 9, scope: !2915)
!3019 = !DILocation(line: 164, column: 11, scope: !2915)
!3020 = !DILocation(line: 165, column: 9, scope: !2915)
!3021 = !DILocation(line: 166, column: 11, scope: !2915)
!3022 = !DILocation(line: 167, column: 9, scope: !2915)
!3023 = !DILocation(line: 168, column: 11, scope: !2915)
!3024 = !DILocation(line: 169, column: 9, scope: !2915)
!3025 = !DILocation(line: 170, column: 11, scope: !2915)
!3026 = !DILocation(line: 171, column: 19, scope: !2915)
!3027 = !DILocation(line: 171, column: 25, scope: !2915)
!3028 = !DILocation(line: 171, column: 15, scope: !2915)
!3029 = !DILocalVariable(name: "Eka", scope: !2858, file: !89, line: 82, type: !85)
!3030 = !DILocation(line: 172, column: 19, scope: !2915)
!3031 = !DILocation(line: 172, column: 25, scope: !2915)
!3032 = !DILocation(line: 172, column: 15, scope: !2915)
!3033 = !DILocalVariable(name: "Eke", scope: !2858, file: !89, line: 82, type: !85)
!3034 = !DILocation(line: 173, column: 19, scope: !2915)
!3035 = !DILocation(line: 173, column: 25, scope: !2915)
!3036 = !DILocation(line: 173, column: 15, scope: !2915)
!3037 = !DILocalVariable(name: "Eki", scope: !2858, file: !89, line: 82, type: !85)
!3038 = !DILocation(line: 174, column: 19, scope: !2915)
!3039 = !DILocation(line: 174, column: 25, scope: !2915)
!3040 = !DILocation(line: 174, column: 15, scope: !2915)
!3041 = !DILocalVariable(name: "Eko", scope: !2858, file: !89, line: 82, type: !85)
!3042 = !DILocation(line: 175, column: 19, scope: !2915)
!3043 = !DILocation(line: 175, column: 25, scope: !2915)
!3044 = !DILocation(line: 175, column: 15, scope: !2915)
!3045 = !DILocalVariable(name: "Eku", scope: !2858, file: !89, line: 82, type: !85)
!3046 = !DILocation(line: 177, column: 9, scope: !2915)
!3047 = !DILocation(line: 178, column: 11, scope: !2915)
!3048 = !DILocation(line: 179, column: 9, scope: !2915)
!3049 = !DILocation(line: 180, column: 11, scope: !2915)
!3050 = !DILocation(line: 181, column: 9, scope: !2915)
!3051 = !DILocation(line: 182, column: 11, scope: !2915)
!3052 = !DILocation(line: 183, column: 9, scope: !2915)
!3053 = !DILocation(line: 184, column: 11, scope: !2915)
!3054 = !DILocation(line: 185, column: 9, scope: !2915)
!3055 = !DILocation(line: 186, column: 11, scope: !2915)
!3056 = !DILocation(line: 187, column: 19, scope: !2915)
!3057 = !DILocation(line: 187, column: 25, scope: !2915)
!3058 = !DILocation(line: 187, column: 15, scope: !2915)
!3059 = !DILocalVariable(name: "Ema", scope: !2858, file: !89, line: 83, type: !85)
!3060 = !DILocation(line: 188, column: 19, scope: !2915)
!3061 = !DILocation(line: 188, column: 25, scope: !2915)
!3062 = !DILocation(line: 188, column: 15, scope: !2915)
!3063 = !DILocalVariable(name: "Eme", scope: !2858, file: !89, line: 83, type: !85)
!3064 = !DILocation(line: 189, column: 19, scope: !2915)
!3065 = !DILocation(line: 189, column: 25, scope: !2915)
!3066 = !DILocation(line: 189, column: 15, scope: !2915)
!3067 = !DILocalVariable(name: "Emi", scope: !2858, file: !89, line: 83, type: !85)
!3068 = !DILocation(line: 190, column: 19, scope: !2915)
!3069 = !DILocation(line: 190, column: 25, scope: !2915)
!3070 = !DILocation(line: 190, column: 15, scope: !2915)
!3071 = !DILocalVariable(name: "Emo", scope: !2858, file: !89, line: 83, type: !85)
!3072 = !DILocation(line: 191, column: 19, scope: !2915)
!3073 = !DILocation(line: 191, column: 25, scope: !2915)
!3074 = !DILocation(line: 191, column: 15, scope: !2915)
!3075 = !DILocalVariable(name: "Emu", scope: !2858, file: !89, line: 83, type: !85)
!3076 = !DILocation(line: 193, column: 9, scope: !2915)
!3077 = !DILocation(line: 194, column: 11, scope: !2915)
!3078 = !DILocation(line: 195, column: 9, scope: !2915)
!3079 = !DILocation(line: 196, column: 11, scope: !2915)
!3080 = !DILocation(line: 197, column: 9, scope: !2915)
!3081 = !DILocation(line: 198, column: 11, scope: !2915)
!3082 = !DILocation(line: 199, column: 9, scope: !2915)
!3083 = !DILocation(line: 200, column: 11, scope: !2915)
!3084 = !DILocation(line: 201, column: 9, scope: !2915)
!3085 = !DILocation(line: 202, column: 11, scope: !2915)
!3086 = !DILocation(line: 203, column: 19, scope: !2915)
!3087 = !DILocation(line: 203, column: 25, scope: !2915)
!3088 = !DILocation(line: 203, column: 15, scope: !2915)
!3089 = !DILocalVariable(name: "Esa", scope: !2858, file: !89, line: 84, type: !85)
!3090 = !DILocation(line: 204, column: 19, scope: !2915)
!3091 = !DILocation(line: 204, column: 25, scope: !2915)
!3092 = !DILocation(line: 204, column: 15, scope: !2915)
!3093 = !DILocalVariable(name: "Ese", scope: !2858, file: !89, line: 84, type: !85)
!3094 = !DILocation(line: 205, column: 19, scope: !2915)
!3095 = !DILocation(line: 205, column: 25, scope: !2915)
!3096 = !DILocation(line: 205, column: 15, scope: !2915)
!3097 = !DILocalVariable(name: "Esi", scope: !2858, file: !89, line: 84, type: !85)
!3098 = !DILocation(line: 206, column: 19, scope: !2915)
!3099 = !DILocation(line: 206, column: 25, scope: !2915)
!3100 = !DILocation(line: 206, column: 15, scope: !2915)
!3101 = !DILocalVariable(name: "Eso", scope: !2858, file: !89, line: 84, type: !85)
!3102 = !DILocation(line: 207, column: 19, scope: !2915)
!3103 = !DILocation(line: 207, column: 25, scope: !2915)
!3104 = !DILocation(line: 207, column: 15, scope: !2915)
!3105 = !DILocalVariable(name: "Esu", scope: !2858, file: !89, line: 84, type: !85)
!3106 = !DILocation(line: 210, column: 15, scope: !2915)
!3107 = !DILocation(line: 210, column: 21, scope: !2915)
!3108 = !DILocation(line: 210, column: 27, scope: !2915)
!3109 = !DILocation(line: 210, column: 33, scope: !2915)
!3110 = !DILocation(line: 211, column: 15, scope: !2915)
!3111 = !DILocation(line: 211, column: 21, scope: !2915)
!3112 = !DILocation(line: 211, column: 27, scope: !2915)
!3113 = !DILocation(line: 211, column: 33, scope: !2915)
!3114 = !DILocation(line: 212, column: 15, scope: !2915)
!3115 = !DILocation(line: 212, column: 21, scope: !2915)
!3116 = !DILocation(line: 212, column: 27, scope: !2915)
!3117 = !DILocation(line: 212, column: 33, scope: !2915)
!3118 = !DILocation(line: 213, column: 15, scope: !2915)
!3119 = !DILocation(line: 213, column: 21, scope: !2915)
!3120 = !DILocation(line: 213, column: 27, scope: !2915)
!3121 = !DILocation(line: 213, column: 33, scope: !2915)
!3122 = !DILocation(line: 214, column: 15, scope: !2915)
!3123 = !DILocation(line: 214, column: 21, scope: !2915)
!3124 = !DILocation(line: 214, column: 27, scope: !2915)
!3125 = !DILocation(line: 214, column: 33, scope: !2915)
!3126 = !DILocation(line: 217, column: 16, scope: !2915)
!3127 = !DILocation(line: 217, column: 14, scope: !2915)
!3128 = !DILocation(line: 218, column: 16, scope: !2915)
!3129 = !DILocation(line: 218, column: 14, scope: !2915)
!3130 = !DILocation(line: 219, column: 16, scope: !2915)
!3131 = !DILocation(line: 219, column: 14, scope: !2915)
!3132 = !DILocation(line: 220, column: 16, scope: !2915)
!3133 = !DILocation(line: 220, column: 14, scope: !2915)
!3134 = !DILocation(line: 221, column: 16, scope: !2915)
!3135 = !DILocation(line: 221, column: 14, scope: !2915)
!3136 = !DILocation(line: 223, column: 9, scope: !2915)
!3137 = !DILocation(line: 225, column: 9, scope: !2915)
!3138 = !DILocation(line: 226, column: 11, scope: !2915)
!3139 = !DILocation(line: 227, column: 9, scope: !2915)
!3140 = !DILocation(line: 228, column: 11, scope: !2915)
!3141 = !DILocation(line: 229, column: 9, scope: !2915)
!3142 = !DILocation(line: 230, column: 11, scope: !2915)
!3143 = !DILocation(line: 231, column: 9, scope: !2915)
!3144 = !DILocation(line: 232, column: 11, scope: !2915)
!3145 = !DILocation(line: 233, column: 19, scope: !2915)
!3146 = !DILocation(line: 233, column: 25, scope: !2915)
!3147 = !DILocation(line: 234, column: 51, scope: !2915)
!3148 = !DILocation(line: 234, column: 22, scope: !2915)
!3149 = !DILocation(line: 234, column: 9, scope: !2915)
!3150 = !DILocation(line: 235, column: 19, scope: !2915)
!3151 = !DILocation(line: 235, column: 25, scope: !2915)
!3152 = !DILocation(line: 235, column: 15, scope: !2915)
!3153 = !DILocation(line: 236, column: 19, scope: !2915)
!3154 = !DILocation(line: 236, column: 25, scope: !2915)
!3155 = !DILocation(line: 236, column: 15, scope: !2915)
!3156 = !DILocation(line: 237, column: 19, scope: !2915)
!3157 = !DILocation(line: 237, column: 25, scope: !2915)
!3158 = !DILocation(line: 237, column: 15, scope: !2915)
!3159 = !DILocation(line: 238, column: 19, scope: !2915)
!3160 = !DILocation(line: 238, column: 25, scope: !2915)
!3161 = !DILocation(line: 238, column: 15, scope: !2915)
!3162 = !DILocation(line: 240, column: 9, scope: !2915)
!3163 = !DILocation(line: 241, column: 11, scope: !2915)
!3164 = !DILocation(line: 242, column: 9, scope: !2915)
!3165 = !DILocation(line: 243, column: 11, scope: !2915)
!3166 = !DILocation(line: 244, column: 9, scope: !2915)
!3167 = !DILocation(line: 245, column: 11, scope: !2915)
!3168 = !DILocation(line: 246, column: 9, scope: !2915)
!3169 = !DILocation(line: 247, column: 11, scope: !2915)
!3170 = !DILocation(line: 248, column: 9, scope: !2915)
!3171 = !DILocation(line: 249, column: 11, scope: !2915)
!3172 = !DILocation(line: 250, column: 19, scope: !2915)
!3173 = !DILocation(line: 250, column: 25, scope: !2915)
!3174 = !DILocation(line: 250, column: 15, scope: !2915)
!3175 = !DILocation(line: 251, column: 19, scope: !2915)
!3176 = !DILocation(line: 251, column: 25, scope: !2915)
!3177 = !DILocation(line: 251, column: 15, scope: !2915)
!3178 = !DILocation(line: 252, column: 19, scope: !2915)
!3179 = !DILocation(line: 252, column: 25, scope: !2915)
!3180 = !DILocation(line: 252, column: 15, scope: !2915)
!3181 = !DILocation(line: 253, column: 19, scope: !2915)
!3182 = !DILocation(line: 253, column: 25, scope: !2915)
!3183 = !DILocation(line: 253, column: 15, scope: !2915)
!3184 = !DILocation(line: 254, column: 19, scope: !2915)
!3185 = !DILocation(line: 254, column: 25, scope: !2915)
!3186 = !DILocation(line: 254, column: 15, scope: !2915)
!3187 = !DILocation(line: 256, column: 9, scope: !2915)
!3188 = !DILocation(line: 257, column: 11, scope: !2915)
!3189 = !DILocation(line: 258, column: 9, scope: !2915)
!3190 = !DILocation(line: 259, column: 11, scope: !2915)
!3191 = !DILocation(line: 260, column: 9, scope: !2915)
!3192 = !DILocation(line: 261, column: 11, scope: !2915)
!3193 = !DILocation(line: 262, column: 9, scope: !2915)
!3194 = !DILocation(line: 263, column: 11, scope: !2915)
!3195 = !DILocation(line: 264, column: 9, scope: !2915)
!3196 = !DILocation(line: 265, column: 11, scope: !2915)
!3197 = !DILocation(line: 266, column: 19, scope: !2915)
!3198 = !DILocation(line: 266, column: 25, scope: !2915)
!3199 = !DILocation(line: 266, column: 15, scope: !2915)
!3200 = !DILocation(line: 267, column: 19, scope: !2915)
!3201 = !DILocation(line: 267, column: 25, scope: !2915)
!3202 = !DILocation(line: 267, column: 15, scope: !2915)
!3203 = !DILocation(line: 268, column: 19, scope: !2915)
!3204 = !DILocation(line: 268, column: 25, scope: !2915)
!3205 = !DILocation(line: 268, column: 15, scope: !2915)
!3206 = !DILocation(line: 269, column: 19, scope: !2915)
!3207 = !DILocation(line: 269, column: 25, scope: !2915)
!3208 = !DILocation(line: 269, column: 15, scope: !2915)
!3209 = !DILocation(line: 270, column: 19, scope: !2915)
!3210 = !DILocation(line: 270, column: 25, scope: !2915)
!3211 = !DILocation(line: 270, column: 15, scope: !2915)
!3212 = !DILocation(line: 272, column: 9, scope: !2915)
!3213 = !DILocation(line: 273, column: 11, scope: !2915)
!3214 = !DILocation(line: 274, column: 9, scope: !2915)
!3215 = !DILocation(line: 275, column: 11, scope: !2915)
!3216 = !DILocation(line: 276, column: 9, scope: !2915)
!3217 = !DILocation(line: 277, column: 11, scope: !2915)
!3218 = !DILocation(line: 278, column: 9, scope: !2915)
!3219 = !DILocation(line: 279, column: 11, scope: !2915)
!3220 = !DILocation(line: 280, column: 9, scope: !2915)
!3221 = !DILocation(line: 281, column: 11, scope: !2915)
!3222 = !DILocation(line: 282, column: 19, scope: !2915)
!3223 = !DILocation(line: 282, column: 25, scope: !2915)
!3224 = !DILocation(line: 282, column: 15, scope: !2915)
!3225 = !DILocation(line: 283, column: 19, scope: !2915)
!3226 = !DILocation(line: 283, column: 25, scope: !2915)
!3227 = !DILocation(line: 283, column: 15, scope: !2915)
!3228 = !DILocation(line: 284, column: 19, scope: !2915)
!3229 = !DILocation(line: 284, column: 25, scope: !2915)
!3230 = !DILocation(line: 284, column: 15, scope: !2915)
!3231 = !DILocation(line: 285, column: 19, scope: !2915)
!3232 = !DILocation(line: 285, column: 25, scope: !2915)
!3233 = !DILocation(line: 285, column: 15, scope: !2915)
!3234 = !DILocation(line: 286, column: 19, scope: !2915)
!3235 = !DILocation(line: 286, column: 25, scope: !2915)
!3236 = !DILocation(line: 286, column: 15, scope: !2915)
!3237 = !DILocation(line: 288, column: 9, scope: !2915)
!3238 = !DILocation(line: 289, column: 11, scope: !2915)
!3239 = !DILocation(line: 290, column: 9, scope: !2915)
!3240 = !DILocation(line: 291, column: 11, scope: !2915)
!3241 = !DILocation(line: 292, column: 9, scope: !2915)
!3242 = !DILocation(line: 293, column: 11, scope: !2915)
!3243 = !DILocation(line: 294, column: 9, scope: !2915)
!3244 = !DILocation(line: 295, column: 11, scope: !2915)
!3245 = !DILocation(line: 296, column: 9, scope: !2915)
!3246 = !DILocation(line: 297, column: 11, scope: !2915)
!3247 = !DILocation(line: 298, column: 19, scope: !2915)
!3248 = !DILocation(line: 298, column: 25, scope: !2915)
!3249 = !DILocation(line: 298, column: 15, scope: !2915)
!3250 = !DILocation(line: 299, column: 19, scope: !2915)
!3251 = !DILocation(line: 299, column: 25, scope: !2915)
!3252 = !DILocation(line: 299, column: 15, scope: !2915)
!3253 = !DILocation(line: 300, column: 19, scope: !2915)
!3254 = !DILocation(line: 300, column: 25, scope: !2915)
!3255 = !DILocation(line: 300, column: 15, scope: !2915)
!3256 = !DILocation(line: 301, column: 19, scope: !2915)
!3257 = !DILocation(line: 301, column: 25, scope: !2915)
!3258 = !DILocation(line: 301, column: 15, scope: !2915)
!3259 = !DILocation(line: 302, column: 19, scope: !2915)
!3260 = !DILocation(line: 302, column: 25, scope: !2915)
!3261 = !DILocation(line: 302, column: 15, scope: !2915)
!3262 = !DILocation(line: 113, column: 42, scope: !2916)
!3263 = !DILocation(line: 113, column: 25, scope: !2916)
!3264 = distinct !{!3264, !2912, !3265, !152}
!3265 = !DILocation(line: 303, column: 3, scope: !2913)
!3266 = !DILocation(line: 306, column: 12, scope: !2858)
!3267 = !DILocation(line: 307, column: 12, scope: !2858)
!3268 = !DILocation(line: 308, column: 12, scope: !2858)
!3269 = !DILocation(line: 309, column: 12, scope: !2858)
!3270 = !DILocation(line: 310, column: 12, scope: !2858)
!3271 = !DILocation(line: 311, column: 12, scope: !2858)
!3272 = !DILocation(line: 312, column: 12, scope: !2858)
!3273 = !DILocation(line: 313, column: 12, scope: !2858)
!3274 = !DILocation(line: 314, column: 12, scope: !2858)
!3275 = !DILocation(line: 315, column: 12, scope: !2858)
!3276 = !DILocation(line: 316, column: 13, scope: !2858)
!3277 = !DILocation(line: 317, column: 13, scope: !2858)
!3278 = !DILocation(line: 318, column: 13, scope: !2858)
!3279 = !DILocation(line: 319, column: 13, scope: !2858)
!3280 = !DILocation(line: 320, column: 13, scope: !2858)
!3281 = !DILocation(line: 321, column: 13, scope: !2858)
!3282 = !DILocation(line: 322, column: 13, scope: !2858)
!3283 = !DILocation(line: 323, column: 13, scope: !2858)
!3284 = !DILocation(line: 324, column: 13, scope: !2858)
!3285 = !DILocation(line: 325, column: 13, scope: !2858)
!3286 = !DILocation(line: 326, column: 13, scope: !2858)
!3287 = !DILocation(line: 327, column: 13, scope: !2858)
!3288 = !DILocation(line: 328, column: 13, scope: !2858)
!3289 = !DILocation(line: 329, column: 13, scope: !2858)
!3290 = !DILocation(line: 330, column: 13, scope: !2858)
!3291 = !DILocation(line: 331, column: 1, scope: !2858)
!3292 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_finalize", scope: !89, file: !89, line: 526, type: !390, scopeLine: 526, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3293 = !DILocalVariable(name: "state", arg: 1, scope: !3292, file: !89, line: 526, type: !392)
!3294 = !DILocation(line: 0, scope: !3292)
!3295 = !DILocation(line: 527, column: 41, scope: !3292)
!3296 = !DILocation(line: 527, column: 27, scope: !3292)
!3297 = !DILocation(line: 0, scope: !436, inlinedAt: !3298)
!3298 = distinct !DILocation(line: 527, column: 3, scope: !3292)
!3299 = !DILocation(line: 390, column: 34, scope: !436, inlinedAt: !3298)
!3300 = !DILocation(line: 390, column: 29, scope: !436, inlinedAt: !3298)
!3301 = !DILocation(line: 390, column: 9, scope: !436, inlinedAt: !3298)
!3302 = !DILocation(line: 390, column: 3, scope: !436, inlinedAt: !3298)
!3303 = !DILocation(line: 390, column: 14, scope: !436, inlinedAt: !3298)
!3304 = !DILocation(line: 391, column: 3, scope: !436, inlinedAt: !3298)
!3305 = !DILocation(line: 391, column: 16, scope: !436, inlinedAt: !3298)
!3306 = !DILocation(line: 529, column: 29, scope: !3292)
!3307 = !DILocation(line: 530, column: 1, scope: !3292)
!3308 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_squeeze", scope: !89, file: !89, line: 543, type: !453, scopeLine: 543, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3309 = !DILocalVariable(name: "out", arg: 1, scope: !3308, file: !89, line: 543, type: !47)
!3310 = !DILocation(line: 0, scope: !3308)
!3311 = !DILocalVariable(name: "outlen", arg: 2, scope: !3308, file: !89, line: 543, type: !53)
!3312 = !DILocalVariable(name: "state", arg: 3, scope: !3308, file: !89, line: 543, type: !392)
!3313 = !DILocation(line: 546, column: 36, scope: !3308)
!3314 = !DILocation(line: 546, column: 22, scope: !3308)
!3315 = !DILocation(line: 545, column: 7, scope: !3308)
!3316 = !DILocalVariable(name: "pos", scope: !3308, file: !89, line: 544, type: !55)
!3317 = !DILocation(line: 547, column: 31, scope: !3308)
!3318 = !DILocation(line: 547, column: 29, scope: !3308)
!3319 = !DILocation(line: 548, column: 1, scope: !3308)
!3320 = distinct !DISubprogram(name: "keccak_squeeze", scope: !89, file: !89, line: 410, type: !3321, scopeLine: 411, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3321 = !DISubroutineType(types: !3322)
!3322 = !{!55, !47, !53, !399, !55, !55}
!3323 = !DILocalVariable(name: "out", arg: 1, scope: !3320, file: !89, line: 410, type: !47)
!3324 = !DILocation(line: 0, scope: !3320)
!3325 = !DILocalVariable(name: "outlen", arg: 2, scope: !3320, file: !89, line: 410, type: !53)
!3326 = !DILocalVariable(name: "s", arg: 3, scope: !3320, file: !89, line: 410, type: !399)
!3327 = !DILocalVariable(name: "pos", arg: 4, scope: !3320, file: !89, line: 411, type: !55)
!3328 = !DILocalVariable(name: "r", arg: 5, scope: !3320, file: !89, line: 411, type: !55)
!3329 = !DILocation(line: 414, column: 3, scope: !3320)
!3330 = !DILocation(line: 415, column: 13, scope: !3331)
!3331 = distinct !DILexicalBlock(scope: !3332, file: !89, line: 415, column: 9)
!3332 = distinct !DILexicalBlock(scope: !3320, file: !89, line: 414, column: 18)
!3333 = !DILocation(line: 416, column: 7, scope: !3334)
!3334 = distinct !DILexicalBlock(scope: !3331, file: !89, line: 415, column: 19)
!3335 = !DILocation(line: 418, column: 5, scope: !3334)
!3336 = !DILocalVariable(name: "i", scope: !3320, file: !89, line: 412, type: !55)
!3337 = !DILocation(line: 419, column: 10, scope: !3338)
!3338 = distinct !DILexicalBlock(scope: !3332, file: !89, line: 419, column: 5)
!3339 = !DILocation(line: 419, column: 25, scope: !3340)
!3340 = distinct !DILexicalBlock(scope: !3338, file: !89, line: 419, column: 5)
!3341 = !DILocation(line: 420, column: 20, scope: !3340)
!3342 = !DILocation(line: 420, column: 16, scope: !3340)
!3343 = !DILocation(line: 420, column: 30, scope: !3340)
!3344 = !DILocation(line: 420, column: 25, scope: !3340)
!3345 = !DILocation(line: 420, column: 11, scope: !3340)
!3346 = !DILocation(line: 420, column: 14, scope: !3340)
!3347 = !DILocation(line: 419, column: 47, scope: !3340)
!3348 = distinct !{!3348, !3349, !3350, !152}
!3349 = !DILocation(line: 419, column: 5, scope: !3338)
!3350 = !DILocation(line: 420, column: 38, scope: !3338)
!3351 = !DILocation(line: 419, scope: !3338)
!3352 = !DILocation(line: 421, column: 12, scope: !3332)
!3353 = distinct !{!3353, !3329, !3354, !152}
!3354 = !DILocation(line: 423, column: 3, scope: !3320)
!3355 = !DILocation(line: 425, column: 3, scope: !3320)
!3356 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_absorb_once", scope: !89, file: !89, line: 561, type: !411, scopeLine: 562, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3357 = !DILocalVariable(name: "state", arg: 1, scope: !3356, file: !89, line: 561, type: !392)
!3358 = !DILocation(line: 0, scope: !3356)
!3359 = !DILocalVariable(name: "in", arg: 2, scope: !3356, file: !89, line: 561, type: !311)
!3360 = !DILocalVariable(name: "inlen", arg: 3, scope: !3356, file: !89, line: 562, type: !53)
!3361 = !DILocation(line: 563, column: 3, scope: !3356)
!3362 = !DILocation(line: 564, column: 3, scope: !3356)
!3363 = !DILocation(line: 564, column: 29, scope: !3356)
!3364 = !DILocation(line: 565, column: 1, scope: !3356)
!3365 = distinct !DISubprogram(name: "keccak_absorb_once", scope: !89, file: !89, line: 441, type: !3366, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3366 = !DISubroutineType(types: !3367)
!3367 = !{null, !399, !55, !311, !53, !48}
!3368 = !DILocalVariable(name: "s", arg: 1, scope: !3365, file: !89, line: 441, type: !399)
!3369 = !DILocation(line: 0, scope: !3365)
!3370 = !DILocalVariable(name: "r", arg: 2, scope: !3365, file: !89, line: 441, type: !55)
!3371 = !DILocalVariable(name: "in", arg: 3, scope: !3365, file: !89, line: 442, type: !311)
!3372 = !DILocalVariable(name: "inlen", arg: 4, scope: !3365, file: !89, line: 442, type: !53)
!3373 = !DILocalVariable(name: "p", arg: 5, scope: !3365, file: !89, line: 442, type: !48)
!3374 = !DILocalVariable(name: "i", scope: !3365, file: !89, line: 443, type: !55)
!3375 = !DILocation(line: 446, column: 10, scope: !3376)
!3376 = distinct !DILexicalBlock(scope: !3377, file: !89, line: 445, column: 3)
!3377 = distinct !DILexicalBlock(scope: !3365, file: !89, line: 445, column: 3)
!3378 = !DILocation(line: 446, column: 5, scope: !3376)
!3379 = !DILocation(line: 448, column: 16, scope: !3365)
!3380 = !DILocation(line: 448, column: 3, scope: !3365)
!3381 = !DILocation(line: 449, column: 5, scope: !3382)
!3382 = distinct !DILexicalBlock(scope: !3383, file: !89, line: 449, column: 5)
!3383 = distinct !DILexicalBlock(scope: !3365, file: !89, line: 448, column: 22)
!3384 = !DILocation(line: 456, column: 17, scope: !3385)
!3385 = distinct !DILexicalBlock(scope: !3386, file: !89, line: 456, column: 3)
!3386 = distinct !DILexicalBlock(scope: !3365, file: !89, line: 456, column: 3)
!3387 = !DILocation(line: 456, column: 3, scope: !3386)
!3388 = !DILocation(line: 450, column: 29, scope: !3389)
!3389 = distinct !DILexicalBlock(scope: !3382, file: !89, line: 449, column: 5)
!3390 = !DILocation(line: 450, column: 25, scope: !3389)
!3391 = !DILocalVariable(name: "x", arg: 1, scope: !3392, file: !89, line: 22, type: !311)
!3392 = distinct !DISubprogram(name: "load64", scope: !89, file: !89, line: 22, type: !3393, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3393 = !DISubroutineType(types: !3394)
!3394 = !{!85, !311}
!3395 = !DILocation(line: 0, scope: !3392, inlinedAt: !3396)
!3396 = distinct !DILocation(line: 450, column: 15, scope: !3389)
!3397 = !DILocalVariable(name: "r", scope: !3392, file: !89, line: 24, type: !85)
!3398 = !DILocalVariable(name: "i", scope: !3392, file: !89, line: 23, type: !55)
!3399 = !DILocation(line: 27, column: 20, scope: !3400, inlinedAt: !3396)
!3400 = distinct !DILexicalBlock(scope: !3401, file: !89, line: 26, column: 3)
!3401 = distinct !DILexicalBlock(scope: !3392, file: !89, line: 26, column: 3)
!3402 = !DILocation(line: 27, column: 10, scope: !3400, inlinedAt: !3396)
!3403 = !DILocation(line: 27, column: 25, scope: !3400, inlinedAt: !3396)
!3404 = !DILocation(line: 27, column: 7, scope: !3400, inlinedAt: !3396)
!3405 = !DILocation(line: 450, column: 7, scope: !3389)
!3406 = !DILocation(line: 450, column: 12, scope: !3389)
!3407 = !DILocation(line: 449, column: 29, scope: !3389)
!3408 = !DILocation(line: 449, column: 19, scope: !3389)
!3409 = distinct !{!3409, !3381, !3410, !152}
!3410 = !DILocation(line: 450, column: 32, scope: !3382)
!3411 = !DILocation(line: 451, column: 8, scope: !3383)
!3412 = !DILocation(line: 452, column: 11, scope: !3383)
!3413 = !DILocation(line: 453, column: 5, scope: !3383)
!3414 = distinct !{!3414, !3380, !3415, !152}
!3415 = !DILocation(line: 454, column: 3, scope: !3365)
!3416 = !DILocation(line: 457, column: 27, scope: !3385)
!3417 = !DILocation(line: 457, column: 17, scope: !3385)
!3418 = !DILocation(line: 457, column: 38, scope: !3385)
!3419 = !DILocation(line: 457, column: 33, scope: !3385)
!3420 = !DILocation(line: 457, column: 9, scope: !3385)
!3421 = !DILocation(line: 457, column: 5, scope: !3385)
!3422 = !DILocation(line: 457, column: 14, scope: !3385)
!3423 = !DILocation(line: 456, column: 27, scope: !3385)
!3424 = distinct !{!3424, !3387, !3425, !152}
!3425 = !DILocation(line: 457, column: 46, scope: !3386)
!3426 = !DILocation(line: 459, column: 15, scope: !3365)
!3427 = !DILocation(line: 459, column: 32, scope: !3365)
!3428 = !DILocation(line: 459, column: 27, scope: !3365)
!3429 = !DILocation(line: 459, column: 7, scope: !3365)
!3430 = !DILocation(line: 459, column: 3, scope: !3365)
!3431 = !DILocation(line: 459, column: 12, scope: !3365)
!3432 = !DILocation(line: 460, column: 8, scope: !3365)
!3433 = !DILocation(line: 460, column: 13, scope: !3365)
!3434 = !DILocation(line: 460, column: 3, scope: !3365)
!3435 = !DILocation(line: 460, column: 18, scope: !3365)
!3436 = !DILocation(line: 461, column: 1, scope: !3365)
!3437 = !DILocation(line: 0, scope: !1735)
!3438 = !DILocation(line: 581, column: 3, scope: !1735)
!3439 = !DILocation(line: 582, column: 1, scope: !1735)
!3440 = distinct !DISubprogram(name: "keccak_squeezeblocks", scope: !89, file: !89, line: 477, type: !3441, scopeLine: 478, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3441 = !DISubroutineType(types: !3442)
!3442 = !{null, !47, !53, !399, !55}
!3443 = !DILocalVariable(name: "out", arg: 1, scope: !3440, file: !89, line: 477, type: !47)
!3444 = !DILocation(line: 0, scope: !3440)
!3445 = !DILocalVariable(name: "nblocks", arg: 2, scope: !3440, file: !89, line: 477, type: !53)
!3446 = !DILocalVariable(name: "s", arg: 3, scope: !3440, file: !89, line: 477, type: !399)
!3447 = !DILocalVariable(name: "r", arg: 4, scope: !3440, file: !89, line: 478, type: !55)
!3448 = !DILocation(line: 481, column: 3, scope: !3440)
!3449 = !DILocation(line: 482, column: 5, scope: !3450)
!3450 = distinct !DILexicalBlock(scope: !3440, file: !89, line: 481, column: 19)
!3451 = !DILocalVariable(name: "i", scope: !3440, file: !89, line: 479, type: !55)
!3452 = !DILocation(line: 483, column: 5, scope: !3453)
!3453 = distinct !DILexicalBlock(scope: !3450, file: !89, line: 483, column: 5)
!3454 = !DILocation(line: 484, column: 23, scope: !3455)
!3455 = distinct !DILexicalBlock(scope: !3453, file: !89, line: 483, column: 5)
!3456 = !DILocation(line: 484, column: 19, scope: !3455)
!3457 = !DILocation(line: 484, column: 28, scope: !3455)
!3458 = !DILocation(line: 484, column: 7, scope: !3455)
!3459 = !DILocation(line: 483, column: 29, scope: !3455)
!3460 = !DILocation(line: 483, column: 19, scope: !3455)
!3461 = distinct !{!3461, !3452, !3462, !152}
!3462 = !DILocation(line: 484, column: 32, scope: !3453)
!3463 = !DILocation(line: 485, column: 9, scope: !3450)
!3464 = !DILocation(line: 486, column: 13, scope: !3450)
!3465 = distinct !{!3465, !3448, !3466, !152}
!3466 = !DILocation(line: 487, column: 3, scope: !3440)
!3467 = !DILocation(line: 488, column: 1, scope: !3440)
!3468 = distinct !DISubprogram(name: "store64", scope: !89, file: !89, line: 41, type: !3469, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3469 = !DISubroutineType(types: !3470)
!3470 = !{null, !47, !85}
!3471 = !DILocalVariable(name: "x", arg: 1, scope: !3468, file: !89, line: 41, type: !47)
!3472 = !DILocation(line: 0, scope: !3468)
!3473 = !DILocalVariable(name: "u", arg: 2, scope: !3468, file: !89, line: 41, type: !85)
!3474 = !DILocalVariable(name: "i", scope: !3468, file: !89, line: 42, type: !55)
!3475 = !DILocation(line: 45, column: 12, scope: !3476)
!3476 = distinct !DILexicalBlock(scope: !3477, file: !89, line: 44, column: 3)
!3477 = distinct !DILexicalBlock(scope: !3468, file: !89, line: 44, column: 3)
!3478 = !DILocation(line: 45, column: 10, scope: !3476)
!3479 = !DILocation(line: 45, column: 14, scope: !3476)
!3480 = !DILocation(line: 45, column: 5, scope: !3476)
!3481 = !DILocation(line: 46, column: 1, scope: !3468)
!3482 = !DILocation(line: 0, scope: !389)
!3483 = !DILocation(line: 592, column: 3, scope: !389)
!3484 = !DILocation(line: 593, column: 3, scope: !389)
!3485 = !DILocation(line: 593, column: 29, scope: !389)
!3486 = !DILocation(line: 594, column: 1, scope: !389)
!3487 = !DILocation(line: 0, scope: !410)
!3488 = !DILocation(line: 608, column: 43, scope: !410)
!3489 = !DILocation(line: 608, column: 29, scope: !410)
!3490 = !DILocation(line: 608, column: 7, scope: !410)
!3491 = !DILocation(line: 610, column: 31, scope: !410)
!3492 = !DILocation(line: 610, column: 29, scope: !410)
!3493 = !DILocation(line: 611, column: 1, scope: !410)
!3494 = !DILocation(line: 0, scope: !432)
!3495 = !DILocation(line: 621, column: 41, scope: !432)
!3496 = !DILocation(line: 621, column: 27, scope: !432)
!3497 = !DILocation(line: 0, scope: !436, inlinedAt: !3498)
!3498 = distinct !DILocation(line: 621, column: 3, scope: !432)
!3499 = !DILocation(line: 390, column: 34, scope: !436, inlinedAt: !3498)
!3500 = !DILocation(line: 390, column: 29, scope: !436, inlinedAt: !3498)
!3501 = !DILocation(line: 390, column: 9, scope: !436, inlinedAt: !3498)
!3502 = !DILocation(line: 390, column: 3, scope: !436, inlinedAt: !3498)
!3503 = !DILocation(line: 390, column: 14, scope: !436, inlinedAt: !3498)
!3504 = !DILocation(line: 391, column: 3, scope: !436, inlinedAt: !3498)
!3505 = !DILocation(line: 391, column: 16, scope: !436, inlinedAt: !3498)
!3506 = !DILocation(line: 623, column: 29, scope: !432)
!3507 = !DILocation(line: 624, column: 1, scope: !432)
!3508 = !DILocation(line: 0, scope: !452)
!3509 = !DILocation(line: 640, column: 36, scope: !452)
!3510 = !DILocation(line: 640, column: 22, scope: !452)
!3511 = !DILocation(line: 639, column: 7, scope: !452)
!3512 = !DILocation(line: 641, column: 31, scope: !452)
!3513 = !DILocation(line: 641, column: 29, scope: !452)
!3514 = !DILocation(line: 642, column: 1, scope: !452)
!3515 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_absorb_once", scope: !89, file: !89, line: 655, type: !411, scopeLine: 656, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3516 = !DILocalVariable(name: "state", arg: 1, scope: !3515, file: !89, line: 655, type: !392)
!3517 = !DILocation(line: 0, scope: !3515)
!3518 = !DILocalVariable(name: "in", arg: 2, scope: !3515, file: !89, line: 655, type: !311)
!3519 = !DILocalVariable(name: "inlen", arg: 3, scope: !3515, file: !89, line: 656, type: !53)
!3520 = !DILocation(line: 657, column: 3, scope: !3515)
!3521 = !DILocation(line: 658, column: 3, scope: !3515)
!3522 = !DILocation(line: 658, column: 29, scope: !3515)
!3523 = !DILocation(line: 659, column: 1, scope: !3515)
!3524 = !DILocation(line: 0, scope: !1820)
!3525 = !DILocation(line: 675, column: 3, scope: !1820)
!3526 = !DILocation(line: 676, column: 1, scope: !1820)
!3527 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128", scope: !89, file: !89, line: 688, type: !3528, scopeLine: 688, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3528 = !DISubroutineType(types: !3529)
!3529 = !{null, !47, !53, !311, !53}
!3530 = !DILocalVariable(name: "out", arg: 1, scope: !3527, file: !89, line: 688, type: !47)
!3531 = !DILocation(line: 0, scope: !3527)
!3532 = !DILocalVariable(name: "outlen", arg: 2, scope: !3527, file: !89, line: 688, type: !53)
!3533 = !DILocalVariable(name: "in", arg: 3, scope: !3527, file: !89, line: 688, type: !311)
!3534 = !DILocalVariable(name: "inlen", arg: 4, scope: !3527, file: !89, line: 688, type: !53)
!3535 = !DILocalVariable(name: "state", scope: !3527, file: !89, line: 690, type: !372)
!3536 = !DILocation(line: 690, column: 16, scope: !3527)
!3537 = !DILocation(line: 0, scope: !3356, inlinedAt: !3538)
!3538 = distinct !DILocation(line: 692, column: 3, scope: !3527)
!3539 = !DILocation(line: 563, column: 3, scope: !3356, inlinedAt: !3538)
!3540 = !DILocation(line: 564, column: 3, scope: !3356, inlinedAt: !3538)
!3541 = !DILocation(line: 564, column: 29, scope: !3356, inlinedAt: !3538)
!3542 = !DILocation(line: 693, column: 20, scope: !3527)
!3543 = !DILocalVariable(name: "nblocks", scope: !3527, file: !89, line: 689, type: !53)
!3544 = !DILocation(line: 0, scope: !1735, inlinedAt: !3545)
!3545 = distinct !DILocation(line: 694, column: 3, scope: !3527)
!3546 = !DILocation(line: 581, column: 3, scope: !1735, inlinedAt: !3545)
!3547 = !DILocation(line: 695, column: 21, scope: !3527)
!3548 = !DILocation(line: 695, column: 10, scope: !3527)
!3549 = !DILocation(line: 696, column: 7, scope: !3527)
!3550 = !DILocation(line: 0, scope: !3308, inlinedAt: !3551)
!3551 = distinct !DILocation(line: 697, column: 3, scope: !3527)
!3552 = !DILocation(line: 546, column: 36, scope: !3308, inlinedAt: !3551)
!3553 = !DILocation(line: 546, column: 22, scope: !3308, inlinedAt: !3551)
!3554 = !DILocation(line: 545, column: 7, scope: !3308, inlinedAt: !3551)
!3555 = !DILocation(line: 698, column: 1, scope: !3527)
!3556 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256", scope: !89, file: !89, line: 710, type: !3528, scopeLine: 710, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3557 = !DILocalVariable(name: "out", arg: 1, scope: !3556, file: !89, line: 710, type: !47)
!3558 = !DILocation(line: 0, scope: !3556)
!3559 = !DILocalVariable(name: "outlen", arg: 2, scope: !3556, file: !89, line: 710, type: !53)
!3560 = !DILocalVariable(name: "in", arg: 3, scope: !3556, file: !89, line: 710, type: !311)
!3561 = !DILocalVariable(name: "inlen", arg: 4, scope: !3556, file: !89, line: 710, type: !53)
!3562 = !DILocalVariable(name: "state", scope: !3556, file: !89, line: 712, type: !372)
!3563 = !DILocation(line: 712, column: 16, scope: !3556)
!3564 = !DILocation(line: 0, scope: !3515, inlinedAt: !3565)
!3565 = distinct !DILocation(line: 714, column: 3, scope: !3556)
!3566 = !DILocation(line: 657, column: 3, scope: !3515, inlinedAt: !3565)
!3567 = !DILocation(line: 658, column: 3, scope: !3515, inlinedAt: !3565)
!3568 = !DILocation(line: 658, column: 29, scope: !3515, inlinedAt: !3565)
!3569 = !DILocation(line: 715, column: 20, scope: !3556)
!3570 = !DILocalVariable(name: "nblocks", scope: !3556, file: !89, line: 711, type: !53)
!3571 = !DILocation(line: 0, scope: !1820, inlinedAt: !3572)
!3572 = distinct !DILocation(line: 716, column: 3, scope: !3556)
!3573 = !DILocation(line: 675, column: 3, scope: !1820, inlinedAt: !3572)
!3574 = !DILocation(line: 717, column: 21, scope: !3556)
!3575 = !DILocation(line: 717, column: 10, scope: !3556)
!3576 = !DILocation(line: 718, column: 7, scope: !3556)
!3577 = !DILocation(line: 0, scope: !452, inlinedAt: !3578)
!3578 = distinct !DILocation(line: 719, column: 3, scope: !3556)
!3579 = !DILocation(line: 640, column: 36, scope: !452, inlinedAt: !3578)
!3580 = !DILocation(line: 640, column: 22, scope: !452, inlinedAt: !3578)
!3581 = !DILocation(line: 639, column: 7, scope: !452, inlinedAt: !3578)
!3582 = !DILocation(line: 720, column: 1, scope: !3556)
!3583 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_sha3_256", scope: !89, file: !89, line: 731, type: !3584, scopeLine: 731, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3584 = !DISubroutineType(types: !3585)
!3585 = !{null, !47, !311, !53}
!3586 = !DILocalVariable(name: "h", arg: 1, scope: !3583, file: !89, line: 731, type: !47)
!3587 = !DILocation(line: 0, scope: !3583)
!3588 = !DILocalVariable(name: "in", arg: 2, scope: !3583, file: !89, line: 731, type: !311)
!3589 = !DILocalVariable(name: "inlen", arg: 3, scope: !3583, file: !89, line: 731, type: !53)
!3590 = !DILocalVariable(name: "s", scope: !3583, file: !89, line: 733, type: !3591)
!3591 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 1600, elements: !3592)
!3592 = !{!3593}
!3593 = !DISubrange(count: 25)
!3594 = !DILocation(line: 733, column: 12, scope: !3583)
!3595 = !DILocation(line: 735, column: 3, scope: !3583)
!3596 = !DILocation(line: 736, column: 3, scope: !3583)
!3597 = !DILocalVariable(name: "i", scope: !3583, file: !89, line: 732, type: !55)
!3598 = !DILocation(line: 738, column: 24, scope: !3599)
!3599 = distinct !DILexicalBlock(scope: !3600, file: !89, line: 737, column: 3)
!3600 = distinct !DILexicalBlock(scope: !3583, file: !89, line: 737, column: 3)
!3601 = !DILocation(line: 738, column: 5, scope: !3599)
!3602 = !DILocation(line: 738, column: 15, scope: !3599)
!3603 = !DILocation(line: 739, column: 1, scope: !3583)
!3604 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_sha3_512", scope: !89, file: !89, line: 750, type: !3584, scopeLine: 750, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3605 = !DILocalVariable(name: "h", arg: 1, scope: !3604, file: !89, line: 750, type: !47)
!3606 = !DILocation(line: 0, scope: !3604)
!3607 = !DILocalVariable(name: "in", arg: 2, scope: !3604, file: !89, line: 750, type: !311)
!3608 = !DILocalVariable(name: "inlen", arg: 3, scope: !3604, file: !89, line: 750, type: !53)
!3609 = !DILocalVariable(name: "s", scope: !3604, file: !89, line: 752, type: !3591)
!3610 = !DILocation(line: 752, column: 12, scope: !3604)
!3611 = !DILocation(line: 754, column: 3, scope: !3604)
!3612 = !DILocation(line: 755, column: 3, scope: !3604)
!3613 = !DILocalVariable(name: "i", scope: !3604, file: !89, line: 751, type: !55)
!3614 = !DILocation(line: 757, column: 24, scope: !3615)
!3615 = distinct !DILexicalBlock(scope: !3616, file: !89, line: 756, column: 3)
!3616 = distinct !DILexicalBlock(scope: !3604, file: !89, line: 756, column: 3)
!3617 = !DILocation(line: 757, column: 5, scope: !3615)
!3618 = !DILocation(line: 757, column: 15, scope: !3615)
!3619 = !DILocation(line: 758, column: 1, scope: !3604)
!3620 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_dilithium_shake128_stream_init", scope: !3621, file: !3621, line: 6, type: !3622, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !107, retainedNodes: !64)
!3621 = !DIFile(filename: "../../../ref/symmetric-shake.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!3622 = !DISubroutineType(types: !3623)
!3623 = !{null, !392, !311, !348}
!3624 = !DILocalVariable(name: "state", arg: 1, scope: !3620, file: !3621, line: 6, type: !392)
!3625 = !DILocation(line: 0, scope: !3620)
!3626 = !DILocalVariable(name: "seed", arg: 2, scope: !3620, file: !3621, line: 6, type: !311)
!3627 = !DILocalVariable(name: "nonce", arg: 3, scope: !3620, file: !3621, line: 6, type: !348)
!3628 = !DILocalVariable(name: "t", scope: !3620, file: !3621, line: 8, type: !3629)
!3629 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 16, elements: !3630)
!3630 = !{!3631}
!3631 = !DISubrange(count: 2)
!3632 = !DILocation(line: 8, column: 11, scope: !3620)
!3633 = !DILocation(line: 9, column: 10, scope: !3620)
!3634 = !DILocation(line: 9, column: 8, scope: !3620)
!3635 = !DILocation(line: 10, column: 16, scope: !3620)
!3636 = !DILocation(line: 10, column: 10, scope: !3620)
!3637 = !DILocation(line: 10, column: 3, scope: !3620)
!3638 = !DILocation(line: 10, column: 8, scope: !3620)
!3639 = !DILocation(line: 0, scope: !2784, inlinedAt: !3640)
!3640 = distinct !DILocation(line: 12, column: 3, scope: !3620)
!3641 = !DILocation(line: 498, column: 3, scope: !2784, inlinedAt: !3640)
!3642 = !DILocation(line: 499, column: 3, scope: !2784, inlinedAt: !3640)
!3643 = !DILocation(line: 499, column: 29, scope: !2784, inlinedAt: !3640)
!3644 = !DILocation(line: 0, scope: !2795, inlinedAt: !3645)
!3645 = distinct !DILocation(line: 13, column: 3, scope: !3620)
!3646 = !DILocation(line: 514, column: 7, scope: !2795, inlinedAt: !3645)
!3647 = !DILocation(line: 516, column: 31, scope: !2795, inlinedAt: !3645)
!3648 = !DILocation(line: 516, column: 29, scope: !2795, inlinedAt: !3645)
!3649 = !DILocation(line: 0, scope: !2795, inlinedAt: !3650)
!3650 = distinct !DILocation(line: 14, column: 3, scope: !3620)
!3651 = !DILocation(line: 514, column: 7, scope: !2795, inlinedAt: !3650)
!3652 = !DILocation(line: 516, column: 31, scope: !2795, inlinedAt: !3650)
!3653 = !DILocation(line: 516, column: 29, scope: !2795, inlinedAt: !3650)
!3654 = !DILocation(line: 0, scope: !3292, inlinedAt: !3655)
!3655 = distinct !DILocation(line: 15, column: 3, scope: !3620)
!3656 = !DILocation(line: 0, scope: !436, inlinedAt: !3657)
!3657 = distinct !DILocation(line: 527, column: 3, scope: !3292, inlinedAt: !3655)
!3658 = !DILocation(line: 390, column: 34, scope: !436, inlinedAt: !3657)
!3659 = !DILocation(line: 390, column: 29, scope: !436, inlinedAt: !3657)
!3660 = !DILocation(line: 390, column: 9, scope: !436, inlinedAt: !3657)
!3661 = !DILocation(line: 390, column: 3, scope: !436, inlinedAt: !3657)
!3662 = !DILocation(line: 390, column: 14, scope: !436, inlinedAt: !3657)
!3663 = !DILocation(line: 391, column: 3, scope: !436, inlinedAt: !3657)
!3664 = !DILocation(line: 391, column: 16, scope: !436, inlinedAt: !3657)
!3665 = !DILocation(line: 529, column: 29, scope: !3292, inlinedAt: !3655)
!3666 = !DILocation(line: 16, column: 1, scope: !3620)
!3667 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_dilithium_shake256_stream_init", scope: !3621, file: !3621, line: 18, type: !3622, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !107, retainedNodes: !64)
!3668 = !DILocalVariable(name: "state", arg: 1, scope: !3667, file: !3621, line: 18, type: !392)
!3669 = !DILocation(line: 0, scope: !3667)
!3670 = !DILocalVariable(name: "seed", arg: 2, scope: !3667, file: !3621, line: 18, type: !311)
!3671 = !DILocalVariable(name: "nonce", arg: 3, scope: !3667, file: !3621, line: 18, type: !348)
!3672 = !DILocalVariable(name: "t", scope: !3667, file: !3621, line: 20, type: !3629)
!3673 = !DILocation(line: 20, column: 11, scope: !3667)
!3674 = !DILocation(line: 21, column: 10, scope: !3667)
!3675 = !DILocation(line: 21, column: 8, scope: !3667)
!3676 = !DILocation(line: 22, column: 16, scope: !3667)
!3677 = !DILocation(line: 22, column: 10, scope: !3667)
!3678 = !DILocation(line: 22, column: 3, scope: !3667)
!3679 = !DILocation(line: 22, column: 8, scope: !3667)
!3680 = !DILocation(line: 0, scope: !389, inlinedAt: !3681)
!3681 = distinct !DILocation(line: 24, column: 3, scope: !3667)
!3682 = !DILocation(line: 592, column: 3, scope: !389, inlinedAt: !3681)
!3683 = !DILocation(line: 593, column: 3, scope: !389, inlinedAt: !3681)
!3684 = !DILocation(line: 593, column: 29, scope: !389, inlinedAt: !3681)
!3685 = !DILocation(line: 0, scope: !410, inlinedAt: !3686)
!3686 = distinct !DILocation(line: 25, column: 3, scope: !3667)
!3687 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !3686)
!3688 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !3686)
!3689 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !3686)
!3690 = !DILocation(line: 0, scope: !410, inlinedAt: !3691)
!3691 = distinct !DILocation(line: 26, column: 3, scope: !3667)
!3692 = !DILocation(line: 608, column: 7, scope: !410, inlinedAt: !3691)
!3693 = !DILocation(line: 610, column: 31, scope: !410, inlinedAt: !3691)
!3694 = !DILocation(line: 610, column: 29, scope: !410, inlinedAt: !3691)
!3695 = !DILocation(line: 0, scope: !432, inlinedAt: !3696)
!3696 = distinct !DILocation(line: 27, column: 3, scope: !3667)
!3697 = !DILocation(line: 0, scope: !436, inlinedAt: !3698)
!3698 = distinct !DILocation(line: 621, column: 3, scope: !432, inlinedAt: !3696)
!3699 = !DILocation(line: 390, column: 34, scope: !436, inlinedAt: !3698)
!3700 = !DILocation(line: 390, column: 29, scope: !436, inlinedAt: !3698)
!3701 = !DILocation(line: 390, column: 9, scope: !436, inlinedAt: !3698)
!3702 = !DILocation(line: 390, column: 3, scope: !436, inlinedAt: !3698)
!3703 = !DILocation(line: 390, column: 14, scope: !436, inlinedAt: !3698)
!3704 = !DILocation(line: 391, column: 3, scope: !436, inlinedAt: !3698)
!3705 = !DILocation(line: 391, column: 16, scope: !436, inlinedAt: !3698)
!3706 = !DILocation(line: 623, column: 29, scope: !432, inlinedAt: !3696)
!3707 = !DILocation(line: 28, column: 1, scope: !3667)
!3708 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_pack_pk", scope: !3709, file: !3709, line: 15, type: !3710, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3709 = !DIFile(filename: "../../../ref/packing.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!3710 = !DISubroutineType(types: !3711)
!3711 = !{null, !47, !311, !1235}
!3712 = !DILocalVariable(name: "pk", arg: 1, scope: !3708, file: !3709, line: 15, type: !47)
!3713 = !DILocation(line: 0, scope: !3708)
!3714 = !DILocalVariable(name: "rho", arg: 2, scope: !3708, file: !3709, line: 15, type: !311)
!3715 = !DILocalVariable(name: "t1", arg: 3, scope: !3708, file: !3709, line: 16, type: !1235)
!3716 = !DILocalVariable(name: "i", scope: !3708, file: !3709, line: 17, type: !55)
!3717 = !DILocation(line: 20, column: 13, scope: !3718)
!3718 = distinct !DILexicalBlock(scope: !3719, file: !3709, line: 19, column: 3)
!3719 = distinct !DILexicalBlock(scope: !3708, file: !3709, line: 19, column: 3)
!3720 = !DILocation(line: 20, column: 11, scope: !3718)
!3721 = !DILocation(line: 20, column: 5, scope: !3718)
!3722 = !DILocation(line: 21, column: 6, scope: !3708)
!3723 = !DILocation(line: 24, column: 5, scope: !3724)
!3724 = distinct !DILexicalBlock(scope: !3725, file: !3709, line: 23, column: 3)
!3725 = distinct !DILexicalBlock(scope: !3708, file: !3709, line: 23, column: 3)
!3726 = !DILocation(line: 24, column: 20, scope: !3724)
!3727 = !DILocation(line: 24, column: 47, scope: !3724)
!3728 = !DILocation(line: 25, column: 1, scope: !3708)
!3729 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_unpack_pk", scope: !3709, file: !3709, line: 36, type: !3730, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3730 = !DISubroutineType(types: !3731)
!3731 = !{null, !47, !895, !311}
!3732 = !DILocalVariable(name: "rho", arg: 1, scope: !3729, file: !3709, line: 36, type: !47)
!3733 = !DILocation(line: 0, scope: !3729)
!3734 = !DILocalVariable(name: "t1", arg: 2, scope: !3729, file: !3709, line: 36, type: !895)
!3735 = !DILocalVariable(name: "pk", arg: 3, scope: !3729, file: !3709, line: 37, type: !311)
!3736 = !DILocalVariable(name: "i", scope: !3729, file: !3709, line: 38, type: !55)
!3737 = !DILocation(line: 41, column: 14, scope: !3738)
!3738 = distinct !DILexicalBlock(scope: !3739, file: !3709, line: 40, column: 3)
!3739 = distinct !DILexicalBlock(scope: !3729, file: !3709, line: 40, column: 3)
!3740 = !DILocation(line: 41, column: 12, scope: !3738)
!3741 = !DILocation(line: 41, column: 5, scope: !3738)
!3742 = !DILocation(line: 42, column: 6, scope: !3729)
!3743 = !DILocation(line: 45, column: 5, scope: !3744)
!3744 = distinct !DILexicalBlock(scope: !3745, file: !3709, line: 44, column: 3)
!3745 = distinct !DILexicalBlock(scope: !3729, file: !3709, line: 44, column: 3)
!3746 = !DILocation(line: 45, column: 20, scope: !3744)
!3747 = !DILocation(line: 45, column: 33, scope: !3744)
!3748 = !DILocation(line: 46, column: 1, scope: !3729)
!3749 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_pack_sk", scope: !3709, file: !3709, line: 61, type: !3750, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3750 = !DISubroutineType(types: !3751)
!3751 = !{null, !47, !311, !311, !311, !1235, !896, !1235}
!3752 = !DILocalVariable(name: "sk", arg: 1, scope: !3749, file: !3709, line: 61, type: !47)
!3753 = !DILocation(line: 0, scope: !3749)
!3754 = !DILocalVariable(name: "rho", arg: 2, scope: !3749, file: !3709, line: 61, type: !311)
!3755 = !DILocalVariable(name: "tr", arg: 3, scope: !3749, file: !3709, line: 62, type: !311)
!3756 = !DILocalVariable(name: "key", arg: 4, scope: !3749, file: !3709, line: 62, type: !311)
!3757 = !DILocalVariable(name: "t0", arg: 5, scope: !3749, file: !3709, line: 63, type: !1235)
!3758 = !DILocalVariable(name: "s1", arg: 6, scope: !3749, file: !3709, line: 63, type: !896)
!3759 = !DILocalVariable(name: "s2", arg: 7, scope: !3749, file: !3709, line: 63, type: !1235)
!3760 = !DILocalVariable(name: "i", scope: !3749, file: !3709, line: 64, type: !55)
!3761 = !DILocation(line: 67, column: 13, scope: !3762)
!3762 = distinct !DILexicalBlock(scope: !3763, file: !3709, line: 66, column: 3)
!3763 = distinct !DILexicalBlock(scope: !3749, file: !3709, line: 66, column: 3)
!3764 = !DILocation(line: 67, column: 11, scope: !3762)
!3765 = !DILocation(line: 67, column: 5, scope: !3762)
!3766 = !DILocation(line: 68, column: 6, scope: !3749)
!3767 = !DILocation(line: 71, column: 13, scope: !3768)
!3768 = distinct !DILexicalBlock(scope: !3769, file: !3709, line: 70, column: 3)
!3769 = distinct !DILexicalBlock(scope: !3749, file: !3709, line: 70, column: 3)
!3770 = !DILocation(line: 71, column: 11, scope: !3768)
!3771 = !DILocation(line: 71, column: 5, scope: !3768)
!3772 = !DILocation(line: 72, column: 6, scope: !3749)
!3773 = !DILocation(line: 74, column: 3, scope: !3774)
!3774 = distinct !DILexicalBlock(scope: !3749, file: !3709, line: 74, column: 3)
!3775 = !DILocation(line: 75, column: 13, scope: !3776)
!3776 = distinct !DILexicalBlock(scope: !3774, file: !3709, line: 74, column: 3)
!3777 = !DILocation(line: 75, column: 11, scope: !3776)
!3778 = !DILocation(line: 75, column: 5, scope: !3776)
!3779 = !DILocation(line: 76, column: 6, scope: !3749)
!3780 = !DILocation(line: 74, column: 28, scope: !3776)
!3781 = !DILocation(line: 74, column: 17, scope: !3776)
!3782 = distinct !{!3782, !3773, !3783, !152, !620}
!3783 = !DILocation(line: 75, column: 17, scope: !3774)
!3784 = !DILocation(line: 79, column: 5, scope: !3785)
!3785 = distinct !DILexicalBlock(scope: !3786, file: !3709, line: 78, column: 3)
!3786 = distinct !DILexicalBlock(scope: !3749, file: !3709, line: 78, column: 3)
!3787 = !DILocation(line: 79, column: 21, scope: !3785)
!3788 = !DILocation(line: 79, column: 49, scope: !3785)
!3789 = !DILocation(line: 80, column: 6, scope: !3749)
!3790 = !DILocation(line: 83, column: 5, scope: !3791)
!3791 = distinct !DILexicalBlock(scope: !3792, file: !3709, line: 82, column: 3)
!3792 = distinct !DILexicalBlock(scope: !3749, file: !3709, line: 82, column: 3)
!3793 = !DILocation(line: 83, column: 21, scope: !3791)
!3794 = !DILocation(line: 83, column: 49, scope: !3791)
!3795 = !DILocation(line: 84, column: 6, scope: !3749)
!3796 = !DILocation(line: 87, column: 5, scope: !3797)
!3797 = distinct !DILexicalBlock(scope: !3798, file: !3709, line: 86, column: 3)
!3798 = distinct !DILexicalBlock(scope: !3749, file: !3709, line: 86, column: 3)
!3799 = !DILocation(line: 87, column: 20, scope: !3797)
!3800 = !DILocation(line: 87, column: 47, scope: !3797)
!3801 = !DILocation(line: 88, column: 1, scope: !3749)
!3802 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_unpack_sk", scope: !3709, file: !3709, line: 103, type: !3803, scopeLine: 105, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3803 = !DISubroutineType(types: !3804)
!3804 = !{null, !47, !47, !47, !895, !879, !895, !311}
!3805 = !DILocalVariable(name: "rho", arg: 1, scope: !3802, file: !3709, line: 103, type: !47)
!3806 = !DILocation(line: 0, scope: !3802)
!3807 = !DILocalVariable(name: "tr", arg: 2, scope: !3802, file: !3709, line: 103, type: !47)
!3808 = !DILocalVariable(name: "key", arg: 3, scope: !3802, file: !3709, line: 104, type: !47)
!3809 = !DILocalVariable(name: "t0", arg: 4, scope: !3802, file: !3709, line: 104, type: !895)
!3810 = !DILocalVariable(name: "s1", arg: 5, scope: !3802, file: !3709, line: 104, type: !879)
!3811 = !DILocalVariable(name: "s2", arg: 6, scope: !3802, file: !3709, line: 104, type: !895)
!3812 = !DILocalVariable(name: "sk", arg: 7, scope: !3802, file: !3709, line: 105, type: !311)
!3813 = !DILocalVariable(name: "i", scope: !3802, file: !3709, line: 106, type: !55)
!3814 = !DILocation(line: 109, column: 14, scope: !3815)
!3815 = distinct !DILexicalBlock(scope: !3816, file: !3709, line: 108, column: 3)
!3816 = distinct !DILexicalBlock(scope: !3802, file: !3709, line: 108, column: 3)
!3817 = !DILocation(line: 109, column: 12, scope: !3815)
!3818 = !DILocation(line: 109, column: 5, scope: !3815)
!3819 = !DILocation(line: 110, column: 6, scope: !3802)
!3820 = !DILocation(line: 113, column: 14, scope: !3821)
!3821 = distinct !DILexicalBlock(scope: !3822, file: !3709, line: 112, column: 3)
!3822 = distinct !DILexicalBlock(scope: !3802, file: !3709, line: 112, column: 3)
!3823 = !DILocation(line: 113, column: 12, scope: !3821)
!3824 = !DILocation(line: 113, column: 5, scope: !3821)
!3825 = !DILocation(line: 114, column: 6, scope: !3802)
!3826 = !DILocation(line: 116, column: 3, scope: !3827)
!3827 = distinct !DILexicalBlock(scope: !3802, file: !3709, line: 116, column: 3)
!3828 = !DILocation(line: 117, column: 13, scope: !3829)
!3829 = distinct !DILexicalBlock(scope: !3827, file: !3709, line: 116, column: 3)
!3830 = !DILocation(line: 117, column: 11, scope: !3829)
!3831 = !DILocation(line: 117, column: 5, scope: !3829)
!3832 = !DILocation(line: 118, column: 6, scope: !3802)
!3833 = !DILocation(line: 116, column: 28, scope: !3829)
!3834 = !DILocation(line: 116, column: 17, scope: !3829)
!3835 = distinct !{!3835, !3826, !3836, !152, !620}
!3836 = !DILocation(line: 117, column: 17, scope: !3827)
!3837 = !DILocation(line: 121, column: 5, scope: !3838)
!3838 = distinct !DILexicalBlock(scope: !3839, file: !3709, line: 120, column: 3)
!3839 = distinct !DILexicalBlock(scope: !3802, file: !3709, line: 120, column: 3)
!3840 = !DILocation(line: 121, column: 21, scope: !3838)
!3841 = !DILocation(line: 121, column: 34, scope: !3838)
!3842 = !DILocation(line: 122, column: 6, scope: !3802)
!3843 = !DILocation(line: 125, column: 5, scope: !3844)
!3844 = distinct !DILexicalBlock(scope: !3845, file: !3709, line: 124, column: 3)
!3845 = distinct !DILexicalBlock(scope: !3802, file: !3709, line: 124, column: 3)
!3846 = !DILocation(line: 125, column: 21, scope: !3844)
!3847 = !DILocation(line: 125, column: 34, scope: !3844)
!3848 = !DILocation(line: 126, column: 6, scope: !3802)
!3849 = !DILocation(line: 129, column: 5, scope: !3850)
!3850 = distinct !DILexicalBlock(scope: !3851, file: !3709, line: 128, column: 3)
!3851 = distinct !DILexicalBlock(scope: !3802, file: !3709, line: 128, column: 3)
!3852 = !DILocation(line: 129, column: 20, scope: !3850)
!3853 = !DILocation(line: 129, column: 33, scope: !3850)
!3854 = !DILocation(line: 130, column: 1, scope: !3802)
!3855 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_pack_sig", scope: !3709, file: !3709, line: 142, type: !3856, scopeLine: 143, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3856 = !DISubroutineType(types: !3857)
!3857 = !{null, !47, !311, !896, !1235}
!3858 = !DILocalVariable(name: "sig", arg: 1, scope: !3855, file: !3709, line: 142, type: !47)
!3859 = !DILocation(line: 0, scope: !3855)
!3860 = !DILocalVariable(name: "c", arg: 2, scope: !3855, file: !3709, line: 142, type: !311)
!3861 = !DILocalVariable(name: "z", arg: 3, scope: !3855, file: !3709, line: 143, type: !896)
!3862 = !DILocalVariable(name: "h", arg: 4, scope: !3855, file: !3709, line: 143, type: !1235)
!3863 = !DILocalVariable(name: "i", scope: !3855, file: !3709, line: 144, type: !55)
!3864 = !DILocation(line: 147, column: 14, scope: !3865)
!3865 = distinct !DILexicalBlock(scope: !3866, file: !3709, line: 146, column: 3)
!3866 = distinct !DILexicalBlock(scope: !3855, file: !3709, line: 146, column: 3)
!3867 = !DILocation(line: 147, column: 12, scope: !3865)
!3868 = !DILocation(line: 147, column: 5, scope: !3865)
!3869 = !DILocation(line: 148, column: 7, scope: !3855)
!3870 = !DILocation(line: 151, column: 5, scope: !3871)
!3871 = distinct !DILexicalBlock(scope: !3872, file: !3709, line: 150, column: 3)
!3872 = distinct !DILexicalBlock(scope: !3855, file: !3709, line: 150, column: 3)
!3873 = !DILocation(line: 151, column: 20, scope: !3871)
!3874 = !DILocation(line: 151, column: 46, scope: !3871)
!3875 = !DILocation(line: 152, column: 7, scope: !3855)
!3876 = !DILocation(line: 156, column: 12, scope: !3877)
!3877 = distinct !DILexicalBlock(scope: !3878, file: !3709, line: 155, column: 3)
!3878 = distinct !DILexicalBlock(scope: !3855, file: !3709, line: 155, column: 3)
!3879 = !DILocation(line: 156, column: 5, scope: !3877)
!3880 = !DILocation(line: 160, column: 5, scope: !3881)
!3881 = distinct !DILexicalBlock(scope: !3882, file: !3709, line: 160, column: 5)
!3882 = distinct !DILexicalBlock(scope: !3883, file: !3709, line: 159, column: 27)
!3883 = distinct !DILexicalBlock(scope: !3884, file: !3709, line: 159, column: 3)
!3884 = distinct !DILexicalBlock(scope: !3855, file: !3709, line: 159, column: 3)
!3885 = !DILocalVariable(name: "k", scope: !3855, file: !3709, line: 144, type: !55)
!3886 = !DILocalVariable(name: "j", scope: !3855, file: !3709, line: 144, type: !55)
!3887 = !DILocation(line: 161, column: 11, scope: !3888)
!3888 = distinct !DILexicalBlock(scope: !3889, file: !3709, line: 161, column: 11)
!3889 = distinct !DILexicalBlock(scope: !3881, file: !3709, line: 160, column: 5)
!3890 = !DILocation(line: 161, column: 22, scope: !3888)
!3891 = !DILocation(line: 162, column: 20, scope: !3888)
!3892 = !DILocation(line: 162, column: 14, scope: !3888)
!3893 = !DILocation(line: 162, column: 9, scope: !3888)
!3894 = !DILocation(line: 162, column: 18, scope: !3888)
!3895 = !DILocation(line: 160, column: 24, scope: !3889)
!3896 = !DILocation(line: 160, column: 19, scope: !3889)
!3897 = distinct !{!3897, !3880, !3898, !152}
!3898 = !DILocation(line: 162, column: 20, scope: !3881)
!3899 = !DILocation(line: 164, column: 22, scope: !3882)
!3900 = !DILocation(line: 164, column: 5, scope: !3882)
!3901 = !DILocation(line: 164, column: 20, scope: !3882)
!3902 = !DILocation(line: 166, column: 1, scope: !3855)
!3903 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_unpack_sig", scope: !3709, file: !3709, line: 181, type: !3904, scopeLine: 182, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3904 = !DISubroutineType(types: !3905)
!3905 = !{!65, !47, !879, !895, !311}
!3906 = !DILocalVariable(name: "c", arg: 1, scope: !3903, file: !3709, line: 181, type: !47)
!3907 = !DILocation(line: 0, scope: !3903)
!3908 = !DILocalVariable(name: "z", arg: 2, scope: !3903, file: !3709, line: 181, type: !879)
!3909 = !DILocalVariable(name: "h", arg: 3, scope: !3903, file: !3709, line: 181, type: !895)
!3910 = !DILocalVariable(name: "sig", arg: 4, scope: !3903, file: !3709, line: 182, type: !311)
!3911 = !DILocalVariable(name: "i", scope: !3903, file: !3709, line: 183, type: !55)
!3912 = !DILocation(line: 186, column: 12, scope: !3913)
!3913 = distinct !DILexicalBlock(scope: !3914, file: !3709, line: 185, column: 3)
!3914 = distinct !DILexicalBlock(scope: !3903, file: !3709, line: 185, column: 3)
!3915 = !DILocation(line: 186, column: 10, scope: !3913)
!3916 = !DILocation(line: 186, column: 5, scope: !3913)
!3917 = !DILocation(line: 187, column: 7, scope: !3903)
!3918 = !DILocation(line: 190, column: 5, scope: !3919)
!3919 = distinct !DILexicalBlock(scope: !3920, file: !3709, line: 189, column: 3)
!3920 = distinct !DILexicalBlock(scope: !3903, file: !3709, line: 189, column: 3)
!3921 = !DILocation(line: 190, column: 19, scope: !3919)
!3922 = !DILocation(line: 190, column: 32, scope: !3919)
!3923 = !DILocation(line: 191, column: 7, scope: !3903)
!3924 = !DILocalVariable(name: "k", scope: !3903, file: !3709, line: 183, type: !55)
!3925 = !DILocation(line: 195, column: 3, scope: !3926)
!3926 = distinct !DILexicalBlock(scope: !3903, file: !3709, line: 195, column: 3)
!3927 = !DILocalVariable(name: "j", scope: !3903, file: !3709, line: 183, type: !55)
!3928 = !DILocation(line: 196, column: 5, scope: !3929)
!3929 = distinct !DILexicalBlock(scope: !3930, file: !3709, line: 196, column: 5)
!3930 = distinct !DILexicalBlock(scope: !3931, file: !3709, line: 195, column: 27)
!3931 = distinct !DILexicalBlock(scope: !3926, file: !3709, line: 195, column: 3)
!3932 = !DILocation(line: 213, column: 17, scope: !3933)
!3933 = distinct !DILexicalBlock(scope: !3934, file: !3709, line: 213, column: 3)
!3934 = distinct !DILexicalBlock(scope: !3903, file: !3709, line: 213, column: 3)
!3935 = !DILocation(line: 213, column: 3, scope: !3934)
!3936 = !DILocation(line: 197, column: 7, scope: !3937)
!3937 = distinct !DILexicalBlock(scope: !3929, file: !3709, line: 196, column: 5)
!3938 = !DILocation(line: 197, column: 18, scope: !3937)
!3939 = !DILocation(line: 196, column: 24, scope: !3937)
!3940 = !DILocation(line: 196, column: 19, scope: !3937)
!3941 = distinct !{!3941, !3928, !3942, !152}
!3942 = !DILocation(line: 197, column: 20, scope: !3929)
!3943 = !DILocation(line: 199, column: 19, scope: !3944)
!3944 = distinct !DILexicalBlock(scope: !3930, file: !3709, line: 199, column: 9)
!3945 = !DILocation(line: 199, column: 9, scope: !3944)
!3946 = !DILocation(line: 199, column: 24, scope: !3944)
!3947 = !DILocation(line: 199, column: 28, scope: !3944)
!3948 = !DILocation(line: 202, column: 19, scope: !3949)
!3949 = distinct !DILexicalBlock(scope: !3950, file: !3709, line: 202, column: 5)
!3950 = distinct !DILexicalBlock(scope: !3930, file: !3709, line: 202, column: 5)
!3951 = !DILocation(line: 202, column: 5, scope: !3950)
!3952 = !DILocation(line: 206, column: 15, scope: !3953)
!3953 = distinct !DILexicalBlock(scope: !3949, file: !3709, line: 202, column: 42)
!3954 = !DILocation(line: 206, column: 7, scope: !3953)
!3955 = !DILocation(line: 206, column: 23, scope: !3953)
!3956 = !DILocation(line: 202, column: 37, scope: !3949)
!3957 = !DILocation(line: 202, column: 21, scope: !3949)
!3958 = !DILocation(line: 204, column: 13, scope: !3959)
!3959 = distinct !DILexicalBlock(scope: !3953, file: !3709, line: 204, column: 11)
!3960 = !DILocation(line: 0, scope: !3953)
!3961 = !DILocation(line: 204, column: 17, scope: !3959)
!3962 = !DILocation(line: 204, column: 30, scope: !3959)
!3963 = !DILocation(line: 204, column: 27, scope: !3959)
!3964 = distinct !{!3964, !3951, !3965, !152, !3966}
!3965 = !DILocation(line: 207, column: 5, scope: !3950)
!3966 = !{!"llvm.loop.peeled.count", i32 1}
!3967 = !DILocation(line: 195, column: 22, scope: !3931)
!3968 = !DILocation(line: 195, column: 17, scope: !3931)
!3969 = distinct !{!3969, !3925, !3970, !152}
!3970 = !DILocation(line: 210, column: 3, scope: !3926)
!3971 = !DILocation(line: 213, column: 26, scope: !3933)
!3972 = distinct !{!3972, !3935, !3973, !152}
!3973 = !DILocation(line: 215, column: 14, scope: !3934)
!3974 = !DILocation(line: 214, column: 9, scope: !3975)
!3975 = distinct !DILexicalBlock(scope: !3933, file: !3709, line: 214, column: 9)
!3976 = !DILocation(line: 218, column: 1, scope: !3903)
!3977 = !DILocation(line: 0, scope: !1401)
!3978 = !DILocation(line: 20, column: 26, scope: !1401)
!3979 = !DILocation(line: 20, column: 31, scope: !1401)
!3980 = !DILocation(line: 21, column: 17, scope: !1401)
!3981 = !DILocation(line: 21, column: 11, scope: !1401)
!3982 = !DILocation(line: 21, column: 7, scope: !1401)
!3983 = !DILocation(line: 22, column: 3, scope: !1401)
!3984 = !DILocation(line: 0, scope: !1645)
!3985 = !DILocation(line: 42, column: 12, scope: !1645)
!3986 = !DILocation(line: 42, column: 19, scope: !1645)
!3987 = !DILocation(line: 47, column: 12, scope: !1645)
!3988 = !DILocation(line: 47, column: 19, scope: !1645)
!3989 = !DILocation(line: 47, column: 32, scope: !1645)
!3990 = !DILocation(line: 48, column: 20, scope: !1645)
!3991 = !DILocation(line: 48, column: 6, scope: !1645)
!3992 = !DILocation(line: 51, column: 18, scope: !1645)
!3993 = !DILocation(line: 51, column: 12, scope: !1645)
!3994 = !DILocation(line: 52, column: 27, scope: !1645)
!3995 = !DILocation(line: 52, column: 34, scope: !1645)
!3996 = !DILocation(line: 52, column: 7, scope: !1645)
!3997 = !DILocation(line: 53, column: 3, scope: !1645)
!3998 = !DILocation(line: 0, scope: !1460)
!3999 = !DILocation(line: 68, column: 18, scope: !1467)
!4000 = !DILocation(line: 72, column: 1, scope: !1460)
!4001 = distinct !DISubprogram(name: "pqcrystals_dilithium2_ref_use_hint", scope: !1402, file: !1402, line: 84, type: !4002, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!4002 = !DISubroutineType(types: !4003)
!4003 = !{!77, !77, !55}
!4004 = !DILocalVariable(name: "a", arg: 1, scope: !4001, file: !1402, line: 84, type: !77)
!4005 = !DILocation(line: 0, scope: !4001)
!4006 = !DILocalVariable(name: "hint", arg: 2, scope: !4001, file: !1402, line: 84, type: !55)
!4007 = !DILocation(line: 0, scope: !1645, inlinedAt: !4008)
!4008 = distinct !DILocation(line: 87, column: 8, scope: !4001)
!4009 = !DILocation(line: 42, column: 12, scope: !1645, inlinedAt: !4008)
!4010 = !DILocation(line: 42, column: 19, scope: !1645, inlinedAt: !4008)
!4011 = !DILocation(line: 47, column: 12, scope: !1645, inlinedAt: !4008)
!4012 = !DILocation(line: 47, column: 19, scope: !1645, inlinedAt: !4008)
!4013 = !DILocation(line: 47, column: 32, scope: !1645, inlinedAt: !4008)
!4014 = !DILocation(line: 48, column: 20, scope: !1645, inlinedAt: !4008)
!4015 = !DILocation(line: 48, column: 6, scope: !1645, inlinedAt: !4008)
!4016 = !DILocalVariable(name: "a0", scope: !4001, file: !1402, line: 85, type: !77)
!4017 = !DILocalVariable(name: "a1", scope: !4001, file: !1402, line: 85, type: !77)
!4018 = !DILocation(line: 88, column: 11, scope: !4019)
!4019 = distinct !DILexicalBlock(scope: !4001, file: !1402, line: 88, column: 6)
!4020 = !DILocation(line: 51, column: 18, scope: !1645, inlinedAt: !4008)
!4021 = !DILocation(line: 51, column: 12, scope: !1645, inlinedAt: !4008)
!4022 = !DILocation(line: 52, column: 27, scope: !1645, inlinedAt: !4008)
!4023 = !DILocation(line: 52, column: 34, scope: !1645, inlinedAt: !4008)
!4024 = !DILocation(line: 52, column: 7, scope: !1645, inlinedAt: !4008)
!4025 = !DILocation(line: 97, column: 9, scope: !4026)
!4026 = distinct !DILexicalBlock(scope: !4001, file: !1402, line: 97, column: 6)
!4027 = !DILocation(line: 98, column: 16, scope: !4026)
!4028 = !DILocation(line: 98, column: 12, scope: !4026)
!4029 = !DILocation(line: 98, column: 5, scope: !4026)
!4030 = !DILocation(line: 100, column: 16, scope: !4026)
!4031 = !DILocation(line: 100, column: 12, scope: !4026)
!4032 = !DILocation(line: 100, column: 5, scope: !4026)
!4033 = !DILocation(line: 102, column: 1, scope: !4001)
!4034 = distinct !DISubprogram(name: "dilithium_memset", scope: !4035, file: !4035, line: 3, type: !4036, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !110, retainedNodes: !64)
!4035 = !DIFile(filename: "../mem.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!4036 = !DISubroutineType(types: !4037)
!4037 = !{null, !4038, !48, !103}
!4038 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!4039 = !DILocalVariable(name: "dst", arg: 1, scope: !4034, file: !4035, line: 3, type: !4038)
!4040 = !DILocation(line: 0, scope: !4034)
!4041 = !DILocalVariable(name: "val", arg: 2, scope: !4034, file: !4035, line: 3, type: !48)
!4042 = !DILocalVariable(name: "len", arg: 3, scope: !4034, file: !4035, line: 3, type: !103)
!4043 = !DILocalVariable(name: "d", scope: !4034, file: !4035, line: 5, type: !47)
!4044 = !DILocalVariable(name: "i", scope: !4045, file: !4035, line: 7, type: !103)
!4045 = distinct !DILexicalBlock(scope: !4034, file: !4035, line: 7, column: 5)
!4046 = !DILocation(line: 0, scope: !4045)
!4047 = !DILocation(line: 7, column: 28, scope: !4048)
!4048 = distinct !DILexicalBlock(scope: !4045, file: !4035, line: 7, column: 5)
!4049 = !DILocation(line: 7, column: 5, scope: !4045)
!4050 = !DILocation(line: 7, column: 36, scope: !4048)
!4051 = !DILocation(line: 8, column: 9, scope: !4048)
!4052 = !DILocation(line: 8, column: 14, scope: !4048)
!4053 = distinct !{!4053, !4049, !4054, !152, !620, !621}
!4054 = !DILocation(line: 8, column: 16, scope: !4045)
!4055 = distinct !{!4055, !4049, !4054, !152, !621, !620}
!4056 = !DILocation(line: 9, column: 1, scope: !4034)
!4057 = distinct !DISubprogram(name: "dilithium_memcpy", scope: !4035, file: !4035, line: 11, type: !4058, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !110, retainedNodes: !64)
!4058 = !DISubroutineType(types: !4059)
!4059 = !{null, !4038, !4060, !103}
!4060 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4061, size: 32)
!4061 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!4062 = !DILocalVariable(name: "dst", arg: 1, scope: !4057, file: !4035, line: 11, type: !4038)
!4063 = !DILocation(line: 0, scope: !4057)
!4064 = !DILocalVariable(name: "src", arg: 2, scope: !4057, file: !4035, line: 11, type: !4060)
!4065 = !DILocalVariable(name: "len", arg: 3, scope: !4057, file: !4035, line: 11, type: !103)
!4066 = !DILocalVariable(name: "d", scope: !4057, file: !4035, line: 13, type: !47)
!4067 = !DILocalVariable(name: "s", scope: !4057, file: !4035, line: 14, type: !311)
!4068 = !DILocalVariable(name: "i", scope: !4069, file: !4035, line: 16, type: !103)
!4069 = distinct !DILexicalBlock(scope: !4057, file: !4035, line: 16, column: 5)
!4070 = !DILocation(line: 0, scope: !4069)
!4071 = !DILocation(line: 16, column: 28, scope: !4072)
!4072 = distinct !DILexicalBlock(scope: !4069, file: !4035, line: 16, column: 5)
!4073 = !DILocation(line: 16, column: 5, scope: !4069)
!4074 = !DILocation(line: 16, column: 36, scope: !4072)
!4075 = !DILocation(line: 17, column: 16, scope: !4072)
!4076 = !DILocation(line: 17, column: 9, scope: !4072)
!4077 = !DILocation(line: 17, column: 14, scope: !4072)
!4078 = distinct !{!4078, !4073, !4079, !152, !620, !621}
!4079 = !DILocation(line: 17, column: 19, scope: !4069)
!4080 = distinct !{!4080, !4073, !4079, !152, !620}
!4081 = !DILocation(line: 18, column: 1, scope: !4057)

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
  %m = alloca [4686 x i8], align 1
  %m2 = alloca [4686 x i8], align 1
  %sm = alloca [4686 x i8], align 1
  %pk = alloca [2592 x i8], align 1
  %sk = alloca [4896 x i8], align 1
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
  %call4 = call i32 @pqcrystals_dilithium5_ref_keypair(ptr noundef nonnull %pk, ptr noundef nonnull %sk) #10, !dbg !155
    #dbg_value(ptr %smlen, !156, !DIExpression(DW_OP_deref), !144)
  %call9 = call i32 @pqcrystals_dilithium5_ref(ptr noundef nonnull %sm, ptr noundef nonnull %smlen, ptr noundef nonnull %m, i32 noundef 59, ptr noundef nonnull %ctx, i32 noundef 14, ptr noundef nonnull %sk) #10, !dbg !157
  %0 = load i32, ptr %smlen, align 4, !dbg !158
    #dbg_value(i32 %0, !156, !DIExpression(), !144)
    #dbg_value(ptr %mlen, !159, !DIExpression(DW_OP_deref), !144)
  %call14 = call i32 @pqcrystals_dilithium5_ref_open(ptr noundef nonnull %m2, ptr noundef nonnull %mlen, ptr noundef nonnull %sm, i32 noundef %0, ptr noundef nonnull %ctx, i32 noundef 14, ptr noundef nonnull %pk) #10, !dbg !160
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
  %cmp16.not = icmp eq i32 %0, 4686, !dbg !168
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
  %arrayidx = getelementptr inbounds nuw [4686 x i8], ptr %m2, i32 0, i32 %storemerge4, !dbg !182
  %8 = load i8, ptr %arrayidx, align 1, !dbg !182
  %arrayidx29 = getelementptr inbounds nuw [4686 x i8], ptr %m, i32 0, i32 %storemerge4, !dbg !187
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
  %rem = urem i32 %13, 4686, !dbg !210
  %arrayidx39 = getelementptr inbounds nuw [4686 x i8], ptr %sm, i32 0, i32 %rem, !dbg !211
  %14 = load i8, ptr %arrayidx39, align 1, !dbg !212
  %add = add i8 %14, %12, !dbg !212
  store i8 %add, ptr %arrayidx39, align 1, !dbg !212
    #dbg_value(i32 %0, !156, !DIExpression(), !144)
    #dbg_value(ptr %mlen, !159, !DIExpression(DW_OP_deref), !144)
  %call46 = call i32 @pqcrystals_dilithium5_ref_open(ptr noundef nonnull %m2, ptr noundef nonnull %mlen, ptr noundef nonnull %sm, i32 noundef 4686, ptr noundef nonnull %ctx, i32 noundef 14, ptr noundef nonnull %pk) #10, !dbg !213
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
  %call55 = call i32 (ptr, ...) @printf(ptr noundef nonnull @.str.6, i32 noundef 2592) #9, !dbg !221
  %call56 = call i32 (ptr, ...) @printf(ptr noundef nonnull @.str.7, i32 noundef 4896) #9, !dbg !222
  %call57 = call i32 (ptr, ...) @printf(ptr noundef nonnull @.str.8, i32 noundef 4627) #9, !dbg !223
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
define dso_local noundef i32 @pqcrystals_dilithium5_ref_keypair(ptr nocapture noundef initializes((0, 32)) %pk, ptr nocapture noundef writeonly initializes((0, 64)) %sk) local_unnamed_addr #0 !dbg !265 {
entry:
  %seedbuf = alloca [128 x i8], align 1
  %tr = alloca [64 x i8], align 1
  %mat = alloca [8 x [7 x [256 x i32]]], align 4
  %s1 = alloca [7 x [256 x i32]], align 4
  %s1hat = alloca [7 x [256 x i32]], align 4
  %s2 = alloca [8 x [256 x i32]], align 4
  %t1 = alloca [8 x [256 x i32]], align 4
  %t0 = alloca [8 x [256 x i32]], align 4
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
  store i8 8, ptr %arrayidx, align 1, !dbg !309
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 33, !dbg !310
  store i8 7, ptr %arrayidx1, align 1, !dbg !311
  call void @pqcrystals_dilithium_fips202_ref_shake256(ptr noundef nonnull %seedbuf, i32 noundef 128, ptr noundef nonnull %seedbuf, i32 noundef 34) #10, !dbg !312
    #dbg_value(ptr %seedbuf, !313, !DIExpression(), !270)
    #dbg_value(ptr %arrayidx, !316, !DIExpression(), !270)
  %add.ptr5 = getelementptr inbounds nuw i8, ptr %seedbuf, i32 96, !dbg !317
    #dbg_value(ptr %add.ptr5, !318, !DIExpression(), !270)
  call void @pqcrystals_dilithium5_ref_polyvec_matrix_expand(ptr noundef nonnull %mat, ptr noundef nonnull %seedbuf) #10, !dbg !319
  call void @pqcrystals_dilithium5_ref_polyvecl_uniform_eta(ptr noundef nonnull %s1, ptr noundef nonnull %arrayidx, i16 noundef zeroext 0) #10, !dbg !320
  call void @pqcrystals_dilithium5_ref_polyveck_uniform_eta(ptr noundef nonnull %s2, ptr noundef nonnull %arrayidx, i16 noundef zeroext 7) #10, !dbg !321
  %call = call ptr @memcpy(ptr noundef nonnull %s1hat, ptr noundef nonnull %s1, i32 noundef 7168) #9, !dbg !322
  call void @pqcrystals_dilithium5_ref_polyvecl_ntt(ptr noundef nonnull %s1hat) #10, !dbg !323
  call void @pqcrystals_dilithium5_ref_polyvec_matrix_pointwise_montgomery(ptr noundef nonnull %t1, ptr noundef nonnull %mat, ptr noundef nonnull %s1hat) #10, !dbg !324
  call void @pqcrystals_dilithium5_ref_polyveck_reduce(ptr noundef nonnull %t1) #10, !dbg !325
  call void @pqcrystals_dilithium5_ref_polyveck_invntt_tomont(ptr noundef nonnull %t1) #10, !dbg !326
  call void @pqcrystals_dilithium5_ref_polyveck_add(ptr noundef nonnull %t1, ptr noundef nonnull %t1, ptr noundef nonnull %s2) #10, !dbg !327
  call void @pqcrystals_dilithium5_ref_polyveck_caddq(ptr noundef nonnull %t1) #10, !dbg !328
  call void @pqcrystals_dilithium5_ref_polyveck_power2round(ptr noundef nonnull %t1, ptr noundef nonnull %t0, ptr noundef nonnull %t1) #10, !dbg !329
  call void @pqcrystals_dilithium5_ref_pack_pk(ptr noundef %pk, ptr noundef nonnull %seedbuf, ptr noundef nonnull %t1) #10, !dbg !330
  call void @pqcrystals_dilithium_fips202_ref_shake256(ptr noundef nonnull %tr, i32 noundef 64, ptr noundef %pk, i32 noundef 2592) #10, !dbg !331
  call void @pqcrystals_dilithium5_ref_pack_sk(ptr noundef %sk, ptr noundef nonnull %seedbuf, ptr noundef nonnull %tr, ptr noundef nonnull %add.ptr5, ptr noundef nonnull %t0, ptr noundef nonnull %s1, ptr noundef nonnull %s2) #10, !dbg !332
  ret i32 0, !dbg !333
}

declare dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nounwind
define dso_local noundef i32 @pqcrystals_dilithium5_ref_signature_internal(ptr nocapture noundef %sig, ptr nocapture noundef writeonly %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %pre, i32 noundef %prelen, ptr nocapture noundef readonly %rnd, ptr nocapture noundef readonly %sk) local_unnamed_addr #0 !dbg !334 {
entry:
  %seedbuf = alloca [256 x i8], align 1
  %mat = alloca [8 x [7 x [256 x i32]]], align 4
  %s1 = alloca [7 x [256 x i32]], align 4
  %y = alloca [7 x [256 x i32]], align 4
  %z = alloca [7 x [256 x i32]], align 4
  %t0 = alloca [8 x [256 x i32]], align 4
  %s2 = alloca [8 x [256 x i32]], align 4
  %w1 = alloca [8 x [256 x i32]], align 4
  %w0 = alloca [8 x [256 x i32]], align 4
  %h = alloca [8 x [256 x i32]], align 4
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
  call void @pqcrystals_dilithium5_ref_unpack_sk(ptr noundef nonnull %seedbuf, ptr noundef nonnull %add.ptr, ptr noundef nonnull %add.ptr1, ptr noundef nonnull %t0, ptr noundef nonnull %s1, ptr noundef nonnull %s2, ptr noundef %sk) #10, !dbg !390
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
  call void @pqcrystals_dilithium5_ref_polyvec_matrix_expand(ptr noundef nonnull %mat, ptr noundef nonnull %seedbuf) #10, !dbg !501
  call void @pqcrystals_dilithium5_ref_polyvecl_ntt(ptr noundef nonnull %s1) #10, !dbg !502
  call void @pqcrystals_dilithium5_ref_polyveck_ntt(ptr noundef nonnull %s2) #10, !dbg !503
  call void @pqcrystals_dilithium5_ref_polyveck_ntt(ptr noundef nonnull %t0) #10, !dbg !504
  br label %rej, !dbg !504

rej:                                              ; preds = %rej.backedge, %entry
  %nonce.0 = phi i16 [ 0, %entry ], [ %inc, %rej.backedge ], !dbg !339
    #dbg_value(i16 %nonce.0, !350, !DIExpression(), !339)
    #dbg_label(!505, !506)
  %inc = add i16 %nonce.0, 1, !dbg !507
    #dbg_value(i16 %inc, !350, !DIExpression(), !339)
  call void @pqcrystals_dilithium5_ref_polyvecl_uniform_gamma1(ptr noundef nonnull %y, ptr noundef nonnull %add.ptr3, i16 noundef zeroext %nonce.0) #10, !dbg !508
  %call = call ptr @memcpy(ptr noundef nonnull %z, ptr noundef nonnull %y, i32 noundef 7168) #9, !dbg !509
  call void @pqcrystals_dilithium5_ref_polyvecl_ntt(ptr noundef nonnull %z) #10, !dbg !510
  call void @pqcrystals_dilithium5_ref_polyvec_matrix_pointwise_montgomery(ptr noundef nonnull %w1, ptr noundef nonnull %mat, ptr noundef nonnull %z) #10, !dbg !511
  call void @pqcrystals_dilithium5_ref_polyveck_reduce(ptr noundef nonnull %w1) #10, !dbg !512
  call void @pqcrystals_dilithium5_ref_polyveck_invntt_tomont(ptr noundef nonnull %w1) #10, !dbg !513
  call void @pqcrystals_dilithium5_ref_polyveck_caddq(ptr noundef nonnull %w1) #10, !dbg !514
  call void @pqcrystals_dilithium5_ref_polyveck_decompose(ptr noundef nonnull %w1, ptr noundef nonnull %w0, ptr noundef nonnull %w1) #10, !dbg !515
  call void @pqcrystals_dilithium5_ref_polyveck_pack_w1(ptr noundef %sig, ptr noundef nonnull %w1) #10, !dbg !516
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
    #dbg_value(i32 1024, !419, !DIExpression(), !528)
  %call.i66 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i62, i32 noundef 136, ptr noundef readonly %sig, i32 noundef 1024) #10, !dbg !530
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
    #dbg_value(i32 64, !460, !DIExpression(), !544)
    #dbg_value(ptr %state, !461, !DIExpression(), !544)
  %call.i81 = call fastcc i32 @keccak_squeeze(ptr noundef %sig, i32 noundef 64, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !546
    #dbg_value(i32 %call.i81, !463, !DIExpression(), !544)
  %conv1.i82 = zext i32 %call.i81 to i64, !dbg !547
  store i64 %conv1.i82, ptr %arrayidx.i, align 8, !dbg !548
  call void @pqcrystals_dilithium5_ref_poly_challenge(ptr noundef nonnull %cp, ptr noundef %sig) #10, !dbg !549
    #dbg_value(ptr %cp, !550, !DIExpression(), !556)
  call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %cp) #10, !dbg !558
  call void @pqcrystals_dilithium5_ref_polyvecl_pointwise_poly_montgomery(ptr noundef nonnull %z, ptr noundef nonnull %cp, ptr noundef nonnull %s1) #10, !dbg !559
  call void @pqcrystals_dilithium5_ref_polyvecl_invntt_tomont(ptr noundef nonnull %z) #10, !dbg !560
  call void @pqcrystals_dilithium5_ref_polyvecl_add(ptr noundef nonnull %z, ptr noundef nonnull %z, ptr noundef nonnull %y) #10, !dbg !561
  call void @pqcrystals_dilithium5_ref_polyvecl_reduce(ptr noundef nonnull %z) #10, !dbg !562
  %call8 = call i32 @pqcrystals_dilithium5_ref_polyvecl_chknorm(ptr noundef nonnull %z, i32 noundef 524168) #10, !dbg !563
  %tobool.not = icmp eq i32 %call8, 0, !dbg !563
  br i1 %tobool.not, label %if.end, label %rej.backedge, !dbg !563

rej.backedge:                                     ; preds = %rej, %if.end, %if.end12, %if.end16
  br label %rej, !dbg !507

if.end:                                           ; preds = %rej
  call void @pqcrystals_dilithium5_ref_polyveck_pointwise_poly_montgomery(ptr noundef nonnull %h, ptr noundef nonnull %cp, ptr noundef nonnull %s2) #10, !dbg !565
  call void @pqcrystals_dilithium5_ref_polyveck_invntt_tomont(ptr noundef nonnull %h) #10, !dbg !566
  call void @pqcrystals_dilithium5_ref_polyveck_sub(ptr noundef nonnull %w0, ptr noundef nonnull %w0, ptr noundef nonnull %h) #10, !dbg !567
  call void @pqcrystals_dilithium5_ref_polyveck_reduce(ptr noundef nonnull %w0) #10, !dbg !568
  %call9 = call i32 @pqcrystals_dilithium5_ref_polyveck_chknorm(ptr noundef nonnull %w0, i32 noundef 261768) #10, !dbg !569
  %tobool10.not = icmp eq i32 %call9, 0, !dbg !569
  br i1 %tobool10.not, label %if.end12, label %rej.backedge, !dbg !569

if.end12:                                         ; preds = %if.end
  call void @pqcrystals_dilithium5_ref_polyveck_pointwise_poly_montgomery(ptr noundef nonnull %h, ptr noundef nonnull %cp, ptr noundef nonnull %t0) #10, !dbg !571
  call void @pqcrystals_dilithium5_ref_polyveck_invntt_tomont(ptr noundef nonnull %h) #10, !dbg !572
  call void @pqcrystals_dilithium5_ref_polyveck_reduce(ptr noundef nonnull %h) #10, !dbg !573
  %call13 = call i32 @pqcrystals_dilithium5_ref_polyveck_chknorm(ptr noundef nonnull %h, i32 noundef 261888) #10, !dbg !574
  %tobool14.not = icmp eq i32 %call13, 0, !dbg !574
  br i1 %tobool14.not, label %if.end16, label %rej.backedge, !dbg !574

if.end16:                                         ; preds = %if.end12
  call void @pqcrystals_dilithium5_ref_polyveck_add(ptr noundef nonnull %w0, ptr noundef nonnull %w0, ptr noundef nonnull %h) #10, !dbg !576
  %call17 = call i32 @pqcrystals_dilithium5_ref_polyveck_make_hint(ptr noundef nonnull %h, ptr noundef nonnull %w0, ptr noundef nonnull %w1) #10, !dbg !577
    #dbg_value(i32 %call17, !578, !DIExpression(), !339)
  %cmp = icmp ugt i32 %call17, 75, !dbg !579
  br i1 %cmp, label %rej.backedge, label %if.end19, !dbg !579

if.end19:                                         ; preds = %if.end16
  call void @pqcrystals_dilithium5_ref_pack_sig(ptr noundef %sig, ptr noundef %sig, ptr noundef nonnull %z, ptr noundef nonnull %h) #10, !dbg !581
  store i32 4627, ptr %siglen, align 4, !dbg !582
  ret i32 0, !dbg !583
}

; Function Attrs: nounwind
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium5_ref_signature(ptr nocapture noundef %sig, ptr nocapture noundef writeonly %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %sk) local_unnamed_addr #0 !dbg !584 {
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
  %call = call i32 @pqcrystals_dilithium5_ref_signature_internal(ptr noundef %sig, ptr noundef %siglen, ptr noundef %m, i32 noundef %mlen, ptr noundef nonnull %pre, i32 noundef %add7, ptr noundef nonnull %rnd, ptr noundef %sk) #10, !dbg !628
  br label %return, !dbg !629

return:                                           ; preds = %entry, %for.end
  %retval.0 = phi i32 [ 0, %for.end ], [ -1, %entry ], !dbg !588
  ret i32 %retval.0, !dbg !630
}

; Function Attrs: nounwind
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium5_ref(ptr nocapture noundef %sm, ptr nocapture noundef %smlen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %sk) local_unnamed_addr #0 !dbg !631 {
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
  %sub2 = add i32 %mlen, 4626
  %min.iters.check = icmp ult i32 %mlen, 4, !dbg !644
  br i1 %min.iters.check, label %for.body.preheader, label %vector.memcheck, !dbg !644

vector.memcheck:                                  ; preds = %for.body.lr.ph
  %1 = add i32 %m13, -4627, !dbg !644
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
  %add.ptr = getelementptr inbounds nuw i8, ptr %sm, i32 4627, !dbg !654
  %call = tail call i32 @pqcrystals_dilithium5_ref_signature(ptr noundef %sm, ptr noundef %smlen, ptr noundef nonnull %add.ptr, i32 noundef %mlen, ptr noundef %ctx, i32 noundef %ctxlen, ptr noundef %sk) #10, !dbg !655
    #dbg_value(i32 %call, !656, !DIExpression(), !633)
  %8 = load i32, ptr %smlen, align 4, !dbg !657
  %add5 = add i32 %8, %mlen, !dbg !657
  store i32 %add5, ptr %smlen, align 4, !dbg !657
  ret i32 %call, !dbg !658
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium5_ref_verify_internal(ptr nocapture noundef readonly %sig, i32 noundef %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %pre, i32 noundef %prelen, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !659 {
entry:
  %buf = alloca [1024 x i8], align 1
  %rho = alloca [32 x i8], align 1
  %mu = alloca [64 x i8], align 1
  %c = alloca [64 x i8], align 1
  %c2 = alloca [64 x i8], align 1
  %cp = alloca [256 x i32], align 4
  %mat = alloca [8 x [7 x [256 x i32]]], align 4
  %z = alloca [7 x [256 x i32]], align 4
  %t1 = alloca [8 x [256 x i32]], align 4
  %w1 = alloca [8 x [256 x i32]], align 4
  %h = alloca [8 x [256 x i32]], align 4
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
    #dbg_declare(ptr %c, !679, !DIExpression(), !680)
    #dbg_declare(ptr %c2, !681, !DIExpression(), !682)
    #dbg_declare(ptr %cp, !683, !DIExpression(), !684)
    #dbg_declare(ptr %mat, !685, !DIExpression(), !686)
    #dbg_declare(ptr %z, !687, !DIExpression(), !688)
    #dbg_declare(ptr %t1, !689, !DIExpression(), !690)
    #dbg_declare(ptr %w1, !691, !DIExpression(), !692)
    #dbg_declare(ptr %h, !693, !DIExpression(), !694)
    #dbg_declare(ptr %state, !695, !DIExpression(), !696)
  %cmp.not = icmp eq i32 %siglen, 4627, !dbg !697
  br i1 %cmp.not, label %if.end, label %return, !dbg !697

if.end:                                           ; preds = %entry
  call void @pqcrystals_dilithium5_ref_unpack_pk(ptr noundef nonnull %rho, ptr noundef nonnull %t1, ptr noundef %pk) #10, !dbg !699
  %call = call i32 @pqcrystals_dilithium5_ref_unpack_sig(ptr noundef nonnull %c, ptr noundef nonnull %z, ptr noundef nonnull %h, ptr noundef %sig) #10, !dbg !700
  %tobool.not = icmp eq i32 %call, 0, !dbg !700
  br i1 %tobool.not, label %if.end3, label %return, !dbg !700

if.end3:                                          ; preds = %if.end
  %call4 = call i32 @pqcrystals_dilithium5_ref_polyvecl_chknorm(ptr noundef nonnull %z, i32 noundef 524168) #10, !dbg !702
  %tobool5.not = icmp eq i32 %call4, 0, !dbg !702
  br i1 %tobool5.not, label %if.end7, label %return, !dbg !702

if.end7:                                          ; preds = %if.end3
  call void @pqcrystals_dilithium_fips202_ref_shake256(ptr noundef nonnull %mu, i32 noundef 64, ptr noundef %pk, i32 noundef 2592) #10, !dbg !704
    #dbg_value(ptr %state, !391, !DIExpression(), !705)
    #dbg_value(ptr %state, !398, !DIExpression(), !707)
    #dbg_value(i32 0, !405, !DIExpression(), !707)
  store i64 0, ptr %state, align 8, !dbg !709
    #dbg_value(i32 1, !405, !DIExpression(), !707)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !710
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !709
    #dbg_value(i32 2, !405, !DIExpression(), !707)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !710
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !709
    #dbg_value(i32 3, !405, !DIExpression(), !707)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !710
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !709
    #dbg_value(i32 4, !405, !DIExpression(), !707)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !710
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !709
    #dbg_value(i32 5, !405, !DIExpression(), !707)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !710
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !709
    #dbg_value(i32 6, !405, !DIExpression(), !707)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !710
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !709
    #dbg_value(i32 7, !405, !DIExpression(), !707)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !710
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !709
    #dbg_value(i32 8, !405, !DIExpression(), !707)
  %arrayidx.8.i = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !710
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !709
    #dbg_value(i32 9, !405, !DIExpression(), !707)
  %arrayidx.9.i = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !710
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !709
    #dbg_value(i32 10, !405, !DIExpression(), !707)
  %arrayidx.10.i = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !710
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !709
    #dbg_value(i32 11, !405, !DIExpression(), !707)
  %arrayidx.11.i = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !710
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !709
    #dbg_value(i32 12, !405, !DIExpression(), !707)
  %arrayidx.12.i = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !710
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !709
    #dbg_value(i32 13, !405, !DIExpression(), !707)
  %arrayidx.13.i = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !710
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !709
    #dbg_value(i32 14, !405, !DIExpression(), !707)
  %arrayidx.14.i = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !710
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !709
    #dbg_value(i32 15, !405, !DIExpression(), !707)
  %arrayidx.15.i = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !710
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !709
    #dbg_value(i32 16, !405, !DIExpression(), !707)
  %arrayidx.16.i = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !710
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !709
    #dbg_value(i32 17, !405, !DIExpression(), !707)
  %arrayidx.17.i = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !710
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !709
    #dbg_value(i32 18, !405, !DIExpression(), !707)
  %arrayidx.18.i = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !710
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !709
    #dbg_value(i32 19, !405, !DIExpression(), !707)
  %arrayidx.19.i = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !710
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !709
    #dbg_value(i32 20, !405, !DIExpression(), !707)
  %arrayidx.20.i = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !710
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !709
    #dbg_value(i32 21, !405, !DIExpression(), !707)
  %arrayidx.21.i = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !710
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !709
    #dbg_value(i32 22, !405, !DIExpression(), !707)
  %arrayidx.22.i = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !710
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !709
    #dbg_value(i32 23, !405, !DIExpression(), !707)
  %arrayidx.23.i = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !710
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !709
    #dbg_value(i32 24, !405, !DIExpression(), !707)
  %arrayidx.24.i = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !710
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !709
    #dbg_value(i32 25, !405, !DIExpression(), !707)
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !711
  store i64 0, ptr %arrayidx.i, align 8, !dbg !712
    #dbg_value(ptr %state, !412, !DIExpression(), !713)
    #dbg_value(ptr %mu, !418, !DIExpression(), !713)
    #dbg_value(i32 64, !419, !DIExpression(), !713)
  %call.i = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %mu, i32 noundef 64) #10, !dbg !715
    #dbg_value(i32 %call.i, !421, !DIExpression(), !713)
  %conv1.i = zext i32 %call.i to i64, !dbg !716
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !717
    #dbg_value(ptr %state, !412, !DIExpression(), !718)
    #dbg_value(ptr %pre, !418, !DIExpression(), !718)
    #dbg_value(i32 %prelen, !419, !DIExpression(), !718)
  %call.i8 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i, i32 noundef 136, ptr noundef readonly %pre, i32 noundef %prelen) #10, !dbg !720
    #dbg_value(i32 %call.i8, !421, !DIExpression(), !718)
  %conv1.i9 = zext i32 %call.i8 to i64, !dbg !721
  store i64 %conv1.i9, ptr %arrayidx.i, align 8, !dbg !722
    #dbg_value(ptr %state, !412, !DIExpression(), !723)
    #dbg_value(ptr %m, !418, !DIExpression(), !723)
    #dbg_value(i32 %mlen, !419, !DIExpression(), !723)
  %call.i12 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i8, i32 noundef 136, ptr noundef readonly %m, i32 noundef %mlen) #10, !dbg !725
    #dbg_value(i32 %call.i12, !421, !DIExpression(), !723)
  %conv1.i13 = zext i32 %call.i12 to i64, !dbg !726
  store i64 %conv1.i13, ptr %arrayidx.i, align 8, !dbg !727
    #dbg_value(ptr %state, !434, !DIExpression(), !728)
    #dbg_value(ptr %state, !438, !DIExpression(), !730)
    #dbg_value(i32 %call.i12, !444, !DIExpression(), !730)
    #dbg_value(i32 136, !445, !DIExpression(), !730)
    #dbg_value(i8 31, !446, !DIExpression(), !730)
  %rem.i.i = shl i32 %call.i12, 3, !dbg !732
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !732
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !733
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !733
  %div3.i.i = lshr i32 %call.i12, 3, !dbg !734
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !735
  %0 = load i64, ptr %arrayidx.i.i, align 8, !dbg !736
  %xor.i.i = xor i64 %shl.i.i, %0, !dbg !736
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !736
  %1 = load i64, ptr %arrayidx.16.i, align 8, !dbg !737
  %xor3.i.i = xor i64 %1, -9223372036854775808, !dbg !737
  store i64 %xor3.i.i, ptr %arrayidx.16.i, align 8, !dbg !737
  store i64 136, ptr %arrayidx.i, align 8, !dbg !738
    #dbg_value(ptr %mu, !454, !DIExpression(), !739)
    #dbg_value(i32 64, !460, !DIExpression(), !739)
    #dbg_value(ptr %state, !461, !DIExpression(), !739)
  %call.i18 = call fastcc i32 @keccak_squeeze(ptr noundef nonnull %mu, i32 noundef 64, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !741
    #dbg_value(i32 %call.i18, !463, !DIExpression(), !739)
  call void @pqcrystals_dilithium5_ref_poly_challenge(ptr noundef nonnull %cp, ptr noundef nonnull %c) #10, !dbg !742
  call void @pqcrystals_dilithium5_ref_polyvec_matrix_expand(ptr noundef nonnull %mat, ptr noundef nonnull %rho) #10, !dbg !743
  call void @pqcrystals_dilithium5_ref_polyvecl_ntt(ptr noundef nonnull %z) #10, !dbg !744
  call void @pqcrystals_dilithium5_ref_polyvec_matrix_pointwise_montgomery(ptr noundef nonnull %w1, ptr noundef nonnull %mat, ptr noundef nonnull %z) #10, !dbg !745
    #dbg_value(ptr %cp, !550, !DIExpression(), !746)
  call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %cp) #10, !dbg !748
  call void @pqcrystals_dilithium5_ref_polyveck_shiftl(ptr noundef nonnull %t1) #10, !dbg !749
  call void @pqcrystals_dilithium5_ref_polyveck_ntt(ptr noundef nonnull %t1) #10, !dbg !750
  call void @pqcrystals_dilithium5_ref_polyveck_pointwise_poly_montgomery(ptr noundef nonnull %t1, ptr noundef nonnull %cp, ptr noundef nonnull %t1) #10, !dbg !751
  call void @pqcrystals_dilithium5_ref_polyveck_sub(ptr noundef nonnull %w1, ptr noundef nonnull %w1, ptr noundef nonnull %t1) #10, !dbg !752
  call void @pqcrystals_dilithium5_ref_polyveck_reduce(ptr noundef nonnull %w1) #10, !dbg !753
  call void @pqcrystals_dilithium5_ref_polyveck_invntt_tomont(ptr noundef nonnull %w1) #10, !dbg !754
  call void @pqcrystals_dilithium5_ref_polyveck_caddq(ptr noundef nonnull %w1) #10, !dbg !755
  call void @pqcrystals_dilithium5_ref_polyveck_use_hint(ptr noundef nonnull %w1, ptr noundef nonnull %w1, ptr noundef nonnull %h) #10, !dbg !756
  call void @pqcrystals_dilithium5_ref_polyveck_pack_w1(ptr noundef nonnull %buf, ptr noundef nonnull %w1) #10, !dbg !757
    #dbg_value(ptr %state, !391, !DIExpression(), !758)
    #dbg_value(ptr %state, !398, !DIExpression(), !760)
    #dbg_value(i32 0, !405, !DIExpression(), !760)
  store i64 0, ptr %state, align 8, !dbg !762
    #dbg_value(i32 1, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !762
    #dbg_value(i32 2, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !762
    #dbg_value(i32 3, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !762
    #dbg_value(i32 4, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !762
    #dbg_value(i32 5, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !762
    #dbg_value(i32 6, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !762
    #dbg_value(i32 7, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !762
    #dbg_value(i32 8, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !762
    #dbg_value(i32 9, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !762
    #dbg_value(i32 10, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !762
    #dbg_value(i32 11, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !762
    #dbg_value(i32 12, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !762
    #dbg_value(i32 13, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !762
    #dbg_value(i32 14, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !762
    #dbg_value(i32 15, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !762
    #dbg_value(i32 16, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !762
    #dbg_value(i32 17, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !762
    #dbg_value(i32 18, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !762
    #dbg_value(i32 19, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !762
    #dbg_value(i32 20, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !762
    #dbg_value(i32 21, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !762
    #dbg_value(i32 22, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !762
    #dbg_value(i32 23, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !762
    #dbg_value(i32 24, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !762
    #dbg_value(i32 25, !405, !DIExpression(), !760)
  store i64 0, ptr %arrayidx.i, align 8, !dbg !763
    #dbg_value(ptr %state, !412, !DIExpression(), !764)
    #dbg_value(ptr %mu, !418, !DIExpression(), !764)
    #dbg_value(i32 64, !419, !DIExpression(), !764)
  %call.i23 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef nonnull readonly %mu, i32 noundef 64) #10, !dbg !766
    #dbg_value(i32 %call.i23, !421, !DIExpression(), !764)
  %conv1.i24 = zext i32 %call.i23 to i64, !dbg !767
  store i64 %conv1.i24, ptr %arrayidx.i, align 8, !dbg !768
    #dbg_value(ptr %state, !412, !DIExpression(), !769)
    #dbg_value(ptr %buf, !418, !DIExpression(), !769)
    #dbg_value(i32 1024, !419, !DIExpression(), !769)
  %call.i27 = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef %call.i23, i32 noundef 136, ptr noundef nonnull readonly %buf, i32 noundef 1024) #10, !dbg !771
    #dbg_value(i32 %call.i27, !421, !DIExpression(), !769)
  %conv1.i28 = zext i32 %call.i27 to i64, !dbg !772
  store i64 %conv1.i28, ptr %arrayidx.i, align 8, !dbg !773
    #dbg_value(ptr %state, !434, !DIExpression(), !774)
    #dbg_value(ptr %state, !438, !DIExpression(), !776)
    #dbg_value(i32 %call.i27, !444, !DIExpression(), !776)
    #dbg_value(i32 136, !445, !DIExpression(), !776)
    #dbg_value(i8 31, !446, !DIExpression(), !776)
  %rem.i.i31 = shl i32 %call.i27, 3, !dbg !778
  %mul.i.i32 = and i32 %rem.i.i31, 56, !dbg !778
  %sh_prom.i.i33 = zext nneg i32 %mul.i.i32 to i64, !dbg !779
  %shl.i.i34 = shl nuw nsw i64 31, %sh_prom.i.i33, !dbg !779
  %div3.i.i35 = lshr i32 %call.i27, 3, !dbg !780
  %arrayidx.i.i36 = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i35, !dbg !781
  %2 = load i64, ptr %arrayidx.i.i36, align 8, !dbg !782
  %xor.i.i37 = xor i64 %shl.i.i34, %2, !dbg !782
  store i64 %xor.i.i37, ptr %arrayidx.i.i36, align 8, !dbg !782
  %3 = load i64, ptr %arrayidx.16.i, align 8, !dbg !783
  %xor3.i.i39 = xor i64 %3, -9223372036854775808, !dbg !783
  store i64 %xor3.i.i39, ptr %arrayidx.16.i, align 8, !dbg !783
  store i64 136, ptr %arrayidx.i, align 8, !dbg !784
    #dbg_value(ptr %c2, !454, !DIExpression(), !785)
    #dbg_value(i32 64, !460, !DIExpression(), !785)
    #dbg_value(ptr %state, !461, !DIExpression(), !785)
  %call.i42 = call fastcc i32 @keccak_squeeze(ptr noundef nonnull %c2, i32 noundef 64, ptr noundef nonnull %state, i32 noundef 136, i32 noundef 136) #10, !dbg !787
    #dbg_value(i32 %call.i42, !463, !DIExpression(), !785)
    #dbg_value(i32 0, !788, !DIExpression(), !663)
  br label %for.body, !dbg !789

for.cond:                                         ; preds = %for.body
  %inc = add nuw nsw i32 %i.068, 1, !dbg !791
    #dbg_value(i32 %inc, !788, !DIExpression(), !663)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !793
  br i1 %exitcond.not, label %return, label %for.body, !dbg !789, !llvm.loop !794

for.body:                                         ; preds = %if.end7, %for.cond
  %i.068 = phi i32 [ 0, %if.end7 ], [ %inc, %for.cond ]
    #dbg_value(i32 %i.068, !788, !DIExpression(), !663)
  %arrayidx = getelementptr inbounds nuw [64 x i8], ptr %c, i32 0, i32 %i.068, !dbg !796
  %4 = load i8, ptr %arrayidx, align 1, !dbg !796
  %arrayidx20 = getelementptr inbounds nuw [64 x i8], ptr %c2, i32 0, i32 %i.068, !dbg !798
  %5 = load i8, ptr %arrayidx20, align 1, !dbg !798
  %cmp22.not = icmp eq i8 %4, %5, !dbg !799
    #dbg_value(i32 %i.068, !788, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !663)
  br i1 %cmp22.not, label %for.cond, label %return, !dbg !799

return:                                           ; preds = %for.cond, %for.body, %if.end3, %if.end, %entry
  %retval.0 = phi i32 [ -1, %entry ], [ -1, %if.end ], [ -1, %if.end3 ], [ 0, %for.cond ], [ -1, %for.body ], !dbg !663
  ret i32 %retval.0, !dbg !800
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium5_ref_verify(ptr nocapture noundef readonly %sig, i32 noundef %siglen, ptr nocapture noundef readonly %m, i32 noundef %mlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !801 {
entry:
  %pre = alloca [257 x i8], align 1
    #dbg_value(ptr %sig, !802, !DIExpression(), !803)
    #dbg_value(i32 %siglen, !804, !DIExpression(), !803)
    #dbg_value(ptr %m, !805, !DIExpression(), !803)
    #dbg_value(i32 %mlen, !806, !DIExpression(), !803)
    #dbg_value(ptr %ctx, !807, !DIExpression(), !803)
    #dbg_value(i32 %ctxlen, !808, !DIExpression(), !803)
    #dbg_value(ptr %pk, !809, !DIExpression(), !803)
    #dbg_declare(ptr %pre, !810, !DIExpression(), !811)
  %cmp = icmp ugt i32 %ctxlen, 255, !dbg !812
  br i1 %cmp, label %return, label %if.end, !dbg !812

if.end:                                           ; preds = %entry
  store i8 0, ptr %pre, align 1, !dbg !814
  %conv = trunc nuw i32 %ctxlen to i8, !dbg !815
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %pre, i32 1, !dbg !816
  store i8 %conv, ptr %arrayidx1, align 1, !dbg !817
    #dbg_value(i32 0, !818, !DIExpression(), !803)
  %cmp27.not = icmp eq i32 %ctxlen, 0, !dbg !819
  br i1 %cmp27.not, label %for.end, label %for.body.preheader, !dbg !822

for.body.preheader:                               ; preds = %if.end
  %min.iters.check = icmp ult i32 %ctxlen, 4, !dbg !822
  br i1 %min.iters.check, label %for.body.preheader9, label %vector.ph, !dbg !822

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %ctxlen, 252, !dbg !822
  br label %vector.body, !dbg !822

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !823
  %0 = getelementptr inbounds nuw i8, ptr %ctx, i32 %index, !dbg !824
  %wide.load = load <4 x i8>, ptr %0, align 1, !dbg !824
  %1 = or disjoint i32 %index, 2, !dbg !825
  %2 = getelementptr inbounds nuw [257 x i8], ptr %pre, i32 0, i32 %1, !dbg !826
  store <4 x i8> %wide.load, ptr %2, align 1, !dbg !827
  %index.next = add nuw i32 %index, 4, !dbg !823
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !823
  br i1 %3, label %middle.block, label %vector.body, !dbg !823, !llvm.loop !828

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %ctxlen, %n.vec, !dbg !822
  br i1 %cmp.n, label %for.end, label %for.body.preheader9, !dbg !822

for.body.preheader9:                              ; preds = %for.body.preheader, %middle.block
  %i.08.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !822

for.body:                                         ; preds = %for.body.preheader9, %for.body
  %i.08 = phi i32 [ %inc, %for.body ], [ %i.08.ph, %for.body.preheader9 ]
    #dbg_value(i32 %i.08, !818, !DIExpression(), !803)
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %ctx, i32 %i.08, !dbg !824
  %4 = load i8, ptr %arrayidx4, align 1, !dbg !824
  %add = add nuw nsw i32 %i.08, 2, !dbg !825
  %arrayidx5 = getelementptr inbounds nuw [257 x i8], ptr %pre, i32 0, i32 %add, !dbg !826
  store i8 %4, ptr %arrayidx5, align 1, !dbg !827
  %inc = add nuw nsw i32 %i.08, 1, !dbg !823
    #dbg_value(i32 %inc, !818, !DIExpression(), !803)
  %exitcond.not = icmp eq i32 %inc, %ctxlen, !dbg !819
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !822, !llvm.loop !830

for.end:                                          ; preds = %for.body, %middle.block, %if.end
  %add6 = add nuw nsw i32 %ctxlen, 2, !dbg !831
  %call = call i32 @pqcrystals_dilithium5_ref_verify_internal(ptr noundef %sig, i32 noundef %siglen, ptr noundef %m, i32 noundef %mlen, ptr noundef nonnull %pre, i32 noundef %add6, ptr noundef %pk) #10, !dbg !832
  br label %return, !dbg !833

return:                                           ; preds = %entry, %for.end
  %retval.0 = phi i32 [ %call, %for.end ], [ -1, %entry ], !dbg !803
  ret i32 %retval.0, !dbg !834
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 -1, 1) i32 @pqcrystals_dilithium5_ref_open(ptr nocapture noundef writeonly %m, ptr nocapture noundef initializes((0, 4)) %mlen, ptr nocapture noundef readonly %sm, i32 noundef %smlen, ptr nocapture noundef readonly %ctx, i32 noundef %ctxlen, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !835 {
entry:
    #dbg_value(ptr %m, !836, !DIExpression(), !837)
    #dbg_value(ptr %mlen, !838, !DIExpression(), !837)
    #dbg_value(ptr %sm, !839, !DIExpression(), !837)
    #dbg_value(i32 %smlen, !840, !DIExpression(), !837)
    #dbg_value(ptr %ctx, !841, !DIExpression(), !837)
    #dbg_value(i32 %ctxlen, !842, !DIExpression(), !837)
    #dbg_value(ptr %pk, !843, !DIExpression(), !837)
  %cmp = icmp ult i32 %smlen, 4627, !dbg !844
  br i1 %cmp, label %badsig, label %if.end, !dbg !844

if.end:                                           ; preds = %entry
  %sub = add i32 %smlen, -4627, !dbg !846
  store i32 %sub, ptr %mlen, align 4, !dbg !847
  %add.ptr = getelementptr i8, ptr %sm, i32 4627, !dbg !848
  %call = tail call i32 @pqcrystals_dilithium5_ref_verify(ptr noundef %sm, i32 noundef 4627, ptr noundef nonnull %add.ptr, i32 noundef %sub, ptr noundef %ctx, i32 noundef %ctxlen, ptr noundef %pk) #10, !dbg !850
  %tobool.not = icmp eq i32 %call, 0, !dbg !850
  br i1 %tobool.not, label %for.cond.preheader, label %badsig.thread, !dbg !850

badsig.thread:                                    ; preds = %if.end
    #dbg_label(!851, !852)
  store i32 0, ptr %mlen, align 4, !dbg !853
    #dbg_value(i32 0, !854, !DIExpression(), !837)
  br label %for.body6.preheader, !dbg !855

for.cond.preheader:                               ; preds = %if.end
    #dbg_value(i32 0, !854, !DIExpression(), !837)
  %cmp216.not = icmp eq i32 %sub, 0, !dbg !857
  br i1 %cmp216.not, label %return, label %for.body, !dbg !861

for.body:                                         ; preds = %for.cond.preheader, %for.body
  %i.017 = phi i32 [ %inc, %for.body ], [ 0, %for.cond.preheader ]
    #dbg_value(i32 %i.017, !854, !DIExpression(), !837)
  %gep = getelementptr i8, ptr %add.ptr, i32 %i.017, !dbg !862
  %0 = load i8, ptr %gep, align 1, !dbg !862
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %m, i32 %i.017, !dbg !863
  store i8 %0, ptr %arrayidx3, align 1, !dbg !864
  %inc = add nuw i32 %i.017, 1, !dbg !865
    #dbg_value(i32 %inc, !854, !DIExpression(), !837)
  %1 = load i32, ptr %mlen, align 4, !dbg !866
  %cmp2 = icmp ult i32 %inc, %1, !dbg !857
  br i1 %cmp2, label %for.body, label %return, !dbg !861, !llvm.loop !867

badsig:                                           ; preds = %entry
    #dbg_label(!851, !852)
  store i32 0, ptr %mlen, align 4, !dbg !853
    #dbg_value(i32 0, !854, !DIExpression(), !837)
  %cmp518.not = icmp eq i32 %smlen, 0, !dbg !869
  br i1 %cmp518.not, label %return, label %for.body6.preheader, !dbg !855

for.body6.preheader:                              ; preds = %badsig.thread, %badsig
  %min.iters.check = icmp ult i32 %smlen, 4, !dbg !855
  br i1 %min.iters.check, label %for.body6.preheader24, label %vector.ph, !dbg !855

vector.ph:                                        ; preds = %for.body6.preheader
  %n.vec = and i32 %smlen, -4, !dbg !855
  br label %vector.body, !dbg !855

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !871
  %2 = getelementptr inbounds nuw i8, ptr %m, i32 %index, !dbg !872
  store <4 x i8> zeroinitializer, ptr %2, align 1, !dbg !873
  %index.next = add nuw i32 %index, 4, !dbg !871
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !871
  br i1 %3, label %middle.block, label %vector.body, !dbg !871, !llvm.loop !874

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %smlen, %n.vec, !dbg !855
  br i1 %cmp.n, label %return, label %for.body6.preheader24, !dbg !855

for.body6.preheader24:                            ; preds = %for.body6.preheader, %middle.block
  %i.119.ph = phi i32 [ 0, %for.body6.preheader ], [ %n.vec, %middle.block ]
  br label %for.body6, !dbg !855

for.body6:                                        ; preds = %for.body6.preheader24, %for.body6
  %i.119 = phi i32 [ %inc9, %for.body6 ], [ %i.119.ph, %for.body6.preheader24 ]
    #dbg_value(i32 %i.119, !854, !DIExpression(), !837)
  %arrayidx7 = getelementptr inbounds nuw i8, ptr %m, i32 %i.119, !dbg !872
  store i8 0, ptr %arrayidx7, align 1, !dbg !873
  %inc9 = add nuw i32 %i.119, 1, !dbg !871
    #dbg_value(i32 %inc9, !854, !DIExpression(), !837)
  %exitcond.not = icmp eq i32 %inc9, %smlen, !dbg !869
  br i1 %exitcond.not, label %return, label %for.body6, !dbg !855, !llvm.loop !876

return:                                           ; preds = %for.body, %for.body6, %middle.block, %for.cond.preheader, %badsig
  %retval.0 = phi i32 [ -1, %badsig ], [ 0, %for.cond.preheader ], [ -1, %middle.block ], [ -1, %for.body6 ], [ 0, %for.body ], !dbg !837
  ret i32 %retval.0, !dbg !877
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyvec_matrix_expand(ptr nocapture noundef writeonly %mat, ptr nocapture noundef readonly %rho) local_unnamed_addr #2 !dbg !878 {
entry:
    #dbg_value(ptr %mat, !883, !DIExpression(), !884)
    #dbg_value(ptr %rho, !885, !DIExpression(), !884)
    #dbg_value(i32 0, !886, !DIExpression(), !884)
  br label %for.cond1.preheader, !dbg !887

for.cond1.preheader:                              ; preds = %entry, %for.cond1.preheader
  %i.08 = phi i32 [ 0, %entry ], [ %inc6, %for.cond1.preheader ]
    #dbg_value(i32 %i.08, !886, !DIExpression(), !884)
  %shl = shl nuw nsw i32 %i.08, 8
    #dbg_value(i32 0, !889, !DIExpression(), !884)
    #dbg_value(i32 0, !889, !DIExpression(), !884)
  %arrayidx4 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %mat, i32 %i.08, i32 0, !dbg !890
  %conv = trunc nuw nsw i32 %shl to i16, !dbg !894
  tail call void @pqcrystals_dilithium5_ref_poly_uniform(ptr noundef %arrayidx4, ptr noundef %rho, i16 noundef zeroext %conv) #10, !dbg !895
    #dbg_value(i32 1, !889, !DIExpression(), !884)
  %arrayidx4.1 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %mat, i32 %i.08, i32 1, !dbg !890
  %0 = trunc i32 %shl to i16, !dbg !894
  %conv.1 = or disjoint i16 %0, 1, !dbg !894
  tail call void @pqcrystals_dilithium5_ref_poly_uniform(ptr noundef nonnull %arrayidx4.1, ptr noundef %rho, i16 noundef zeroext %conv.1) #10, !dbg !895
    #dbg_value(i32 2, !889, !DIExpression(), !884)
  %arrayidx4.2 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %mat, i32 %i.08, i32 2, !dbg !890
  %1 = trunc i32 %shl to i16, !dbg !894
  %conv.2 = or disjoint i16 %1, 2, !dbg !894
  tail call void @pqcrystals_dilithium5_ref_poly_uniform(ptr noundef nonnull %arrayidx4.2, ptr noundef %rho, i16 noundef zeroext %conv.2) #10, !dbg !895
    #dbg_value(i32 3, !889, !DIExpression(), !884)
  %arrayidx4.3 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %mat, i32 %i.08, i32 3, !dbg !890
  %2 = trunc i32 %shl to i16, !dbg !894
  %conv.3 = or disjoint i16 %2, 3, !dbg !894
  tail call void @pqcrystals_dilithium5_ref_poly_uniform(ptr noundef nonnull %arrayidx4.3, ptr noundef %rho, i16 noundef zeroext %conv.3) #10, !dbg !895
    #dbg_value(i32 4, !889, !DIExpression(), !884)
  %arrayidx4.4 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %mat, i32 %i.08, i32 4, !dbg !890
  %3 = trunc i32 %shl to i16, !dbg !894
  %conv.4 = or disjoint i16 %3, 4, !dbg !894
  tail call void @pqcrystals_dilithium5_ref_poly_uniform(ptr noundef nonnull %arrayidx4.4, ptr noundef %rho, i16 noundef zeroext %conv.4) #10, !dbg !895
    #dbg_value(i32 5, !889, !DIExpression(), !884)
  %arrayidx4.5 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %mat, i32 %i.08, i32 5, !dbg !890
  %4 = trunc i32 %shl to i16, !dbg !894
  %conv.5 = or disjoint i16 %4, 5, !dbg !894
  tail call void @pqcrystals_dilithium5_ref_poly_uniform(ptr noundef nonnull %arrayidx4.5, ptr noundef %rho, i16 noundef zeroext %conv.5) #10, !dbg !895
    #dbg_value(i32 6, !889, !DIExpression(), !884)
  %arrayidx4.6 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %mat, i32 %i.08, i32 6, !dbg !890
  %5 = trunc i32 %shl to i16, !dbg !894
  %conv.6 = or disjoint i16 %5, 6, !dbg !894
  tail call void @pqcrystals_dilithium5_ref_poly_uniform(ptr noundef nonnull %arrayidx4.6, ptr noundef %rho, i16 noundef zeroext %conv.6) #10, !dbg !895
    #dbg_value(i32 7, !889, !DIExpression(), !884)
  %inc6 = add nuw nsw i32 %i.08, 1, !dbg !896
    #dbg_value(i32 %inc6, !886, !DIExpression(), !884)
  %exitcond.not = icmp eq i32 %inc6, 8, !dbg !897
  br i1 %exitcond.not, label %for.end7, label %for.cond1.preheader, !dbg !887, !llvm.loop !898

for.end7:                                         ; preds = %for.cond1.preheader
  ret void, !dbg !900
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyvec_matrix_pointwise_montgomery(ptr nocapture noundef %t, ptr nocapture noundef readonly %mat, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !901 {
entry:
    #dbg_value(ptr %t, !907, !DIExpression(), !908)
    #dbg_value(ptr %mat, !909, !DIExpression(), !908)
    #dbg_value(ptr %v, !910, !DIExpression(), !908)
    #dbg_value(i32 0, !911, !DIExpression(), !908)
    #dbg_value(i32 0, !911, !DIExpression(), !908)
  tail call void @pqcrystals_dilithium5_ref_polyvecl_pointwise_acc_montgomery(ptr noundef %t, ptr noundef %mat, ptr noundef %v) #10, !dbg !912
    #dbg_value(i32 1, !911, !DIExpression(), !908)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %t, i32 1024, !dbg !915
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %mat, i32 7168, !dbg !916
  tail call void @pqcrystals_dilithium5_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.1, ptr noundef nonnull %arrayidx1.1, ptr noundef %v) #10, !dbg !912
    #dbg_value(i32 2, !911, !DIExpression(), !908)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %t, i32 2048, !dbg !915
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %mat, i32 14336, !dbg !916
  tail call void @pqcrystals_dilithium5_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.2, ptr noundef nonnull %arrayidx1.2, ptr noundef %v) #10, !dbg !912
    #dbg_value(i32 3, !911, !DIExpression(), !908)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %t, i32 3072, !dbg !915
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %mat, i32 21504, !dbg !916
  tail call void @pqcrystals_dilithium5_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.3, ptr noundef nonnull %arrayidx1.3, ptr noundef %v) #10, !dbg !912
    #dbg_value(i32 4, !911, !DIExpression(), !908)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %t, i32 4096, !dbg !915
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %mat, i32 28672, !dbg !916
  tail call void @pqcrystals_dilithium5_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.4, ptr noundef nonnull %arrayidx1.4, ptr noundef %v) #10, !dbg !912
    #dbg_value(i32 5, !911, !DIExpression(), !908)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %t, i32 5120, !dbg !915
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %mat, i32 35840, !dbg !916
  tail call void @pqcrystals_dilithium5_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.5, ptr noundef nonnull %arrayidx1.5, ptr noundef %v) #10, !dbg !912
    #dbg_value(i32 6, !911, !DIExpression(), !908)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %t, i32 6144, !dbg !915
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %mat, i32 43008, !dbg !916
  tail call void @pqcrystals_dilithium5_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.6, ptr noundef nonnull %arrayidx1.6, ptr noundef %v) #10, !dbg !912
    #dbg_value(i32 7, !911, !DIExpression(), !908)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %t, i32 7168, !dbg !915
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %mat, i32 50176, !dbg !916
  tail call void @pqcrystals_dilithium5_ref_polyvecl_pointwise_acc_montgomery(ptr noundef nonnull %arrayidx.7, ptr noundef nonnull %arrayidx1.7, ptr noundef %v) #10, !dbg !912
    #dbg_value(i32 8, !911, !DIExpression(), !908)
  ret void, !dbg !917
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyvecl_pointwise_acc_montgomery(ptr nocapture noundef %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !918 {
entry:
  %t = alloca [256 x i32], align 4
    #dbg_value(ptr %w, !921, !DIExpression(), !922)
    #dbg_value(ptr %u, !923, !DIExpression(), !922)
    #dbg_value(ptr %v, !924, !DIExpression(), !922)
    #dbg_declare(ptr %t, !925, !DIExpression(), !926)
    #dbg_value(ptr %w, !927, !DIExpression(), !933)
    #dbg_value(ptr %u, !935, !DIExpression(), !933)
    #dbg_value(ptr %v, !936, !DIExpression(), !933)
    #dbg_value(i32 0, !937, !DIExpression(), !933)
  br label %for.body.i, !dbg !938

for.body.i:                                       ; preds = %for.body.i, %entry
  %i.05.i = phi i32 [ 0, %entry ], [ %inc.i, %for.body.i ]
    #dbg_value(i32 %i.05.i, !937, !DIExpression(), !933)
  %arrayidx.i = getelementptr inbounds nuw [256 x i32], ptr %u, i32 0, i32 %i.05.i, !dbg !940
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !940
  %conv.i = sext i32 %0 to i64, !dbg !942
  %arrayidx1.i = getelementptr inbounds nuw [256 x i32], ptr %v, i32 0, i32 %i.05.i, !dbg !943
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !943
  %conv2.i = sext i32 %1 to i64, !dbg !943
  %mul.i = mul nsw i64 %conv2.i, %conv.i, !dbg !944
    #dbg_value(i64 %mul.i, !945, !DIExpression(), !950)
  %2 = trunc i64 %mul.i to i32, !dbg !952
  %conv2.i.i = mul i32 %2, 58728449, !dbg !952
    #dbg_value(i32 %conv2.i.i, !953, !DIExpression(), !950)
  %conv3.i.i = sext i32 %conv2.i.i to i64, !dbg !954
  %mul4.neg.i.i = mul nsw i64 %conv3.i.i, -8380417, !dbg !955
  %sub.i.i = add nsw i64 %mul4.neg.i.i, %mul.i, !dbg !956
  %shr.i.i = lshr i64 %sub.i.i, 32, !dbg !957
  %conv5.i.i = trunc nuw i64 %shr.i.i to i32, !dbg !958
    #dbg_value(i32 %conv5.i.i, !953, !DIExpression(), !950)
  %arrayidx3.i = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i, !dbg !959
  store i32 %conv5.i.i, ptr %arrayidx3.i, align 4, !dbg !960
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !961
    #dbg_value(i32 %inc.i, !937, !DIExpression(), !933)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !962
  br i1 %exitcond.not.i, label %for.body.i8.preheader, label %for.body.i, !dbg !938, !llvm.loop !963

for.body.i8.preheader:                            ; preds = %for.body.i, %pqcrystals_dilithium5_ref_poly_add.exit
  %i.031 = phi i32 [ %inc, %pqcrystals_dilithium5_ref_poly_add.exit ], [ 1, %for.body.i ]
    #dbg_value(i32 %i.031, !965, !DIExpression(), !922)
  br label %for.body.i8, !dbg !966

for.body.i8:                                      ; preds = %for.body.i8.preheader, %for.body.i8
  %i.05.i9 = phi i32 [ %inc.i22, %for.body.i8 ], [ 0, %for.body.i8.preheader ]
    #dbg_value(i32 %i.05.i9, !937, !DIExpression(), !971)
  %arrayidx.i10 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %u, i32 0, i32 %i.031, i32 %i.05.i9, !dbg !972
  %3 = load i32, ptr %arrayidx.i10, align 4, !dbg !972
  %conv.i11 = sext i32 %3 to i64, !dbg !973
  %arrayidx1.i12 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 %i.031, i32 %i.05.i9, !dbg !974
  %4 = load i32, ptr %arrayidx1.i12, align 4, !dbg !974
  %conv2.i13 = sext i32 %4 to i64, !dbg !974
  %mul.i14 = mul nsw i64 %conv2.i13, %conv.i11, !dbg !975
    #dbg_value(i64 %mul.i14, !945, !DIExpression(), !976)
  %5 = trunc i64 %mul.i14 to i32, !dbg !978
  %conv2.i.i15 = mul i32 %5, 58728449, !dbg !978
    #dbg_value(i32 %conv2.i.i15, !953, !DIExpression(), !976)
  %conv3.i.i16 = sext i32 %conv2.i.i15 to i64, !dbg !979
  %mul4.neg.i.i17 = mul nsw i64 %conv3.i.i16, -8380417, !dbg !980
  %sub.i.i18 = add nsw i64 %mul4.neg.i.i17, %mul.i14, !dbg !981
  %shr.i.i19 = lshr i64 %sub.i.i18, 32, !dbg !982
  %conv5.i.i20 = trunc nuw i64 %shr.i.i19 to i32, !dbg !983
    #dbg_value(i32 %conv5.i.i20, !953, !DIExpression(), !976)
  %arrayidx3.i21 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i9, !dbg !984
  store i32 %conv5.i.i20, ptr %arrayidx3.i21, align 4, !dbg !985
  %inc.i22 = add nuw nsw i32 %i.05.i9, 1, !dbg !986
    #dbg_value(i32 %inc.i22, !937, !DIExpression(), !971)
  %exitcond.not.i23 = icmp eq i32 %inc.i22, 256, !dbg !987
  br i1 %exitcond.not.i23, label %for.body.i25, label %for.body.i8, !dbg !966, !llvm.loop !988

for.body.i25:                                     ; preds = %for.body.i8, %for.body.i25
  %i.05.i26 = phi i32 [ %inc.i29, %for.body.i25 ], [ 0, %for.body.i8 ]
    #dbg_value(i32 %i.05.i26, !990, !DIExpression(), !992)
  %arrayidx.i27 = getelementptr inbounds nuw [256 x i32], ptr %w, i32 0, i32 %i.05.i26, !dbg !994
  %6 = load i32, ptr %arrayidx.i27, align 4, !dbg !994
  %arrayidx1.i28 = getelementptr inbounds nuw [256 x i32], ptr %t, i32 0, i32 %i.05.i26, !dbg !997
  %7 = load i32, ptr %arrayidx1.i28, align 4, !dbg !997
  %add.i = add nsw i32 %7, %6, !dbg !998
  store i32 %add.i, ptr %arrayidx.i27, align 4, !dbg !999
  %inc.i29 = add nuw nsw i32 %i.05.i26, 1, !dbg !1000
    #dbg_value(i32 %inc.i29, !990, !DIExpression(), !992)
  %exitcond.not.i30 = icmp eq i32 %inc.i29, 256, !dbg !1001
  br i1 %exitcond.not.i30, label %pqcrystals_dilithium5_ref_poly_add.exit, label %for.body.i25, !dbg !1002, !llvm.loop !1003

pqcrystals_dilithium5_ref_poly_add.exit:          ; preds = %for.body.i25
  %inc = add nuw nsw i32 %i.031, 1, !dbg !1005
    #dbg_value(i32 %inc, !965, !DIExpression(), !922)
  %exitcond.not = icmp eq i32 %inc, 7, !dbg !1006
  br i1 %exitcond.not, label %for.end, label %for.body.i8.preheader, !dbg !1007, !llvm.loop !1008

for.end:                                          ; preds = %pqcrystals_dilithium5_ref_poly_add.exit
  ret void, !dbg !1010
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyvecl_uniform_eta(ptr nocapture noundef writeonly %v, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1011 {
entry:
    #dbg_value(ptr %v, !1014, !DIExpression(), !1015)
    #dbg_value(ptr %seed, !1016, !DIExpression(), !1015)
    #dbg_value(i16 %nonce, !1017, !DIExpression(), !1015)
    #dbg_value(i32 0, !1018, !DIExpression(), !1015)
    #dbg_value(i32 0, !1018, !DIExpression(), !1015)
    #dbg_value(i16 %nonce, !1017, !DIExpression(), !1015)
  %inc = add i16 %nonce, 1, !dbg !1019
    #dbg_value(i16 %inc, !1017, !DIExpression(), !1015)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef %v, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1022
    #dbg_value(i32 1, !1018, !DIExpression(), !1015)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1023
  %inc.1 = add i16 %nonce, 2, !dbg !1019
    #dbg_value(i16 %inc.1, !1017, !DIExpression(), !1015)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.1, ptr noundef %seed, i16 noundef zeroext %inc) #10, !dbg !1022
    #dbg_value(i32 2, !1018, !DIExpression(), !1015)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1023
  %inc.2 = add i16 %nonce, 3, !dbg !1019
    #dbg_value(i16 %inc.2, !1017, !DIExpression(), !1015)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.2, ptr noundef %seed, i16 noundef zeroext %inc.1) #10, !dbg !1022
    #dbg_value(i32 3, !1018, !DIExpression(), !1015)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1023
  %inc.3 = add i16 %nonce, 4, !dbg !1019
    #dbg_value(i16 %inc.3, !1017, !DIExpression(), !1015)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.3, ptr noundef %seed, i16 noundef zeroext %inc.2) #10, !dbg !1022
    #dbg_value(i32 4, !1018, !DIExpression(), !1015)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1023
  %inc.4 = add i16 %nonce, 5, !dbg !1019
    #dbg_value(i16 %inc.4, !1017, !DIExpression(), !1015)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.4, ptr noundef %seed, i16 noundef zeroext %inc.3) #10, !dbg !1022
    #dbg_value(i32 5, !1018, !DIExpression(), !1015)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1023
  %inc.5 = add i16 %nonce, 6, !dbg !1019
    #dbg_value(i16 %inc.5, !1017, !DIExpression(), !1015)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.5, ptr noundef %seed, i16 noundef zeroext %inc.4) #10, !dbg !1022
    #dbg_value(i32 6, !1018, !DIExpression(), !1015)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %v, i32 6144, !dbg !1023
    #dbg_value(i16 %nonce, !1017, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !1015)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.6, ptr noundef %seed, i16 noundef zeroext %inc.5) #10, !dbg !1022
    #dbg_value(i32 7, !1018, !DIExpression(), !1015)
  ret void, !dbg !1024
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyvecl_uniform_gamma1(ptr nocapture noundef writeonly %v, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1025 {
entry:
    #dbg_value(ptr %v, !1026, !DIExpression(), !1027)
    #dbg_value(ptr %seed, !1028, !DIExpression(), !1027)
    #dbg_value(i16 %nonce, !1029, !DIExpression(), !1027)
    #dbg_value(i32 0, !1030, !DIExpression(), !1027)
  %conv = zext i16 %nonce to i32
  %mul = mul nuw nsw i32 %conv, 7
    #dbg_value(i32 0, !1030, !DIExpression(), !1027)
    #dbg_value(i32 0, !1030, !DIExpression(), !1027)
  %conv1 = trunc i32 %mul to i16, !dbg !1031
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_gamma1(ptr noundef %v, ptr noundef %seed, i16 noundef zeroext %conv1) #10, !dbg !1034
    #dbg_value(i32 1, !1030, !DIExpression(), !1027)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1035
  %0 = trunc i32 %mul to i16, !dbg !1031
  %conv1.1 = add i16 %0, 1, !dbg !1031
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.1, ptr noundef %seed, i16 noundef zeroext %conv1.1) #10, !dbg !1034
    #dbg_value(i32 2, !1030, !DIExpression(), !1027)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1035
  %1 = trunc i32 %mul to i16, !dbg !1031
  %conv1.2 = add i16 %1, 2, !dbg !1031
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.2, ptr noundef %seed, i16 noundef zeroext %conv1.2) #10, !dbg !1034
    #dbg_value(i32 3, !1030, !DIExpression(), !1027)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1035
  %2 = trunc i32 %mul to i16, !dbg !1031
  %conv1.3 = add i16 %2, 3, !dbg !1031
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.3, ptr noundef %seed, i16 noundef zeroext %conv1.3) #10, !dbg !1034
    #dbg_value(i32 4, !1030, !DIExpression(), !1027)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1035
  %3 = trunc i32 %mul to i16, !dbg !1031
  %conv1.4 = add i16 %3, 4, !dbg !1031
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.4, ptr noundef %seed, i16 noundef zeroext %conv1.4) #10, !dbg !1034
    #dbg_value(i32 5, !1030, !DIExpression(), !1027)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1035
  %4 = trunc i32 %mul to i16, !dbg !1031
  %conv1.5 = add i16 %4, 5, !dbg !1031
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.5, ptr noundef %seed, i16 noundef zeroext %conv1.5) #10, !dbg !1034
    #dbg_value(i32 6, !1030, !DIExpression(), !1027)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %v, i32 6144, !dbg !1035
  %5 = trunc i32 %mul to i16, !dbg !1031
  %conv1.6 = add i16 %5, 6, !dbg !1031
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_gamma1(ptr noundef nonnull %arrayidx.6, ptr noundef %seed, i16 noundef zeroext %conv1.6) #10, !dbg !1034
    #dbg_value(i32 7, !1030, !DIExpression(), !1027)
  ret void, !dbg !1036
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyvecl_reduce(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1037 {
entry:
    #dbg_value(ptr %v, !1040, !DIExpression(), !1041)
    #dbg_value(i32 0, !1042, !DIExpression(), !1041)
    #dbg_value(i32 0, !1042, !DIExpression(), !1041)
  br label %for.body.i, !dbg !1043

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1049, !DIExpression(), !1050)
  %arrayidx.i = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1051
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1051
    #dbg_value(i32 %0, !1053, !DIExpression(), !1057)
  %add.i.i = add nsw i32 %0, 4194304, !dbg !1059
  %shr.i.i = ashr i32 %add.i.i, 23, !dbg !1060
    #dbg_value(i32 %shr.i.i, !1061, !DIExpression(), !1057)
  %mul.neg.i.i = mul nsw i32 %shr.i.i, -8380417, !dbg !1062
  %sub.i.i = add i32 %mul.neg.i.i, %0, !dbg !1063
    #dbg_value(i32 %sub.i.i, !1061, !DIExpression(), !1057)
  store i32 %sub.i.i, ptr %arrayidx.i, align 4, !dbg !1064
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1065
    #dbg_value(i32 %inc.i, !1049, !DIExpression(), !1050)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1066
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1043, !llvm.loop !1067

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1049, !DIExpression(), !1050)
  %arrayidx.i.1 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1051
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1051
    #dbg_value(i32 %1, !1053, !DIExpression(), !1057)
  %add.i.i.1 = add nsw i32 %1, 4194304, !dbg !1059
  %shr.i.i.1 = ashr i32 %add.i.i.1, 23, !dbg !1060
    #dbg_value(i32 %shr.i.i.1, !1061, !DIExpression(), !1057)
  %mul.neg.i.i.1 = mul nsw i32 %shr.i.i.1, -8380417, !dbg !1062
  %sub.i.i.1 = add i32 %mul.neg.i.i.1, %1, !dbg !1063
    #dbg_value(i32 %sub.i.i.1, !1061, !DIExpression(), !1057)
  store i32 %sub.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1064
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1065
    #dbg_value(i32 %inc.i.1, !1049, !DIExpression(), !1050)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1066
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1043, !llvm.loop !1067

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1049, !DIExpression(), !1050)
  %arrayidx.i.2 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1051
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1051
    #dbg_value(i32 %2, !1053, !DIExpression(), !1057)
  %add.i.i.2 = add nsw i32 %2, 4194304, !dbg !1059
  %shr.i.i.2 = ashr i32 %add.i.i.2, 23, !dbg !1060
    #dbg_value(i32 %shr.i.i.2, !1061, !DIExpression(), !1057)
  %mul.neg.i.i.2 = mul nsw i32 %shr.i.i.2, -8380417, !dbg !1062
  %sub.i.i.2 = add i32 %mul.neg.i.i.2, %2, !dbg !1063
    #dbg_value(i32 %sub.i.i.2, !1061, !DIExpression(), !1057)
  store i32 %sub.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1064
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1065
    #dbg_value(i32 %inc.i.2, !1049, !DIExpression(), !1050)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1066
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1043, !llvm.loop !1067

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1049, !DIExpression(), !1050)
  %arrayidx.i.3 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1051
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1051
    #dbg_value(i32 %3, !1053, !DIExpression(), !1057)
  %add.i.i.3 = add nsw i32 %3, 4194304, !dbg !1059
  %shr.i.i.3 = ashr i32 %add.i.i.3, 23, !dbg !1060
    #dbg_value(i32 %shr.i.i.3, !1061, !DIExpression(), !1057)
  %mul.neg.i.i.3 = mul nsw i32 %shr.i.i.3, -8380417, !dbg !1062
  %sub.i.i.3 = add i32 %mul.neg.i.i.3, %3, !dbg !1063
    #dbg_value(i32 %sub.i.i.3, !1061, !DIExpression(), !1057)
  store i32 %sub.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1064
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1065
    #dbg_value(i32 %inc.i.3, !1049, !DIExpression(), !1050)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1066
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1043, !llvm.loop !1067

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1049, !DIExpression(), !1050)
  %arrayidx.i.4 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1051
  %4 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1051
    #dbg_value(i32 %4, !1053, !DIExpression(), !1057)
  %add.i.i.4 = add nsw i32 %4, 4194304, !dbg !1059
  %shr.i.i.4 = ashr i32 %add.i.i.4, 23, !dbg !1060
    #dbg_value(i32 %shr.i.i.4, !1061, !DIExpression(), !1057)
  %mul.neg.i.i.4 = mul nsw i32 %shr.i.i.4, -8380417, !dbg !1062
  %sub.i.i.4 = add i32 %mul.neg.i.i.4, %4, !dbg !1063
    #dbg_value(i32 %sub.i.i.4, !1061, !DIExpression(), !1057)
  store i32 %sub.i.i.4, ptr %arrayidx.i.4, align 4, !dbg !1064
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1065
    #dbg_value(i32 %inc.i.4, !1049, !DIExpression(), !1050)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1066
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1043, !llvm.loop !1067

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1049, !DIExpression(), !1050)
  %arrayidx.i.5 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1051
  %5 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1051
    #dbg_value(i32 %5, !1053, !DIExpression(), !1057)
  %add.i.i.5 = add nsw i32 %5, 4194304, !dbg !1059
  %shr.i.i.5 = ashr i32 %add.i.i.5, 23, !dbg !1060
    #dbg_value(i32 %shr.i.i.5, !1061, !DIExpression(), !1057)
  %mul.neg.i.i.5 = mul nsw i32 %shr.i.i.5, -8380417, !dbg !1062
  %sub.i.i.5 = add i32 %mul.neg.i.i.5, %5, !dbg !1063
    #dbg_value(i32 %sub.i.i.5, !1061, !DIExpression(), !1057)
  store i32 %sub.i.i.5, ptr %arrayidx.i.5, align 4, !dbg !1064
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1065
    #dbg_value(i32 %inc.i.5, !1049, !DIExpression(), !1050)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1066
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1043, !llvm.loop !1067

for.body.i.6:                                     ; preds = %for.body.i.5, %for.body.i.6
  %i.05.i.6 = phi i32 [ %inc.i.6, %for.body.i.6 ], [ 0, %for.body.i.5 ]
    #dbg_value(i32 %i.05.i.6, !1049, !DIExpression(), !1050)
  %arrayidx.i.6 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.05.i.6, !dbg !1051
  %6 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1051
    #dbg_value(i32 %6, !1053, !DIExpression(), !1057)
  %add.i.i.6 = add nsw i32 %6, 4194304, !dbg !1059
  %shr.i.i.6 = ashr i32 %add.i.i.6, 23, !dbg !1060
    #dbg_value(i32 %shr.i.i.6, !1061, !DIExpression(), !1057)
  %mul.neg.i.i.6 = mul nsw i32 %shr.i.i.6, -8380417, !dbg !1062
  %sub.i.i.6 = add i32 %mul.neg.i.i.6, %6, !dbg !1063
    #dbg_value(i32 %sub.i.i.6, !1061, !DIExpression(), !1057)
  store i32 %sub.i.i.6, ptr %arrayidx.i.6, align 4, !dbg !1064
  %inc.i.6 = add nuw nsw i32 %i.05.i.6, 1, !dbg !1065
    #dbg_value(i32 %inc.i.6, !1049, !DIExpression(), !1050)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1066
  br i1 %exitcond.not.i.6, label %pqcrystals_dilithium5_ref_poly_reduce.exit.6, label %for.body.i.6, !dbg !1043, !llvm.loop !1067

pqcrystals_dilithium5_ref_poly_reduce.exit.6:     ; preds = %for.body.i.6
    #dbg_value(i32 7, !1042, !DIExpression(), !1041)
  ret void, !dbg !1069
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyvecl_add(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1070 {
entry:
    #dbg_value(ptr %w, !1073, !DIExpression(), !1074)
    #dbg_value(ptr %u, !1075, !DIExpression(), !1074)
    #dbg_value(ptr %v, !1076, !DIExpression(), !1074)
    #dbg_value(i32 0, !1077, !DIExpression(), !1074)
    #dbg_value(i32 0, !1077, !DIExpression(), !1074)
  br label %for.body.i, !dbg !1078

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !990, !DIExpression(), !1082)
  %arrayidx.i = getelementptr inbounds nuw [7 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1083
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1083
  %arrayidx1.i = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1084
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1084
  %add.i = add nsw i32 %1, %0, !dbg !1085
  %arrayidx2.i = getelementptr inbounds nuw [7 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1086
  store i32 %add.i, ptr %arrayidx2.i, align 4, !dbg !1087
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1088
    #dbg_value(i32 %inc.i, !990, !DIExpression(), !1082)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1089
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1078, !llvm.loop !1090

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !990, !DIExpression(), !1082)
  %arrayidx.i.1 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1083
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1083
  %arrayidx1.i.1 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1084
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1084
  %add.i.1 = add nsw i32 %3, %2, !dbg !1085
  %arrayidx2.i.1 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1086
  store i32 %add.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1087
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1088
    #dbg_value(i32 %inc.i.1, !990, !DIExpression(), !1082)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1089
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1078, !llvm.loop !1090

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !990, !DIExpression(), !1082)
  %arrayidx.i.2 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1083
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1083
  %arrayidx1.i.2 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1084
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1084
  %add.i.2 = add nsw i32 %5, %4, !dbg !1085
  %arrayidx2.i.2 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1086
  store i32 %add.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1087
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1088
    #dbg_value(i32 %inc.i.2, !990, !DIExpression(), !1082)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1089
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1078, !llvm.loop !1090

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !990, !DIExpression(), !1082)
  %arrayidx.i.3 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1083
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1083
  %arrayidx1.i.3 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1084
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1084
  %add.i.3 = add nsw i32 %7, %6, !dbg !1085
  %arrayidx2.i.3 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1086
  store i32 %add.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1087
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1088
    #dbg_value(i32 %inc.i.3, !990, !DIExpression(), !1082)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1089
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1078, !llvm.loop !1090

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !990, !DIExpression(), !1082)
  %arrayidx.i.4 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %u, i32 0, i32 4, i32 %i.05.i.4, !dbg !1083
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1083
  %arrayidx1.i.4 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1084
  %9 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1084
  %add.i.4 = add nsw i32 %9, %8, !dbg !1085
  %arrayidx2.i.4 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %w, i32 0, i32 4, i32 %i.05.i.4, !dbg !1086
  store i32 %add.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1087
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1088
    #dbg_value(i32 %inc.i.4, !990, !DIExpression(), !1082)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1089
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1078, !llvm.loop !1090

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !990, !DIExpression(), !1082)
  %arrayidx.i.5 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %u, i32 0, i32 5, i32 %i.05.i.5, !dbg !1083
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1083
  %arrayidx1.i.5 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1084
  %11 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1084
  %add.i.5 = add nsw i32 %11, %10, !dbg !1085
  %arrayidx2.i.5 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %w, i32 0, i32 5, i32 %i.05.i.5, !dbg !1086
  store i32 %add.i.5, ptr %arrayidx2.i.5, align 4, !dbg !1087
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1088
    #dbg_value(i32 %inc.i.5, !990, !DIExpression(), !1082)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1089
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1078, !llvm.loop !1090

for.body.i.6:                                     ; preds = %for.body.i.5, %for.body.i.6
  %i.05.i.6 = phi i32 [ %inc.i.6, %for.body.i.6 ], [ 0, %for.body.i.5 ]
    #dbg_value(i32 %i.05.i.6, !990, !DIExpression(), !1082)
  %arrayidx.i.6 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %u, i32 0, i32 6, i32 %i.05.i.6, !dbg !1083
  %12 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1083
  %arrayidx1.i.6 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.05.i.6, !dbg !1084
  %13 = load i32, ptr %arrayidx1.i.6, align 4, !dbg !1084
  %add.i.6 = add nsw i32 %13, %12, !dbg !1085
  %arrayidx2.i.6 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %w, i32 0, i32 6, i32 %i.05.i.6, !dbg !1086
  store i32 %add.i.6, ptr %arrayidx2.i.6, align 4, !dbg !1087
  %inc.i.6 = add nuw nsw i32 %i.05.i.6, 1, !dbg !1088
    #dbg_value(i32 %inc.i.6, !990, !DIExpression(), !1082)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1089
  br i1 %exitcond.not.i.6, label %pqcrystals_dilithium5_ref_poly_add.exit.6, label %for.body.i.6, !dbg !1078, !llvm.loop !1090

pqcrystals_dilithium5_ref_poly_add.exit.6:        ; preds = %for.body.i.6
    #dbg_value(i32 7, !1077, !DIExpression(), !1074)
  ret void, !dbg !1092
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyvecl_ntt(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1093 {
entry:
    #dbg_value(ptr %v, !1094, !DIExpression(), !1095)
    #dbg_value(i32 0, !1096, !DIExpression(), !1095)
    #dbg_value(i32 0, !1096, !DIExpression(), !1095)
    #dbg_value(ptr %v, !550, !DIExpression(), !1097)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef %v) #10, !dbg !1101
    #dbg_value(i32 1, !1096, !DIExpression(), !1095)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1102
    #dbg_value(ptr %arrayidx.1, !550, !DIExpression(), !1097)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.1) #10, !dbg !1101
    #dbg_value(i32 2, !1096, !DIExpression(), !1095)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1102
    #dbg_value(ptr %arrayidx.2, !550, !DIExpression(), !1097)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.2) #10, !dbg !1101
    #dbg_value(i32 3, !1096, !DIExpression(), !1095)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1102
    #dbg_value(ptr %arrayidx.3, !550, !DIExpression(), !1097)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.3) #10, !dbg !1101
    #dbg_value(i32 4, !1096, !DIExpression(), !1095)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1102
    #dbg_value(ptr %arrayidx.4, !550, !DIExpression(), !1097)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.4) #10, !dbg !1101
    #dbg_value(i32 5, !1096, !DIExpression(), !1095)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1102
    #dbg_value(ptr %arrayidx.5, !550, !DIExpression(), !1097)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.5) #10, !dbg !1101
    #dbg_value(i32 6, !1096, !DIExpression(), !1095)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %v, i32 6144, !dbg !1102
    #dbg_value(ptr %arrayidx.6, !550, !DIExpression(), !1097)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.6) #10, !dbg !1101
    #dbg_value(i32 7, !1096, !DIExpression(), !1095)
  ret void, !dbg !1103
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyvecl_invntt_tomont(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1104 {
entry:
    #dbg_value(ptr %v, !1105, !DIExpression(), !1106)
    #dbg_value(i32 0, !1107, !DIExpression(), !1106)
    #dbg_value(i32 0, !1107, !DIExpression(), !1106)
    #dbg_value(ptr %v, !1108, !DIExpression(), !1110)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef %v) #10, !dbg !1114
    #dbg_value(i32 1, !1107, !DIExpression(), !1106)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1115
    #dbg_value(ptr %arrayidx.1, !1108, !DIExpression(), !1110)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.1) #10, !dbg !1114
    #dbg_value(i32 2, !1107, !DIExpression(), !1106)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1115
    #dbg_value(ptr %arrayidx.2, !1108, !DIExpression(), !1110)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.2) #10, !dbg !1114
    #dbg_value(i32 3, !1107, !DIExpression(), !1106)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1115
    #dbg_value(ptr %arrayidx.3, !1108, !DIExpression(), !1110)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.3) #10, !dbg !1114
    #dbg_value(i32 4, !1107, !DIExpression(), !1106)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1115
    #dbg_value(ptr %arrayidx.4, !1108, !DIExpression(), !1110)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.4) #10, !dbg !1114
    #dbg_value(i32 5, !1107, !DIExpression(), !1106)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1115
    #dbg_value(ptr %arrayidx.5, !1108, !DIExpression(), !1110)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.5) #10, !dbg !1114
    #dbg_value(i32 6, !1107, !DIExpression(), !1106)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %v, i32 6144, !dbg !1115
    #dbg_value(ptr %arrayidx.6, !1108, !DIExpression(), !1110)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.6) #10, !dbg !1114
    #dbg_value(i32 7, !1107, !DIExpression(), !1106)
  ret void, !dbg !1116
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyvecl_pointwise_poly_montgomery(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1117 {
entry:
    #dbg_value(ptr %r, !1120, !DIExpression(), !1121)
    #dbg_value(ptr %a, !1122, !DIExpression(), !1121)
    #dbg_value(ptr %v, !1123, !DIExpression(), !1121)
    #dbg_value(i32 0, !1124, !DIExpression(), !1121)
    #dbg_value(i32 0, !1124, !DIExpression(), !1121)
  br label %for.body.i, !dbg !1125

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !937, !DIExpression(), !1129)
  %arrayidx.i = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i, !dbg !1130
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1130
  %conv.i = sext i32 %0 to i64, !dbg !1131
  %arrayidx1.i = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1132
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1132
  %conv2.i = sext i32 %1 to i64, !dbg !1132
  %mul.i = mul nsw i64 %conv2.i, %conv.i, !dbg !1133
    #dbg_value(i64 %mul.i, !945, !DIExpression(), !1134)
  %2 = trunc i64 %mul.i to i32, !dbg !1136
  %conv2.i.i = mul i32 %2, 58728449, !dbg !1136
    #dbg_value(i32 %conv2.i.i, !953, !DIExpression(), !1134)
  %conv3.i.i = sext i32 %conv2.i.i to i64, !dbg !1137
  %mul4.neg.i.i = mul nsw i64 %conv3.i.i, -8380417, !dbg !1138
  %sub.i.i = add nsw i64 %mul4.neg.i.i, %mul.i, !dbg !1139
  %shr.i.i = lshr i64 %sub.i.i, 32, !dbg !1140
  %conv5.i.i = trunc nuw i64 %shr.i.i to i32, !dbg !1141
    #dbg_value(i32 %conv5.i.i, !953, !DIExpression(), !1134)
  %arrayidx3.i = getelementptr inbounds nuw [7 x [256 x i32]], ptr %r, i32 0, i32 0, i32 %i.05.i, !dbg !1142
  store i32 %conv5.i.i, ptr %arrayidx3.i, align 4, !dbg !1143
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1144
    #dbg_value(i32 %inc.i, !937, !DIExpression(), !1129)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1145
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1125, !llvm.loop !1146

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !937, !DIExpression(), !1129)
  %arrayidx.i.1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.1, !dbg !1130
  %3 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1130
  %conv.i.1 = sext i32 %3 to i64, !dbg !1131
  %arrayidx1.i.1 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1132
  %4 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1132
  %conv2.i.1 = sext i32 %4 to i64, !dbg !1132
  %mul.i.1 = mul nsw i64 %conv2.i.1, %conv.i.1, !dbg !1133
    #dbg_value(i64 %mul.i.1, !945, !DIExpression(), !1134)
  %5 = trunc i64 %mul.i.1 to i32, !dbg !1136
  %conv2.i.i.1 = mul i32 %5, 58728449, !dbg !1136
    #dbg_value(i32 %conv2.i.i.1, !953, !DIExpression(), !1134)
  %conv3.i.i.1 = sext i32 %conv2.i.i.1 to i64, !dbg !1137
  %mul4.neg.i.i.1 = mul nsw i64 %conv3.i.i.1, -8380417, !dbg !1138
  %sub.i.i.1 = add nsw i64 %mul4.neg.i.i.1, %mul.i.1, !dbg !1139
  %shr.i.i.1 = lshr i64 %sub.i.i.1, 32, !dbg !1140
  %conv5.i.i.1 = trunc nuw i64 %shr.i.i.1 to i32, !dbg !1141
    #dbg_value(i32 %conv5.i.i.1, !953, !DIExpression(), !1134)
  %arrayidx3.i.1 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %r, i32 0, i32 1, i32 %i.05.i.1, !dbg !1142
  store i32 %conv5.i.i.1, ptr %arrayidx3.i.1, align 4, !dbg !1143
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1144
    #dbg_value(i32 %inc.i.1, !937, !DIExpression(), !1129)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1145
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1125, !llvm.loop !1146

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !937, !DIExpression(), !1129)
  %arrayidx.i.2 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.2, !dbg !1130
  %6 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1130
  %conv.i.2 = sext i32 %6 to i64, !dbg !1131
  %arrayidx1.i.2 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1132
  %7 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1132
  %conv2.i.2 = sext i32 %7 to i64, !dbg !1132
  %mul.i.2 = mul nsw i64 %conv2.i.2, %conv.i.2, !dbg !1133
    #dbg_value(i64 %mul.i.2, !945, !DIExpression(), !1134)
  %8 = trunc i64 %mul.i.2 to i32, !dbg !1136
  %conv2.i.i.2 = mul i32 %8, 58728449, !dbg !1136
    #dbg_value(i32 %conv2.i.i.2, !953, !DIExpression(), !1134)
  %conv3.i.i.2 = sext i32 %conv2.i.i.2 to i64, !dbg !1137
  %mul4.neg.i.i.2 = mul nsw i64 %conv3.i.i.2, -8380417, !dbg !1138
  %sub.i.i.2 = add nsw i64 %mul4.neg.i.i.2, %mul.i.2, !dbg !1139
  %shr.i.i.2 = lshr i64 %sub.i.i.2, 32, !dbg !1140
  %conv5.i.i.2 = trunc nuw i64 %shr.i.i.2 to i32, !dbg !1141
    #dbg_value(i32 %conv5.i.i.2, !953, !DIExpression(), !1134)
  %arrayidx3.i.2 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %r, i32 0, i32 2, i32 %i.05.i.2, !dbg !1142
  store i32 %conv5.i.i.2, ptr %arrayidx3.i.2, align 4, !dbg !1143
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1144
    #dbg_value(i32 %inc.i.2, !937, !DIExpression(), !1129)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1145
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1125, !llvm.loop !1146

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !937, !DIExpression(), !1129)
  %arrayidx.i.3 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.3, !dbg !1130
  %9 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1130
  %conv.i.3 = sext i32 %9 to i64, !dbg !1131
  %arrayidx1.i.3 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1132
  %10 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1132
  %conv2.i.3 = sext i32 %10 to i64, !dbg !1132
  %mul.i.3 = mul nsw i64 %conv2.i.3, %conv.i.3, !dbg !1133
    #dbg_value(i64 %mul.i.3, !945, !DIExpression(), !1134)
  %11 = trunc i64 %mul.i.3 to i32, !dbg !1136
  %conv2.i.i.3 = mul i32 %11, 58728449, !dbg !1136
    #dbg_value(i32 %conv2.i.i.3, !953, !DIExpression(), !1134)
  %conv3.i.i.3 = sext i32 %conv2.i.i.3 to i64, !dbg !1137
  %mul4.neg.i.i.3 = mul nsw i64 %conv3.i.i.3, -8380417, !dbg !1138
  %sub.i.i.3 = add nsw i64 %mul4.neg.i.i.3, %mul.i.3, !dbg !1139
  %shr.i.i.3 = lshr i64 %sub.i.i.3, 32, !dbg !1140
  %conv5.i.i.3 = trunc nuw i64 %shr.i.i.3 to i32, !dbg !1141
    #dbg_value(i32 %conv5.i.i.3, !953, !DIExpression(), !1134)
  %arrayidx3.i.3 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %r, i32 0, i32 3, i32 %i.05.i.3, !dbg !1142
  store i32 %conv5.i.i.3, ptr %arrayidx3.i.3, align 4, !dbg !1143
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1144
    #dbg_value(i32 %inc.i.3, !937, !DIExpression(), !1129)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1145
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1125, !llvm.loop !1146

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !937, !DIExpression(), !1129)
  %arrayidx.i.4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.4, !dbg !1130
  %12 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1130
  %conv.i.4 = sext i32 %12 to i64, !dbg !1131
  %arrayidx1.i.4 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1132
  %13 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1132
  %conv2.i.4 = sext i32 %13 to i64, !dbg !1132
  %mul.i.4 = mul nsw i64 %conv2.i.4, %conv.i.4, !dbg !1133
    #dbg_value(i64 %mul.i.4, !945, !DIExpression(), !1134)
  %14 = trunc i64 %mul.i.4 to i32, !dbg !1136
  %conv2.i.i.4 = mul i32 %14, 58728449, !dbg !1136
    #dbg_value(i32 %conv2.i.i.4, !953, !DIExpression(), !1134)
  %conv3.i.i.4 = sext i32 %conv2.i.i.4 to i64, !dbg !1137
  %mul4.neg.i.i.4 = mul nsw i64 %conv3.i.i.4, -8380417, !dbg !1138
  %sub.i.i.4 = add nsw i64 %mul4.neg.i.i.4, %mul.i.4, !dbg !1139
  %shr.i.i.4 = lshr i64 %sub.i.i.4, 32, !dbg !1140
  %conv5.i.i.4 = trunc nuw i64 %shr.i.i.4 to i32, !dbg !1141
    #dbg_value(i32 %conv5.i.i.4, !953, !DIExpression(), !1134)
  %arrayidx3.i.4 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %r, i32 0, i32 4, i32 %i.05.i.4, !dbg !1142
  store i32 %conv5.i.i.4, ptr %arrayidx3.i.4, align 4, !dbg !1143
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1144
    #dbg_value(i32 %inc.i.4, !937, !DIExpression(), !1129)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1145
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1125, !llvm.loop !1146

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !937, !DIExpression(), !1129)
  %arrayidx.i.5 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.5, !dbg !1130
  %15 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1130
  %conv.i.5 = sext i32 %15 to i64, !dbg !1131
  %arrayidx1.i.5 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1132
  %16 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1132
  %conv2.i.5 = sext i32 %16 to i64, !dbg !1132
  %mul.i.5 = mul nsw i64 %conv2.i.5, %conv.i.5, !dbg !1133
    #dbg_value(i64 %mul.i.5, !945, !DIExpression(), !1134)
  %17 = trunc i64 %mul.i.5 to i32, !dbg !1136
  %conv2.i.i.5 = mul i32 %17, 58728449, !dbg !1136
    #dbg_value(i32 %conv2.i.i.5, !953, !DIExpression(), !1134)
  %conv3.i.i.5 = sext i32 %conv2.i.i.5 to i64, !dbg !1137
  %mul4.neg.i.i.5 = mul nsw i64 %conv3.i.i.5, -8380417, !dbg !1138
  %sub.i.i.5 = add nsw i64 %mul4.neg.i.i.5, %mul.i.5, !dbg !1139
  %shr.i.i.5 = lshr i64 %sub.i.i.5, 32, !dbg !1140
  %conv5.i.i.5 = trunc nuw i64 %shr.i.i.5 to i32, !dbg !1141
    #dbg_value(i32 %conv5.i.i.5, !953, !DIExpression(), !1134)
  %arrayidx3.i.5 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %r, i32 0, i32 5, i32 %i.05.i.5, !dbg !1142
  store i32 %conv5.i.i.5, ptr %arrayidx3.i.5, align 4, !dbg !1143
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1144
    #dbg_value(i32 %inc.i.5, !937, !DIExpression(), !1129)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1145
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1125, !llvm.loop !1146

for.body.i.6:                                     ; preds = %for.body.i.5, %for.body.i.6
  %i.05.i.6 = phi i32 [ %inc.i.6, %for.body.i.6 ], [ 0, %for.body.i.5 ]
    #dbg_value(i32 %i.05.i.6, !937, !DIExpression(), !1129)
  %arrayidx.i.6 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i.6, !dbg !1130
  %18 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1130
  %conv.i.6 = sext i32 %18 to i64, !dbg !1131
  %arrayidx1.i.6 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.05.i.6, !dbg !1132
  %19 = load i32, ptr %arrayidx1.i.6, align 4, !dbg !1132
  %conv2.i.6 = sext i32 %19 to i64, !dbg !1132
  %mul.i.6 = mul nsw i64 %conv2.i.6, %conv.i.6, !dbg !1133
    #dbg_value(i64 %mul.i.6, !945, !DIExpression(), !1134)
  %20 = trunc i64 %mul.i.6 to i32, !dbg !1136
  %conv2.i.i.6 = mul i32 %20, 58728449, !dbg !1136
    #dbg_value(i32 %conv2.i.i.6, !953, !DIExpression(), !1134)
  %conv3.i.i.6 = sext i32 %conv2.i.i.6 to i64, !dbg !1137
  %mul4.neg.i.i.6 = mul nsw i64 %conv3.i.i.6, -8380417, !dbg !1138
  %sub.i.i.6 = add nsw i64 %mul4.neg.i.i.6, %mul.i.6, !dbg !1139
  %shr.i.i.6 = lshr i64 %sub.i.i.6, 32, !dbg !1140
  %conv5.i.i.6 = trunc nuw i64 %shr.i.i.6 to i32, !dbg !1141
    #dbg_value(i32 %conv5.i.i.6, !953, !DIExpression(), !1134)
  %arrayidx3.i.6 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %r, i32 0, i32 6, i32 %i.05.i.6, !dbg !1142
  store i32 %conv5.i.i.6, ptr %arrayidx3.i.6, align 4, !dbg !1143
  %inc.i.6 = add nuw nsw i32 %i.05.i.6, 1, !dbg !1144
    #dbg_value(i32 %inc.i.6, !937, !DIExpression(), !1129)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1145
  br i1 %exitcond.not.i.6, label %pqcrystals_dilithium5_ref_poly_pointwise_montgomery.exit.6, label %for.body.i.6, !dbg !1125, !llvm.loop !1146

pqcrystals_dilithium5_ref_poly_pointwise_montgomery.exit.6: ; preds = %for.body.i.6
    #dbg_value(i32 7, !1124, !DIExpression(), !1121)
  ret void, !dbg !1148
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium5_ref_polyvecl_chknorm(ptr nocapture noundef readonly %v, i32 noundef %bound) local_unnamed_addr #3 !dbg !1149 {
entry:
    #dbg_value(ptr %v, !1152, !DIExpression(), !1153)
    #dbg_value(i32 %bound, !1154, !DIExpression(), !1153)
    #dbg_value(i32 0, !1155, !DIExpression(), !1153)
  %cmp.i = icmp sgt i32 %bound, 1047552
  br i1 %cmp.i, label %return, label %for.body.i, !dbg !1156

for.cond.i:                                       ; preds = %for.body.i
  %inc.i = add nuw nsw i32 %i.09.i, 1, !dbg !1165
    #dbg_value(i32 %inc.i, !1168, !DIExpression(), !1169)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1170
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1171, !llvm.loop !1172

for.body.i:                                       ; preds = %entry, %for.cond.i
  %i.09.i = phi i32 [ %inc.i, %for.cond.i ], [ 0, %entry ]
    #dbg_value(i32 %i.09.i, !1168, !DIExpression(), !1169)
  %arrayidx.i = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.09.i, !dbg !1174
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1174
    #dbg_value(i32 %0, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1169)
  %1 = tail call i32 @llvm.smin.i32(i32 %0, i32 0), !dbg !1177
  %and.i = shl i32 %1, 1, !dbg !1177
  %sub.i = sub nsw i32 %0, %and.i, !dbg !1178
    #dbg_value(i32 %sub.i, !1176, !DIExpression(), !1169)
  %cmp4.not.i = icmp slt i32 %sub.i, %bound, !dbg !1179
    #dbg_value(i32 %i.09.i, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1169)
  br i1 %cmp4.not.i, label %for.cond.i, label %return, !dbg !1179

for.body.i.1:                                     ; preds = %for.cond.i, %for.cond.i.1
  %i.09.i.1 = phi i32 [ %inc.i.1, %for.cond.i.1 ], [ 0, %for.cond.i ]
    #dbg_value(i32 %i.09.i.1, !1168, !DIExpression(), !1169)
  %arrayidx.i.1 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.09.i.1, !dbg !1174
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1174
    #dbg_value(i32 %2, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1169)
  %3 = tail call i32 @llvm.smin.i32(i32 %2, i32 0), !dbg !1177
  %and.i.1 = shl i32 %3, 1, !dbg !1177
  %sub.i.1 = sub nsw i32 %2, %and.i.1, !dbg !1178
    #dbg_value(i32 %sub.i.1, !1176, !DIExpression(), !1169)
  %cmp4.not.i.1 = icmp slt i32 %sub.i.1, %bound, !dbg !1179
    #dbg_value(i32 %i.09.i.1, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1169)
  br i1 %cmp4.not.i.1, label %for.cond.i.1, label %return, !dbg !1179

for.cond.i.1:                                     ; preds = %for.body.i.1
  %inc.i.1 = add nuw nsw i32 %i.09.i.1, 1, !dbg !1165
    #dbg_value(i32 %inc.i.1, !1168, !DIExpression(), !1169)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1170
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1171, !llvm.loop !1172

for.body.i.2:                                     ; preds = %for.cond.i.1, %for.cond.i.2
  %i.09.i.2 = phi i32 [ %inc.i.2, %for.cond.i.2 ], [ 0, %for.cond.i.1 ]
    #dbg_value(i32 %i.09.i.2, !1168, !DIExpression(), !1169)
  %arrayidx.i.2 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.09.i.2, !dbg !1174
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1174
    #dbg_value(i32 %4, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1169)
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 0), !dbg !1177
  %and.i.2 = shl i32 %5, 1, !dbg !1177
  %sub.i.2 = sub nsw i32 %4, %and.i.2, !dbg !1178
    #dbg_value(i32 %sub.i.2, !1176, !DIExpression(), !1169)
  %cmp4.not.i.2 = icmp slt i32 %sub.i.2, %bound, !dbg !1179
    #dbg_value(i32 %i.09.i.2, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1169)
  br i1 %cmp4.not.i.2, label %for.cond.i.2, label %return, !dbg !1179

for.cond.i.2:                                     ; preds = %for.body.i.2
  %inc.i.2 = add nuw nsw i32 %i.09.i.2, 1, !dbg !1165
    #dbg_value(i32 %inc.i.2, !1168, !DIExpression(), !1169)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1170
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1171, !llvm.loop !1172

for.body.i.3:                                     ; preds = %for.cond.i.2, %for.cond.i.3
  %i.09.i.3 = phi i32 [ %inc.i.3, %for.cond.i.3 ], [ 0, %for.cond.i.2 ]
    #dbg_value(i32 %i.09.i.3, !1168, !DIExpression(), !1169)
  %arrayidx.i.3 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.09.i.3, !dbg !1174
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1174
    #dbg_value(i32 %6, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1169)
  %7 = tail call i32 @llvm.smin.i32(i32 %6, i32 0), !dbg !1177
  %and.i.3 = shl i32 %7, 1, !dbg !1177
  %sub.i.3 = sub nsw i32 %6, %and.i.3, !dbg !1178
    #dbg_value(i32 %sub.i.3, !1176, !DIExpression(), !1169)
  %cmp4.not.i.3 = icmp slt i32 %sub.i.3, %bound, !dbg !1179
    #dbg_value(i32 %i.09.i.3, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1169)
  br i1 %cmp4.not.i.3, label %for.cond.i.3, label %return, !dbg !1179

for.cond.i.3:                                     ; preds = %for.body.i.3
  %inc.i.3 = add nuw nsw i32 %i.09.i.3, 1, !dbg !1165
    #dbg_value(i32 %inc.i.3, !1168, !DIExpression(), !1169)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1170
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1171, !llvm.loop !1172

for.body.i.4:                                     ; preds = %for.cond.i.3, %for.cond.i.4
  %i.09.i.4 = phi i32 [ %inc.i.4, %for.cond.i.4 ], [ 0, %for.cond.i.3 ]
    #dbg_value(i32 %i.09.i.4, !1168, !DIExpression(), !1169)
  %arrayidx.i.4 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.09.i.4, !dbg !1174
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1174
    #dbg_value(i32 %8, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1169)
  %9 = tail call i32 @llvm.smin.i32(i32 %8, i32 0), !dbg !1177
  %and.i.4 = shl i32 %9, 1, !dbg !1177
  %sub.i.4 = sub nsw i32 %8, %and.i.4, !dbg !1178
    #dbg_value(i32 %sub.i.4, !1176, !DIExpression(), !1169)
  %cmp4.not.i.4 = icmp slt i32 %sub.i.4, %bound, !dbg !1179
    #dbg_value(i32 %i.09.i.4, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1169)
  br i1 %cmp4.not.i.4, label %for.cond.i.4, label %return, !dbg !1179

for.cond.i.4:                                     ; preds = %for.body.i.4
  %inc.i.4 = add nuw nsw i32 %i.09.i.4, 1, !dbg !1165
    #dbg_value(i32 %inc.i.4, !1168, !DIExpression(), !1169)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1170
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1171, !llvm.loop !1172

for.body.i.5:                                     ; preds = %for.cond.i.4, %for.cond.i.5
  %i.09.i.5 = phi i32 [ %inc.i.5, %for.cond.i.5 ], [ 0, %for.cond.i.4 ]
    #dbg_value(i32 %i.09.i.5, !1168, !DIExpression(), !1169)
  %arrayidx.i.5 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.09.i.5, !dbg !1174
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1174
    #dbg_value(i32 %10, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1169)
  %11 = tail call i32 @llvm.smin.i32(i32 %10, i32 0), !dbg !1177
  %and.i.5 = shl i32 %11, 1, !dbg !1177
  %sub.i.5 = sub nsw i32 %10, %and.i.5, !dbg !1178
    #dbg_value(i32 %sub.i.5, !1176, !DIExpression(), !1169)
  %cmp4.not.i.5 = icmp slt i32 %sub.i.5, %bound, !dbg !1179
    #dbg_value(i32 %i.09.i.5, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1169)
  br i1 %cmp4.not.i.5, label %for.cond.i.5, label %return, !dbg !1179

for.cond.i.5:                                     ; preds = %for.body.i.5
  %inc.i.5 = add nuw nsw i32 %i.09.i.5, 1, !dbg !1165
    #dbg_value(i32 %inc.i.5, !1168, !DIExpression(), !1169)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1170
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1171, !llvm.loop !1172

for.body.i.6:                                     ; preds = %for.cond.i.5, %for.cond.i.6
  %i.09.i.6 = phi i32 [ %inc.i.6, %for.cond.i.6 ], [ 0, %for.cond.i.5 ]
    #dbg_value(i32 %i.09.i.6, !1168, !DIExpression(), !1169)
  %arrayidx.i.6 = getelementptr inbounds nuw [7 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.09.i.6, !dbg !1174
  %12 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1174
    #dbg_value(i32 %12, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1169)
  %13 = tail call i32 @llvm.smin.i32(i32 %12, i32 0), !dbg !1177
  %and.i.6 = shl i32 %13, 1, !dbg !1177
  %sub.i.6 = sub nsw i32 %12, %and.i.6, !dbg !1178
    #dbg_value(i32 %sub.i.6, !1176, !DIExpression(), !1169)
  %cmp4.not.i.6 = icmp slt i32 %sub.i.6, %bound, !dbg !1179
    #dbg_value(i32 %i.09.i.6, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1169)
  br i1 %cmp4.not.i.6, label %for.cond.i.6, label %return, !dbg !1179

for.cond.i.6:                                     ; preds = %for.body.i.6
  %inc.i.6 = add nuw nsw i32 %i.09.i.6, 1, !dbg !1165
    #dbg_value(i32 %inc.i.6, !1168, !DIExpression(), !1169)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1170
  br i1 %exitcond.not.i.6, label %return, label %for.body.i.6, !dbg !1171, !llvm.loop !1172

return:                                           ; preds = %for.body.i, %for.body.i.1, %for.body.i.2, %for.body.i.3, %for.body.i.4, %for.body.i.5, %for.body.i.6, %for.cond.i.6, %entry
  %retval.0 = phi i32 [ 1, %entry ], [ 1, %for.body.i.6 ], [ 0, %for.cond.i.6 ], [ 1, %for.body.i.5 ], [ 1, %for.body.i.4 ], [ 1, %for.body.i.3 ], [ 1, %for.body.i.2 ], [ 1, %for.body.i.1 ], [ 1, %for.body.i ], !dbg !1153
  ret i32 %retval.0, !dbg !1181
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_uniform_eta(ptr nocapture noundef writeonly %v, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1182 {
entry:
    #dbg_value(ptr %v, !1185, !DIExpression(), !1186)
    #dbg_value(ptr %seed, !1187, !DIExpression(), !1186)
    #dbg_value(i16 %nonce, !1188, !DIExpression(), !1186)
    #dbg_value(i32 0, !1189, !DIExpression(), !1186)
    #dbg_value(i32 0, !1189, !DIExpression(), !1186)
    #dbg_value(i16 %nonce, !1188, !DIExpression(), !1186)
  %inc = add i16 %nonce, 1, !dbg !1190
    #dbg_value(i16 %inc, !1188, !DIExpression(), !1186)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef %v, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1193
    #dbg_value(i32 1, !1189, !DIExpression(), !1186)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1194
  %inc.1 = add i16 %nonce, 2, !dbg !1190
    #dbg_value(i16 %inc.1, !1188, !DIExpression(), !1186)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.1, ptr noundef %seed, i16 noundef zeroext %inc) #10, !dbg !1193
    #dbg_value(i32 2, !1189, !DIExpression(), !1186)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1194
  %inc.2 = add i16 %nonce, 3, !dbg !1190
    #dbg_value(i16 %inc.2, !1188, !DIExpression(), !1186)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.2, ptr noundef %seed, i16 noundef zeroext %inc.1) #10, !dbg !1193
    #dbg_value(i32 3, !1189, !DIExpression(), !1186)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1194
  %inc.3 = add i16 %nonce, 4, !dbg !1190
    #dbg_value(i16 %inc.3, !1188, !DIExpression(), !1186)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.3, ptr noundef %seed, i16 noundef zeroext %inc.2) #10, !dbg !1193
    #dbg_value(i32 4, !1189, !DIExpression(), !1186)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1194
  %inc.4 = add i16 %nonce, 5, !dbg !1190
    #dbg_value(i16 %inc.4, !1188, !DIExpression(), !1186)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.4, ptr noundef %seed, i16 noundef zeroext %inc.3) #10, !dbg !1193
    #dbg_value(i32 5, !1189, !DIExpression(), !1186)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1194
  %inc.5 = add i16 %nonce, 6, !dbg !1190
    #dbg_value(i16 %inc.5, !1188, !DIExpression(), !1186)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.5, ptr noundef %seed, i16 noundef zeroext %inc.4) #10, !dbg !1193
    #dbg_value(i32 6, !1189, !DIExpression(), !1186)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %v, i32 6144, !dbg !1194
  %inc.6 = add i16 %nonce, 7, !dbg !1190
    #dbg_value(i16 %inc.6, !1188, !DIExpression(), !1186)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.6, ptr noundef %seed, i16 noundef zeroext %inc.5) #10, !dbg !1193
    #dbg_value(i32 7, !1189, !DIExpression(), !1186)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %v, i32 7168, !dbg !1194
    #dbg_value(i16 %nonce, !1188, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1186)
  tail call void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr noundef nonnull %arrayidx.7, ptr noundef %seed, i16 noundef zeroext %inc.6) #10, !dbg !1193
    #dbg_value(i32 8, !1189, !DIExpression(), !1186)
  ret void, !dbg !1195
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_reduce(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1196 {
entry:
    #dbg_value(ptr %v, !1199, !DIExpression(), !1200)
    #dbg_value(i32 0, !1201, !DIExpression(), !1200)
    #dbg_value(i32 0, !1201, !DIExpression(), !1200)
  br label %for.body.i, !dbg !1202

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1049, !DIExpression(), !1206)
  %arrayidx.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1207
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1207
    #dbg_value(i32 %0, !1053, !DIExpression(), !1208)
  %add.i.i = add nsw i32 %0, 4194304, !dbg !1210
  %shr.i.i = ashr i32 %add.i.i, 23, !dbg !1211
    #dbg_value(i32 %shr.i.i, !1061, !DIExpression(), !1208)
  %mul.neg.i.i = mul nsw i32 %shr.i.i, -8380417, !dbg !1212
  %sub.i.i = add i32 %mul.neg.i.i, %0, !dbg !1213
    #dbg_value(i32 %sub.i.i, !1061, !DIExpression(), !1208)
  store i32 %sub.i.i, ptr %arrayidx.i, align 4, !dbg !1214
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1215
    #dbg_value(i32 %inc.i, !1049, !DIExpression(), !1206)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1216
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1202, !llvm.loop !1217

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1049, !DIExpression(), !1206)
  %arrayidx.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1207
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1207
    #dbg_value(i32 %1, !1053, !DIExpression(), !1208)
  %add.i.i.1 = add nsw i32 %1, 4194304, !dbg !1210
  %shr.i.i.1 = ashr i32 %add.i.i.1, 23, !dbg !1211
    #dbg_value(i32 %shr.i.i.1, !1061, !DIExpression(), !1208)
  %mul.neg.i.i.1 = mul nsw i32 %shr.i.i.1, -8380417, !dbg !1212
  %sub.i.i.1 = add i32 %mul.neg.i.i.1, %1, !dbg !1213
    #dbg_value(i32 %sub.i.i.1, !1061, !DIExpression(), !1208)
  store i32 %sub.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1214
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1215
    #dbg_value(i32 %inc.i.1, !1049, !DIExpression(), !1206)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1216
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1202, !llvm.loop !1217

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1049, !DIExpression(), !1206)
  %arrayidx.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1207
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1207
    #dbg_value(i32 %2, !1053, !DIExpression(), !1208)
  %add.i.i.2 = add nsw i32 %2, 4194304, !dbg !1210
  %shr.i.i.2 = ashr i32 %add.i.i.2, 23, !dbg !1211
    #dbg_value(i32 %shr.i.i.2, !1061, !DIExpression(), !1208)
  %mul.neg.i.i.2 = mul nsw i32 %shr.i.i.2, -8380417, !dbg !1212
  %sub.i.i.2 = add i32 %mul.neg.i.i.2, %2, !dbg !1213
    #dbg_value(i32 %sub.i.i.2, !1061, !DIExpression(), !1208)
  store i32 %sub.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1214
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1215
    #dbg_value(i32 %inc.i.2, !1049, !DIExpression(), !1206)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1216
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1202, !llvm.loop !1217

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1049, !DIExpression(), !1206)
  %arrayidx.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1207
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1207
    #dbg_value(i32 %3, !1053, !DIExpression(), !1208)
  %add.i.i.3 = add nsw i32 %3, 4194304, !dbg !1210
  %shr.i.i.3 = ashr i32 %add.i.i.3, 23, !dbg !1211
    #dbg_value(i32 %shr.i.i.3, !1061, !DIExpression(), !1208)
  %mul.neg.i.i.3 = mul nsw i32 %shr.i.i.3, -8380417, !dbg !1212
  %sub.i.i.3 = add i32 %mul.neg.i.i.3, %3, !dbg !1213
    #dbg_value(i32 %sub.i.i.3, !1061, !DIExpression(), !1208)
  store i32 %sub.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1214
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1215
    #dbg_value(i32 %inc.i.3, !1049, !DIExpression(), !1206)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1216
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1202, !llvm.loop !1217

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1049, !DIExpression(), !1206)
  %arrayidx.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1207
  %4 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1207
    #dbg_value(i32 %4, !1053, !DIExpression(), !1208)
  %add.i.i.4 = add nsw i32 %4, 4194304, !dbg !1210
  %shr.i.i.4 = ashr i32 %add.i.i.4, 23, !dbg !1211
    #dbg_value(i32 %shr.i.i.4, !1061, !DIExpression(), !1208)
  %mul.neg.i.i.4 = mul nsw i32 %shr.i.i.4, -8380417, !dbg !1212
  %sub.i.i.4 = add i32 %mul.neg.i.i.4, %4, !dbg !1213
    #dbg_value(i32 %sub.i.i.4, !1061, !DIExpression(), !1208)
  store i32 %sub.i.i.4, ptr %arrayidx.i.4, align 4, !dbg !1214
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1215
    #dbg_value(i32 %inc.i.4, !1049, !DIExpression(), !1206)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1216
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1202, !llvm.loop !1217

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1049, !DIExpression(), !1206)
  %arrayidx.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1207
  %5 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1207
    #dbg_value(i32 %5, !1053, !DIExpression(), !1208)
  %add.i.i.5 = add nsw i32 %5, 4194304, !dbg !1210
  %shr.i.i.5 = ashr i32 %add.i.i.5, 23, !dbg !1211
    #dbg_value(i32 %shr.i.i.5, !1061, !DIExpression(), !1208)
  %mul.neg.i.i.5 = mul nsw i32 %shr.i.i.5, -8380417, !dbg !1212
  %sub.i.i.5 = add i32 %mul.neg.i.i.5, %5, !dbg !1213
    #dbg_value(i32 %sub.i.i.5, !1061, !DIExpression(), !1208)
  store i32 %sub.i.i.5, ptr %arrayidx.i.5, align 4, !dbg !1214
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1215
    #dbg_value(i32 %inc.i.5, !1049, !DIExpression(), !1206)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1216
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1202, !llvm.loop !1217

for.body.i.6:                                     ; preds = %for.body.i.5, %for.body.i.6
  %i.05.i.6 = phi i32 [ %inc.i.6, %for.body.i.6 ], [ 0, %for.body.i.5 ]
    #dbg_value(i32 %i.05.i.6, !1049, !DIExpression(), !1206)
  %arrayidx.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.05.i.6, !dbg !1207
  %6 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1207
    #dbg_value(i32 %6, !1053, !DIExpression(), !1208)
  %add.i.i.6 = add nsw i32 %6, 4194304, !dbg !1210
  %shr.i.i.6 = ashr i32 %add.i.i.6, 23, !dbg !1211
    #dbg_value(i32 %shr.i.i.6, !1061, !DIExpression(), !1208)
  %mul.neg.i.i.6 = mul nsw i32 %shr.i.i.6, -8380417, !dbg !1212
  %sub.i.i.6 = add i32 %mul.neg.i.i.6, %6, !dbg !1213
    #dbg_value(i32 %sub.i.i.6, !1061, !DIExpression(), !1208)
  store i32 %sub.i.i.6, ptr %arrayidx.i.6, align 4, !dbg !1214
  %inc.i.6 = add nuw nsw i32 %i.05.i.6, 1, !dbg !1215
    #dbg_value(i32 %inc.i.6, !1049, !DIExpression(), !1206)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1216
  br i1 %exitcond.not.i.6, label %for.body.i.7, label %for.body.i.6, !dbg !1202, !llvm.loop !1217

for.body.i.7:                                     ; preds = %for.body.i.6, %for.body.i.7
  %i.05.i.7 = phi i32 [ %inc.i.7, %for.body.i.7 ], [ 0, %for.body.i.6 ]
    #dbg_value(i32 %i.05.i.7, !1049, !DIExpression(), !1206)
  %arrayidx.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 7, i32 %i.05.i.7, !dbg !1207
  %7 = load i32, ptr %arrayidx.i.7, align 4, !dbg !1207
    #dbg_value(i32 %7, !1053, !DIExpression(), !1208)
  %add.i.i.7 = add nsw i32 %7, 4194304, !dbg !1210
  %shr.i.i.7 = ashr i32 %add.i.i.7, 23, !dbg !1211
    #dbg_value(i32 %shr.i.i.7, !1061, !DIExpression(), !1208)
  %mul.neg.i.i.7 = mul nsw i32 %shr.i.i.7, -8380417, !dbg !1212
  %sub.i.i.7 = add i32 %mul.neg.i.i.7, %7, !dbg !1213
    #dbg_value(i32 %sub.i.i.7, !1061, !DIExpression(), !1208)
  store i32 %sub.i.i.7, ptr %arrayidx.i.7, align 4, !dbg !1214
  %inc.i.7 = add nuw nsw i32 %i.05.i.7, 1, !dbg !1215
    #dbg_value(i32 %inc.i.7, !1049, !DIExpression(), !1206)
  %exitcond.not.i.7 = icmp eq i32 %inc.i.7, 256, !dbg !1216
  br i1 %exitcond.not.i.7, label %pqcrystals_dilithium5_ref_poly_reduce.exit.7, label %for.body.i.7, !dbg !1202, !llvm.loop !1217

pqcrystals_dilithium5_ref_poly_reduce.exit.7:     ; preds = %for.body.i.7
    #dbg_value(i32 8, !1201, !DIExpression(), !1200)
  ret void, !dbg !1219
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_caddq(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1220 {
entry:
    #dbg_value(ptr %v, !1221, !DIExpression(), !1222)
    #dbg_value(i32 0, !1223, !DIExpression(), !1222)
    #dbg_value(i32 0, !1223, !DIExpression(), !1222)
  br label %for.body.i, !dbg !1224

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1230, !DIExpression(), !1231)
  %arrayidx.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1232
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1232
    #dbg_value(i32 %0, !1234, !DIExpression(), !1236)
  %isneg.i.i = icmp slt i32 %0, 0, !dbg !1238
  %and.i.i = select i1 %isneg.i.i, i32 8380417, i32 0, !dbg !1238
  %add.i.i = add nsw i32 %and.i.i, %0, !dbg !1239
    #dbg_value(i32 %add.i.i, !1234, !DIExpression(), !1236)
  store i32 %add.i.i, ptr %arrayidx.i, align 4, !dbg !1240
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1241
    #dbg_value(i32 %inc.i, !1230, !DIExpression(), !1231)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1242
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1224, !llvm.loop !1243

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1230, !DIExpression(), !1231)
  %arrayidx.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1232
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1232
    #dbg_value(i32 %1, !1234, !DIExpression(), !1236)
  %isneg.i.i.1 = icmp slt i32 %1, 0, !dbg !1238
  %and.i.i.1 = select i1 %isneg.i.i.1, i32 8380417, i32 0, !dbg !1238
  %add.i.i.1 = add nsw i32 %and.i.i.1, %1, !dbg !1239
    #dbg_value(i32 %add.i.i.1, !1234, !DIExpression(), !1236)
  store i32 %add.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1240
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1241
    #dbg_value(i32 %inc.i.1, !1230, !DIExpression(), !1231)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1242
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1224, !llvm.loop !1243

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1230, !DIExpression(), !1231)
  %arrayidx.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1232
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1232
    #dbg_value(i32 %2, !1234, !DIExpression(), !1236)
  %isneg.i.i.2 = icmp slt i32 %2, 0, !dbg !1238
  %and.i.i.2 = select i1 %isneg.i.i.2, i32 8380417, i32 0, !dbg !1238
  %add.i.i.2 = add nsw i32 %and.i.i.2, %2, !dbg !1239
    #dbg_value(i32 %add.i.i.2, !1234, !DIExpression(), !1236)
  store i32 %add.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1240
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1241
    #dbg_value(i32 %inc.i.2, !1230, !DIExpression(), !1231)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1242
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1224, !llvm.loop !1243

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1230, !DIExpression(), !1231)
  %arrayidx.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1232
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1232
    #dbg_value(i32 %3, !1234, !DIExpression(), !1236)
  %isneg.i.i.3 = icmp slt i32 %3, 0, !dbg !1238
  %and.i.i.3 = select i1 %isneg.i.i.3, i32 8380417, i32 0, !dbg !1238
  %add.i.i.3 = add nsw i32 %and.i.i.3, %3, !dbg !1239
    #dbg_value(i32 %add.i.i.3, !1234, !DIExpression(), !1236)
  store i32 %add.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1240
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1241
    #dbg_value(i32 %inc.i.3, !1230, !DIExpression(), !1231)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1242
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1224, !llvm.loop !1243

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1230, !DIExpression(), !1231)
  %arrayidx.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1232
  %4 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1232
    #dbg_value(i32 %4, !1234, !DIExpression(), !1236)
  %isneg.i.i.4 = icmp slt i32 %4, 0, !dbg !1238
  %and.i.i.4 = select i1 %isneg.i.i.4, i32 8380417, i32 0, !dbg !1238
  %add.i.i.4 = add nsw i32 %and.i.i.4, %4, !dbg !1239
    #dbg_value(i32 %add.i.i.4, !1234, !DIExpression(), !1236)
  store i32 %add.i.i.4, ptr %arrayidx.i.4, align 4, !dbg !1240
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1241
    #dbg_value(i32 %inc.i.4, !1230, !DIExpression(), !1231)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1242
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1224, !llvm.loop !1243

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1230, !DIExpression(), !1231)
  %arrayidx.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1232
  %5 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1232
    #dbg_value(i32 %5, !1234, !DIExpression(), !1236)
  %isneg.i.i.5 = icmp slt i32 %5, 0, !dbg !1238
  %and.i.i.5 = select i1 %isneg.i.i.5, i32 8380417, i32 0, !dbg !1238
  %add.i.i.5 = add nsw i32 %and.i.i.5, %5, !dbg !1239
    #dbg_value(i32 %add.i.i.5, !1234, !DIExpression(), !1236)
  store i32 %add.i.i.5, ptr %arrayidx.i.5, align 4, !dbg !1240
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1241
    #dbg_value(i32 %inc.i.5, !1230, !DIExpression(), !1231)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1242
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1224, !llvm.loop !1243

for.body.i.6:                                     ; preds = %for.body.i.5, %for.body.i.6
  %i.05.i.6 = phi i32 [ %inc.i.6, %for.body.i.6 ], [ 0, %for.body.i.5 ]
    #dbg_value(i32 %i.05.i.6, !1230, !DIExpression(), !1231)
  %arrayidx.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.05.i.6, !dbg !1232
  %6 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1232
    #dbg_value(i32 %6, !1234, !DIExpression(), !1236)
  %isneg.i.i.6 = icmp slt i32 %6, 0, !dbg !1238
  %and.i.i.6 = select i1 %isneg.i.i.6, i32 8380417, i32 0, !dbg !1238
  %add.i.i.6 = add nsw i32 %and.i.i.6, %6, !dbg !1239
    #dbg_value(i32 %add.i.i.6, !1234, !DIExpression(), !1236)
  store i32 %add.i.i.6, ptr %arrayidx.i.6, align 4, !dbg !1240
  %inc.i.6 = add nuw nsw i32 %i.05.i.6, 1, !dbg !1241
    #dbg_value(i32 %inc.i.6, !1230, !DIExpression(), !1231)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1242
  br i1 %exitcond.not.i.6, label %for.body.i.7, label %for.body.i.6, !dbg !1224, !llvm.loop !1243

for.body.i.7:                                     ; preds = %for.body.i.6, %for.body.i.7
  %i.05.i.7 = phi i32 [ %inc.i.7, %for.body.i.7 ], [ 0, %for.body.i.6 ]
    #dbg_value(i32 %i.05.i.7, !1230, !DIExpression(), !1231)
  %arrayidx.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 7, i32 %i.05.i.7, !dbg !1232
  %7 = load i32, ptr %arrayidx.i.7, align 4, !dbg !1232
    #dbg_value(i32 %7, !1234, !DIExpression(), !1236)
  %isneg.i.i.7 = icmp slt i32 %7, 0, !dbg !1238
  %and.i.i.7 = select i1 %isneg.i.i.7, i32 8380417, i32 0, !dbg !1238
  %add.i.i.7 = add nsw i32 %and.i.i.7, %7, !dbg !1239
    #dbg_value(i32 %add.i.i.7, !1234, !DIExpression(), !1236)
  store i32 %add.i.i.7, ptr %arrayidx.i.7, align 4, !dbg !1240
  %inc.i.7 = add nuw nsw i32 %i.05.i.7, 1, !dbg !1241
    #dbg_value(i32 %inc.i.7, !1230, !DIExpression(), !1231)
  %exitcond.not.i.7 = icmp eq i32 %inc.i.7, 256, !dbg !1242
  br i1 %exitcond.not.i.7, label %pqcrystals_dilithium5_ref_poly_caddq.exit.7, label %for.body.i.7, !dbg !1224, !llvm.loop !1243

pqcrystals_dilithium5_ref_poly_caddq.exit.7:      ; preds = %for.body.i.7
    #dbg_value(i32 8, !1223, !DIExpression(), !1222)
  ret void, !dbg !1245
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_add(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1246 {
entry:
    #dbg_value(ptr %w, !1251, !DIExpression(), !1252)
    #dbg_value(ptr %u, !1253, !DIExpression(), !1252)
    #dbg_value(ptr %v, !1254, !DIExpression(), !1252)
    #dbg_value(i32 0, !1255, !DIExpression(), !1252)
    #dbg_value(i32 0, !1255, !DIExpression(), !1252)
  br label %for.body.i, !dbg !1256

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !990, !DIExpression(), !1260)
  %arrayidx.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1261
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1261
  %arrayidx1.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1262
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1262
  %add.i = add nsw i32 %1, %0, !dbg !1263
  %arrayidx2.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1264
  store i32 %add.i, ptr %arrayidx2.i, align 4, !dbg !1265
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1266
    #dbg_value(i32 %inc.i, !990, !DIExpression(), !1260)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1267
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1256, !llvm.loop !1268

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !990, !DIExpression(), !1260)
  %arrayidx.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1261
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1261
  %arrayidx1.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1262
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1262
  %add.i.1 = add nsw i32 %3, %2, !dbg !1263
  %arrayidx2.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1264
  store i32 %add.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1265
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1266
    #dbg_value(i32 %inc.i.1, !990, !DIExpression(), !1260)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1267
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1256, !llvm.loop !1268

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !990, !DIExpression(), !1260)
  %arrayidx.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1261
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1261
  %arrayidx1.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1262
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1262
  %add.i.2 = add nsw i32 %5, %4, !dbg !1263
  %arrayidx2.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1264
  store i32 %add.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1265
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1266
    #dbg_value(i32 %inc.i.2, !990, !DIExpression(), !1260)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1267
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1256, !llvm.loop !1268

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !990, !DIExpression(), !1260)
  %arrayidx.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1261
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1261
  %arrayidx1.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1262
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1262
  %add.i.3 = add nsw i32 %7, %6, !dbg !1263
  %arrayidx2.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1264
  store i32 %add.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1265
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1266
    #dbg_value(i32 %inc.i.3, !990, !DIExpression(), !1260)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1267
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1256, !llvm.loop !1268

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !990, !DIExpression(), !1260)
  %arrayidx.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 4, i32 %i.05.i.4, !dbg !1261
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1261
  %arrayidx1.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1262
  %9 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1262
  %add.i.4 = add nsw i32 %9, %8, !dbg !1263
  %arrayidx2.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 4, i32 %i.05.i.4, !dbg !1264
  store i32 %add.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1265
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1266
    #dbg_value(i32 %inc.i.4, !990, !DIExpression(), !1260)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1267
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1256, !llvm.loop !1268

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !990, !DIExpression(), !1260)
  %arrayidx.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 5, i32 %i.05.i.5, !dbg !1261
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1261
  %arrayidx1.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1262
  %11 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1262
  %add.i.5 = add nsw i32 %11, %10, !dbg !1263
  %arrayidx2.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 5, i32 %i.05.i.5, !dbg !1264
  store i32 %add.i.5, ptr %arrayidx2.i.5, align 4, !dbg !1265
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1266
    #dbg_value(i32 %inc.i.5, !990, !DIExpression(), !1260)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1267
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1256, !llvm.loop !1268

for.body.i.6:                                     ; preds = %for.body.i.5, %for.body.i.6
  %i.05.i.6 = phi i32 [ %inc.i.6, %for.body.i.6 ], [ 0, %for.body.i.5 ]
    #dbg_value(i32 %i.05.i.6, !990, !DIExpression(), !1260)
  %arrayidx.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 6, i32 %i.05.i.6, !dbg !1261
  %12 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1261
  %arrayidx1.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.05.i.6, !dbg !1262
  %13 = load i32, ptr %arrayidx1.i.6, align 4, !dbg !1262
  %add.i.6 = add nsw i32 %13, %12, !dbg !1263
  %arrayidx2.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 6, i32 %i.05.i.6, !dbg !1264
  store i32 %add.i.6, ptr %arrayidx2.i.6, align 4, !dbg !1265
  %inc.i.6 = add nuw nsw i32 %i.05.i.6, 1, !dbg !1266
    #dbg_value(i32 %inc.i.6, !990, !DIExpression(), !1260)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1267
  br i1 %exitcond.not.i.6, label %for.body.i.7, label %for.body.i.6, !dbg !1256, !llvm.loop !1268

for.body.i.7:                                     ; preds = %for.body.i.6, %for.body.i.7
  %i.05.i.7 = phi i32 [ %inc.i.7, %for.body.i.7 ], [ 0, %for.body.i.6 ]
    #dbg_value(i32 %i.05.i.7, !990, !DIExpression(), !1260)
  %arrayidx.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 7, i32 %i.05.i.7, !dbg !1261
  %14 = load i32, ptr %arrayidx.i.7, align 4, !dbg !1261
  %arrayidx1.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 7, i32 %i.05.i.7, !dbg !1262
  %15 = load i32, ptr %arrayidx1.i.7, align 4, !dbg !1262
  %add.i.7 = add nsw i32 %15, %14, !dbg !1263
  %arrayidx2.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 7, i32 %i.05.i.7, !dbg !1264
  store i32 %add.i.7, ptr %arrayidx2.i.7, align 4, !dbg !1265
  %inc.i.7 = add nuw nsw i32 %i.05.i.7, 1, !dbg !1266
    #dbg_value(i32 %inc.i.7, !990, !DIExpression(), !1260)
  %exitcond.not.i.7 = icmp eq i32 %inc.i.7, 256, !dbg !1267
  br i1 %exitcond.not.i.7, label %pqcrystals_dilithium5_ref_poly_add.exit.7, label %for.body.i.7, !dbg !1256, !llvm.loop !1268

pqcrystals_dilithium5_ref_poly_add.exit.7:        ; preds = %for.body.i.7
    #dbg_value(i32 8, !1255, !DIExpression(), !1252)
  ret void, !dbg !1270
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_sub(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1271 {
entry:
    #dbg_value(ptr %w, !1272, !DIExpression(), !1273)
    #dbg_value(ptr %u, !1274, !DIExpression(), !1273)
    #dbg_value(ptr %v, !1275, !DIExpression(), !1273)
    #dbg_value(i32 0, !1276, !DIExpression(), !1273)
    #dbg_value(i32 0, !1276, !DIExpression(), !1273)
  br label %for.body.i, !dbg !1277

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1283, !DIExpression(), !1284)
  %arrayidx.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1285
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1285
  %arrayidx1.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1287
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1287
  %sub.i = sub nsw i32 %0, %1, !dbg !1288
  %arrayidx2.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1289
  store i32 %sub.i, ptr %arrayidx2.i, align 4, !dbg !1290
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1291
    #dbg_value(i32 %inc.i, !1283, !DIExpression(), !1284)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1292
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1277, !llvm.loop !1293

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1283, !DIExpression(), !1284)
  %arrayidx.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1285
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1285
  %arrayidx1.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1287
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1287
  %sub.i.1 = sub nsw i32 %2, %3, !dbg !1288
  %arrayidx2.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1289
  store i32 %sub.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1290
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1291
    #dbg_value(i32 %inc.i.1, !1283, !DIExpression(), !1284)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1292
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1277, !llvm.loop !1293

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1283, !DIExpression(), !1284)
  %arrayidx.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1285
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1285
  %arrayidx1.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1287
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1287
  %sub.i.2 = sub nsw i32 %4, %5, !dbg !1288
  %arrayidx2.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1289
  store i32 %sub.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1290
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1291
    #dbg_value(i32 %inc.i.2, !1283, !DIExpression(), !1284)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1292
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1277, !llvm.loop !1293

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1283, !DIExpression(), !1284)
  %arrayidx.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1285
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1285
  %arrayidx1.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1287
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1287
  %sub.i.3 = sub nsw i32 %6, %7, !dbg !1288
  %arrayidx2.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1289
  store i32 %sub.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1290
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1291
    #dbg_value(i32 %inc.i.3, !1283, !DIExpression(), !1284)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1292
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1277, !llvm.loop !1293

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1283, !DIExpression(), !1284)
  %arrayidx.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 4, i32 %i.05.i.4, !dbg !1285
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1285
  %arrayidx1.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1287
  %9 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1287
  %sub.i.4 = sub nsw i32 %8, %9, !dbg !1288
  %arrayidx2.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 4, i32 %i.05.i.4, !dbg !1289
  store i32 %sub.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1290
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1291
    #dbg_value(i32 %inc.i.4, !1283, !DIExpression(), !1284)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1292
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1277, !llvm.loop !1293

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1283, !DIExpression(), !1284)
  %arrayidx.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 5, i32 %i.05.i.5, !dbg !1285
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1285
  %arrayidx1.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1287
  %11 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1287
  %sub.i.5 = sub nsw i32 %10, %11, !dbg !1288
  %arrayidx2.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 5, i32 %i.05.i.5, !dbg !1289
  store i32 %sub.i.5, ptr %arrayidx2.i.5, align 4, !dbg !1290
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1291
    #dbg_value(i32 %inc.i.5, !1283, !DIExpression(), !1284)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1292
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1277, !llvm.loop !1293

for.body.i.6:                                     ; preds = %for.body.i.5, %for.body.i.6
  %i.05.i.6 = phi i32 [ %inc.i.6, %for.body.i.6 ], [ 0, %for.body.i.5 ]
    #dbg_value(i32 %i.05.i.6, !1283, !DIExpression(), !1284)
  %arrayidx.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 6, i32 %i.05.i.6, !dbg !1285
  %12 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1285
  %arrayidx1.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.05.i.6, !dbg !1287
  %13 = load i32, ptr %arrayidx1.i.6, align 4, !dbg !1287
  %sub.i.6 = sub nsw i32 %12, %13, !dbg !1288
  %arrayidx2.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 6, i32 %i.05.i.6, !dbg !1289
  store i32 %sub.i.6, ptr %arrayidx2.i.6, align 4, !dbg !1290
  %inc.i.6 = add nuw nsw i32 %i.05.i.6, 1, !dbg !1291
    #dbg_value(i32 %inc.i.6, !1283, !DIExpression(), !1284)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1292
  br i1 %exitcond.not.i.6, label %for.body.i.7, label %for.body.i.6, !dbg !1277, !llvm.loop !1293

for.body.i.7:                                     ; preds = %for.body.i.6, %for.body.i.7
  %i.05.i.7 = phi i32 [ %inc.i.7, %for.body.i.7 ], [ 0, %for.body.i.6 ]
    #dbg_value(i32 %i.05.i.7, !1283, !DIExpression(), !1284)
  %arrayidx.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 7, i32 %i.05.i.7, !dbg !1285
  %14 = load i32, ptr %arrayidx.i.7, align 4, !dbg !1285
  %arrayidx1.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 7, i32 %i.05.i.7, !dbg !1287
  %15 = load i32, ptr %arrayidx1.i.7, align 4, !dbg !1287
  %sub.i.7 = sub nsw i32 %14, %15, !dbg !1288
  %arrayidx2.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 7, i32 %i.05.i.7, !dbg !1289
  store i32 %sub.i.7, ptr %arrayidx2.i.7, align 4, !dbg !1290
  %inc.i.7 = add nuw nsw i32 %i.05.i.7, 1, !dbg !1291
    #dbg_value(i32 %inc.i.7, !1283, !DIExpression(), !1284)
  %exitcond.not.i.7 = icmp eq i32 %inc.i.7, 256, !dbg !1292
  br i1 %exitcond.not.i.7, label %pqcrystals_dilithium5_ref_poly_sub.exit.7, label %for.body.i.7, !dbg !1277, !llvm.loop !1293

pqcrystals_dilithium5_ref_poly_sub.exit.7:        ; preds = %for.body.i.7
    #dbg_value(i32 8, !1276, !DIExpression(), !1273)
  ret void, !dbg !1295
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_shiftl(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1296 {
entry:
    #dbg_value(ptr %v, !1297, !DIExpression(), !1298)
    #dbg_value(i32 0, !1299, !DIExpression(), !1298)
    #dbg_value(i32 0, !1299, !DIExpression(), !1298)
  br label %for.body.i, !dbg !1300

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.03.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.03.i, !1306, !DIExpression(), !1307)
  %arrayidx.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.03.i, !dbg !1308
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1310
  %shl.i = shl i32 %0, 13, !dbg !1310
  store i32 %shl.i, ptr %arrayidx.i, align 4, !dbg !1310
  %inc.i = add nuw nsw i32 %i.03.i, 1, !dbg !1311
    #dbg_value(i32 %inc.i, !1306, !DIExpression(), !1307)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1312
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1300, !llvm.loop !1313

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.03.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.03.i.1, !1306, !DIExpression(), !1307)
  %arrayidx.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.03.i.1, !dbg !1308
  %1 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1310
  %shl.i.1 = shl i32 %1, 13, !dbg !1310
  store i32 %shl.i.1, ptr %arrayidx.i.1, align 4, !dbg !1310
  %inc.i.1 = add nuw nsw i32 %i.03.i.1, 1, !dbg !1311
    #dbg_value(i32 %inc.i.1, !1306, !DIExpression(), !1307)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1312
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1300, !llvm.loop !1313

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.03.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.03.i.2, !1306, !DIExpression(), !1307)
  %arrayidx.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.03.i.2, !dbg !1308
  %2 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1310
  %shl.i.2 = shl i32 %2, 13, !dbg !1310
  store i32 %shl.i.2, ptr %arrayidx.i.2, align 4, !dbg !1310
  %inc.i.2 = add nuw nsw i32 %i.03.i.2, 1, !dbg !1311
    #dbg_value(i32 %inc.i.2, !1306, !DIExpression(), !1307)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1312
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1300, !llvm.loop !1313

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.03.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.03.i.3, !1306, !DIExpression(), !1307)
  %arrayidx.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.03.i.3, !dbg !1308
  %3 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1310
  %shl.i.3 = shl i32 %3, 13, !dbg !1310
  store i32 %shl.i.3, ptr %arrayidx.i.3, align 4, !dbg !1310
  %inc.i.3 = add nuw nsw i32 %i.03.i.3, 1, !dbg !1311
    #dbg_value(i32 %inc.i.3, !1306, !DIExpression(), !1307)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1312
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1300, !llvm.loop !1313

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.03.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.03.i.4, !1306, !DIExpression(), !1307)
  %arrayidx.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.03.i.4, !dbg !1308
  %4 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1310
  %shl.i.4 = shl i32 %4, 13, !dbg !1310
  store i32 %shl.i.4, ptr %arrayidx.i.4, align 4, !dbg !1310
  %inc.i.4 = add nuw nsw i32 %i.03.i.4, 1, !dbg !1311
    #dbg_value(i32 %inc.i.4, !1306, !DIExpression(), !1307)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1312
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1300, !llvm.loop !1313

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.03.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.03.i.5, !1306, !DIExpression(), !1307)
  %arrayidx.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.03.i.5, !dbg !1308
  %5 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1310
  %shl.i.5 = shl i32 %5, 13, !dbg !1310
  store i32 %shl.i.5, ptr %arrayidx.i.5, align 4, !dbg !1310
  %inc.i.5 = add nuw nsw i32 %i.03.i.5, 1, !dbg !1311
    #dbg_value(i32 %inc.i.5, !1306, !DIExpression(), !1307)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1312
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1300, !llvm.loop !1313

for.body.i.6:                                     ; preds = %for.body.i.5, %for.body.i.6
  %i.03.i.6 = phi i32 [ %inc.i.6, %for.body.i.6 ], [ 0, %for.body.i.5 ]
    #dbg_value(i32 %i.03.i.6, !1306, !DIExpression(), !1307)
  %arrayidx.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.03.i.6, !dbg !1308
  %6 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1310
  %shl.i.6 = shl i32 %6, 13, !dbg !1310
  store i32 %shl.i.6, ptr %arrayidx.i.6, align 4, !dbg !1310
  %inc.i.6 = add nuw nsw i32 %i.03.i.6, 1, !dbg !1311
    #dbg_value(i32 %inc.i.6, !1306, !DIExpression(), !1307)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1312
  br i1 %exitcond.not.i.6, label %for.body.i.7, label %for.body.i.6, !dbg !1300, !llvm.loop !1313

for.body.i.7:                                     ; preds = %for.body.i.6, %for.body.i.7
  %i.03.i.7 = phi i32 [ %inc.i.7, %for.body.i.7 ], [ 0, %for.body.i.6 ]
    #dbg_value(i32 %i.03.i.7, !1306, !DIExpression(), !1307)
  %arrayidx.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 7, i32 %i.03.i.7, !dbg !1308
  %7 = load i32, ptr %arrayidx.i.7, align 4, !dbg !1310
  %shl.i.7 = shl i32 %7, 13, !dbg !1310
  store i32 %shl.i.7, ptr %arrayidx.i.7, align 4, !dbg !1310
  %inc.i.7 = add nuw nsw i32 %i.03.i.7, 1, !dbg !1311
    #dbg_value(i32 %inc.i.7, !1306, !DIExpression(), !1307)
  %exitcond.not.i.7 = icmp eq i32 %inc.i.7, 256, !dbg !1312
  br i1 %exitcond.not.i.7, label %pqcrystals_dilithium5_ref_poly_shiftl.exit.7, label %for.body.i.7, !dbg !1300, !llvm.loop !1313

pqcrystals_dilithium5_ref_poly_shiftl.exit.7:     ; preds = %for.body.i.7
    #dbg_value(i32 8, !1299, !DIExpression(), !1298)
  ret void, !dbg !1315
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_ntt(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1316 {
entry:
    #dbg_value(ptr %v, !1317, !DIExpression(), !1318)
    #dbg_value(i32 0, !1319, !DIExpression(), !1318)
    #dbg_value(i32 0, !1319, !DIExpression(), !1318)
    #dbg_value(ptr %v, !550, !DIExpression(), !1320)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef %v) #10, !dbg !1324
    #dbg_value(i32 1, !1319, !DIExpression(), !1318)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1325
    #dbg_value(ptr %arrayidx.1, !550, !DIExpression(), !1320)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.1) #10, !dbg !1324
    #dbg_value(i32 2, !1319, !DIExpression(), !1318)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1325
    #dbg_value(ptr %arrayidx.2, !550, !DIExpression(), !1320)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.2) #10, !dbg !1324
    #dbg_value(i32 3, !1319, !DIExpression(), !1318)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1325
    #dbg_value(ptr %arrayidx.3, !550, !DIExpression(), !1320)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.3) #10, !dbg !1324
    #dbg_value(i32 4, !1319, !DIExpression(), !1318)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1325
    #dbg_value(ptr %arrayidx.4, !550, !DIExpression(), !1320)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.4) #10, !dbg !1324
    #dbg_value(i32 5, !1319, !DIExpression(), !1318)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1325
    #dbg_value(ptr %arrayidx.5, !550, !DIExpression(), !1320)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.5) #10, !dbg !1324
    #dbg_value(i32 6, !1319, !DIExpression(), !1318)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %v, i32 6144, !dbg !1325
    #dbg_value(ptr %arrayidx.6, !550, !DIExpression(), !1320)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.6) #10, !dbg !1324
    #dbg_value(i32 7, !1319, !DIExpression(), !1318)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %v, i32 7168, !dbg !1325
    #dbg_value(ptr %arrayidx.7, !550, !DIExpression(), !1320)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef nonnull %arrayidx.7) #10, !dbg !1324
    #dbg_value(i32 8, !1319, !DIExpression(), !1318)
  ret void, !dbg !1326
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_invntt_tomont(ptr nocapture noundef %v) local_unnamed_addr #2 !dbg !1327 {
entry:
    #dbg_value(ptr %v, !1328, !DIExpression(), !1329)
    #dbg_value(i32 0, !1330, !DIExpression(), !1329)
    #dbg_value(i32 0, !1330, !DIExpression(), !1329)
    #dbg_value(ptr %v, !1108, !DIExpression(), !1331)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef %v) #10, !dbg !1335
    #dbg_value(i32 1, !1330, !DIExpression(), !1329)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1336
    #dbg_value(ptr %arrayidx.1, !1108, !DIExpression(), !1331)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.1) #10, !dbg !1335
    #dbg_value(i32 2, !1330, !DIExpression(), !1329)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1336
    #dbg_value(ptr %arrayidx.2, !1108, !DIExpression(), !1331)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.2) #10, !dbg !1335
    #dbg_value(i32 3, !1330, !DIExpression(), !1329)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1336
    #dbg_value(ptr %arrayidx.3, !1108, !DIExpression(), !1331)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.3) #10, !dbg !1335
    #dbg_value(i32 4, !1330, !DIExpression(), !1329)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1336
    #dbg_value(ptr %arrayidx.4, !1108, !DIExpression(), !1331)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.4) #10, !dbg !1335
    #dbg_value(i32 5, !1330, !DIExpression(), !1329)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1336
    #dbg_value(ptr %arrayidx.5, !1108, !DIExpression(), !1331)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.5) #10, !dbg !1335
    #dbg_value(i32 6, !1330, !DIExpression(), !1329)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %v, i32 6144, !dbg !1336
    #dbg_value(ptr %arrayidx.6, !1108, !DIExpression(), !1331)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.6) #10, !dbg !1335
    #dbg_value(i32 7, !1330, !DIExpression(), !1329)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %v, i32 7168, !dbg !1336
    #dbg_value(ptr %arrayidx.7, !1108, !DIExpression(), !1331)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef nonnull %arrayidx.7) #10, !dbg !1335
    #dbg_value(i32 8, !1330, !DIExpression(), !1329)
  ret void, !dbg !1337
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_pointwise_poly_montgomery(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1338 {
entry:
    #dbg_value(ptr %r, !1341, !DIExpression(), !1342)
    #dbg_value(ptr %a, !1343, !DIExpression(), !1342)
    #dbg_value(ptr %v, !1344, !DIExpression(), !1342)
    #dbg_value(i32 0, !1345, !DIExpression(), !1342)
  br label %for.body.i.preheader, !dbg !1346

for.body.i.preheader:                             ; preds = %entry, %pqcrystals_dilithium5_ref_poly_pointwise_montgomery.exit
  %i.04 = phi i32 [ 0, %entry ], [ %inc, %pqcrystals_dilithium5_ref_poly_pointwise_montgomery.exit ]
    #dbg_value(i32 %i.04, !1345, !DIExpression(), !1342)
  br label %for.body.i, !dbg !1348

for.body.i:                                       ; preds = %for.body.i.preheader, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %for.body.i.preheader ]
    #dbg_value(i32 %i.05.i, !937, !DIExpression(), !1351)
  %arrayidx.i = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05.i, !dbg !1352
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1352
  %conv.i = sext i32 %0 to i64, !dbg !1353
  %arrayidx1.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 %i.04, i32 %i.05.i, !dbg !1354
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1354
  %conv2.i = sext i32 %1 to i64, !dbg !1354
  %mul.i = mul nsw i64 %conv2.i, %conv.i, !dbg !1355
    #dbg_value(i64 %mul.i, !945, !DIExpression(), !1356)
  %2 = trunc i64 %mul.i to i32, !dbg !1358
  %conv2.i.i = mul i32 %2, 58728449, !dbg !1358
    #dbg_value(i32 %conv2.i.i, !953, !DIExpression(), !1356)
  %conv3.i.i = sext i32 %conv2.i.i to i64, !dbg !1359
  %mul4.neg.i.i = mul nsw i64 %conv3.i.i, -8380417, !dbg !1360
  %sub.i.i = add nsw i64 %mul4.neg.i.i, %mul.i, !dbg !1361
  %shr.i.i = lshr i64 %sub.i.i, 32, !dbg !1362
  %conv5.i.i = trunc nuw i64 %shr.i.i to i32, !dbg !1363
    #dbg_value(i32 %conv5.i.i, !953, !DIExpression(), !1356)
  %arrayidx3.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %r, i32 0, i32 %i.04, i32 %i.05.i, !dbg !1364
  store i32 %conv5.i.i, ptr %arrayidx3.i, align 4, !dbg !1365
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1366
    #dbg_value(i32 %inc.i, !937, !DIExpression(), !1351)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1367
  br i1 %exitcond.not.i, label %pqcrystals_dilithium5_ref_poly_pointwise_montgomery.exit, label %for.body.i, !dbg !1348, !llvm.loop !1368

pqcrystals_dilithium5_ref_poly_pointwise_montgomery.exit: ; preds = %for.body.i
  %inc = add nuw nsw i32 %i.04, 1, !dbg !1370
    #dbg_value(i32 %inc, !1345, !DIExpression(), !1342)
  %exitcond.not = icmp eq i32 %inc, 8, !dbg !1371
  br i1 %exitcond.not, label %for.end, label %for.body.i.preheader, !dbg !1346, !llvm.loop !1372

for.end:                                          ; preds = %pqcrystals_dilithium5_ref_poly_pointwise_montgomery.exit
  ret void, !dbg !1374
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium5_ref_polyveck_chknorm(ptr nocapture noundef readonly %v, i32 noundef %bound) local_unnamed_addr #3 !dbg !1375 {
entry:
    #dbg_value(ptr %v, !1378, !DIExpression(), !1379)
    #dbg_value(i32 %bound, !1380, !DIExpression(), !1379)
    #dbg_value(i32 0, !1381, !DIExpression(), !1379)
  %cmp.i = icmp sgt i32 %bound, 1047552
  br i1 %cmp.i, label %return, label %for.body.i, !dbg !1382

for.cond.i:                                       ; preds = %for.body.i
  %inc.i = add nuw nsw i32 %i.09.i, 1, !dbg !1387
    #dbg_value(i32 %inc.i, !1168, !DIExpression(), !1388)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1389
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1390, !llvm.loop !1391

for.body.i:                                       ; preds = %entry, %for.cond.i
  %i.09.i = phi i32 [ %inc.i, %for.cond.i ], [ 0, %entry ]
    #dbg_value(i32 %i.09.i, !1168, !DIExpression(), !1388)
  %arrayidx.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.09.i, !dbg !1393
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1393
    #dbg_value(i32 %0, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1388)
  %1 = tail call i32 @llvm.smin.i32(i32 %0, i32 0), !dbg !1394
  %and.i = shl i32 %1, 1, !dbg !1394
  %sub.i = sub nsw i32 %0, %and.i, !dbg !1395
    #dbg_value(i32 %sub.i, !1176, !DIExpression(), !1388)
  %cmp4.not.i = icmp slt i32 %sub.i, %bound, !dbg !1396
    #dbg_value(i32 %i.09.i, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1388)
  br i1 %cmp4.not.i, label %for.cond.i, label %return, !dbg !1396

for.body.i.1:                                     ; preds = %for.cond.i, %for.cond.i.1
  %i.09.i.1 = phi i32 [ %inc.i.1, %for.cond.i.1 ], [ 0, %for.cond.i ]
    #dbg_value(i32 %i.09.i.1, !1168, !DIExpression(), !1388)
  %arrayidx.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.09.i.1, !dbg !1393
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1393
    #dbg_value(i32 %2, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1388)
  %3 = tail call i32 @llvm.smin.i32(i32 %2, i32 0), !dbg !1394
  %and.i.1 = shl i32 %3, 1, !dbg !1394
  %sub.i.1 = sub nsw i32 %2, %and.i.1, !dbg !1395
    #dbg_value(i32 %sub.i.1, !1176, !DIExpression(), !1388)
  %cmp4.not.i.1 = icmp slt i32 %sub.i.1, %bound, !dbg !1396
    #dbg_value(i32 %i.09.i.1, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1388)
  br i1 %cmp4.not.i.1, label %for.cond.i.1, label %return, !dbg !1396

for.cond.i.1:                                     ; preds = %for.body.i.1
  %inc.i.1 = add nuw nsw i32 %i.09.i.1, 1, !dbg !1387
    #dbg_value(i32 %inc.i.1, !1168, !DIExpression(), !1388)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1389
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1390, !llvm.loop !1391

for.body.i.2:                                     ; preds = %for.cond.i.1, %for.cond.i.2
  %i.09.i.2 = phi i32 [ %inc.i.2, %for.cond.i.2 ], [ 0, %for.cond.i.1 ]
    #dbg_value(i32 %i.09.i.2, !1168, !DIExpression(), !1388)
  %arrayidx.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.09.i.2, !dbg !1393
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1393
    #dbg_value(i32 %4, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1388)
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 0), !dbg !1394
  %and.i.2 = shl i32 %5, 1, !dbg !1394
  %sub.i.2 = sub nsw i32 %4, %and.i.2, !dbg !1395
    #dbg_value(i32 %sub.i.2, !1176, !DIExpression(), !1388)
  %cmp4.not.i.2 = icmp slt i32 %sub.i.2, %bound, !dbg !1396
    #dbg_value(i32 %i.09.i.2, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1388)
  br i1 %cmp4.not.i.2, label %for.cond.i.2, label %return, !dbg !1396

for.cond.i.2:                                     ; preds = %for.body.i.2
  %inc.i.2 = add nuw nsw i32 %i.09.i.2, 1, !dbg !1387
    #dbg_value(i32 %inc.i.2, !1168, !DIExpression(), !1388)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1389
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1390, !llvm.loop !1391

for.body.i.3:                                     ; preds = %for.cond.i.2, %for.cond.i.3
  %i.09.i.3 = phi i32 [ %inc.i.3, %for.cond.i.3 ], [ 0, %for.cond.i.2 ]
    #dbg_value(i32 %i.09.i.3, !1168, !DIExpression(), !1388)
  %arrayidx.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.09.i.3, !dbg !1393
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1393
    #dbg_value(i32 %6, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1388)
  %7 = tail call i32 @llvm.smin.i32(i32 %6, i32 0), !dbg !1394
  %and.i.3 = shl i32 %7, 1, !dbg !1394
  %sub.i.3 = sub nsw i32 %6, %and.i.3, !dbg !1395
    #dbg_value(i32 %sub.i.3, !1176, !DIExpression(), !1388)
  %cmp4.not.i.3 = icmp slt i32 %sub.i.3, %bound, !dbg !1396
    #dbg_value(i32 %i.09.i.3, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1388)
  br i1 %cmp4.not.i.3, label %for.cond.i.3, label %return, !dbg !1396

for.cond.i.3:                                     ; preds = %for.body.i.3
  %inc.i.3 = add nuw nsw i32 %i.09.i.3, 1, !dbg !1387
    #dbg_value(i32 %inc.i.3, !1168, !DIExpression(), !1388)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1389
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1390, !llvm.loop !1391

for.body.i.4:                                     ; preds = %for.cond.i.3, %for.cond.i.4
  %i.09.i.4 = phi i32 [ %inc.i.4, %for.cond.i.4 ], [ 0, %for.cond.i.3 ]
    #dbg_value(i32 %i.09.i.4, !1168, !DIExpression(), !1388)
  %arrayidx.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.09.i.4, !dbg !1393
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1393
    #dbg_value(i32 %8, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1388)
  %9 = tail call i32 @llvm.smin.i32(i32 %8, i32 0), !dbg !1394
  %and.i.4 = shl i32 %9, 1, !dbg !1394
  %sub.i.4 = sub nsw i32 %8, %and.i.4, !dbg !1395
    #dbg_value(i32 %sub.i.4, !1176, !DIExpression(), !1388)
  %cmp4.not.i.4 = icmp slt i32 %sub.i.4, %bound, !dbg !1396
    #dbg_value(i32 %i.09.i.4, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1388)
  br i1 %cmp4.not.i.4, label %for.cond.i.4, label %return, !dbg !1396

for.cond.i.4:                                     ; preds = %for.body.i.4
  %inc.i.4 = add nuw nsw i32 %i.09.i.4, 1, !dbg !1387
    #dbg_value(i32 %inc.i.4, !1168, !DIExpression(), !1388)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1389
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1390, !llvm.loop !1391

for.body.i.5:                                     ; preds = %for.cond.i.4, %for.cond.i.5
  %i.09.i.5 = phi i32 [ %inc.i.5, %for.cond.i.5 ], [ 0, %for.cond.i.4 ]
    #dbg_value(i32 %i.09.i.5, !1168, !DIExpression(), !1388)
  %arrayidx.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.09.i.5, !dbg !1393
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1393
    #dbg_value(i32 %10, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1388)
  %11 = tail call i32 @llvm.smin.i32(i32 %10, i32 0), !dbg !1394
  %and.i.5 = shl i32 %11, 1, !dbg !1394
  %sub.i.5 = sub nsw i32 %10, %and.i.5, !dbg !1395
    #dbg_value(i32 %sub.i.5, !1176, !DIExpression(), !1388)
  %cmp4.not.i.5 = icmp slt i32 %sub.i.5, %bound, !dbg !1396
    #dbg_value(i32 %i.09.i.5, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1388)
  br i1 %cmp4.not.i.5, label %for.cond.i.5, label %return, !dbg !1396

for.cond.i.5:                                     ; preds = %for.body.i.5
  %inc.i.5 = add nuw nsw i32 %i.09.i.5, 1, !dbg !1387
    #dbg_value(i32 %inc.i.5, !1168, !DIExpression(), !1388)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1389
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1390, !llvm.loop !1391

for.body.i.6:                                     ; preds = %for.cond.i.5, %for.cond.i.6
  %i.09.i.6 = phi i32 [ %inc.i.6, %for.cond.i.6 ], [ 0, %for.cond.i.5 ]
    #dbg_value(i32 %i.09.i.6, !1168, !DIExpression(), !1388)
  %arrayidx.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.09.i.6, !dbg !1393
  %12 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1393
    #dbg_value(i32 %12, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1388)
  %13 = tail call i32 @llvm.smin.i32(i32 %12, i32 0), !dbg !1394
  %and.i.6 = shl i32 %13, 1, !dbg !1394
  %sub.i.6 = sub nsw i32 %12, %and.i.6, !dbg !1395
    #dbg_value(i32 %sub.i.6, !1176, !DIExpression(), !1388)
  %cmp4.not.i.6 = icmp slt i32 %sub.i.6, %bound, !dbg !1396
    #dbg_value(i32 %i.09.i.6, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1388)
  br i1 %cmp4.not.i.6, label %for.cond.i.6, label %return, !dbg !1396

for.cond.i.6:                                     ; preds = %for.body.i.6
  %inc.i.6 = add nuw nsw i32 %i.09.i.6, 1, !dbg !1387
    #dbg_value(i32 %inc.i.6, !1168, !DIExpression(), !1388)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1389
  br i1 %exitcond.not.i.6, label %for.body.i.7, label %for.body.i.6, !dbg !1390, !llvm.loop !1391

for.body.i.7:                                     ; preds = %for.cond.i.6, %for.cond.i.7
  %i.09.i.7 = phi i32 [ %inc.i.7, %for.cond.i.7 ], [ 0, %for.cond.i.6 ]
    #dbg_value(i32 %i.09.i.7, !1168, !DIExpression(), !1388)
  %arrayidx.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 7, i32 %i.09.i.7, !dbg !1393
  %14 = load i32, ptr %arrayidx.i.7, align 4, !dbg !1393
    #dbg_value(i32 %14, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1388)
  %15 = tail call i32 @llvm.smin.i32(i32 %14, i32 0), !dbg !1394
  %and.i.7 = shl i32 %15, 1, !dbg !1394
  %sub.i.7 = sub nsw i32 %14, %and.i.7, !dbg !1395
    #dbg_value(i32 %sub.i.7, !1176, !DIExpression(), !1388)
  %cmp4.not.i.7 = icmp slt i32 %sub.i.7, %bound, !dbg !1396
    #dbg_value(i32 %i.09.i.7, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1388)
  br i1 %cmp4.not.i.7, label %for.cond.i.7, label %return, !dbg !1396

for.cond.i.7:                                     ; preds = %for.body.i.7
  %inc.i.7 = add nuw nsw i32 %i.09.i.7, 1, !dbg !1387
    #dbg_value(i32 %inc.i.7, !1168, !DIExpression(), !1388)
  %exitcond.not.i.7 = icmp eq i32 %inc.i.7, 256, !dbg !1389
  br i1 %exitcond.not.i.7, label %return, label %for.body.i.7, !dbg !1390, !llvm.loop !1391

return:                                           ; preds = %for.body.i, %for.body.i.1, %for.body.i.2, %for.body.i.3, %for.body.i.4, %for.body.i.5, %for.body.i.6, %for.body.i.7, %for.cond.i.7, %entry
  %retval.0 = phi i32 [ 1, %entry ], [ 1, %for.body.i.7 ], [ 0, %for.cond.i.7 ], [ 1, %for.body.i.6 ], [ 1, %for.body.i.5 ], [ 1, %for.body.i.4 ], [ 1, %for.body.i.3 ], [ 1, %for.body.i.2 ], [ 1, %for.body.i.1 ], [ 1, %for.body.i ], !dbg !1379
  ret i32 %retval.0, !dbg !1397
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_power2round(ptr nocapture noundef writeonly %v1, ptr nocapture noundef writeonly %v0, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1398 {
entry:
    #dbg_value(ptr %v1, !1401, !DIExpression(), !1402)
    #dbg_value(ptr %v0, !1403, !DIExpression(), !1402)
    #dbg_value(ptr %v, !1404, !DIExpression(), !1402)
    #dbg_value(i32 0, !1405, !DIExpression(), !1402)
    #dbg_value(i32 0, !1405, !DIExpression(), !1402)
  br label %for.body.i, !dbg !1406

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1414, !DIExpression(), !1415)
  %arrayidx.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v0, i32 0, i32 0, i32 %i.05.i, !dbg !1416
  %arrayidx1.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 0, i32 %i.05.i, !dbg !1418
  %0 = load i32, ptr %arrayidx1.i, align 4, !dbg !1418
    #dbg_value(ptr %arrayidx.i, !1419, !DIExpression(), !1425)
    #dbg_value(i32 %0, !1427, !DIExpression(), !1425)
  %sub.i.i = add nsw i32 %0, 4095, !dbg !1428
  %shr.i.i = ashr i32 %sub.i.i, 13, !dbg !1429
    #dbg_value(i32 %shr.i.i, !1430, !DIExpression(), !1425)
  %shl.i.i = and i32 %sub.i.i, -8192, !dbg !1431
  %sub1.i.i = sub nsw i32 %0, %shl.i.i, !dbg !1432
  store i32 %sub1.i.i, ptr %arrayidx.i, align 4, !dbg !1433
  %arrayidx2.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v1, i32 0, i32 0, i32 %i.05.i, !dbg !1434
  store i32 %shr.i.i, ptr %arrayidx2.i, align 4, !dbg !1435
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1436
    #dbg_value(i32 %inc.i, !1414, !DIExpression(), !1415)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1437
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1406, !llvm.loop !1438

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1414, !DIExpression(), !1415)
  %arrayidx.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v0, i32 0, i32 1, i32 %i.05.i.1, !dbg !1416
  %arrayidx1.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 1, i32 %i.05.i.1, !dbg !1418
  %1 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1418
    #dbg_value(ptr %arrayidx.i.1, !1419, !DIExpression(), !1425)
    #dbg_value(i32 %1, !1427, !DIExpression(), !1425)
  %sub.i.i.1 = add nsw i32 %1, 4095, !dbg !1428
  %shr.i.i.1 = ashr i32 %sub.i.i.1, 13, !dbg !1429
    #dbg_value(i32 %shr.i.i.1, !1430, !DIExpression(), !1425)
  %shl.i.i.1 = and i32 %sub.i.i.1, -8192, !dbg !1431
  %sub1.i.i.1 = sub nsw i32 %1, %shl.i.i.1, !dbg !1432
  store i32 %sub1.i.i.1, ptr %arrayidx.i.1, align 4, !dbg !1433
  %arrayidx2.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v1, i32 0, i32 1, i32 %i.05.i.1, !dbg !1434
  store i32 %shr.i.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1435
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1436
    #dbg_value(i32 %inc.i.1, !1414, !DIExpression(), !1415)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1437
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1406, !llvm.loop !1438

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1414, !DIExpression(), !1415)
  %arrayidx.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v0, i32 0, i32 2, i32 %i.05.i.2, !dbg !1416
  %arrayidx1.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 2, i32 %i.05.i.2, !dbg !1418
  %2 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1418
    #dbg_value(ptr %arrayidx.i.2, !1419, !DIExpression(), !1425)
    #dbg_value(i32 %2, !1427, !DIExpression(), !1425)
  %sub.i.i.2 = add nsw i32 %2, 4095, !dbg !1428
  %shr.i.i.2 = ashr i32 %sub.i.i.2, 13, !dbg !1429
    #dbg_value(i32 %shr.i.i.2, !1430, !DIExpression(), !1425)
  %shl.i.i.2 = and i32 %sub.i.i.2, -8192, !dbg !1431
  %sub1.i.i.2 = sub nsw i32 %2, %shl.i.i.2, !dbg !1432
  store i32 %sub1.i.i.2, ptr %arrayidx.i.2, align 4, !dbg !1433
  %arrayidx2.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v1, i32 0, i32 2, i32 %i.05.i.2, !dbg !1434
  store i32 %shr.i.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1435
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1436
    #dbg_value(i32 %inc.i.2, !1414, !DIExpression(), !1415)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1437
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1406, !llvm.loop !1438

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1414, !DIExpression(), !1415)
  %arrayidx.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v0, i32 0, i32 3, i32 %i.05.i.3, !dbg !1416
  %arrayidx1.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 3, i32 %i.05.i.3, !dbg !1418
  %3 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1418
    #dbg_value(ptr %arrayidx.i.3, !1419, !DIExpression(), !1425)
    #dbg_value(i32 %3, !1427, !DIExpression(), !1425)
  %sub.i.i.3 = add nsw i32 %3, 4095, !dbg !1428
  %shr.i.i.3 = ashr i32 %sub.i.i.3, 13, !dbg !1429
    #dbg_value(i32 %shr.i.i.3, !1430, !DIExpression(), !1425)
  %shl.i.i.3 = and i32 %sub.i.i.3, -8192, !dbg !1431
  %sub1.i.i.3 = sub nsw i32 %3, %shl.i.i.3, !dbg !1432
  store i32 %sub1.i.i.3, ptr %arrayidx.i.3, align 4, !dbg !1433
  %arrayidx2.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v1, i32 0, i32 3, i32 %i.05.i.3, !dbg !1434
  store i32 %shr.i.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1435
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1436
    #dbg_value(i32 %inc.i.3, !1414, !DIExpression(), !1415)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1437
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1406, !llvm.loop !1438

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1414, !DIExpression(), !1415)
  %arrayidx.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v0, i32 0, i32 4, i32 %i.05.i.4, !dbg !1416
  %arrayidx1.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 4, i32 %i.05.i.4, !dbg !1418
  %4 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1418
    #dbg_value(ptr %arrayidx.i.4, !1419, !DIExpression(), !1425)
    #dbg_value(i32 %4, !1427, !DIExpression(), !1425)
  %sub.i.i.4 = add nsw i32 %4, 4095, !dbg !1428
  %shr.i.i.4 = ashr i32 %sub.i.i.4, 13, !dbg !1429
    #dbg_value(i32 %shr.i.i.4, !1430, !DIExpression(), !1425)
  %shl.i.i.4 = and i32 %sub.i.i.4, -8192, !dbg !1431
  %sub1.i.i.4 = sub nsw i32 %4, %shl.i.i.4, !dbg !1432
  store i32 %sub1.i.i.4, ptr %arrayidx.i.4, align 4, !dbg !1433
  %arrayidx2.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v1, i32 0, i32 4, i32 %i.05.i.4, !dbg !1434
  store i32 %shr.i.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1435
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1436
    #dbg_value(i32 %inc.i.4, !1414, !DIExpression(), !1415)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1437
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1406, !llvm.loop !1438

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1414, !DIExpression(), !1415)
  %arrayidx.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v0, i32 0, i32 5, i32 %i.05.i.5, !dbg !1416
  %arrayidx1.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 5, i32 %i.05.i.5, !dbg !1418
  %5 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1418
    #dbg_value(ptr %arrayidx.i.5, !1419, !DIExpression(), !1425)
    #dbg_value(i32 %5, !1427, !DIExpression(), !1425)
  %sub.i.i.5 = add nsw i32 %5, 4095, !dbg !1428
  %shr.i.i.5 = ashr i32 %sub.i.i.5, 13, !dbg !1429
    #dbg_value(i32 %shr.i.i.5, !1430, !DIExpression(), !1425)
  %shl.i.i.5 = and i32 %sub.i.i.5, -8192, !dbg !1431
  %sub1.i.i.5 = sub nsw i32 %5, %shl.i.i.5, !dbg !1432
  store i32 %sub1.i.i.5, ptr %arrayidx.i.5, align 4, !dbg !1433
  %arrayidx2.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v1, i32 0, i32 5, i32 %i.05.i.5, !dbg !1434
  store i32 %shr.i.i.5, ptr %arrayidx2.i.5, align 4, !dbg !1435
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1436
    #dbg_value(i32 %inc.i.5, !1414, !DIExpression(), !1415)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1437
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1406, !llvm.loop !1438

for.body.i.6:                                     ; preds = %for.body.i.5, %for.body.i.6
  %i.05.i.6 = phi i32 [ %inc.i.6, %for.body.i.6 ], [ 0, %for.body.i.5 ]
    #dbg_value(i32 %i.05.i.6, !1414, !DIExpression(), !1415)
  %arrayidx.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v0, i32 0, i32 6, i32 %i.05.i.6, !dbg !1416
  %arrayidx1.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 6, i32 %i.05.i.6, !dbg !1418
  %6 = load i32, ptr %arrayidx1.i.6, align 4, !dbg !1418
    #dbg_value(ptr %arrayidx.i.6, !1419, !DIExpression(), !1425)
    #dbg_value(i32 %6, !1427, !DIExpression(), !1425)
  %sub.i.i.6 = add nsw i32 %6, 4095, !dbg !1428
  %shr.i.i.6 = ashr i32 %sub.i.i.6, 13, !dbg !1429
    #dbg_value(i32 %shr.i.i.6, !1430, !DIExpression(), !1425)
  %shl.i.i.6 = and i32 %sub.i.i.6, -8192, !dbg !1431
  %sub1.i.i.6 = sub nsw i32 %6, %shl.i.i.6, !dbg !1432
  store i32 %sub1.i.i.6, ptr %arrayidx.i.6, align 4, !dbg !1433
  %arrayidx2.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v1, i32 0, i32 6, i32 %i.05.i.6, !dbg !1434
  store i32 %shr.i.i.6, ptr %arrayidx2.i.6, align 4, !dbg !1435
  %inc.i.6 = add nuw nsw i32 %i.05.i.6, 1, !dbg !1436
    #dbg_value(i32 %inc.i.6, !1414, !DIExpression(), !1415)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1437
  br i1 %exitcond.not.i.6, label %for.body.i.7, label %for.body.i.6, !dbg !1406, !llvm.loop !1438

for.body.i.7:                                     ; preds = %for.body.i.6, %for.body.i.7
  %i.05.i.7 = phi i32 [ %inc.i.7, %for.body.i.7 ], [ 0, %for.body.i.6 ]
    #dbg_value(i32 %i.05.i.7, !1414, !DIExpression(), !1415)
  %arrayidx.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v0, i32 0, i32 7, i32 %i.05.i.7, !dbg !1416
  %arrayidx1.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v, i32 0, i32 7, i32 %i.05.i.7, !dbg !1418
  %7 = load i32, ptr %arrayidx1.i.7, align 4, !dbg !1418
    #dbg_value(ptr %arrayidx.i.7, !1419, !DIExpression(), !1425)
    #dbg_value(i32 %7, !1427, !DIExpression(), !1425)
  %sub.i.i.7 = add nsw i32 %7, 4095, !dbg !1428
  %shr.i.i.7 = ashr i32 %sub.i.i.7, 13, !dbg !1429
    #dbg_value(i32 %shr.i.i.7, !1430, !DIExpression(), !1425)
  %shl.i.i.7 = and i32 %sub.i.i.7, -8192, !dbg !1431
  %sub1.i.i.7 = sub nsw i32 %7, %shl.i.i.7, !dbg !1432
  store i32 %sub1.i.i.7, ptr %arrayidx.i.7, align 4, !dbg !1433
  %arrayidx2.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v1, i32 0, i32 7, i32 %i.05.i.7, !dbg !1434
  store i32 %shr.i.i.7, ptr %arrayidx2.i.7, align 4, !dbg !1435
  %inc.i.7 = add nuw nsw i32 %i.05.i.7, 1, !dbg !1436
    #dbg_value(i32 %inc.i.7, !1414, !DIExpression(), !1415)
  %exitcond.not.i.7 = icmp eq i32 %inc.i.7, 256, !dbg !1437
  br i1 %exitcond.not.i.7, label %pqcrystals_dilithium5_ref_poly_power2round.exit.7, label %for.body.i.7, !dbg !1406, !llvm.loop !1438

pqcrystals_dilithium5_ref_poly_power2round.exit.7: ; preds = %for.body.i.7
    #dbg_value(i32 8, !1405, !DIExpression(), !1402)
  ret void, !dbg !1440
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_decompose(ptr nocapture noundef writeonly %v1, ptr nocapture noundef writeonly %v0, ptr nocapture noundef readonly %v) local_unnamed_addr #2 !dbg !1441 {
entry:
    #dbg_value(ptr %v1, !1442, !DIExpression(), !1443)
    #dbg_value(ptr %v0, !1444, !DIExpression(), !1443)
    #dbg_value(ptr %v, !1445, !DIExpression(), !1443)
    #dbg_value(i32 0, !1446, !DIExpression(), !1443)
    #dbg_value(i32 0, !1446, !DIExpression(), !1443)
  tail call void @pqcrystals_dilithium5_ref_poly_decompose(ptr noundef %v1, ptr noundef %v0, ptr noundef %v) #10, !dbg !1447
    #dbg_value(i32 1, !1446, !DIExpression(), !1443)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %v1, i32 1024, !dbg !1450
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %v0, i32 1024, !dbg !1451
  %arrayidx2.1 = getelementptr inbounds nuw i8, ptr %v, i32 1024, !dbg !1452
  tail call void @pqcrystals_dilithium5_ref_poly_decompose(ptr noundef nonnull %arrayidx.1, ptr noundef nonnull %arrayidx1.1, ptr noundef nonnull %arrayidx2.1) #10, !dbg !1447
    #dbg_value(i32 2, !1446, !DIExpression(), !1443)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %v1, i32 2048, !dbg !1450
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %v0, i32 2048, !dbg !1451
  %arrayidx2.2 = getelementptr inbounds nuw i8, ptr %v, i32 2048, !dbg !1452
  tail call void @pqcrystals_dilithium5_ref_poly_decompose(ptr noundef nonnull %arrayidx.2, ptr noundef nonnull %arrayidx1.2, ptr noundef nonnull %arrayidx2.2) #10, !dbg !1447
    #dbg_value(i32 3, !1446, !DIExpression(), !1443)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %v1, i32 3072, !dbg !1450
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %v0, i32 3072, !dbg !1451
  %arrayidx2.3 = getelementptr inbounds nuw i8, ptr %v, i32 3072, !dbg !1452
  tail call void @pqcrystals_dilithium5_ref_poly_decompose(ptr noundef nonnull %arrayidx.3, ptr noundef nonnull %arrayidx1.3, ptr noundef nonnull %arrayidx2.3) #10, !dbg !1447
    #dbg_value(i32 4, !1446, !DIExpression(), !1443)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %v1, i32 4096, !dbg !1450
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %v0, i32 4096, !dbg !1451
  %arrayidx2.4 = getelementptr inbounds nuw i8, ptr %v, i32 4096, !dbg !1452
  tail call void @pqcrystals_dilithium5_ref_poly_decompose(ptr noundef nonnull %arrayidx.4, ptr noundef nonnull %arrayidx1.4, ptr noundef nonnull %arrayidx2.4) #10, !dbg !1447
    #dbg_value(i32 5, !1446, !DIExpression(), !1443)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %v1, i32 5120, !dbg !1450
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %v0, i32 5120, !dbg !1451
  %arrayidx2.5 = getelementptr inbounds nuw i8, ptr %v, i32 5120, !dbg !1452
  tail call void @pqcrystals_dilithium5_ref_poly_decompose(ptr noundef nonnull %arrayidx.5, ptr noundef nonnull %arrayidx1.5, ptr noundef nonnull %arrayidx2.5) #10, !dbg !1447
    #dbg_value(i32 6, !1446, !DIExpression(), !1443)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %v1, i32 6144, !dbg !1450
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %v0, i32 6144, !dbg !1451
  %arrayidx2.6 = getelementptr inbounds nuw i8, ptr %v, i32 6144, !dbg !1452
  tail call void @pqcrystals_dilithium5_ref_poly_decompose(ptr noundef nonnull %arrayidx.6, ptr noundef nonnull %arrayidx1.6, ptr noundef nonnull %arrayidx2.6) #10, !dbg !1447
    #dbg_value(i32 7, !1446, !DIExpression(), !1443)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %v1, i32 7168, !dbg !1450
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %v0, i32 7168, !dbg !1451
  %arrayidx2.7 = getelementptr inbounds nuw i8, ptr %v, i32 7168, !dbg !1452
  tail call void @pqcrystals_dilithium5_ref_poly_decompose(ptr noundef nonnull %arrayidx.7, ptr noundef nonnull %arrayidx1.7, ptr noundef nonnull %arrayidx2.7) #10, !dbg !1447
    #dbg_value(i32 8, !1446, !DIExpression(), !1443)
  ret void, !dbg !1453
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local i32 @pqcrystals_dilithium5_ref_polyveck_make_hint(ptr nocapture noundef writeonly %h, ptr nocapture noundef readonly %v0, ptr nocapture noundef readonly %v1) local_unnamed_addr #2 !dbg !1454 {
entry:
    #dbg_value(ptr %h, !1457, !DIExpression(), !1458)
    #dbg_value(ptr %v0, !1459, !DIExpression(), !1458)
    #dbg_value(ptr %v1, !1460, !DIExpression(), !1458)
    #dbg_value(i32 0, !1461, !DIExpression(), !1458)
    #dbg_value(i32 0, !1462, !DIExpression(), !1458)
  br label %for.body.i.preheader, !dbg !1463

for.body.i.preheader:                             ; preds = %entry, %pqcrystals_dilithium5_ref_poly_make_hint.exit
  %s.07 = phi i32 [ 0, %entry ], [ %add, %pqcrystals_dilithium5_ref_poly_make_hint.exit ]
  %i.06 = phi i32 [ 0, %entry ], [ %inc, %pqcrystals_dilithium5_ref_poly_make_hint.exit ]
    #dbg_value(i32 %s.07, !1461, !DIExpression(), !1458)
    #dbg_value(i32 %i.06, !1462, !DIExpression(), !1458)
  br label %for.body.i, !dbg !1465

for.body.i:                                       ; preds = %for.body.i.preheader, %for.body.i
  %s.09.i = phi i32 [ %add.i, %for.body.i ], [ 0, %for.body.i.preheader ]
  %i.08.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %for.body.i.preheader ]
    #dbg_value(i32 %s.09.i, !1472, !DIExpression(), !1473)
    #dbg_value(i32 %i.08.i, !1474, !DIExpression(), !1473)
  %arrayidx.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v0, i32 0, i32 %i.06, i32 %i.08.i, !dbg !1475
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1475
  %arrayidx1.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %v1, i32 0, i32 %i.06, i32 %i.08.i, !dbg !1478
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1478
    #dbg_value(i32 %0, !1479, !DIExpression(), !1483)
    #dbg_value(i32 %1, !1485, !DIExpression(), !1483)
  %2 = add i32 %0, -261889, !dbg !1486
  %or.cond.i.i = icmp ult i32 %2, -523777, !dbg !1486
  %cmp3.i.i = icmp eq i32 %0, -261888, !dbg !1486
  %cmp4.i.i = icmp ne i32 %1, 0, !dbg !1486
  %or.cond1.i.i = and i1 %cmp3.i.i, %cmp4.i.i, !dbg !1486
  %narrow.i.i = or i1 %or.cond.i.i, %or.cond1.i.i, !dbg !1486
  %retval.0.i.i = zext i1 %narrow.i.i to i32, !dbg !1486
  %arrayidx2.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 %i.06, i32 %i.08.i, !dbg !1488
  store i32 %retval.0.i.i, ptr %arrayidx2.i, align 4, !dbg !1489
  %add.i = add i32 %s.09.i, %retval.0.i.i, !dbg !1490
    #dbg_value(i32 %add.i, !1472, !DIExpression(), !1473)
  %inc.i = add nuw nsw i32 %i.08.i, 1, !dbg !1491
    #dbg_value(i32 %inc.i, !1474, !DIExpression(), !1473)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1492
  br i1 %exitcond.not.i, label %pqcrystals_dilithium5_ref_poly_make_hint.exit, label %for.body.i, !dbg !1465, !llvm.loop !1493

pqcrystals_dilithium5_ref_poly_make_hint.exit:    ; preds = %for.body.i
  %add = add i32 %add.i, %s.07, !dbg !1495
    #dbg_value(i32 %add, !1461, !DIExpression(), !1458)
  %inc = add nuw nsw i32 %i.06, 1, !dbg !1496
    #dbg_value(i32 %inc, !1462, !DIExpression(), !1458)
  %exitcond.not = icmp eq i32 %inc, 8, !dbg !1497
  br i1 %exitcond.not, label %for.end, label %for.body.i.preheader, !dbg !1463, !llvm.loop !1498

for.end:                                          ; preds = %pqcrystals_dilithium5_ref_poly_make_hint.exit
  ret i32 %add, !dbg !1500
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_use_hint(ptr nocapture noundef writeonly %w, ptr nocapture noundef readonly %u, ptr nocapture noundef readonly %h) local_unnamed_addr #2 !dbg !1501 {
entry:
    #dbg_value(ptr %w, !1502, !DIExpression(), !1503)
    #dbg_value(ptr %u, !1504, !DIExpression(), !1503)
    #dbg_value(ptr %h, !1505, !DIExpression(), !1503)
    #dbg_value(i32 0, !1506, !DIExpression(), !1503)
    #dbg_value(i32 0, !1506, !DIExpression(), !1503)
  br label %for.body.i, !dbg !1507

for.body.i:                                       ; preds = %entry, %for.body.i
  %i.05.i = phi i32 [ %inc.i, %for.body.i ], [ 0, %entry ]
    #dbg_value(i32 %i.05.i, !1513, !DIExpression(), !1514)
  %arrayidx.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 0, i32 %i.05.i, !dbg !1515
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1515
  %arrayidx1.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 0, i32 %i.05.i, !dbg !1517
  %1 = load i32, ptr %arrayidx1.i, align 4, !dbg !1517
  %call.i = tail call i32 @pqcrystals_dilithium5_ref_use_hint(i32 noundef %0, i32 noundef %1) #10, !dbg !1518
  %arrayidx2.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 0, i32 %i.05.i, !dbg !1519
  store i32 %call.i, ptr %arrayidx2.i, align 4, !dbg !1520
  %inc.i = add nuw nsw i32 %i.05.i, 1, !dbg !1521
    #dbg_value(i32 %inc.i, !1513, !DIExpression(), !1514)
  %exitcond.not.i = icmp eq i32 %inc.i, 256, !dbg !1522
  br i1 %exitcond.not.i, label %for.body.i.1, label %for.body.i, !dbg !1507, !llvm.loop !1523

for.body.i.1:                                     ; preds = %for.body.i, %for.body.i.1
  %i.05.i.1 = phi i32 [ %inc.i.1, %for.body.i.1 ], [ 0, %for.body.i ]
    #dbg_value(i32 %i.05.i.1, !1513, !DIExpression(), !1514)
  %arrayidx.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 1, i32 %i.05.i.1, !dbg !1515
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1515
  %arrayidx1.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 1, i32 %i.05.i.1, !dbg !1517
  %3 = load i32, ptr %arrayidx1.i.1, align 4, !dbg !1517
  %call.i.1 = tail call i32 @pqcrystals_dilithium5_ref_use_hint(i32 noundef %2, i32 noundef %3) #10, !dbg !1518
  %arrayidx2.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 1, i32 %i.05.i.1, !dbg !1519
  store i32 %call.i.1, ptr %arrayidx2.i.1, align 4, !dbg !1520
  %inc.i.1 = add nuw nsw i32 %i.05.i.1, 1, !dbg !1521
    #dbg_value(i32 %inc.i.1, !1513, !DIExpression(), !1514)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 256, !dbg !1522
  br i1 %exitcond.not.i.1, label %for.body.i.2, label %for.body.i.1, !dbg !1507, !llvm.loop !1523

for.body.i.2:                                     ; preds = %for.body.i.1, %for.body.i.2
  %i.05.i.2 = phi i32 [ %inc.i.2, %for.body.i.2 ], [ 0, %for.body.i.1 ]
    #dbg_value(i32 %i.05.i.2, !1513, !DIExpression(), !1514)
  %arrayidx.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 2, i32 %i.05.i.2, !dbg !1515
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1515
  %arrayidx1.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 2, i32 %i.05.i.2, !dbg !1517
  %5 = load i32, ptr %arrayidx1.i.2, align 4, !dbg !1517
  %call.i.2 = tail call i32 @pqcrystals_dilithium5_ref_use_hint(i32 noundef %4, i32 noundef %5) #10, !dbg !1518
  %arrayidx2.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 2, i32 %i.05.i.2, !dbg !1519
  store i32 %call.i.2, ptr %arrayidx2.i.2, align 4, !dbg !1520
  %inc.i.2 = add nuw nsw i32 %i.05.i.2, 1, !dbg !1521
    #dbg_value(i32 %inc.i.2, !1513, !DIExpression(), !1514)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 256, !dbg !1522
  br i1 %exitcond.not.i.2, label %for.body.i.3, label %for.body.i.2, !dbg !1507, !llvm.loop !1523

for.body.i.3:                                     ; preds = %for.body.i.2, %for.body.i.3
  %i.05.i.3 = phi i32 [ %inc.i.3, %for.body.i.3 ], [ 0, %for.body.i.2 ]
    #dbg_value(i32 %i.05.i.3, !1513, !DIExpression(), !1514)
  %arrayidx.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 3, i32 %i.05.i.3, !dbg !1515
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1515
  %arrayidx1.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 3, i32 %i.05.i.3, !dbg !1517
  %7 = load i32, ptr %arrayidx1.i.3, align 4, !dbg !1517
  %call.i.3 = tail call i32 @pqcrystals_dilithium5_ref_use_hint(i32 noundef %6, i32 noundef %7) #10, !dbg !1518
  %arrayidx2.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 3, i32 %i.05.i.3, !dbg !1519
  store i32 %call.i.3, ptr %arrayidx2.i.3, align 4, !dbg !1520
  %inc.i.3 = add nuw nsw i32 %i.05.i.3, 1, !dbg !1521
    #dbg_value(i32 %inc.i.3, !1513, !DIExpression(), !1514)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 256, !dbg !1522
  br i1 %exitcond.not.i.3, label %for.body.i.4, label %for.body.i.3, !dbg !1507, !llvm.loop !1523

for.body.i.4:                                     ; preds = %for.body.i.3, %for.body.i.4
  %i.05.i.4 = phi i32 [ %inc.i.4, %for.body.i.4 ], [ 0, %for.body.i.3 ]
    #dbg_value(i32 %i.05.i.4, !1513, !DIExpression(), !1514)
  %arrayidx.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 4, i32 %i.05.i.4, !dbg !1515
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1515
  %arrayidx1.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 4, i32 %i.05.i.4, !dbg !1517
  %9 = load i32, ptr %arrayidx1.i.4, align 4, !dbg !1517
  %call.i.4 = tail call i32 @pqcrystals_dilithium5_ref_use_hint(i32 noundef %8, i32 noundef %9) #10, !dbg !1518
  %arrayidx2.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 4, i32 %i.05.i.4, !dbg !1519
  store i32 %call.i.4, ptr %arrayidx2.i.4, align 4, !dbg !1520
  %inc.i.4 = add nuw nsw i32 %i.05.i.4, 1, !dbg !1521
    #dbg_value(i32 %inc.i.4, !1513, !DIExpression(), !1514)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 256, !dbg !1522
  br i1 %exitcond.not.i.4, label %for.body.i.5, label %for.body.i.4, !dbg !1507, !llvm.loop !1523

for.body.i.5:                                     ; preds = %for.body.i.4, %for.body.i.5
  %i.05.i.5 = phi i32 [ %inc.i.5, %for.body.i.5 ], [ 0, %for.body.i.4 ]
    #dbg_value(i32 %i.05.i.5, !1513, !DIExpression(), !1514)
  %arrayidx.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 5, i32 %i.05.i.5, !dbg !1515
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1515
  %arrayidx1.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 5, i32 %i.05.i.5, !dbg !1517
  %11 = load i32, ptr %arrayidx1.i.5, align 4, !dbg !1517
  %call.i.5 = tail call i32 @pqcrystals_dilithium5_ref_use_hint(i32 noundef %10, i32 noundef %11) #10, !dbg !1518
  %arrayidx2.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 5, i32 %i.05.i.5, !dbg !1519
  store i32 %call.i.5, ptr %arrayidx2.i.5, align 4, !dbg !1520
  %inc.i.5 = add nuw nsw i32 %i.05.i.5, 1, !dbg !1521
    #dbg_value(i32 %inc.i.5, !1513, !DIExpression(), !1514)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 256, !dbg !1522
  br i1 %exitcond.not.i.5, label %for.body.i.6, label %for.body.i.5, !dbg !1507, !llvm.loop !1523

for.body.i.6:                                     ; preds = %for.body.i.5, %for.body.i.6
  %i.05.i.6 = phi i32 [ %inc.i.6, %for.body.i.6 ], [ 0, %for.body.i.5 ]
    #dbg_value(i32 %i.05.i.6, !1513, !DIExpression(), !1514)
  %arrayidx.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 6, i32 %i.05.i.6, !dbg !1515
  %12 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1515
  %arrayidx1.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 6, i32 %i.05.i.6, !dbg !1517
  %13 = load i32, ptr %arrayidx1.i.6, align 4, !dbg !1517
  %call.i.6 = tail call i32 @pqcrystals_dilithium5_ref_use_hint(i32 noundef %12, i32 noundef %13) #10, !dbg !1518
  %arrayidx2.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 6, i32 %i.05.i.6, !dbg !1519
  store i32 %call.i.6, ptr %arrayidx2.i.6, align 4, !dbg !1520
  %inc.i.6 = add nuw nsw i32 %i.05.i.6, 1, !dbg !1521
    #dbg_value(i32 %inc.i.6, !1513, !DIExpression(), !1514)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 256, !dbg !1522
  br i1 %exitcond.not.i.6, label %for.body.i.7, label %for.body.i.6, !dbg !1507, !llvm.loop !1523

for.body.i.7:                                     ; preds = %for.body.i.6, %for.body.i.7
  %i.05.i.7 = phi i32 [ %inc.i.7, %for.body.i.7 ], [ 0, %for.body.i.6 ]
    #dbg_value(i32 %i.05.i.7, !1513, !DIExpression(), !1514)
  %arrayidx.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %u, i32 0, i32 7, i32 %i.05.i.7, !dbg !1515
  %14 = load i32, ptr %arrayidx.i.7, align 4, !dbg !1515
  %arrayidx1.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 7, i32 %i.05.i.7, !dbg !1517
  %15 = load i32, ptr %arrayidx1.i.7, align 4, !dbg !1517
  %call.i.7 = tail call i32 @pqcrystals_dilithium5_ref_use_hint(i32 noundef %14, i32 noundef %15) #10, !dbg !1518
  %arrayidx2.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w, i32 0, i32 7, i32 %i.05.i.7, !dbg !1519
  store i32 %call.i.7, ptr %arrayidx2.i.7, align 4, !dbg !1520
  %inc.i.7 = add nuw nsw i32 %i.05.i.7, 1, !dbg !1521
    #dbg_value(i32 %inc.i.7, !1513, !DIExpression(), !1514)
  %exitcond.not.i.7 = icmp eq i32 %inc.i.7, 256, !dbg !1522
  br i1 %exitcond.not.i.7, label %pqcrystals_dilithium5_ref_poly_use_hint.exit.7, label %for.body.i.7, !dbg !1507, !llvm.loop !1523

pqcrystals_dilithium5_ref_poly_use_hint.exit.7:   ; preds = %for.body.i.7
    #dbg_value(i32 8, !1506, !DIExpression(), !1503)
  ret void, !dbg !1525
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyveck_pack_w1(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %w1) local_unnamed_addr #2 !dbg !1526 {
entry:
    #dbg_value(ptr %r, !1529, !DIExpression(), !1530)
    #dbg_value(ptr %w1, !1531, !DIExpression(), !1530)
    #dbg_value(i32 0, !1532, !DIExpression(), !1530)
    #dbg_value(i32 0, !1532, !DIExpression(), !1530)
    #dbg_value(ptr %r, !1533, !DIExpression(), !1537)
    #dbg_value(!DIArgList(ptr %w1, i32 0), !1541, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1537)
    #dbg_value(i32 0, !1542, !DIExpression(), !1537)
  br label %for.body.i, !dbg !1543

for.body.i:                                       ; preds = %for.body.i, %entry
  %i.06.i = phi i32 [ 0, %entry ], [ %inc.i, %for.body.i ]
    #dbg_value(i32 %i.06.i, !1542, !DIExpression(), !1537)
  %mul.i = shl nuw nsw i32 %i.06.i, 1, !dbg !1545
  %arrayidx.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 0, i32 %mul.i, !dbg !1547
  %0 = load i32, ptr %arrayidx.i, align 4, !dbg !1547
  %add2.i = or disjoint i32 %mul.i, 1, !dbg !1548
  %arrayidx3.i = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 0, i32 %add2.i, !dbg !1549
  %1 = load i32, ptr %arrayidx3.i, align 4, !dbg !1549
  %shl.i = shl i32 %1, 4, !dbg !1550
  %or.i = or i32 %shl.i, %0, !dbg !1551
  %conv.i = trunc i32 %or.i to i8, !dbg !1547
  %arrayidx4.i = getelementptr inbounds nuw i8, ptr %r, i32 %i.06.i, !dbg !1552
  store i8 %conv.i, ptr %arrayidx4.i, align 1, !dbg !1553
  %inc.i = add nuw nsw i32 %i.06.i, 1, !dbg !1554
    #dbg_value(i32 %inc.i, !1542, !DIExpression(), !1537)
  %exitcond.not.i = icmp eq i32 %inc.i, 128, !dbg !1555
  br i1 %exitcond.not.i, label %pqcrystals_dilithium5_ref_polyw1_pack.exit, label %for.body.i, !dbg !1543, !llvm.loop !1556

pqcrystals_dilithium5_ref_polyw1_pack.exit:       ; preds = %for.body.i
    #dbg_value(i32 1, !1532, !DIExpression(), !1530)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %r, i32 128, !dbg !1558
    #dbg_value(ptr %arrayidx.1, !1533, !DIExpression(), !1537)
    #dbg_value(!DIArgList(ptr %w1, i32 1), !1541, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1537)
    #dbg_value(i32 0, !1542, !DIExpression(), !1537)
  br label %for.body.i.1, !dbg !1543

for.body.i.1:                                     ; preds = %for.body.i.1, %pqcrystals_dilithium5_ref_polyw1_pack.exit
  %i.06.i.1 = phi i32 [ 0, %pqcrystals_dilithium5_ref_polyw1_pack.exit ], [ %inc.i.1, %for.body.i.1 ]
    #dbg_value(i32 %i.06.i.1, !1542, !DIExpression(), !1537)
  %mul.i.1 = shl nuw nsw i32 %i.06.i.1, 1, !dbg !1545
  %arrayidx.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 1, i32 %mul.i.1, !dbg !1547
  %2 = load i32, ptr %arrayidx.i.1, align 4, !dbg !1547
  %add2.i.1 = or disjoint i32 %mul.i.1, 1, !dbg !1548
  %arrayidx3.i.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 1, i32 %add2.i.1, !dbg !1549
  %3 = load i32, ptr %arrayidx3.i.1, align 4, !dbg !1549
  %shl.i.1 = shl i32 %3, 4, !dbg !1550
  %or.i.1 = or i32 %shl.i.1, %2, !dbg !1551
  %conv.i.1 = trunc i32 %or.i.1 to i8, !dbg !1547
  %arrayidx4.i.1 = getelementptr inbounds nuw i8, ptr %arrayidx.1, i32 %i.06.i.1, !dbg !1552
  store i8 %conv.i.1, ptr %arrayidx4.i.1, align 1, !dbg !1553
  %inc.i.1 = add nuw nsw i32 %i.06.i.1, 1, !dbg !1554
    #dbg_value(i32 %inc.i.1, !1542, !DIExpression(), !1537)
  %exitcond.not.i.1 = icmp eq i32 %inc.i.1, 128, !dbg !1555
  br i1 %exitcond.not.i.1, label %pqcrystals_dilithium5_ref_polyw1_pack.exit.1, label %for.body.i.1, !dbg !1543, !llvm.loop !1556

pqcrystals_dilithium5_ref_polyw1_pack.exit.1:     ; preds = %for.body.i.1
    #dbg_value(i32 2, !1532, !DIExpression(), !1530)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %r, i32 256, !dbg !1558
    #dbg_value(ptr %arrayidx.2, !1533, !DIExpression(), !1537)
    #dbg_value(!DIArgList(ptr %w1, i32 2), !1541, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1537)
    #dbg_value(i32 0, !1542, !DIExpression(), !1537)
  br label %for.body.i.2, !dbg !1543

for.body.i.2:                                     ; preds = %for.body.i.2, %pqcrystals_dilithium5_ref_polyw1_pack.exit.1
  %i.06.i.2 = phi i32 [ 0, %pqcrystals_dilithium5_ref_polyw1_pack.exit.1 ], [ %inc.i.2, %for.body.i.2 ]
    #dbg_value(i32 %i.06.i.2, !1542, !DIExpression(), !1537)
  %mul.i.2 = shl nuw nsw i32 %i.06.i.2, 1, !dbg !1545
  %arrayidx.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 2, i32 %mul.i.2, !dbg !1547
  %4 = load i32, ptr %arrayidx.i.2, align 4, !dbg !1547
  %add2.i.2 = or disjoint i32 %mul.i.2, 1, !dbg !1548
  %arrayidx3.i.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 2, i32 %add2.i.2, !dbg !1549
  %5 = load i32, ptr %arrayidx3.i.2, align 4, !dbg !1549
  %shl.i.2 = shl i32 %5, 4, !dbg !1550
  %or.i.2 = or i32 %shl.i.2, %4, !dbg !1551
  %conv.i.2 = trunc i32 %or.i.2 to i8, !dbg !1547
  %arrayidx4.i.2 = getelementptr inbounds nuw i8, ptr %arrayidx.2, i32 %i.06.i.2, !dbg !1552
  store i8 %conv.i.2, ptr %arrayidx4.i.2, align 1, !dbg !1553
  %inc.i.2 = add nuw nsw i32 %i.06.i.2, 1, !dbg !1554
    #dbg_value(i32 %inc.i.2, !1542, !DIExpression(), !1537)
  %exitcond.not.i.2 = icmp eq i32 %inc.i.2, 128, !dbg !1555
  br i1 %exitcond.not.i.2, label %pqcrystals_dilithium5_ref_polyw1_pack.exit.2, label %for.body.i.2, !dbg !1543, !llvm.loop !1556

pqcrystals_dilithium5_ref_polyw1_pack.exit.2:     ; preds = %for.body.i.2
    #dbg_value(i32 3, !1532, !DIExpression(), !1530)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %r, i32 384, !dbg !1558
    #dbg_value(ptr %arrayidx.3, !1533, !DIExpression(), !1537)
    #dbg_value(!DIArgList(ptr %w1, i32 3), !1541, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1537)
    #dbg_value(i32 0, !1542, !DIExpression(), !1537)
  br label %for.body.i.3, !dbg !1543

for.body.i.3:                                     ; preds = %for.body.i.3, %pqcrystals_dilithium5_ref_polyw1_pack.exit.2
  %i.06.i.3 = phi i32 [ 0, %pqcrystals_dilithium5_ref_polyw1_pack.exit.2 ], [ %inc.i.3, %for.body.i.3 ]
    #dbg_value(i32 %i.06.i.3, !1542, !DIExpression(), !1537)
  %mul.i.3 = shl nuw nsw i32 %i.06.i.3, 1, !dbg !1545
  %arrayidx.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 3, i32 %mul.i.3, !dbg !1547
  %6 = load i32, ptr %arrayidx.i.3, align 4, !dbg !1547
  %add2.i.3 = or disjoint i32 %mul.i.3, 1, !dbg !1548
  %arrayidx3.i.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 3, i32 %add2.i.3, !dbg !1549
  %7 = load i32, ptr %arrayidx3.i.3, align 4, !dbg !1549
  %shl.i.3 = shl i32 %7, 4, !dbg !1550
  %or.i.3 = or i32 %shl.i.3, %6, !dbg !1551
  %conv.i.3 = trunc i32 %or.i.3 to i8, !dbg !1547
  %arrayidx4.i.3 = getelementptr inbounds nuw i8, ptr %arrayidx.3, i32 %i.06.i.3, !dbg !1552
  store i8 %conv.i.3, ptr %arrayidx4.i.3, align 1, !dbg !1553
  %inc.i.3 = add nuw nsw i32 %i.06.i.3, 1, !dbg !1554
    #dbg_value(i32 %inc.i.3, !1542, !DIExpression(), !1537)
  %exitcond.not.i.3 = icmp eq i32 %inc.i.3, 128, !dbg !1555
  br i1 %exitcond.not.i.3, label %pqcrystals_dilithium5_ref_polyw1_pack.exit.3, label %for.body.i.3, !dbg !1543, !llvm.loop !1556

pqcrystals_dilithium5_ref_polyw1_pack.exit.3:     ; preds = %for.body.i.3
    #dbg_value(i32 4, !1532, !DIExpression(), !1530)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %r, i32 512, !dbg !1558
    #dbg_value(ptr %arrayidx.4, !1533, !DIExpression(), !1537)
    #dbg_value(!DIArgList(ptr %w1, i32 4), !1541, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1537)
    #dbg_value(i32 0, !1542, !DIExpression(), !1537)
  br label %for.body.i.4, !dbg !1543

for.body.i.4:                                     ; preds = %for.body.i.4, %pqcrystals_dilithium5_ref_polyw1_pack.exit.3
  %i.06.i.4 = phi i32 [ 0, %pqcrystals_dilithium5_ref_polyw1_pack.exit.3 ], [ %inc.i.4, %for.body.i.4 ]
    #dbg_value(i32 %i.06.i.4, !1542, !DIExpression(), !1537)
  %mul.i.4 = shl nuw nsw i32 %i.06.i.4, 1, !dbg !1545
  %arrayidx.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 4, i32 %mul.i.4, !dbg !1547
  %8 = load i32, ptr %arrayidx.i.4, align 4, !dbg !1547
  %add2.i.4 = or disjoint i32 %mul.i.4, 1, !dbg !1548
  %arrayidx3.i.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 4, i32 %add2.i.4, !dbg !1549
  %9 = load i32, ptr %arrayidx3.i.4, align 4, !dbg !1549
  %shl.i.4 = shl i32 %9, 4, !dbg !1550
  %or.i.4 = or i32 %shl.i.4, %8, !dbg !1551
  %conv.i.4 = trunc i32 %or.i.4 to i8, !dbg !1547
  %arrayidx4.i.4 = getelementptr inbounds nuw i8, ptr %arrayidx.4, i32 %i.06.i.4, !dbg !1552
  store i8 %conv.i.4, ptr %arrayidx4.i.4, align 1, !dbg !1553
  %inc.i.4 = add nuw nsw i32 %i.06.i.4, 1, !dbg !1554
    #dbg_value(i32 %inc.i.4, !1542, !DIExpression(), !1537)
  %exitcond.not.i.4 = icmp eq i32 %inc.i.4, 128, !dbg !1555
  br i1 %exitcond.not.i.4, label %pqcrystals_dilithium5_ref_polyw1_pack.exit.4, label %for.body.i.4, !dbg !1543, !llvm.loop !1556

pqcrystals_dilithium5_ref_polyw1_pack.exit.4:     ; preds = %for.body.i.4
    #dbg_value(i32 5, !1532, !DIExpression(), !1530)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %r, i32 640, !dbg !1558
    #dbg_value(ptr %arrayidx.5, !1533, !DIExpression(), !1537)
    #dbg_value(!DIArgList(ptr %w1, i32 5), !1541, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1537)
    #dbg_value(i32 0, !1542, !DIExpression(), !1537)
  br label %for.body.i.5, !dbg !1543

for.body.i.5:                                     ; preds = %for.body.i.5, %pqcrystals_dilithium5_ref_polyw1_pack.exit.4
  %i.06.i.5 = phi i32 [ 0, %pqcrystals_dilithium5_ref_polyw1_pack.exit.4 ], [ %inc.i.5, %for.body.i.5 ]
    #dbg_value(i32 %i.06.i.5, !1542, !DIExpression(), !1537)
  %mul.i.5 = shl nuw nsw i32 %i.06.i.5, 1, !dbg !1545
  %arrayidx.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 5, i32 %mul.i.5, !dbg !1547
  %10 = load i32, ptr %arrayidx.i.5, align 4, !dbg !1547
  %add2.i.5 = or disjoint i32 %mul.i.5, 1, !dbg !1548
  %arrayidx3.i.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 5, i32 %add2.i.5, !dbg !1549
  %11 = load i32, ptr %arrayidx3.i.5, align 4, !dbg !1549
  %shl.i.5 = shl i32 %11, 4, !dbg !1550
  %or.i.5 = or i32 %shl.i.5, %10, !dbg !1551
  %conv.i.5 = trunc i32 %or.i.5 to i8, !dbg !1547
  %arrayidx4.i.5 = getelementptr inbounds nuw i8, ptr %arrayidx.5, i32 %i.06.i.5, !dbg !1552
  store i8 %conv.i.5, ptr %arrayidx4.i.5, align 1, !dbg !1553
  %inc.i.5 = add nuw nsw i32 %i.06.i.5, 1, !dbg !1554
    #dbg_value(i32 %inc.i.5, !1542, !DIExpression(), !1537)
  %exitcond.not.i.5 = icmp eq i32 %inc.i.5, 128, !dbg !1555
  br i1 %exitcond.not.i.5, label %pqcrystals_dilithium5_ref_polyw1_pack.exit.5, label %for.body.i.5, !dbg !1543, !llvm.loop !1556

pqcrystals_dilithium5_ref_polyw1_pack.exit.5:     ; preds = %for.body.i.5
    #dbg_value(i32 6, !1532, !DIExpression(), !1530)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %r, i32 768, !dbg !1558
    #dbg_value(ptr %arrayidx.6, !1533, !DIExpression(), !1537)
    #dbg_value(!DIArgList(ptr %w1, i32 6), !1541, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1537)
    #dbg_value(i32 0, !1542, !DIExpression(), !1537)
  br label %for.body.i.6, !dbg !1543

for.body.i.6:                                     ; preds = %for.body.i.6, %pqcrystals_dilithium5_ref_polyw1_pack.exit.5
  %i.06.i.6 = phi i32 [ 0, %pqcrystals_dilithium5_ref_polyw1_pack.exit.5 ], [ %inc.i.6, %for.body.i.6 ]
    #dbg_value(i32 %i.06.i.6, !1542, !DIExpression(), !1537)
  %mul.i.6 = shl nuw nsw i32 %i.06.i.6, 1, !dbg !1545
  %arrayidx.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 6, i32 %mul.i.6, !dbg !1547
  %12 = load i32, ptr %arrayidx.i.6, align 4, !dbg !1547
  %add2.i.6 = or disjoint i32 %mul.i.6, 1, !dbg !1548
  %arrayidx3.i.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 6, i32 %add2.i.6, !dbg !1549
  %13 = load i32, ptr %arrayidx3.i.6, align 4, !dbg !1549
  %shl.i.6 = shl i32 %13, 4, !dbg !1550
  %or.i.6 = or i32 %shl.i.6, %12, !dbg !1551
  %conv.i.6 = trunc i32 %or.i.6 to i8, !dbg !1547
  %arrayidx4.i.6 = getelementptr inbounds nuw i8, ptr %arrayidx.6, i32 %i.06.i.6, !dbg !1552
  store i8 %conv.i.6, ptr %arrayidx4.i.6, align 1, !dbg !1553
  %inc.i.6 = add nuw nsw i32 %i.06.i.6, 1, !dbg !1554
    #dbg_value(i32 %inc.i.6, !1542, !DIExpression(), !1537)
  %exitcond.not.i.6 = icmp eq i32 %inc.i.6, 128, !dbg !1555
  br i1 %exitcond.not.i.6, label %pqcrystals_dilithium5_ref_polyw1_pack.exit.6, label %for.body.i.6, !dbg !1543, !llvm.loop !1556

pqcrystals_dilithium5_ref_polyw1_pack.exit.6:     ; preds = %for.body.i.6
    #dbg_value(i32 7, !1532, !DIExpression(), !1530)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %r, i32 896, !dbg !1558
    #dbg_value(ptr %arrayidx.7, !1533, !DIExpression(), !1537)
    #dbg_value(!DIArgList(ptr %w1, i32 7), !1541, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1024, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1537)
    #dbg_value(i32 0, !1542, !DIExpression(), !1537)
  br label %for.body.i.7, !dbg !1543

for.body.i.7:                                     ; preds = %for.body.i.7, %pqcrystals_dilithium5_ref_polyw1_pack.exit.6
  %i.06.i.7 = phi i32 [ 0, %pqcrystals_dilithium5_ref_polyw1_pack.exit.6 ], [ %inc.i.7, %for.body.i.7 ]
    #dbg_value(i32 %i.06.i.7, !1542, !DIExpression(), !1537)
  %mul.i.7 = shl nuw nsw i32 %i.06.i.7, 1, !dbg !1545
  %arrayidx.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 7, i32 %mul.i.7, !dbg !1547
  %14 = load i32, ptr %arrayidx.i.7, align 4, !dbg !1547
  %add2.i.7 = or disjoint i32 %mul.i.7, 1, !dbg !1548
  %arrayidx3.i.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %w1, i32 0, i32 7, i32 %add2.i.7, !dbg !1549
  %15 = load i32, ptr %arrayidx3.i.7, align 4, !dbg !1549
  %shl.i.7 = shl i32 %15, 4, !dbg !1550
  %or.i.7 = or i32 %shl.i.7, %14, !dbg !1551
  %conv.i.7 = trunc i32 %or.i.7 to i8, !dbg !1547
  %arrayidx4.i.7 = getelementptr inbounds nuw i8, ptr %arrayidx.7, i32 %i.06.i.7, !dbg !1552
  store i8 %conv.i.7, ptr %arrayidx4.i.7, align 1, !dbg !1553
  %inc.i.7 = add nuw nsw i32 %i.06.i.7, 1, !dbg !1554
    #dbg_value(i32 %inc.i.7, !1542, !DIExpression(), !1537)
  %exitcond.not.i.7 = icmp eq i32 %inc.i.7, 128, !dbg !1555
  br i1 %exitcond.not.i.7, label %pqcrystals_dilithium5_ref_polyw1_pack.exit.7, label %for.body.i.7, !dbg !1543, !llvm.loop !1556

pqcrystals_dilithium5_ref_polyw1_pack.exit.7:     ; preds = %for.body.i.7
    #dbg_value(i32 8, !1532, !DIExpression(), !1530)
  ret void, !dbg !1559
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_reduce(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1045 {
entry:
    #dbg_value(ptr %a, !1560, !DIExpression(), !1561)
    #dbg_value(i32 0, !1049, !DIExpression(), !1561)
  br label %for.body, !dbg !1562

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1049, !DIExpression(), !1561)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1563
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1563
    #dbg_value(i32 %0, !1053, !DIExpression(), !1564)
  %add.i = add nsw i32 %0, 4194304, !dbg !1566
  %shr.i = ashr i32 %add.i, 23, !dbg !1567
    #dbg_value(i32 %shr.i, !1061, !DIExpression(), !1564)
  %mul.neg.i = mul nsw i32 %shr.i, -8380417, !dbg !1568
  %sub.i = add i32 %mul.neg.i, %0, !dbg !1569
    #dbg_value(i32 %sub.i, !1061, !DIExpression(), !1564)
  store i32 %sub.i, ptr %arrayidx, align 4, !dbg !1570
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1571
    #dbg_value(i32 %inc, !1049, !DIExpression(), !1561)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1572
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1562, !llvm.loop !1573

for.end:                                          ; preds = %for.body
  ret void, !dbg !1575
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_caddq(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1226 {
entry:
    #dbg_value(ptr %a, !1576, !DIExpression(), !1577)
    #dbg_value(i32 0, !1230, !DIExpression(), !1577)
  br label %for.body, !dbg !1578

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1230, !DIExpression(), !1577)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1579
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1579
    #dbg_value(i32 %0, !1234, !DIExpression(), !1580)
  %isneg.i = icmp slt i32 %0, 0, !dbg !1582
  %and.i = select i1 %isneg.i, i32 8380417, i32 0, !dbg !1582
  %add.i = add nsw i32 %and.i, %0, !dbg !1583
    #dbg_value(i32 %add.i, !1234, !DIExpression(), !1580)
  store i32 %add.i, ptr %arrayidx, align 4, !dbg !1584
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1585
    #dbg_value(i32 %inc, !1230, !DIExpression(), !1577)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1586
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1578, !llvm.loop !1587

for.end:                                          ; preds = %for.body
  ret void, !dbg !1589
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_add(ptr nocapture noundef writeonly %c, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %b) local_unnamed_addr #2 !dbg !991 {
entry:
    #dbg_value(ptr %c, !1590, !DIExpression(), !1591)
    #dbg_value(ptr %a, !1592, !DIExpression(), !1591)
    #dbg_value(ptr %b, !1593, !DIExpression(), !1591)
    #dbg_value(i32 0, !990, !DIExpression(), !1591)
  br label %for.body, !dbg !1594

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !990, !DIExpression(), !1591)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1595
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1595
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1596
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1596
  %add = add nsw i32 %1, %0, !dbg !1597
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.05, !dbg !1598
  store i32 %add, ptr %arrayidx2, align 4, !dbg !1599
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1600
    #dbg_value(i32 %inc, !990, !DIExpression(), !1591)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1601
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1594, !llvm.loop !1602

for.end:                                          ; preds = %for.body
  ret void, !dbg !1604
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_sub(ptr nocapture noundef writeonly %c, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %b) local_unnamed_addr #2 !dbg !1279 {
entry:
    #dbg_value(ptr %c, !1605, !DIExpression(), !1606)
    #dbg_value(ptr %a, !1607, !DIExpression(), !1606)
    #dbg_value(ptr %b, !1608, !DIExpression(), !1606)
    #dbg_value(i32 0, !1283, !DIExpression(), !1606)
  br label %for.body, !dbg !1609

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1283, !DIExpression(), !1606)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1610
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1610
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1611
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1611
  %sub = sub nsw i32 %0, %1, !dbg !1612
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.05, !dbg !1613
  store i32 %sub, ptr %arrayidx2, align 4, !dbg !1614
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1615
    #dbg_value(i32 %inc, !1283, !DIExpression(), !1606)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1616
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1609, !llvm.loop !1617

for.end:                                          ; preds = %for.body
  ret void, !dbg !1619
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_shiftl(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1302 {
entry:
    #dbg_value(ptr %a, !1620, !DIExpression(), !1621)
    #dbg_value(i32 0, !1306, !DIExpression(), !1621)
  br label %for.body, !dbg !1622

for.body:                                         ; preds = %entry, %for.body
  %i.03 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.03, !1306, !DIExpression(), !1621)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.03, !dbg !1623
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1624
  %shl = shl i32 %0, 13, !dbg !1624
  store i32 %shl, ptr %arrayidx, align 4, !dbg !1624
  %inc = add nuw nsw i32 %i.03, 1, !dbg !1625
    #dbg_value(i32 %inc, !1306, !DIExpression(), !1621)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1626
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1622, !llvm.loop !1627

for.end:                                          ; preds = %for.body
  ret void, !dbg !1629
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_ntt(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !551 {
entry:
    #dbg_value(ptr %a, !550, !DIExpression(), !1630)
  tail call void @pqcrystals_dilithium5_ref_ntt(ptr noundef %a) #10, !dbg !1631
  ret void, !dbg !1632
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_invntt_tomont(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !1109 {
entry:
    #dbg_value(ptr %a, !1108, !DIExpression(), !1633)
  tail call void @pqcrystals_dilithium5_ref_invntt_tomont(ptr noundef %a) #10, !dbg !1634
  ret void, !dbg !1635
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_pointwise_montgomery(ptr nocapture noundef writeonly %c, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %b) local_unnamed_addr #2 !dbg !928 {
entry:
    #dbg_value(ptr %c, !927, !DIExpression(), !1636)
    #dbg_value(ptr %a, !935, !DIExpression(), !1636)
    #dbg_value(ptr %b, !936, !DIExpression(), !1636)
    #dbg_value(i32 0, !937, !DIExpression(), !1636)
  br label %for.body, !dbg !1637

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !937, !DIExpression(), !1636)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1638
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1638
  %conv = sext i32 %0 to i64, !dbg !1639
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1640
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1640
  %conv2 = sext i32 %1 to i64, !dbg !1640
  %mul = mul nsw i64 %conv2, %conv, !dbg !1641
    #dbg_value(i64 %mul, !945, !DIExpression(), !1642)
  %2 = trunc i64 %mul to i32, !dbg !1644
  %conv2.i = mul i32 %2, 58728449, !dbg !1644
    #dbg_value(i32 %conv2.i, !953, !DIExpression(), !1642)
  %conv3.i = sext i32 %conv2.i to i64, !dbg !1645
  %mul4.neg.i = mul nsw i64 %conv3.i, -8380417, !dbg !1646
  %sub.i = add nsw i64 %mul4.neg.i, %mul, !dbg !1647
  %shr.i = lshr i64 %sub.i, 32, !dbg !1648
  %conv5.i = trunc nuw i64 %shr.i to i32, !dbg !1649
    #dbg_value(i32 %conv5.i, !953, !DIExpression(), !1642)
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.05, !dbg !1650
  store i32 %conv5.i, ptr %arrayidx3, align 4, !dbg !1651
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1652
    #dbg_value(i32 %inc, !937, !DIExpression(), !1636)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1653
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1637, !llvm.loop !1654

for.end:                                          ; preds = %for.body
  ret void, !dbg !1656
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_power2round(ptr nocapture noundef writeonly %a1, ptr nocapture noundef writeonly %a0, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1408 {
entry:
    #dbg_value(ptr %a1, !1657, !DIExpression(), !1658)
    #dbg_value(ptr %a0, !1659, !DIExpression(), !1658)
    #dbg_value(ptr %a, !1660, !DIExpression(), !1658)
    #dbg_value(i32 0, !1414, !DIExpression(), !1658)
  br label %for.body, !dbg !1661

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1414, !DIExpression(), !1658)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a0, i32 0, i32 %i.05, !dbg !1662
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1663
  %0 = load i32, ptr %arrayidx1, align 4, !dbg !1663
    #dbg_value(ptr %arrayidx, !1419, !DIExpression(), !1664)
    #dbg_value(i32 %0, !1427, !DIExpression(), !1664)
  %sub.i = add nsw i32 %0, 4095, !dbg !1666
  %shr.i = ashr i32 %sub.i, 13, !dbg !1667
    #dbg_value(i32 %shr.i, !1430, !DIExpression(), !1664)
  %shl.i = and i32 %sub.i, -8192, !dbg !1668
  %sub1.i = sub nsw i32 %0, %shl.i, !dbg !1669
  store i32 %sub1.i, ptr %arrayidx, align 4, !dbg !1670
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %a1, i32 0, i32 %i.05, !dbg !1671
  store i32 %shr.i, ptr %arrayidx2, align 4, !dbg !1672
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1673
    #dbg_value(i32 %inc, !1414, !DIExpression(), !1658)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1674
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1661, !llvm.loop !1675

for.end:                                          ; preds = %for.body
  ret void, !dbg !1677
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_decompose(ptr nocapture noundef writeonly %a1, ptr nocapture noundef writeonly %a0, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1678 {
entry:
    #dbg_value(ptr %a1, !1679, !DIExpression(), !1680)
    #dbg_value(ptr %a0, !1681, !DIExpression(), !1680)
    #dbg_value(ptr %a, !1682, !DIExpression(), !1680)
    #dbg_value(i32 0, !1683, !DIExpression(), !1680)
  br label %for.body, !dbg !1684

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1683, !DIExpression(), !1680)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a0, i32 0, i32 %i.05, !dbg !1686
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1688
  %0 = load i32, ptr %arrayidx1, align 4, !dbg !1688
    #dbg_value(ptr %arrayidx, !1689, !DIExpression(), !1691)
    #dbg_value(i32 %0, !1693, !DIExpression(), !1691)
  %add.i = add nsw i32 %0, 127, !dbg !1694
  %shr.i = ashr i32 %add.i, 7, !dbg !1695
    #dbg_value(i32 %shr.i, !1696, !DIExpression(), !1691)
  %mul.i = mul nsw i32 %shr.i, 1025, !dbg !1697
  %add1.i = add nsw i32 %mul.i, 2097152, !dbg !1698
  %shr2.i = lshr i32 %add1.i, 22, !dbg !1699
    #dbg_value(i32 %add1.i, !1696, !DIExpression(DW_OP_constu, 22, DW_OP_shra, DW_OP_stack_value), !1691)
  %and.i = and i32 %shr2.i, 15, !dbg !1700
    #dbg_value(i32 %and.i, !1696, !DIExpression(), !1691)
  %mul4.neg.i = mul nsw i32 %and.i, -523776, !dbg !1701
  %sub.i = add i32 %mul4.neg.i, %0, !dbg !1702
  %1 = icmp sgt i32 %sub.i, 4190208, !dbg !1703
  %and7.neg.i = select i1 %1, i32 -8380417, i32 0, !dbg !1704
  %sub8.i = add i32 %and7.neg.i, %sub.i, !dbg !1705
  store i32 %sub8.i, ptr %arrayidx, align 4, !dbg !1705
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %a1, i32 0, i32 %i.05, !dbg !1706
  store i32 %and.i, ptr %arrayidx2, align 4, !dbg !1707
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1708
    #dbg_value(i32 %inc, !1683, !DIExpression(), !1680)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1709
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1684, !llvm.loop !1710

for.end:                                          ; preds = %for.body
  ret void, !dbg !1712
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local i32 @pqcrystals_dilithium5_ref_poly_make_hint(ptr nocapture noundef writeonly %h, ptr nocapture noundef readonly %a0, ptr nocapture noundef readonly %a1) local_unnamed_addr #2 !dbg !1467 {
entry:
    #dbg_value(ptr %h, !1713, !DIExpression(), !1714)
    #dbg_value(ptr %a0, !1715, !DIExpression(), !1714)
    #dbg_value(ptr %a1, !1716, !DIExpression(), !1714)
    #dbg_value(i32 0, !1472, !DIExpression(), !1714)
    #dbg_value(i32 0, !1474, !DIExpression(), !1714)
  br label %for.body, !dbg !1717

for.body:                                         ; preds = %entry, %for.body
  %s.09 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.08 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %s.09, !1472, !DIExpression(), !1714)
    #dbg_value(i32 %i.08, !1474, !DIExpression(), !1714)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a0, i32 0, i32 %i.08, !dbg !1718
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1718
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %a1, i32 0, i32 %i.08, !dbg !1719
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1719
    #dbg_value(i32 %0, !1479, !DIExpression(), !1720)
    #dbg_value(i32 %1, !1485, !DIExpression(), !1720)
  %2 = add i32 %0, -261889, !dbg !1722
  %or.cond.i = icmp ult i32 %2, -523777, !dbg !1722
  %cmp3.i = icmp eq i32 %0, -261888, !dbg !1722
  %cmp4.i = icmp ne i32 %1, 0, !dbg !1722
  %or.cond1.i = and i1 %cmp3.i, %cmp4.i, !dbg !1722
  %narrow.i = or i1 %or.cond.i, %or.cond1.i, !dbg !1722
  %retval.0.i = zext i1 %narrow.i to i32, !dbg !1722
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %h, i32 0, i32 %i.08, !dbg !1723
  store i32 %retval.0.i, ptr %arrayidx2, align 4, !dbg !1724
  %add = add i32 %s.09, %retval.0.i, !dbg !1725
    #dbg_value(i32 %add, !1472, !DIExpression(), !1714)
  %inc = add nuw nsw i32 %i.08, 1, !dbg !1726
    #dbg_value(i32 %inc, !1474, !DIExpression(), !1714)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1727
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1717, !llvm.loop !1728

for.end:                                          ; preds = %for.body
  ret i32 %add, !dbg !1730
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_use_hint(ptr nocapture noundef writeonly %b, ptr nocapture noundef readonly %a, ptr nocapture noundef readonly %h) local_unnamed_addr #2 !dbg !1509 {
entry:
    #dbg_value(ptr %b, !1731, !DIExpression(), !1732)
    #dbg_value(ptr %a, !1733, !DIExpression(), !1732)
    #dbg_value(ptr %h, !1734, !DIExpression(), !1732)
    #dbg_value(i32 0, !1513, !DIExpression(), !1732)
  br label %for.body, !dbg !1735

for.body:                                         ; preds = %entry, %for.body
  %i.05 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.05, !1513, !DIExpression(), !1732)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.05, !dbg !1736
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1736
  %arrayidx1 = getelementptr inbounds nuw [256 x i32], ptr %h, i32 0, i32 %i.05, !dbg !1737
  %1 = load i32, ptr %arrayidx1, align 4, !dbg !1737
  %call = tail call i32 @pqcrystals_dilithium5_ref_use_hint(i32 noundef %0, i32 noundef %1) #10, !dbg !1738
  %arrayidx2 = getelementptr inbounds nuw [256 x i32], ptr %b, i32 0, i32 %i.05, !dbg !1739
  store i32 %call, ptr %arrayidx2, align 4, !dbg !1740
  %inc = add nuw nsw i32 %i.05, 1, !dbg !1741
    #dbg_value(i32 %inc, !1513, !DIExpression(), !1732)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1742
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1735, !llvm.loop !1743

for.end:                                          ; preds = %for.body
  ret void, !dbg !1745
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium5_ref_poly_chknorm(ptr nocapture noundef readonly %a, i32 noundef %B) local_unnamed_addr #3 !dbg !1158 {
entry:
    #dbg_value(ptr %a, !1746, !DIExpression(), !1747)
    #dbg_value(i32 %B, !1748, !DIExpression(), !1747)
  %cmp = icmp sgt i32 %B, 1047552, !dbg !1749
  br i1 %cmp, label %return, label %for.body, !dbg !1749

for.cond:                                         ; preds = %for.body
  %inc = add nuw nsw i32 %i.09, 1, !dbg !1750
    #dbg_value(i32 %inc, !1168, !DIExpression(), !1747)
  %exitcond.not = icmp eq i32 %inc, 256, !dbg !1751
  br i1 %exitcond.not, label %return, label %for.body, !dbg !1752, !llvm.loop !1753

for.body:                                         ; preds = %entry, %for.cond
  %i.09 = phi i32 [ %inc, %for.cond ], [ 0, %entry ]
    #dbg_value(i32 %i.09, !1168, !DIExpression(), !1747)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %i.09, !dbg !1755
  %0 = load i32, ptr %arrayidx, align 4, !dbg !1755
    #dbg_value(i32 %0, !1176, !DIExpression(DW_OP_constu, 31, DW_OP_shra, DW_OP_stack_value), !1747)
  %1 = tail call i32 @llvm.smin.i32(i32 %0, i32 0), !dbg !1756
  %and = shl i32 %1, 1, !dbg !1756
  %sub = sub nsw i32 %0, %and, !dbg !1757
    #dbg_value(i32 %sub, !1176, !DIExpression(), !1747)
  %cmp4.not = icmp slt i32 %sub, %B, !dbg !1758
    #dbg_value(i32 %i.09, !1168, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1747)
  br i1 %cmp4.not, label %for.cond, label %return, !dbg !1758

return:                                           ; preds = %for.cond, %for.body, %entry
  %retval.0 = phi i32 [ 1, %entry ], [ 0, %for.cond ], [ 1, %for.body ], !dbg !1747
  ret i32 %retval.0, !dbg !1759
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_uniform(ptr nocapture noundef writeonly %a, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1760 {
entry:
  %buf = alloca [842 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %a, !1763, !DIExpression(), !1764)
    #dbg_value(ptr %seed, !1765, !DIExpression(), !1764)
    #dbg_value(i16 %nonce, !1766, !DIExpression(), !1764)
    #dbg_value(i32 840, !1767, !DIExpression(), !1764)
    #dbg_declare(ptr %buf, !1768, !DIExpression(), !1772)
    #dbg_declare(ptr %state, !1773, !DIExpression(), !1776)
  call void @pqcrystals_dilithium5_ref_dilithium_shake128_stream_init(ptr noundef nonnull %state, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1777
    #dbg_value(ptr %buf, !1778, !DIExpression(), !1780)
    #dbg_value(i32 5, !1782, !DIExpression(), !1780)
    #dbg_value(ptr %state, !1783, !DIExpression(), !1780)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 5, ptr noundef nonnull %state, i32 noundef 168) #10, !dbg !1784
  %call = call fastcc i32 @rej_uniform(ptr noundef %a, i32 noundef 256, ptr noundef %buf, i32 noundef 840) #10, !dbg !1785
    #dbg_value(i32 %call, !1786, !DIExpression(), !1764)
  %cmp16 = icmp ult i32 %call, 256, !dbg !1787
  br i1 %cmp16, label %while.body, label %while.end, !dbg !1788

while.body:                                       ; preds = %entry, %for.end
  %buflen.018 = phi i32 [ %add6, %for.end ], [ 840, %entry ]
  %ctr.017 = phi i32 [ %add12, %for.end ], [ %call, %entry ]
    #dbg_value(i32 %buflen.018, !1767, !DIExpression(), !1764)
    #dbg_value(i32 %ctr.017, !1786, !DIExpression(), !1764)
  %rem = urem i32 %buflen.018, 3, !dbg !1789
    #dbg_value(i32 %rem, !1791, !DIExpression(), !1764)
    #dbg_value(i32 0, !1792, !DIExpression(), !1764)
  %cmp314.not = icmp eq i32 %rem, 0, !dbg !1793
  br i1 %cmp314.not, label %for.end, label %for.body.lr.ph, !dbg !1796

for.body.lr.ph:                                   ; preds = %while.body
  %sub = sub nuw nsw i32 %buflen.018, %rem
  br label %for.body, !dbg !1796

for.body:                                         ; preds = %for.body.lr.ph, %for.body
  %i.015 = phi i32 [ 0, %for.body.lr.ph ], [ %inc, %for.body ]
    #dbg_value(i32 %i.015, !1792, !DIExpression(), !1764)
  %add = add nuw nsw i32 %sub, %i.015, !dbg !1797
  %arrayidx = getelementptr inbounds nuw [842 x i8], ptr %buf, i32 0, i32 %add, !dbg !1798
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1798
  %arrayidx4 = getelementptr inbounds nuw [842 x i8], ptr %buf, i32 0, i32 %i.015, !dbg !1799
  store i8 %0, ptr %arrayidx4, align 1, !dbg !1800
  %inc = add nuw nsw i32 %i.015, 1, !dbg !1801
    #dbg_value(i32 %inc, !1792, !DIExpression(), !1764)
  %cmp3 = icmp samesign ult i32 %inc, %rem, !dbg !1793
  br i1 %cmp3, label %for.body, label %for.end, !dbg !1796, !llvm.loop !1802

for.end:                                          ; preds = %for.body, %while.body
  %add.ptr = getelementptr inbounds nuw i8, ptr %buf, i32 %rem, !dbg !1804
    #dbg_value(ptr %add.ptr, !1778, !DIExpression(), !1805)
    #dbg_value(i32 1, !1782, !DIExpression(), !1805)
    #dbg_value(ptr %state, !1783, !DIExpression(), !1805)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %add.ptr, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 168) #10, !dbg !1807
  %add6 = or disjoint i32 %rem, 168, !dbg !1808
    #dbg_value(i32 %add6, !1767, !DIExpression(), !1764)
  %add.ptr8 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.017, !dbg !1809
  %sub9 = sub nuw nsw i32 256, %ctr.017, !dbg !1810
  %call11 = call fastcc i32 @rej_uniform(ptr noundef %add.ptr8, i32 noundef %sub9, ptr noundef %buf, i32 noundef %add6) #10, !dbg !1811
  %add12 = add i32 %call11, %ctr.017, !dbg !1812
    #dbg_value(i32 %add12, !1786, !DIExpression(), !1764)
  %cmp = icmp ult i32 %add12, 256, !dbg !1787
  br i1 %cmp, label %while.body, label %while.end, !dbg !1788, !llvm.loop !1813

while.end:                                        ; preds = %for.end, %entry
  ret void, !dbg !1815
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @rej_uniform(ptr nocapture noundef writeonly %a, i32 noundef range(i32 1, 257) %len, ptr nocapture noundef nonnull readonly %buf, i32 noundef range(i32 168, 841) %buflen) unnamed_addr #2 !dbg !1816 {
entry:
    #dbg_value(ptr %a, !1819, !DIExpression(), !1820)
    #dbg_value(i32 %len, !1821, !DIExpression(), !1820)
    #dbg_value(ptr %buf, !1822, !DIExpression(), !1820)
    #dbg_value(i32 %buflen, !1823, !DIExpression(), !1820)
    #dbg_value(i32 0, !1824, !DIExpression(), !1820)
    #dbg_value(i32 0, !1825, !DIExpression(), !1820)
  br label %while.body, !dbg !1826

while.body:                                       ; preds = %entry, %if.end
  %add14 = phi i32 [ 3, %entry ], [ %add, %if.end ]
  %pos.013 = phi i32 [ 0, %entry ], [ %add14, %if.end ]
  %ctr.012 = phi i32 [ 0, %entry ], [ %ctr.1, %if.end ]
    #dbg_value(i32 %pos.013, !1824, !DIExpression(), !1820)
    #dbg_value(i32 %ctr.012, !1825, !DIExpression(), !1820)
    #dbg_value(i32 %pos.013, !1824, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1820)
  %arrayidx = getelementptr inbounds nuw i8, ptr %buf, i32 %pos.013, !dbg !1827
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1827
  %conv = zext i8 %0 to i32, !dbg !1827
    #dbg_value(i32 %conv, !1829, !DIExpression(), !1820)
    #dbg_value(i32 %pos.013, !1824, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1820)
  %arrayidx3 = getelementptr i8, ptr %arrayidx, i32 1, !dbg !1830
  %1 = load i8, ptr %arrayidx3, align 1, !dbg !1830
  %conv4 = zext i8 %1 to i32, !dbg !1831
  %shl = shl nuw nsw i32 %conv4, 8, !dbg !1832
  %or = or disjoint i32 %shl, %conv, !dbg !1833
    #dbg_value(i32 %or, !1829, !DIExpression(), !1820)
    #dbg_value(i32 %add14, !1824, !DIExpression(), !1820)
  %arrayidx6 = getelementptr i8, ptr %arrayidx, i32 2, !dbg !1834
  %2 = load i8, ptr %arrayidx6, align 1, !dbg !1834
  %conv7 = zext i8 %2 to i32, !dbg !1835
  %shl8 = shl nuw nsw i32 %conv7, 16, !dbg !1836
    #dbg_value(!DIArgList(i32 %or, i32 %shl8), !1829, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1820)
  %shl8.masked = and i32 %shl8, 8323072, !dbg !1837
  %and = or disjoint i32 %or, %shl8.masked, !dbg !1837
    #dbg_value(i32 %and, !1829, !DIExpression(), !1820)
  %cmp10 = icmp samesign ult i32 %and, 8380417, !dbg !1838
  br i1 %cmp10, label %if.then, label %if.end, !dbg !1838

if.then:                                          ; preds = %while.body
  %inc12 = add nuw nsw i32 %ctr.012, 1, !dbg !1840
    #dbg_value(i32 %inc12, !1825, !DIExpression(), !1820)
  %arrayidx13 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.012, !dbg !1841
  store i32 %and, ptr %arrayidx13, align 4, !dbg !1842
  br label %if.end, !dbg !1841

if.end:                                           ; preds = %if.then, %while.body
  %ctr.1 = phi i32 [ %inc12, %if.then ], [ %ctr.012, %while.body ], !dbg !1820
    #dbg_value(i32 %add14, !1824, !DIExpression(), !1820)
    #dbg_value(i32 %ctr.1, !1825, !DIExpression(), !1820)
  %cmp = icmp ult i32 %ctr.1, %len, !dbg !1843
  %add = add nuw nsw i32 %add14, 3, !dbg !1844
  %cmp1 = icmp samesign ule i32 %add, %buflen, !dbg !1844
  %3 = and i1 %cmp, %cmp1, !dbg !1844
  br i1 %3, label %while.body, label %while.end, !dbg !1826, !llvm.loop !1845

while.end:                                        ; preds = %if.end
  ret i32 %ctr.1, !dbg !1847
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_uniform_eta(ptr nocapture noundef writeonly %a, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1848 {
entry:
  %buf = alloca [136 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %a, !1849, !DIExpression(), !1850)
    #dbg_value(ptr %seed, !1851, !DIExpression(), !1850)
    #dbg_value(i16 %nonce, !1852, !DIExpression(), !1850)
    #dbg_value(i32 136, !1853, !DIExpression(), !1850)
    #dbg_declare(ptr %buf, !1854, !DIExpression(), !1858)
    #dbg_declare(ptr %state, !1859, !DIExpression(), !1861)
  call void @pqcrystals_dilithium5_ref_dilithium_shake256_stream_init(ptr noundef nonnull %state, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1862
    #dbg_value(ptr %buf, !1863, !DIExpression(), !1865)
    #dbg_value(i32 1, !1867, !DIExpression(), !1865)
    #dbg_value(ptr %state, !1868, !DIExpression(), !1865)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !1869
  %call = call fastcc i32 @rej_eta(ptr noundef %a, i32 noundef 256, ptr noundef %buf) #10, !dbg !1870
    #dbg_value(i32 %call, !1871, !DIExpression(), !1850)
  %cmp5 = icmp ult i32 %call, 256, !dbg !1872
  br i1 %cmp5, label %while.body, label %while.end, !dbg !1873

while.body:                                       ; preds = %entry, %while.body
  %ctr.06 = phi i32 [ %add, %while.body ], [ %call, %entry ]
    #dbg_value(i32 %ctr.06, !1871, !DIExpression(), !1850)
    #dbg_value(ptr %buf, !1863, !DIExpression(), !1874)
    #dbg_value(i32 1, !1867, !DIExpression(), !1874)
    #dbg_value(ptr %state, !1868, !DIExpression(), !1874)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !1877
  %add.ptr = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.06, !dbg !1878
  %sub = sub nuw nsw i32 256, %ctr.06, !dbg !1879
  %call6 = call fastcc i32 @rej_eta(ptr noundef %add.ptr, i32 noundef %sub, ptr noundef %buf) #10, !dbg !1880
  %add = add i32 %call6, %ctr.06, !dbg !1881
    #dbg_value(i32 %add, !1871, !DIExpression(), !1850)
  %cmp = icmp ult i32 %add, 256, !dbg !1872
  br i1 %cmp, label %while.body, label %while.end, !dbg !1873, !llvm.loop !1882

while.end:                                        ; preds = %while.body, %entry
  ret void, !dbg !1884
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @rej_eta(ptr nocapture noundef writeonly %a, i32 noundef range(i32 1, 257) %len, ptr nocapture noundef nonnull readonly %buf) unnamed_addr #2 !dbg !1885 {
entry:
    #dbg_value(ptr %a, !1887, !DIExpression(), !1888)
    #dbg_value(i32 %len, !1889, !DIExpression(), !1888)
    #dbg_value(ptr %buf, !1890, !DIExpression(), !1888)
    #dbg_value(i32 136, !1891, !DIExpression(), !1888)
    #dbg_value(i32 0, !1892, !DIExpression(), !1888)
    #dbg_value(i32 0, !1893, !DIExpression(), !1888)
  br label %while.body, !dbg !1894

while.body:                                       ; preds = %entry, %if.end23
  %pos.017 = phi i32 [ 0, %entry ], [ %inc, %if.end23 ]
  %ctr.016 = phi i32 [ 0, %entry ], [ %ctr.2, %if.end23 ]
    #dbg_value(i32 %pos.017, !1892, !DIExpression(), !1888)
    #dbg_value(i32 %ctr.016, !1893, !DIExpression(), !1888)
  %arrayidx = getelementptr inbounds nuw i8, ptr %buf, i32 %pos.017, !dbg !1895
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1895
  %conv = zext i8 %0 to i32, !dbg !1895
  %and = and i32 %conv, 15, !dbg !1897
    #dbg_value(i32 %and, !1898, !DIExpression(), !1888)
  %inc = add nuw nsw i32 %pos.017, 1, !dbg !1899
    #dbg_value(i32 %inc, !1892, !DIExpression(), !1888)
  %shr = lshr i32 %conv, 4, !dbg !1900
    #dbg_value(i32 %shr, !1901, !DIExpression(), !1888)
  %cmp4.not = icmp eq i32 %and, 15, !dbg !1902
  br i1 %cmp4.not, label %if.end, label %if.then, !dbg !1902

if.then:                                          ; preds = %while.body
  %mul = mul nuw nsw i32 %and, 205, !dbg !1904
  %shr6 = lshr i32 %mul, 10, !dbg !1906
    #dbg_value(i32 poison, !1898, !DIExpression(), !1888)
  %mul7.neg.neg = mul nuw nsw i32 %shr6, 5, !dbg !1907
  %reass.sub = sub nsw i32 %mul7.neg.neg, %and, !dbg !1907
  %sub8 = add nsw i32 %reass.sub, 2, !dbg !1907
  %inc9 = add nuw nsw i32 %ctr.016, 1, !dbg !1908
    #dbg_value(i32 %inc9, !1893, !DIExpression(), !1888)
  %arrayidx10 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.016, !dbg !1909
  store i32 %sub8, ptr %arrayidx10, align 4, !dbg !1910
  br label %if.end, !dbg !1911

if.end:                                           ; preds = %if.then, %while.body
  %ctr.1 = phi i32 [ %inc9, %if.then ], [ %ctr.016, %while.body ], !dbg !1888
    #dbg_value(i32 %ctr.1, !1893, !DIExpression(), !1888)
  %cmp11.not = icmp ne i32 %shr, 15, !dbg !1912
  %cmp13 = icmp ult i32 %ctr.1, %len
  %or.cond = select i1 %cmp11.not, i1 %cmp13, i1 false, !dbg !1914
  br i1 %or.cond, label %if.then15, label %if.end23, !dbg !1914

if.then15:                                        ; preds = %if.end
  %mul16 = mul nuw nsw i32 %shr, 205, !dbg !1915
  %shr17 = lshr i32 %mul16, 10, !dbg !1917
    #dbg_value(i32 poison, !1901, !DIExpression(), !1888)
  %mul18.neg.neg = mul nuw nsw i32 %shr17, 5, !dbg !1918
  %reass.sub18 = sub nsw i32 %mul18.neg.neg, %shr, !dbg !1918
  %sub20 = add nsw i32 %reass.sub18, 2, !dbg !1918
  %inc21 = add nuw nsw i32 %ctr.1, 1, !dbg !1919
    #dbg_value(i32 %inc21, !1893, !DIExpression(), !1888)
  %arrayidx22 = getelementptr inbounds nuw i32, ptr %a, i32 %ctr.1, !dbg !1920
  store i32 %sub20, ptr %arrayidx22, align 4, !dbg !1921
  br label %if.end23, !dbg !1922

if.end23:                                         ; preds = %if.then15, %if.end
  %ctr.2 = phi i32 [ %inc21, %if.then15 ], [ %ctr.1, %if.end ], !dbg !1923
    #dbg_value(i32 %inc, !1892, !DIExpression(), !1888)
    #dbg_value(i32 %ctr.2, !1893, !DIExpression(), !1888)
  %cmp = icmp ult i32 %ctr.2, %len, !dbg !1924
  %cmp1 = icmp samesign ult i32 %pos.017, 135, !dbg !1925
  %1 = select i1 %cmp, i1 %cmp1, i1 false, !dbg !1925
  br i1 %1, label %while.body, label %while.end, !dbg !1894, !llvm.loop !1926

while.end:                                        ; preds = %if.end23
  ret i32 %ctr.2, !dbg !1928
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_uniform_gamma1(ptr nocapture noundef writeonly %a, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !1929 {
entry:
  %buf = alloca [680 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %a, !1930, !DIExpression(), !1931)
    #dbg_value(ptr %seed, !1932, !DIExpression(), !1931)
    #dbg_value(i16 %nonce, !1933, !DIExpression(), !1931)
    #dbg_declare(ptr %buf, !1934, !DIExpression(), !1938)
    #dbg_declare(ptr %state, !1939, !DIExpression(), !1940)
  call void @pqcrystals_dilithium5_ref_dilithium_shake256_stream_init(ptr noundef nonnull %state, ptr noundef %seed, i16 noundef zeroext %nonce) #10, !dbg !1941
    #dbg_value(ptr %buf, !1863, !DIExpression(), !1942)
    #dbg_value(i32 5, !1867, !DIExpression(), !1942)
    #dbg_value(ptr %state, !1868, !DIExpression(), !1942)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 5, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !1944
  call void @pqcrystals_dilithium5_ref_polyz_unpack(ptr noundef %a, ptr noundef nonnull %buf) #10, !dbg !1945
  ret void, !dbg !1946
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyz_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1947 {
entry:
    #dbg_value(ptr %r, !1950, !DIExpression(), !1951)
    #dbg_value(ptr %a, !1952, !DIExpression(), !1951)
    #dbg_value(i32 0, !1953, !DIExpression(), !1951)
  br label %for.body, !dbg !1954

for.body:                                         ; preds = %entry, %for.body
  %i.034 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.034, !1953, !DIExpression(), !1951)
  %mul = mul nuw nsw i32 %i.034, 5, !dbg !1956
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !1959
  %0 = load i8, ptr %arrayidx, align 1, !dbg !1959
  %conv = zext i8 %0 to i32, !dbg !1959
  %mul1 = shl nuw nsw i32 %i.034, 1, !dbg !1960
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul1, !dbg !1961
  store i32 %conv, ptr %arrayidx3, align 4, !dbg !1962
  %arrayidx6 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !1963
  %1 = load i8, ptr %arrayidx6, align 1, !dbg !1963
  %conv7 = zext i8 %1 to i32, !dbg !1964
  %shl = shl nuw nsw i32 %conv7, 8, !dbg !1965
  %or = or disjoint i32 %shl, %conv, !dbg !1966
  store i32 %or, ptr %arrayidx3, align 4, !dbg !1966
  %arrayidx13 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !1967
  %2 = load i8, ptr %arrayidx13, align 1, !dbg !1967
  %conv14 = zext i8 %2 to i32, !dbg !1968
  %shl15 = shl nuw nsw i32 %conv14, 16, !dbg !1969
  %shl15.masked = and i32 %shl15, 983040, !dbg !1970
  %and = or disjoint i32 %shl15.masked, %or, !dbg !1970
  store i32 %and, ptr %arrayidx3, align 4, !dbg !1970
  %3 = load i8, ptr %arrayidx13, align 1, !dbg !1971
  %4 = lshr i8 %3, 4, !dbg !1972
  %shr = zext nneg i8 %4 to i32, !dbg !1972
  %add28 = or disjoint i32 %mul1, 1, !dbg !1973
  %arrayidx29 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add28, !dbg !1974
  store i32 %shr, ptr %arrayidx29, align 4, !dbg !1975
  %arrayidx32 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 3, !dbg !1976
  %5 = load i8, ptr %arrayidx32, align 1, !dbg !1976
  %conv33 = zext i8 %5 to i32, !dbg !1977
  %shl34 = shl nuw nsw i32 %conv33, 4, !dbg !1978
  %or38 = or disjoint i32 %shl34, %shr, !dbg !1979
  store i32 %or38, ptr %arrayidx29, align 4, !dbg !1979
  %arrayidx41 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 4, !dbg !1980
  %6 = load i8, ptr %arrayidx41, align 1, !dbg !1980
  %conv42 = zext i8 %6 to i32, !dbg !1981
  %shl43 = shl nuw nsw i32 %conv42, 12, !dbg !1982
  %or47 = or disjoint i32 %shl43, %or38, !dbg !1983
  %sub = sub nsw i32 524288, %and, !dbg !1984
  store i32 %sub, ptr %arrayidx3, align 4, !dbg !1985
  %sub57 = sub nsw i32 524288, %or47, !dbg !1986
  store i32 %sub57, ptr %arrayidx29, align 4, !dbg !1987
  %inc = add nuw nsw i32 %i.034, 1, !dbg !1988
    #dbg_value(i32 %inc, !1953, !DIExpression(), !1951)
  %exitcond.not = icmp eq i32 %inc, 128, !dbg !1989
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !1954, !llvm.loop !1990

for.end:                                          ; preds = %for.body
  ret void, !dbg !1992
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_poly_challenge(ptr nocapture noundef %c, ptr nocapture noundef readonly %seed) local_unnamed_addr #2 !dbg !1993 {
entry:
  %buf = alloca [136 x i8], align 1
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %c, !1994, !DIExpression(), !1995)
    #dbg_value(ptr %seed, !1996, !DIExpression(), !1995)
    #dbg_declare(ptr %buf, !1997, !DIExpression(), !1998)
    #dbg_declare(ptr %state, !1999, !DIExpression(), !2000)
    #dbg_value(ptr %state, !391, !DIExpression(), !2001)
    #dbg_value(ptr %state, !398, !DIExpression(), !2003)
    #dbg_value(i32 0, !405, !DIExpression(), !2003)
    #dbg_value(i32 0, !405, !DIExpression(), !2003)
  store i64 0, ptr %state, align 8, !dbg !2005
    #dbg_value(i32 1, !405, !DIExpression(), !2003)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !2006
  store i64 0, ptr %arrayidx.1.i, align 8, !dbg !2005
    #dbg_value(i32 2, !405, !DIExpression(), !2003)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !2006
  store i64 0, ptr %arrayidx.2.i, align 8, !dbg !2005
    #dbg_value(i32 3, !405, !DIExpression(), !2003)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !2006
  store i64 0, ptr %arrayidx.3.i, align 8, !dbg !2005
    #dbg_value(i32 4, !405, !DIExpression(), !2003)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !2006
  store i64 0, ptr %arrayidx.4.i, align 8, !dbg !2005
    #dbg_value(i32 5, !405, !DIExpression(), !2003)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !2006
  store i64 0, ptr %arrayidx.5.i, align 8, !dbg !2005
    #dbg_value(i32 6, !405, !DIExpression(), !2003)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !2006
  store i64 0, ptr %arrayidx.6.i, align 8, !dbg !2005
    #dbg_value(i32 7, !405, !DIExpression(), !2003)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !2006
  store i64 0, ptr %arrayidx.7.i, align 8, !dbg !2005
    #dbg_value(i32 8, !405, !DIExpression(), !2003)
  %arrayidx.8.i = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !2006
  store i64 0, ptr %arrayidx.8.i, align 8, !dbg !2005
    #dbg_value(i32 9, !405, !DIExpression(), !2003)
  %arrayidx.9.i = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !2006
  store i64 0, ptr %arrayidx.9.i, align 8, !dbg !2005
    #dbg_value(i32 10, !405, !DIExpression(), !2003)
  %arrayidx.10.i = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !2006
  store i64 0, ptr %arrayidx.10.i, align 8, !dbg !2005
    #dbg_value(i32 11, !405, !DIExpression(), !2003)
  %arrayidx.11.i = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !2006
  store i64 0, ptr %arrayidx.11.i, align 8, !dbg !2005
    #dbg_value(i32 12, !405, !DIExpression(), !2003)
  %arrayidx.12.i = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !2006
  store i64 0, ptr %arrayidx.12.i, align 8, !dbg !2005
    #dbg_value(i32 13, !405, !DIExpression(), !2003)
  %arrayidx.13.i = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !2006
  store i64 0, ptr %arrayidx.13.i, align 8, !dbg !2005
    #dbg_value(i32 14, !405, !DIExpression(), !2003)
  %arrayidx.14.i = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !2006
  store i64 0, ptr %arrayidx.14.i, align 8, !dbg !2005
    #dbg_value(i32 15, !405, !DIExpression(), !2003)
  %arrayidx.15.i = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !2006
  store i64 0, ptr %arrayidx.15.i, align 8, !dbg !2005
    #dbg_value(i32 16, !405, !DIExpression(), !2003)
  %arrayidx.16.i = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !2006
  store i64 0, ptr %arrayidx.16.i, align 8, !dbg !2005
    #dbg_value(i32 17, !405, !DIExpression(), !2003)
  %arrayidx.17.i = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !2006
  store i64 0, ptr %arrayidx.17.i, align 8, !dbg !2005
    #dbg_value(i32 18, !405, !DIExpression(), !2003)
  %arrayidx.18.i = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !2006
  store i64 0, ptr %arrayidx.18.i, align 8, !dbg !2005
    #dbg_value(i32 19, !405, !DIExpression(), !2003)
  %arrayidx.19.i = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !2006
  store i64 0, ptr %arrayidx.19.i, align 8, !dbg !2005
    #dbg_value(i32 20, !405, !DIExpression(), !2003)
  %arrayidx.20.i = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !2006
  store i64 0, ptr %arrayidx.20.i, align 8, !dbg !2005
    #dbg_value(i32 21, !405, !DIExpression(), !2003)
  %arrayidx.21.i = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !2006
  store i64 0, ptr %arrayidx.21.i, align 8, !dbg !2005
    #dbg_value(i32 22, !405, !DIExpression(), !2003)
  %arrayidx.22.i = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !2006
  store i64 0, ptr %arrayidx.22.i, align 8, !dbg !2005
    #dbg_value(i32 23, !405, !DIExpression(), !2003)
  %arrayidx.23.i = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !2006
  store i64 0, ptr %arrayidx.23.i, align 8, !dbg !2005
    #dbg_value(i32 24, !405, !DIExpression(), !2003)
  %arrayidx.24.i = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !2006
  store i64 0, ptr %arrayidx.24.i, align 8, !dbg !2005
    #dbg_value(i32 25, !405, !DIExpression(), !2003)
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !2007
  store i64 0, ptr %arrayidx.i, align 8, !dbg !2008
    #dbg_value(ptr %state, !412, !DIExpression(), !2009)
    #dbg_value(ptr %seed, !418, !DIExpression(), !2009)
    #dbg_value(i32 64, !419, !DIExpression(), !2009)
  %call.i = call fastcc i32 @keccak_absorb(ptr noundef nonnull %state, i32 noundef 0, i32 noundef 136, ptr noundef readonly %seed, i32 noundef 64) #10, !dbg !2011
    #dbg_value(i32 %call.i, !421, !DIExpression(), !2009)
  %conv1.i = zext i32 %call.i to i64, !dbg !2012
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !2013
    #dbg_value(ptr %state, !434, !DIExpression(), !2014)
    #dbg_value(ptr %state, !438, !DIExpression(), !2016)
    #dbg_value(i32 %call.i, !444, !DIExpression(), !2016)
    #dbg_value(i32 136, !445, !DIExpression(), !2016)
    #dbg_value(i8 31, !446, !DIExpression(), !2016)
  %rem.i.i = shl i32 %call.i, 3, !dbg !2018
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !2018
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !2019
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !2019
  %div3.i.i = lshr i32 %call.i, 3, !dbg !2020
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !2021
  %0 = load i64, ptr %arrayidx.i.i, align 8, !dbg !2022
  %xor.i.i = xor i64 %shl.i.i, %0, !dbg !2022
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !2022
  %1 = load i64, ptr %arrayidx.16.i, align 8, !dbg !2023
  %xor3.i.i = xor i64 %1, -9223372036854775808, !dbg !2023
  store i64 %xor3.i.i, ptr %arrayidx.16.i, align 8, !dbg !2023
  store i64 136, ptr %arrayidx.i, align 8, !dbg !2024
    #dbg_value(ptr %buf, !1863, !DIExpression(), !2025)
    #dbg_value(i32 1, !1867, !DIExpression(), !2025)
    #dbg_value(ptr %state, !1868, !DIExpression(), !2025)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !2027
    #dbg_value(i64 0, !2028, !DIExpression(), !1995)
    #dbg_value(i32 0, !2029, !DIExpression(), !1995)
    #dbg_value(i64 0, !2028, !DIExpression(), !1995)
    #dbg_value(i32 0, !2029, !DIExpression(), !1995)
  %2 = load i8, ptr %buf, align 1, !dbg !2030
    #dbg_value(i64 %conv, !2028, !DIExpression(), !1995)
    #dbg_value(i32 1, !2029, !DIExpression(), !1995)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %buf, i32 1, !dbg !2030
  %3 = load i8, ptr %arrayidx.1, align 1, !dbg !2030
  %conv.1 = zext i8 %3 to i64, !dbg !2033
  %shl.1 = shl nuw nsw i64 %conv.1, 8, !dbg !2034
    #dbg_value(i64 %or.1, !2028, !DIExpression(), !1995)
    #dbg_value(i32 2, !2029, !DIExpression(), !1995)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %buf, i32 2, !dbg !2030
  %4 = load i8, ptr %arrayidx.2, align 1, !dbg !2030
  %conv.2 = zext i8 %4 to i64, !dbg !2033
  %shl.2 = shl nuw nsw i64 %conv.2, 16, !dbg !2034
    #dbg_value(i64 %or.2, !2028, !DIExpression(), !1995)
    #dbg_value(i32 3, !2029, !DIExpression(), !1995)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %buf, i32 3, !dbg !2030
  %5 = load i8, ptr %arrayidx.3, align 1, !dbg !2030
  %conv.3 = zext i8 %5 to i64, !dbg !2033
  %shl.3 = shl nuw nsw i64 %conv.3, 24, !dbg !2034
    #dbg_value(i64 %or.3, !2028, !DIExpression(), !1995)
    #dbg_value(i32 4, !2029, !DIExpression(), !1995)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %buf, i32 4, !dbg !2030
  %6 = load i8, ptr %arrayidx.4, align 1, !dbg !2030
  %conv.4 = zext i8 %6 to i64, !dbg !2033
  %shl.4 = shl nuw nsw i64 %conv.4, 32, !dbg !2034
    #dbg_value(i64 %or.4, !2028, !DIExpression(), !1995)
    #dbg_value(i32 5, !2029, !DIExpression(), !1995)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %buf, i32 5, !dbg !2030
  %7 = load i8, ptr %arrayidx.5, align 1, !dbg !2030
  %conv.5 = zext i8 %7 to i64, !dbg !2033
  %shl.5 = shl nuw nsw i64 %conv.5, 40, !dbg !2034
    #dbg_value(i64 %or.5, !2028, !DIExpression(), !1995)
    #dbg_value(i32 6, !2029, !DIExpression(), !1995)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %buf, i32 6, !dbg !2030
  %8 = load i8, ptr %arrayidx.6, align 1, !dbg !2030
  %conv.6 = zext i8 %8 to i64, !dbg !2033
  %shl.6 = shl nuw nsw i64 %conv.6, 48, !dbg !2034
    #dbg_value(i64 %or.6, !2028, !DIExpression(), !1995)
    #dbg_value(i32 7, !2029, !DIExpression(), !1995)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %buf, i32 7, !dbg !2030
  %9 = load i8, ptr %arrayidx.7, align 1, !dbg !2030
  %conv.7 = zext i8 %9 to i64, !dbg !2033
  %shl.7 = shl nuw i64 %conv.7, 56, !dbg !2034
    #dbg_value(i64 %or.7, !2028, !DIExpression(), !1995)
    #dbg_value(i32 8, !2029, !DIExpression(), !1995)
    #dbg_value(i32 0, !2029, !DIExpression(), !1995)
  br label %for.body4, !dbg !2035

for.body4:                                        ; preds = %entry, %for.body4
  %i.124 = phi i32 [ 0, %entry ], [ %inc7, %for.body4 ]
    #dbg_value(i32 %i.124, !2029, !DIExpression(), !1995)
  %arrayidx5 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.124, !dbg !2037
  store i32 0, ptr %arrayidx5, align 4, !dbg !2039
  %inc7 = add nuw nsw i32 %i.124, 1, !dbg !2040
    #dbg_value(i32 %inc7, !2029, !DIExpression(), !1995)
  %exitcond.not = icmp eq i32 %inc7, 256, !dbg !2041
  br i1 %exitcond.not, label %do.body.preheader.preheader, label %for.body4, !dbg !2035, !llvm.loop !2042

do.body.preheader.preheader:                      ; preds = %for.body4
  %conv = zext i8 %2 to i64, !dbg !2033
  %or.1 = or disjoint i64 %shl.1, %conv, !dbg !2044
  %or.2 = or disjoint i64 %shl.2, %or.1, !dbg !2044
  %or.3 = or disjoint i64 %shl.3, %or.2, !dbg !2044
  %or.4 = or disjoint i64 %shl.4, %or.3, !dbg !2044
  %or.5 = or i64 %shl.5, %or.4, !dbg !2044
  %or.6 = or i64 %shl.6, %or.5, !dbg !2044
  %or.7 = or i64 %shl.7, %or.6, !dbg !2044
  br label %do.body.preheader, !dbg !2045

do.body.preheader:                                ; preds = %do.body.preheader.preheader, %do.end
  %signs.127 = phi i64 [ %shr, %do.end ], [ %or.7, %do.body.preheader.preheader ]
  %pos.026 = phi i32 [ %inc16, %do.end ], [ 8, %do.body.preheader.preheader ]
  %i.225 = phi i32 [ %inc27, %do.end ], [ 196, %do.body.preheader.preheader ]
    #dbg_value(i64 %signs.127, !2028, !DIExpression(), !1995)
    #dbg_value(i32 %pos.026, !2047, !DIExpression(), !1995)
    #dbg_value(i32 %i.225, !2029, !DIExpression(), !1995)
  br label %do.body, !dbg !2048

do.body:                                          ; preds = %do.body.preheader, %if.end
  %pos.1 = phi i32 [ %inc16, %if.end ], [ %pos.026, %do.body.preheader ], !dbg !1995
    #dbg_value(i32 %pos.1, !2047, !DIExpression(), !1995)
  %cmp13 = icmp ugt i32 %pos.1, 135, !dbg !2051
  br i1 %cmp13, label %if.then, label %if.end, !dbg !2051

if.then:                                          ; preds = %do.body
    #dbg_value(ptr %buf, !1863, !DIExpression(), !2054)
    #dbg_value(i32 1, !1867, !DIExpression(), !2054)
    #dbg_value(ptr %state, !1868, !DIExpression(), !2054)
  call fastcc void @keccak_squeezeblocks(ptr noundef nonnull %buf, i32 noundef 1, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !2057
    #dbg_value(i32 0, !2047, !DIExpression(), !1995)
  br label %if.end, !dbg !2058

if.end:                                           ; preds = %if.then, %do.body
  %pos.2 = phi i32 [ 0, %if.then ], [ %pos.1, %do.body ], !dbg !1995
    #dbg_value(i32 %pos.2, !2047, !DIExpression(), !1995)
  %inc16 = add nuw nsw i32 %pos.2, 1, !dbg !2059
    #dbg_value(i32 %inc16, !2047, !DIExpression(), !1995)
  %arrayidx17 = getelementptr inbounds nuw [136 x i8], ptr %buf, i32 0, i32 %pos.2, !dbg !2060
  %10 = load i8, ptr %arrayidx17, align 1, !dbg !2060
  %conv18 = zext i8 %10 to i32, !dbg !2060
    #dbg_value(i32 %conv18, !2061, !DIExpression(), !1995)
  %cmp19 = icmp samesign ult i32 %i.225, %conv18, !dbg !2062
  br i1 %cmp19, label %do.body, label %do.end, !dbg !2063, !llvm.loop !2064

do.end:                                           ; preds = %if.end
  %arrayidx21 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %conv18, !dbg !2066
  %11 = load i32, ptr %arrayidx21, align 4, !dbg !2066
  %arrayidx22 = getelementptr inbounds nuw [256 x i32], ptr %c, i32 0, i32 %i.225, !dbg !2067
  store i32 %11, ptr %arrayidx22, align 4, !dbg !2068
  %signs.1.tr = trunc i64 %signs.127 to i32, !dbg !2069
  %12 = shl i32 %signs.1.tr, 1, !dbg !2069
  %13 = and i32 %12, 2, !dbg !2069
  %conv24 = sub nsw i32 1, %13, !dbg !2069
  store i32 %conv24, ptr %arrayidx21, align 4, !dbg !2070
  %shr = lshr i64 %signs.127, 1, !dbg !2071
    #dbg_value(i64 %shr, !2028, !DIExpression(), !1995)
  %inc27 = add nuw nsw i32 %i.225, 1, !dbg !2072
    #dbg_value(i32 %inc16, !2047, !DIExpression(), !1995)
    #dbg_value(i32 %inc27, !2029, !DIExpression(), !1995)
  %exitcond28.not = icmp eq i32 %inc27, 256, !dbg !2073
  br i1 %exitcond28.not, label %for.end28, label %do.body.preheader, !dbg !2045, !llvm.loop !2074

for.end28:                                        ; preds = %do.end
  ret void, !dbg !2076
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyeta_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2077 {
entry:
    #dbg_value(ptr %r, !2078, !DIExpression(), !2079)
    #dbg_value(ptr %a, !2080, !DIExpression(), !2079)
    #dbg_value(i32 0, !2081, !DIExpression(), !2079)
  br label %for.body, !dbg !2082

for.body:                                         ; preds = %entry, %for.body
  %i.024 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.024, !2081, !DIExpression(), !2079)
  %mul = shl nuw nsw i32 %i.024, 3, !dbg !2084
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2087
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2087
  %conv = sub i32 2, %0, !dbg !2088
    #dbg_value(!DIArgList(i8 2, i32 %0), !2089, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !2079)
  %add3 = or disjoint i32 %mul, 1, !dbg !2091
  %arrayidx4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add3, !dbg !2092
  %1 = load i32, ptr %arrayidx4, align 4, !dbg !2092
    #dbg_value(!DIArgList(i8 2, i32 %1), !2089, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !2079)
  %add9 = or disjoint i32 %mul, 2, !dbg !2093
  %arrayidx10 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add9, !dbg !2094
  %2 = load i32, ptr %arrayidx10, align 4, !dbg !2094
  %conv12 = sub i32 2, %2, !dbg !2095
    #dbg_value(!DIArgList(i8 2, i32 %2), !2089, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 16, 8), !2079)
  %add15 = or disjoint i32 %mul, 3, !dbg !2096
  %arrayidx16 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add15, !dbg !2097
  %3 = load i32, ptr %arrayidx16, align 4, !dbg !2097
    #dbg_value(!DIArgList(i8 2, i32 %3), !2089, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 24, 8), !2079)
  %add21 = or disjoint i32 %mul, 4, !dbg !2098
  %arrayidx22 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add21, !dbg !2099
  %4 = load i32, ptr %arrayidx22, align 4, !dbg !2099
    #dbg_value(!DIArgList(i8 2, i32 %4), !2089, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 32, 8), !2079)
  %add27 = or disjoint i32 %mul, 5, !dbg !2100
  %arrayidx28 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add27, !dbg !2101
  %5 = load i32, ptr %arrayidx28, align 4, !dbg !2101
  %conv30 = sub i32 2, %5, !dbg !2102
    #dbg_value(!DIArgList(i8 2, i32 %5), !2089, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 40, 8), !2079)
  %add33 = or disjoint i32 %mul, 6, !dbg !2103
  %arrayidx34 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add33, !dbg !2104
  %6 = load i32, ptr %arrayidx34, align 4, !dbg !2104
    #dbg_value(!DIArgList(i8 2, i32 %6), !2089, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 48, 8), !2079)
  %add39 = or disjoint i32 %mul, 7, !dbg !2105
  %arrayidx40 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add39, !dbg !2106
  %7 = load i32, ptr %arrayidx40, align 4, !dbg !2106
    #dbg_value(!DIArgList(i8 2, i32 %7), !2089, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value, DW_OP_LLVM_fragment, 56, 8), !2079)
  %8 = shl i32 %1, 3, !dbg !2107
  %conv47 = sub i32 16, %8, !dbg !2107
  %or = or i32 %conv47, %conv, !dbg !2108
  %conv49 = and i32 %conv12, 255, !dbg !2109
  %shl50 = shl nuw nsw i32 %conv49, 6, !dbg !2110
  %or51 = or i32 %or, %shl50, !dbg !2111
  %conv52 = trunc i32 %or51 to i8, !dbg !2112
  %mul53 = mul nuw nsw i32 %i.024, 3, !dbg !2113
  %arrayidx55 = getelementptr inbounds nuw i8, ptr %r, i32 %mul53, !dbg !2114
  store i8 %conv52, ptr %arrayidx55, align 1, !dbg !2115
  %shr58 = lshr i32 %conv49, 2, !dbg !2116
  %9 = shl i32 %3, 1, !dbg !2117
  %conv60 = sub i32 4, %9, !dbg !2117
  %shl61 = and i32 %conv60, 254, !dbg !2117
  %or62 = or i32 %shl61, %shr58, !dbg !2118
  %10 = shl i32 %4, 4, !dbg !2119
  %conv64 = sub i32 32, %10, !dbg !2119
  %or66 = or i32 %or62, %conv64, !dbg !2120
  %conv68 = and i32 %conv30, 255, !dbg !2121
  %shl69 = shl nuw nsw i32 %conv68, 7, !dbg !2122
  %or70 = or i32 %or66, %shl69, !dbg !2123
  %conv71 = trunc i32 %or70 to i8, !dbg !2124
  %arrayidx74 = getelementptr inbounds nuw i8, ptr %arrayidx55, i32 1, !dbg !2125
  store i8 %conv71, ptr %arrayidx74, align 1, !dbg !2126
  %shr77 = lshr i32 %conv68, 1, !dbg !2127
  %11 = shl i32 %6, 2, !dbg !2128
  %conv79 = sub i32 8, %11, !dbg !2128
  %or81 = or i32 %shr77, %conv79, !dbg !2129
  %12 = shl i32 %7, 5, !dbg !2130
  %conv83 = sub i32 64, %12, !dbg !2130
  %or85 = or i32 %or81, %conv83, !dbg !2131
  %conv86 = trunc i32 %or85 to i8, !dbg !2132
  %arrayidx89 = getelementptr inbounds nuw i8, ptr %arrayidx55, i32 2, !dbg !2133
  store i8 %conv86, ptr %arrayidx89, align 1, !dbg !2134
  %inc = add nuw nsw i32 %i.024, 1, !dbg !2135
    #dbg_value(i32 %inc, !2081, !DIExpression(), !2079)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !2136
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2082, !llvm.loop !2137

for.end:                                          ; preds = %for.body
  ret void, !dbg !2139
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2140 {
entry:
    #dbg_value(ptr %r, !2141, !DIExpression(), !2142)
    #dbg_value(ptr %a, !2143, !DIExpression(), !2142)
    #dbg_value(i32 0, !2144, !DIExpression(), !2142)
  br label %for.body, !dbg !2145

for.body:                                         ; preds = %entry, %for.body
  %i.068 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.068, !2144, !DIExpression(), !2142)
  %mul = mul nuw nsw i32 %i.068, 3, !dbg !2147
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !2150
  %0 = load i8, ptr %arrayidx, align 1, !dbg !2150
  %1 = and i8 %0, 7, !dbg !2151
  %and = zext nneg i8 %1 to i32, !dbg !2151
  %mul1 = shl nuw nsw i32 %i.068, 3, !dbg !2152
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul1, !dbg !2153
  store i32 %and, ptr %arrayidx3, align 4, !dbg !2154
  %2 = load i8, ptr %arrayidx, align 1, !dbg !2155
  %3 = lshr i8 %2, 3, !dbg !2156
  %4 = and i8 %3, 7, !dbg !2157
  %and9 = zext nneg i8 %4 to i32, !dbg !2157
  %add11 = or disjoint i32 %mul1, 1, !dbg !2158
  %arrayidx12 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add11, !dbg !2159
  store i32 %and9, ptr %arrayidx12, align 4, !dbg !2160
  %5 = load i8, ptr %arrayidx, align 1, !dbg !2161
  %6 = lshr i8 %5, 6, !dbg !2162
  %shr17 = zext nneg i8 %6 to i32, !dbg !2162
  %arrayidx20 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !2163
  %7 = load i8, ptr %arrayidx20, align 1, !dbg !2163
  %conv21 = zext i8 %7 to i32, !dbg !2163
  %shl = shl nuw nsw i32 %conv21, 2, !dbg !2164
  %shl.masked = and i32 %shl, 4, !dbg !2165
  %and22 = or disjoint i32 %shl.masked, %shr17, !dbg !2165
  %add24 = or disjoint i32 %mul1, 2, !dbg !2166
  %arrayidx25 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add24, !dbg !2167
  store i32 %and22, ptr %arrayidx25, align 4, !dbg !2168
  %8 = load i8, ptr %arrayidx20, align 1, !dbg !2169
  %9 = lshr i8 %8, 1, !dbg !2170
  %10 = and i8 %9, 7, !dbg !2171
  %and31 = zext nneg i8 %10 to i32, !dbg !2171
  %add33 = or disjoint i32 %mul1, 3, !dbg !2172
  %arrayidx34 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add33, !dbg !2173
  store i32 %and31, ptr %arrayidx34, align 4, !dbg !2174
  %11 = load i8, ptr %arrayidx20, align 1, !dbg !2175
  %12 = lshr i8 %11, 4, !dbg !2176
  %13 = and i8 %12, 7, !dbg !2177
  %and40 = zext nneg i8 %13 to i32, !dbg !2177
  %add42 = or disjoint i32 %mul1, 4, !dbg !2178
  %arrayidx43 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add42, !dbg !2179
  store i32 %and40, ptr %arrayidx43, align 4, !dbg !2180
  %14 = load i8, ptr %arrayidx20, align 1, !dbg !2181
  %15 = lshr i8 %14, 7, !dbg !2182
  %shr48 = zext nneg i8 %15 to i32, !dbg !2182
  %arrayidx51 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !2183
  %16 = load i8, ptr %arrayidx51, align 1, !dbg !2183
  %conv52 = zext i8 %16 to i32, !dbg !2183
  %shl53 = shl nuw nsw i32 %conv52, 1, !dbg !2184
  %shl53.masked = and i32 %shl53, 6, !dbg !2185
  %and55 = or disjoint i32 %shl53.masked, %shr48, !dbg !2185
  %add57 = or disjoint i32 %mul1, 5, !dbg !2186
  %arrayidx58 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add57, !dbg !2187
  store i32 %and55, ptr %arrayidx58, align 4, !dbg !2188
  %17 = load i8, ptr %arrayidx51, align 1, !dbg !2189
  %18 = lshr i8 %17, 2, !dbg !2190
  %19 = and i8 %18, 7, !dbg !2191
  %and64 = zext nneg i8 %19 to i32, !dbg !2191
  %add66 = or disjoint i32 %mul1, 6, !dbg !2192
  %arrayidx67 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add66, !dbg !2193
  store i32 %and64, ptr %arrayidx67, align 4, !dbg !2194
  %20 = load i8, ptr %arrayidx51, align 1, !dbg !2195
  %21 = lshr i8 %20, 5, !dbg !2196
  %shr72 = zext nneg i8 %21 to i32, !dbg !2196
  %add75 = or disjoint i32 %mul1, 7, !dbg !2197
  %arrayidx76 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add75, !dbg !2198
  %sub = sub nsw i32 2, %and, !dbg !2199
  store i32 %sub, ptr %arrayidx3, align 4, !dbg !2200
  %sub86 = sub nsw i32 2, %and9, !dbg !2201
  store i32 %sub86, ptr %arrayidx12, align 4, !dbg !2202
  %sub93 = sub nsw i32 2, %and22, !dbg !2203
  store i32 %sub93, ptr %arrayidx25, align 4, !dbg !2204
  %sub100 = sub nsw i32 2, %and31, !dbg !2205
  store i32 %sub100, ptr %arrayidx34, align 4, !dbg !2206
  %sub107 = sub nsw i32 2, %and40, !dbg !2207
  store i32 %sub107, ptr %arrayidx43, align 4, !dbg !2208
  %sub114 = sub nsw i32 2, %and55, !dbg !2209
  store i32 %sub114, ptr %arrayidx58, align 4, !dbg !2210
  %sub121 = sub nsw i32 2, %and64, !dbg !2211
  store i32 %sub121, ptr %arrayidx67, align 4, !dbg !2212
  %sub128 = sub nsw i32 2, %shr72, !dbg !2213
  store i32 %sub128, ptr %arrayidx76, align 4, !dbg !2214
  %inc = add nuw nsw i32 %i.068, 1, !dbg !2215
    #dbg_value(i32 %inc, !2144, !DIExpression(), !2142)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !2216
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2145, !llvm.loop !2217

for.end:                                          ; preds = %for.body
  ret void, !dbg !2219
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyt1_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2220 {
entry:
    #dbg_value(ptr %r, !2221, !DIExpression(), !2222)
    #dbg_value(ptr %a, !2223, !DIExpression(), !2222)
    #dbg_value(i32 0, !2224, !DIExpression(), !2222)
  br label %for.body, !dbg !2225

for.body:                                         ; preds = %entry, %for.body
  %i.026 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.026, !2224, !DIExpression(), !2222)
  %mul = shl nuw nsw i32 %i.026, 2, !dbg !2227
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2230
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2230
  %conv = trunc i32 %0 to i8, !dbg !2231
  %mul1 = mul nuw nsw i32 %i.026, 5, !dbg !2232
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %r, i32 %mul1, !dbg !2233
  store i8 %conv, ptr %arrayidx3, align 1, !dbg !2234
  %1 = load i32, ptr %arrayidx, align 4, !dbg !2235
  %shr7 = lshr i32 %1, 8, !dbg !2236
  %add9 = or disjoint i32 %mul, 1, !dbg !2237
  %arrayidx10 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add9, !dbg !2238
  %2 = load i32, ptr %arrayidx10, align 4, !dbg !2238
  %shl = shl i32 %2, 2, !dbg !2239
  %or = or i32 %shl, %shr7, !dbg !2240
  %conv11 = trunc i32 %or to i8, !dbg !2241
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 1, !dbg !2242
  store i8 %conv11, ptr %arrayidx14, align 1, !dbg !2243
  %3 = load i32, ptr %arrayidx10, align 4, !dbg !2244
  %shr18 = lshr i32 %3, 6, !dbg !2245
  %add20 = or disjoint i32 %mul, 2, !dbg !2246
  %arrayidx21 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add20, !dbg !2247
  %4 = load i32, ptr %arrayidx21, align 4, !dbg !2247
  %shl22 = shl i32 %4, 4, !dbg !2248
  %or23 = or i32 %shl22, %shr18, !dbg !2249
  %conv24 = trunc i32 %or23 to i8, !dbg !2250
  %arrayidx27 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 2, !dbg !2251
  store i8 %conv24, ptr %arrayidx27, align 1, !dbg !2252
  %5 = load i32, ptr %arrayidx21, align 4, !dbg !2253
  %shr31 = lshr i32 %5, 4, !dbg !2254
  %add33 = or disjoint i32 %mul, 3, !dbg !2255
  %arrayidx34 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add33, !dbg !2256
  %6 = load i32, ptr %arrayidx34, align 4, !dbg !2256
  %shl35 = shl i32 %6, 6, !dbg !2257
  %or36 = or i32 %shl35, %shr31, !dbg !2258
  %conv37 = trunc i32 %or36 to i8, !dbg !2259
  %arrayidx40 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 3, !dbg !2260
  store i8 %conv37, ptr %arrayidx40, align 1, !dbg !2261
  %7 = load i32, ptr %arrayidx34, align 4, !dbg !2262
  %shr44 = lshr i32 %7, 2, !dbg !2263
  %conv45 = trunc i32 %shr44 to i8, !dbg !2264
  %arrayidx48 = getelementptr inbounds nuw i8, ptr %arrayidx3, i32 4, !dbg !2265
  store i8 %conv45, ptr %arrayidx48, align 1, !dbg !2266
  %inc = add nuw nsw i32 %i.026, 1, !dbg !2267
    #dbg_value(i32 %inc, !2224, !DIExpression(), !2222)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !2268
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2225, !llvm.loop !2269

for.end:                                          ; preds = %for.body
  ret void, !dbg !2271
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyt1_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2272 {
entry:
    #dbg_value(ptr %r, !2273, !DIExpression(), !2274)
    #dbg_value(ptr %a, !2275, !DIExpression(), !2274)
    #dbg_value(i32 0, !2276, !DIExpression(), !2274)
  br label %for.body, !dbg !2277

for.body:                                         ; preds = %entry, %for.body
  %i.024 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.024, !2276, !DIExpression(), !2274)
  %mul = mul nuw nsw i32 %i.024, 5, !dbg !2279
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !2282
  %0 = load i8, ptr %arrayidx, align 1, !dbg !2282
  %conv = zext i8 %0 to i32, !dbg !2282
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !2283
  %1 = load i8, ptr %arrayidx3, align 1, !dbg !2283
  %conv4 = zext i8 %1 to i32, !dbg !2284
  %shl = shl nuw nsw i32 %conv4, 8, !dbg !2285
  %shl.masked = and i32 %shl, 768, !dbg !2286
  %and = or disjoint i32 %shl.masked, %conv, !dbg !2286
  %mul5 = shl nuw nsw i32 %i.024, 2, !dbg !2287
  %arrayidx7 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul5, !dbg !2288
  store i32 %and, ptr %arrayidx7, align 4, !dbg !2289
  %2 = load i8, ptr %arrayidx3, align 1, !dbg !2290
  %3 = lshr i8 %2, 2, !dbg !2291
  %shr12 = zext nneg i8 %3 to i32, !dbg !2291
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !2292
  %4 = load i8, ptr %arrayidx15, align 1, !dbg !2292
  %conv16 = zext i8 %4 to i32, !dbg !2293
  %shl17 = shl nuw nsw i32 %conv16, 6, !dbg !2294
  %shl17.masked = and i32 %shl17, 960, !dbg !2295
  %and19 = or disjoint i32 %shl17.masked, %shr12, !dbg !2295
  %add21 = or disjoint i32 %mul5, 1, !dbg !2296
  %arrayidx22 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add21, !dbg !2297
  store i32 %and19, ptr %arrayidx22, align 4, !dbg !2298
  %5 = load i8, ptr %arrayidx15, align 1, !dbg !2299
  %6 = lshr i8 %5, 4, !dbg !2300
  %shr27 = zext nneg i8 %6 to i32, !dbg !2300
  %arrayidx30 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 3, !dbg !2301
  %7 = load i8, ptr %arrayidx30, align 1, !dbg !2301
  %conv31 = zext i8 %7 to i32, !dbg !2302
  %shl32 = shl nuw nsw i32 %conv31, 4, !dbg !2303
  %shl32.masked = and i32 %shl32, 1008, !dbg !2304
  %and34 = or disjoint i32 %shl32.masked, %shr27, !dbg !2304
  %add36 = or disjoint i32 %mul5, 2, !dbg !2305
  %arrayidx37 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add36, !dbg !2306
  store i32 %and34, ptr %arrayidx37, align 4, !dbg !2307
  %8 = load i8, ptr %arrayidx30, align 1, !dbg !2308
  %9 = lshr i8 %8, 6, !dbg !2309
  %shr42 = zext nneg i8 %9 to i32, !dbg !2309
  %arrayidx45 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 4, !dbg !2310
  %10 = load i8, ptr %arrayidx45, align 1, !dbg !2310
  %conv46 = zext i8 %10 to i32, !dbg !2311
  %shl47 = shl nuw nsw i32 %conv46, 2, !dbg !2312
  %or48 = or disjoint i32 %shl47, %shr42, !dbg !2313
  %add51 = or disjoint i32 %mul5, 3, !dbg !2314
  %arrayidx52 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add51, !dbg !2315
  store i32 %or48, ptr %arrayidx52, align 4, !dbg !2316
  %inc = add nuw nsw i32 %i.024, 1, !dbg !2317
    #dbg_value(i32 %inc, !2276, !DIExpression(), !2274)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !2318
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2277, !llvm.loop !2319

for.end:                                          ; preds = %for.body
  ret void, !dbg !2321
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyt0_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2322 {
entry:
    #dbg_value(ptr %r, !2323, !DIExpression(), !2324)
    #dbg_value(ptr %a, !2325, !DIExpression(), !2324)
    #dbg_value(i32 0, !2326, !DIExpression(), !2324)
  br label %for.body, !dbg !2327

for.body:                                         ; preds = %entry, %for.body
  %i.068 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.068, !2326, !DIExpression(), !2324)
  %mul = shl nuw nsw i32 %i.068, 3, !dbg !2329
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2332
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2332
  %sub = sub nsw i32 4096, %0, !dbg !2333
    #dbg_value(i32 %sub, !2334, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2324)
  %add3 = or disjoint i32 %mul, 1, !dbg !2336
  %arrayidx4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add3, !dbg !2337
  %1 = load i32, ptr %arrayidx4, align 4, !dbg !2337
  %sub5 = sub nsw i32 4096, %1, !dbg !2338
    #dbg_value(i32 %sub5, !2334, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2324)
  %add8 = or disjoint i32 %mul, 2, !dbg !2339
  %arrayidx9 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add8, !dbg !2340
  %2 = load i32, ptr %arrayidx9, align 4, !dbg !2340
  %sub10 = sub nsw i32 4096, %2, !dbg !2341
    #dbg_value(i32 %sub10, !2334, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2324)
  %add13 = or disjoint i32 %mul, 3, !dbg !2342
  %arrayidx14 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add13, !dbg !2343
  %3 = load i32, ptr %arrayidx14, align 4, !dbg !2343
  %sub15 = sub nsw i32 4096, %3, !dbg !2344
    #dbg_value(i32 %sub15, !2334, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2324)
  %add18 = or disjoint i32 %mul, 4, !dbg !2345
  %arrayidx19 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add18, !dbg !2346
  %4 = load i32, ptr %arrayidx19, align 4, !dbg !2346
  %sub20 = sub nsw i32 4096, %4, !dbg !2347
    #dbg_value(i32 %sub20, !2334, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2324)
  %add23 = or disjoint i32 %mul, 5, !dbg !2348
  %arrayidx24 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add23, !dbg !2349
  %5 = load i32, ptr %arrayidx24, align 4, !dbg !2349
  %sub25 = sub nsw i32 4096, %5, !dbg !2350
    #dbg_value(i32 %sub25, !2334, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2324)
  %add28 = or disjoint i32 %mul, 6, !dbg !2351
  %arrayidx29 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add28, !dbg !2352
  %6 = load i32, ptr %arrayidx29, align 4, !dbg !2352
  %sub30 = sub nsw i32 4096, %6, !dbg !2353
    #dbg_value(i32 %sub30, !2334, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2324)
  %add33 = or disjoint i32 %mul, 7, !dbg !2354
  %arrayidx34 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add33, !dbg !2355
  %7 = load i32, ptr %arrayidx34, align 4, !dbg !2355
  %sub35 = sub nsw i32 4096, %7, !dbg !2356
    #dbg_value(i32 %sub35, !2334, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2324)
  %conv = trunc i32 %sub to i8, !dbg !2357
  %mul38 = mul nuw nsw i32 %i.068, 13, !dbg !2358
  %arrayidx40 = getelementptr inbounds nuw i8, ptr %r, i32 %mul38, !dbg !2359
  store i8 %conv, ptr %arrayidx40, align 1, !dbg !2360
  %shr = lshr i32 %sub, 8, !dbg !2361
  %arrayidx45 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 1, !dbg !2362
  %shl = shl i32 %sub5, 5, !dbg !2363
  %or = or i32 %shl, %shr, !dbg !2364
  %conv51 = trunc i32 %or to i8, !dbg !2364
  store i8 %conv51, ptr %arrayidx45, align 1, !dbg !2364
  %shr53 = lshr i32 %sub5, 3, !dbg !2365
  %conv54 = trunc i32 %shr53 to i8, !dbg !2366
  %arrayidx57 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 2, !dbg !2367
  store i8 %conv54, ptr %arrayidx57, align 1, !dbg !2368
  %shr59 = lshr i32 %sub5, 11, !dbg !2369
  %arrayidx63 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 3, !dbg !2370
  %shl65 = shl i32 %sub10, 2, !dbg !2371
  %or70 = or i32 %shl65, %shr59, !dbg !2372
  %conv71 = trunc i32 %or70 to i8, !dbg !2372
  store i8 %conv71, ptr %arrayidx63, align 1, !dbg !2372
  %shr73 = lshr i32 %sub10, 6, !dbg !2373
  %arrayidx77 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 4, !dbg !2374
  %shl79 = shl i32 %sub15, 7, !dbg !2375
  %or84 = or i32 %shl79, %shr73, !dbg !2376
  %conv85 = trunc i32 %or84 to i8, !dbg !2376
  store i8 %conv85, ptr %arrayidx77, align 1, !dbg !2376
  %shr87 = lshr i32 %sub15, 1, !dbg !2377
  %conv88 = trunc i32 %shr87 to i8, !dbg !2378
  %arrayidx91 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 5, !dbg !2379
  store i8 %conv88, ptr %arrayidx91, align 1, !dbg !2380
  %shr93 = lshr i32 %sub15, 9, !dbg !2381
  %arrayidx97 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 6, !dbg !2382
  %shl99 = shl i32 %sub20, 4, !dbg !2383
  %or104 = or i32 %shl99, %shr93, !dbg !2384
  %conv105 = trunc i32 %or104 to i8, !dbg !2384
  store i8 %conv105, ptr %arrayidx97, align 1, !dbg !2384
  %shr107 = lshr i32 %sub20, 4, !dbg !2385
  %conv108 = trunc i32 %shr107 to i8, !dbg !2386
  %arrayidx111 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 7, !dbg !2387
  store i8 %conv108, ptr %arrayidx111, align 1, !dbg !2388
  %shr113 = lshr i32 %sub20, 12, !dbg !2389
  %arrayidx117 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 8, !dbg !2390
  %shl119 = shl i32 %sub25, 1, !dbg !2391
  %or124 = or i32 %shl119, %shr113, !dbg !2392
  %conv125 = trunc i32 %or124 to i8, !dbg !2392
  store i8 %conv125, ptr %arrayidx117, align 1, !dbg !2392
  %shr127 = lshr i32 %sub25, 7, !dbg !2393
  %arrayidx131 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 9, !dbg !2394
  %shl133 = shl i32 %sub30, 6, !dbg !2395
  %or138 = or i32 %shl133, %shr127, !dbg !2396
  %conv139 = trunc i32 %or138 to i8, !dbg !2396
  store i8 %conv139, ptr %arrayidx131, align 1, !dbg !2396
  %shr141 = lshr i32 %sub30, 2, !dbg !2397
  %conv142 = trunc i32 %shr141 to i8, !dbg !2398
  %arrayidx145 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 10, !dbg !2399
  store i8 %conv142, ptr %arrayidx145, align 1, !dbg !2400
  %shr147 = lshr i32 %sub30, 10, !dbg !2401
  %arrayidx151 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 11, !dbg !2402
  %shl153 = shl i32 %sub35, 3, !dbg !2403
  %or158 = or i32 %shl153, %shr147, !dbg !2404
  %conv159 = trunc i32 %or158 to i8, !dbg !2404
  store i8 %conv159, ptr %arrayidx151, align 1, !dbg !2404
  %shr161 = lshr i32 %sub35, 5, !dbg !2405
  %conv162 = trunc i32 %shr161 to i8, !dbg !2406
  %arrayidx165 = getelementptr inbounds nuw i8, ptr %arrayidx40, i32 12, !dbg !2407
  store i8 %conv162, ptr %arrayidx165, align 1, !dbg !2408
  %inc = add nuw nsw i32 %i.068, 1, !dbg !2409
    #dbg_value(i32 %inc, !2326, !DIExpression(), !2324)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !2410
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2327, !llvm.loop !2411

for.end:                                          ; preds = %for.body
  ret void, !dbg !2413
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyt0_unpack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2414 {
entry:
    #dbg_value(ptr %r, !2415, !DIExpression(), !2416)
    #dbg_value(ptr %a, !2417, !DIExpression(), !2416)
    #dbg_value(i32 0, !2418, !DIExpression(), !2416)
  br label %for.body, !dbg !2419

for.body:                                         ; preds = %entry, %for.body
  %i.0128 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.0128, !2418, !DIExpression(), !2416)
  %mul = mul nuw nsw i32 %i.0128, 13, !dbg !2421
  %arrayidx = getelementptr inbounds nuw i8, ptr %a, i32 %mul, !dbg !2424
  %0 = load i8, ptr %arrayidx, align 1, !dbg !2424
  %conv = zext i8 %0 to i32, !dbg !2424
  %mul1 = shl nuw nsw i32 %i.0128, 3, !dbg !2425
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %mul1, !dbg !2426
  store i32 %conv, ptr %arrayidx3, align 4, !dbg !2427
  %arrayidx6 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 1, !dbg !2428
  %1 = load i8, ptr %arrayidx6, align 1, !dbg !2428
  %conv7 = zext i8 %1 to i32, !dbg !2429
  %shl = shl nuw nsw i32 %conv7, 8, !dbg !2430
  %shl.masked = and i32 %shl, 7936, !dbg !2431
  %and = or disjoint i32 %shl.masked, %conv, !dbg !2431
  store i32 %and, ptr %arrayidx3, align 4, !dbg !2431
  %2 = load i8, ptr %arrayidx6, align 1, !dbg !2432
  %3 = lshr i8 %2, 5, !dbg !2433
  %shr = zext nneg i8 %3 to i32, !dbg !2433
  %add19 = or disjoint i32 %mul1, 1, !dbg !2434
  %arrayidx20 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add19, !dbg !2435
  store i32 %shr, ptr %arrayidx20, align 4, !dbg !2436
  %arrayidx23 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 2, !dbg !2437
  %4 = load i8, ptr %arrayidx23, align 1, !dbg !2437
  %conv24 = zext i8 %4 to i32, !dbg !2438
  %shl25 = shl nuw nsw i32 %conv24, 3, !dbg !2439
  %or29 = or disjoint i32 %shl25, %shr, !dbg !2440
  store i32 %or29, ptr %arrayidx20, align 4, !dbg !2440
  %arrayidx32 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 3, !dbg !2441
  %5 = load i8, ptr %arrayidx32, align 1, !dbg !2441
  %conv33 = zext i8 %5 to i32, !dbg !2442
  %shl34 = shl nuw nsw i32 %conv33, 11, !dbg !2443
  %shl34.masked = and i32 %shl34, 6144, !dbg !2444
  %and42 = or disjoint i32 %shl34.masked, %or29, !dbg !2444
  store i32 %and42, ptr %arrayidx20, align 4, !dbg !2444
  %6 = load i8, ptr %arrayidx32, align 1, !dbg !2445
  %7 = lshr i8 %6, 2, !dbg !2446
  %shr47 = zext nneg i8 %7 to i32, !dbg !2446
  %add49 = or disjoint i32 %mul1, 2, !dbg !2447
  %arrayidx50 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add49, !dbg !2448
  store i32 %shr47, ptr %arrayidx50, align 4, !dbg !2449
  %arrayidx53 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 4, !dbg !2450
  %8 = load i8, ptr %arrayidx53, align 1, !dbg !2450
  %conv54 = zext i8 %8 to i32, !dbg !2451
  %shl55 = shl nuw nsw i32 %conv54, 6, !dbg !2452
  %shl55.masked = and i32 %shl55, 8128, !dbg !2453
  %and63 = or disjoint i32 %shl55.masked, %shr47, !dbg !2453
  store i32 %and63, ptr %arrayidx50, align 4, !dbg !2453
  %9 = load i8, ptr %arrayidx53, align 1, !dbg !2454
  %10 = lshr i8 %9, 7, !dbg !2455
  %shr68 = zext nneg i8 %10 to i32, !dbg !2455
  %add70 = or disjoint i32 %mul1, 3, !dbg !2456
  %arrayidx71 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add70, !dbg !2457
  store i32 %shr68, ptr %arrayidx71, align 4, !dbg !2458
  %arrayidx74 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 5, !dbg !2459
  %11 = load i8, ptr %arrayidx74, align 1, !dbg !2459
  %conv75 = zext i8 %11 to i32, !dbg !2460
  %shl76 = shl nuw nsw i32 %conv75, 1, !dbg !2461
  %or80 = or disjoint i32 %shl76, %shr68, !dbg !2462
  store i32 %or80, ptr %arrayidx71, align 4, !dbg !2462
  %arrayidx83 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 6, !dbg !2463
  %12 = load i8, ptr %arrayidx83, align 1, !dbg !2463
  %conv84 = zext i8 %12 to i32, !dbg !2464
  %shl85 = shl nuw nsw i32 %conv84, 9, !dbg !2465
  %shl85.masked = and i32 %shl85, 7680, !dbg !2466
  %and93 = or disjoint i32 %shl85.masked, %or80, !dbg !2466
  store i32 %and93, ptr %arrayidx71, align 4, !dbg !2466
  %13 = load i8, ptr %arrayidx83, align 1, !dbg !2467
  %14 = lshr i8 %13, 4, !dbg !2468
  %shr98 = zext nneg i8 %14 to i32, !dbg !2468
  %add100 = or disjoint i32 %mul1, 4, !dbg !2469
  %arrayidx101 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add100, !dbg !2470
  store i32 %shr98, ptr %arrayidx101, align 4, !dbg !2471
  %arrayidx104 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 7, !dbg !2472
  %15 = load i8, ptr %arrayidx104, align 1, !dbg !2472
  %conv105 = zext i8 %15 to i32, !dbg !2473
  %shl106 = shl nuw nsw i32 %conv105, 4, !dbg !2474
  %or110 = or disjoint i32 %shl106, %shr98, !dbg !2475
  store i32 %or110, ptr %arrayidx101, align 4, !dbg !2475
  %arrayidx113 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 8, !dbg !2476
  %16 = load i8, ptr %arrayidx113, align 1, !dbg !2476
  %conv114 = zext i8 %16 to i32, !dbg !2477
  %shl115 = shl nuw nsw i32 %conv114, 12, !dbg !2478
  %shl115.masked = and i32 %shl115, 4096, !dbg !2479
  %and123 = or disjoint i32 %shl115.masked, %or110, !dbg !2479
  store i32 %and123, ptr %arrayidx101, align 4, !dbg !2479
  %17 = load i8, ptr %arrayidx113, align 1, !dbg !2480
  %18 = lshr i8 %17, 1, !dbg !2481
  %shr128 = zext nneg i8 %18 to i32, !dbg !2481
  %add130 = or disjoint i32 %mul1, 5, !dbg !2482
  %arrayidx131 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add130, !dbg !2483
  store i32 %shr128, ptr %arrayidx131, align 4, !dbg !2484
  %arrayidx134 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 9, !dbg !2485
  %19 = load i8, ptr %arrayidx134, align 1, !dbg !2485
  %conv135 = zext i8 %19 to i32, !dbg !2486
  %shl136 = shl nuw nsw i32 %conv135, 7, !dbg !2487
  %shl136.masked = and i32 %shl136, 8064, !dbg !2488
  %and144 = or disjoint i32 %shl136.masked, %shr128, !dbg !2488
  store i32 %and144, ptr %arrayidx131, align 4, !dbg !2488
  %20 = load i8, ptr %arrayidx134, align 1, !dbg !2489
  %21 = lshr i8 %20, 6, !dbg !2490
  %shr149 = zext nneg i8 %21 to i32, !dbg !2490
  %add151 = or disjoint i32 %mul1, 6, !dbg !2491
  %arrayidx152 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add151, !dbg !2492
  store i32 %shr149, ptr %arrayidx152, align 4, !dbg !2493
  %arrayidx155 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 10, !dbg !2494
  %22 = load i8, ptr %arrayidx155, align 1, !dbg !2494
  %conv156 = zext i8 %22 to i32, !dbg !2495
  %shl157 = shl nuw nsw i32 %conv156, 2, !dbg !2496
  %or161 = or disjoint i32 %shl157, %shr149, !dbg !2497
  store i32 %or161, ptr %arrayidx152, align 4, !dbg !2497
  %arrayidx164 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 11, !dbg !2498
  %23 = load i8, ptr %arrayidx164, align 1, !dbg !2498
  %conv165 = zext i8 %23 to i32, !dbg !2499
  %shl166 = shl nuw nsw i32 %conv165, 10, !dbg !2500
  %shl166.masked = and i32 %shl166, 7168, !dbg !2501
  %and174 = or disjoint i32 %shl166.masked, %or161, !dbg !2501
  store i32 %and174, ptr %arrayidx152, align 4, !dbg !2501
  %24 = load i8, ptr %arrayidx164, align 1, !dbg !2502
  %25 = lshr i8 %24, 3, !dbg !2503
  %shr179 = zext nneg i8 %25 to i32, !dbg !2503
  %add181 = or disjoint i32 %mul1, 7, !dbg !2504
  %arrayidx182 = getelementptr inbounds nuw [256 x i32], ptr %r, i32 0, i32 %add181, !dbg !2505
  store i32 %shr179, ptr %arrayidx182, align 4, !dbg !2506
  %arrayidx185 = getelementptr inbounds nuw i8, ptr %arrayidx, i32 12, !dbg !2507
  %26 = load i8, ptr %arrayidx185, align 1, !dbg !2507
  %conv186 = zext i8 %26 to i32, !dbg !2508
  %shl187 = shl nuw nsw i32 %conv186, 5, !dbg !2509
  %or191 = or disjoint i32 %shl187, %shr179, !dbg !2510
  %sub = sub nsw i32 4096, %and, !dbg !2511
  store i32 %sub, ptr %arrayidx3, align 4, !dbg !2512
  %sub205 = sub nsw i32 4096, %and42, !dbg !2513
  store i32 %sub205, ptr %arrayidx20, align 4, !dbg !2514
  %sub212 = sub nsw i32 4096, %and63, !dbg !2515
  store i32 %sub212, ptr %arrayidx50, align 4, !dbg !2516
  %sub219 = sub nsw i32 4096, %and93, !dbg !2517
  store i32 %sub219, ptr %arrayidx71, align 4, !dbg !2518
  %sub226 = sub nsw i32 4096, %and123, !dbg !2519
  store i32 %sub226, ptr %arrayidx101, align 4, !dbg !2520
  %sub233 = sub nsw i32 4096, %and144, !dbg !2521
  store i32 %sub233, ptr %arrayidx131, align 4, !dbg !2522
  %sub240 = sub nsw i32 4096, %and174, !dbg !2523
  store i32 %sub240, ptr %arrayidx152, align 4, !dbg !2524
  %sub247 = sub nsw i32 4096, %or191, !dbg !2525
  store i32 %sub247, ptr %arrayidx182, align 4, !dbg !2526
  %inc = add nuw nsw i32 %i.0128, 1, !dbg !2527
    #dbg_value(i32 %inc, !2418, !DIExpression(), !2416)
  %exitcond.not = icmp eq i32 %inc, 32, !dbg !2528
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2419, !llvm.loop !2529

for.end:                                          ; preds = %for.body
  ret void, !dbg !2531
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyz_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !2532 {
entry:
    #dbg_value(ptr %r, !2533, !DIExpression(), !2534)
    #dbg_value(ptr %a, !2535, !DIExpression(), !2534)
    #dbg_value(i32 0, !2536, !DIExpression(), !2534)
  br label %for.body, !dbg !2537

for.body:                                         ; preds = %entry, %for.body
  %i.020 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.020, !2536, !DIExpression(), !2534)
  %mul = shl nuw nsw i32 %i.020, 1, !dbg !2539
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2542
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2542
  %sub = sub nsw i32 524288, %0, !dbg !2543
    #dbg_value(i32 %sub, !2544, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2534)
  %add3 = or disjoint i32 %mul, 1, !dbg !2548
  %arrayidx4 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add3, !dbg !2549
  %1 = load i32, ptr %arrayidx4, align 4, !dbg !2549
  %sub5 = sub nsw i32 524288, %1, !dbg !2550
    #dbg_value(i32 %sub5, !2544, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2534)
  %conv = trunc i32 %sub to i8, !dbg !2551
  %mul8 = mul nuw nsw i32 %i.020, 5, !dbg !2552
  %arrayidx10 = getelementptr inbounds nuw i8, ptr %r, i32 %mul8, !dbg !2553
  store i8 %conv, ptr %arrayidx10, align 1, !dbg !2554
  %shr = lshr i32 %sub, 8, !dbg !2555
  %conv12 = trunc i32 %shr to i8, !dbg !2556
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %arrayidx10, i32 1, !dbg !2557
  store i8 %conv12, ptr %arrayidx15, align 1, !dbg !2558
  %shr17 = lshr i32 %sub, 16, !dbg !2559
  %arrayidx21 = getelementptr inbounds nuw i8, ptr %arrayidx10, i32 2, !dbg !2560
  %shl = shl i32 %sub5, 4, !dbg !2561
  %or = or i32 %shl, %shr17, !dbg !2562
  %conv27 = trunc i32 %or to i8, !dbg !2562
  store i8 %conv27, ptr %arrayidx21, align 1, !dbg !2562
  %shr29 = lshr i32 %sub5, 4, !dbg !2563
  %conv30 = trunc i32 %shr29 to i8, !dbg !2564
  %arrayidx33 = getelementptr inbounds nuw i8, ptr %arrayidx10, i32 3, !dbg !2565
  store i8 %conv30, ptr %arrayidx33, align 1, !dbg !2566
  %shr35 = lshr i32 %sub5, 12, !dbg !2567
  %conv36 = trunc i32 %shr35 to i8, !dbg !2568
  %arrayidx39 = getelementptr inbounds nuw i8, ptr %arrayidx10, i32 4, !dbg !2569
  store i8 %conv36, ptr %arrayidx39, align 1, !dbg !2570
  %inc = add nuw nsw i32 %i.020, 1, !dbg !2571
    #dbg_value(i32 %inc, !2536, !DIExpression(), !2534)
  %exitcond.not = icmp eq i32 %inc, 128, !dbg !2572
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2537, !llvm.loop !2573

for.end:                                          ; preds = %for.body
  ret void, !dbg !2575
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_polyw1_pack(ptr nocapture noundef writeonly %r, ptr nocapture noundef readonly %a) local_unnamed_addr #2 !dbg !1534 {
entry:
    #dbg_value(ptr %r, !1533, !DIExpression(), !2576)
    #dbg_value(ptr %a, !1541, !DIExpression(), !2576)
    #dbg_value(i32 0, !1542, !DIExpression(), !2576)
  br label %for.body, !dbg !2577

for.body:                                         ; preds = %entry, %for.body
  %i.06 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
    #dbg_value(i32 %i.06, !1542, !DIExpression(), !2576)
  %mul = shl nuw nsw i32 %i.06, 1, !dbg !2578
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %mul, !dbg !2579
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2579
  %add2 = or disjoint i32 %mul, 1, !dbg !2580
  %arrayidx3 = getelementptr inbounds nuw [256 x i32], ptr %a, i32 0, i32 %add2, !dbg !2581
  %1 = load i32, ptr %arrayidx3, align 4, !dbg !2581
  %shl = shl i32 %1, 4, !dbg !2582
  %or = or i32 %shl, %0, !dbg !2583
  %conv = trunc i32 %or to i8, !dbg !2579
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %r, i32 %i.06, !dbg !2584
  store i8 %conv, ptr %arrayidx4, align 1, !dbg !2585
  %inc = add nuw nsw i32 %i.06, 1, !dbg !2586
    #dbg_value(i32 %inc, !1542, !DIExpression(), !2576)
  %exitcond.not = icmp eq i32 %inc, 128, !dbg !2587
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2577, !llvm.loop !2588

for.end:                                          ; preds = %for.body
  ret void, !dbg !2590
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_ntt(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !2591 {
entry:
    #dbg_value(ptr %a, !2594, !DIExpression(), !2595)
    #dbg_value(i32 0, !2596, !DIExpression(), !2595)
    #dbg_value(i32 128, !2597, !DIExpression(), !2595)
  br label %for.cond1.preheader, !dbg !2598

for.cond1.preheader:                              ; preds = %entry, %for.inc20
  %len.024 = phi i32 [ 128, %entry ], [ %shr, %for.inc20 ]
  %k.023 = phi i32 [ 0, %entry ], [ %inc, %for.inc20 ]
    #dbg_value(i32 %len.024, !2597, !DIExpression(), !2595)
    #dbg_value(i32 %k.023, !2596, !DIExpression(), !2595)
    #dbg_value(i32 0, !2600, !DIExpression(), !2595)
    #dbg_value(i32 %k.023, !2596, !DIExpression(), !2595)
  br label %for.body3, !dbg !2601

for.body3:                                        ; preds = %for.cond1.preheader, %for.inc17
  %start.022 = phi i32 [ 0, %for.cond1.preheader ], [ %add18, %for.inc17 ]
  %k.121 = phi i32 [ %k.023, %for.cond1.preheader ], [ %inc, %for.inc17 ]
    #dbg_value(i32 %start.022, !2600, !DIExpression(), !2595)
    #dbg_value(i32 %k.121, !2596, !DIExpression(), !2595)
  %inc = add i32 %k.121, 1, !dbg !2605
    #dbg_value(i32 %inc, !2596, !DIExpression(), !2595)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr @zetas, i32 0, i32 %inc, !dbg !2608
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2608
    #dbg_value(i32 %0, !2609, !DIExpression(), !2595)
    #dbg_value(i32 %start.022, !2610, !DIExpression(), !2595)
  %add = add nuw nsw i32 %start.022, %len.024
  %conv = sext i32 %0 to i64
    #dbg_value(i32 %start.022, !2610, !DIExpression(), !2595)
  br label %for.body6, !dbg !2611

for.body6:                                        ; preds = %for.body3, %for.body6
  %j.020 = phi i32 [ %start.022, %for.body3 ], [ %inc16, %for.body6 ]
    #dbg_value(i32 %j.020, !2610, !DIExpression(), !2595)
  %1 = getelementptr i32, ptr %a, i32 %j.020, !dbg !2613
  %arrayidx8 = getelementptr i32, ptr %1, i32 %len.024, !dbg !2613
  %2 = load i32, ptr %arrayidx8, align 4, !dbg !2613
  %conv9 = sext i32 %2 to i64, !dbg !2613
  %mul = mul nsw i64 %conv9, %conv, !dbg !2616
    #dbg_value(i64 %mul, !945, !DIExpression(), !2617)
  %3 = trunc i64 %mul to i32, !dbg !2619
  %conv2.i = mul i32 %3, 58728449, !dbg !2619
    #dbg_value(i32 %conv2.i, !953, !DIExpression(), !2617)
  %conv3.i = sext i32 %conv2.i to i64, !dbg !2620
  %mul4.neg.i = mul nsw i64 %conv3.i, -8380417, !dbg !2621
  %sub.i = add nsw i64 %mul4.neg.i, %mul, !dbg !2622
  %shr.i = lshr i64 %sub.i, 32, !dbg !2623
  %conv5.i = trunc nuw i64 %shr.i to i32, !dbg !2624
    #dbg_value(i32 %conv5.i, !953, !DIExpression(), !2617)
    #dbg_value(i32 %conv5.i, !2625, !DIExpression(), !2595)
  %4 = load i32, ptr %1, align 4, !dbg !2626
  %sub = sub nsw i32 %4, %conv5.i, !dbg !2627
  store i32 %sub, ptr %arrayidx8, align 4, !dbg !2628
  %5 = load i32, ptr %1, align 4, !dbg !2629
  %add14 = add nsw i32 %5, %conv5.i, !dbg !2630
  store i32 %add14, ptr %1, align 4, !dbg !2631
  %inc16 = add nuw nsw i32 %j.020, 1, !dbg !2632
    #dbg_value(i32 %inc16, !2610, !DIExpression(), !2595)
  %cmp5 = icmp samesign ult i32 %inc16, %add, !dbg !2633
  br i1 %cmp5, label %for.body6, label %for.inc17, !dbg !2611, !llvm.loop !2634

for.inc17:                                        ; preds = %for.body6
  %add18 = add nuw nsw i32 %inc16, %len.024, !dbg !2636
    #dbg_value(i32 %add18, !2600, !DIExpression(), !2595)
    #dbg_value(i32 %inc, !2596, !DIExpression(), !2595)
  %cmp2 = icmp samesign ult i32 %add18, 256, !dbg !2637
  br i1 %cmp2, label %for.body3, label %for.inc20, !dbg !2601, !llvm.loop !2638

for.inc20:                                        ; preds = %for.inc17
  %shr = lshr i32 %len.024, 1, !dbg !2640
    #dbg_value(i32 %shr, !2597, !DIExpression(), !2595)
    #dbg_value(i32 %inc, !2596, !DIExpression(), !2595)
  %cmp.not = icmp samesign ult i32 %len.024, 2, !dbg !2641
  br i1 %cmp.not, label %for.end21, label %for.cond1.preheader, !dbg !2598, !llvm.loop !2642

for.end21:                                        ; preds = %for.inc20
  ret void, !dbg !2644
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_invntt_tomont(ptr nocapture noundef %a) local_unnamed_addr #2 !dbg !2645 {
entry:
    #dbg_value(ptr %a, !2646, !DIExpression(), !2647)
    #dbg_value(i32 41978, !2648, !DIExpression(), !2647)
    #dbg_value(i32 256, !2649, !DIExpression(), !2647)
    #dbg_value(i32 1, !2650, !DIExpression(), !2647)
  br label %for.cond1.preheader, !dbg !2651

for.cond1.preheader:                              ; preds = %entry, %for.inc25
  %len.043 = phi i32 [ 1, %entry ], [ %shl, %for.inc25 ]
  %k.042 = phi i32 [ 256, %entry ], [ %dec, %for.inc25 ]
    #dbg_value(i32 %len.043, !2650, !DIExpression(), !2647)
    #dbg_value(i32 %k.042, !2649, !DIExpression(), !2647)
    #dbg_value(i32 0, !2653, !DIExpression(), !2647)
    #dbg_value(i32 %k.042, !2649, !DIExpression(), !2647)
  br label %for.body3, !dbg !2654

for.body3:                                        ; preds = %for.cond1.preheader, %for.inc22
  %start.041 = phi i32 [ 0, %for.cond1.preheader ], [ %add23, %for.inc22 ]
  %k.140 = phi i32 [ %k.042, %for.cond1.preheader ], [ %dec, %for.inc22 ]
    #dbg_value(i32 %start.041, !2653, !DIExpression(), !2647)
    #dbg_value(i32 %k.140, !2649, !DIExpression(), !2647)
  %dec = add i32 %k.140, -1, !dbg !2658
    #dbg_value(i32 %dec, !2649, !DIExpression(), !2647)
  %arrayidx = getelementptr inbounds nuw [256 x i32], ptr @zetas, i32 0, i32 %dec, !dbg !2661
  %0 = load i32, ptr %arrayidx, align 4, !dbg !2661
  %sub = sub nsw i32 0, %0, !dbg !2662
    #dbg_value(i32 %sub, !2663, !DIExpression(), !2647)
    #dbg_value(i32 %start.041, !2664, !DIExpression(), !2647)
  %add = add nuw nsw i32 %start.041, %len.043
  %conv = sext i32 %sub to i64
    #dbg_value(i32 %start.041, !2664, !DIExpression(), !2647)
  br label %for.body6, !dbg !2665

for.body6:                                        ; preds = %for.body3, %for.body6
  %j.039 = phi i32 [ %start.041, %for.body3 ], [ %inc, %for.body6 ]
    #dbg_value(i32 %j.039, !2664, !DIExpression(), !2647)
  %arrayidx7 = getelementptr inbounds nuw i32, ptr %a, i32 %j.039, !dbg !2667
  %1 = load i32, ptr %arrayidx7, align 4, !dbg !2667
    #dbg_value(i32 %1, !2670, !DIExpression(), !2647)
  %arrayidx9 = getelementptr inbounds nuw i32, ptr %arrayidx7, i32 %len.043, !dbg !2671
  %2 = load i32, ptr %arrayidx9, align 4, !dbg !2671
  %add10 = add nsw i32 %2, %1, !dbg !2672
  store i32 %add10, ptr %arrayidx7, align 4, !dbg !2673
  %sub14 = sub nsw i32 %1, %2, !dbg !2674
  %conv19 = sext i32 %sub14 to i64, !dbg !2675
  %mul = mul nsw i64 %conv19, %conv, !dbg !2676
    #dbg_value(i64 %mul, !945, !DIExpression(), !2677)
  %3 = trunc i64 %mul to i32, !dbg !2679
  %conv2.i = mul i32 %3, 58728449, !dbg !2679
    #dbg_value(i32 %conv2.i, !953, !DIExpression(), !2677)
  %conv3.i = sext i32 %conv2.i to i64, !dbg !2680
  %mul4.neg.i = mul nsw i64 %conv3.i, -8380417, !dbg !2681
  %sub.i = add nsw i64 %mul4.neg.i, %mul, !dbg !2682
  %shr.i = lshr i64 %sub.i, 32, !dbg !2683
  %conv5.i = trunc nuw i64 %shr.i to i32, !dbg !2684
    #dbg_value(i32 %conv5.i, !953, !DIExpression(), !2677)
  store i32 %conv5.i, ptr %arrayidx9, align 4, !dbg !2685
  %inc = add nuw nsw i32 %j.039, 1, !dbg !2686
    #dbg_value(i32 %inc, !2664, !DIExpression(), !2647)
  %cmp5 = icmp samesign ult i32 %inc, %add, !dbg !2687
  br i1 %cmp5, label %for.body6, label %for.inc22, !dbg !2665, !llvm.loop !2688

for.inc22:                                        ; preds = %for.body6
  %add23 = add nuw nsw i32 %inc, %len.043, !dbg !2690
    #dbg_value(i32 %add23, !2653, !DIExpression(), !2647)
    #dbg_value(i32 %dec, !2649, !DIExpression(), !2647)
  %cmp2 = icmp samesign ult i32 %add23, 256, !dbg !2691
  br i1 %cmp2, label %for.body3, label %for.inc25, !dbg !2654, !llvm.loop !2692

for.inc25:                                        ; preds = %for.inc22
  %shl = shl nuw nsw i32 %len.043, 1, !dbg !2694
    #dbg_value(i32 %shl, !2650, !DIExpression(), !2647)
    #dbg_value(i32 %dec, !2649, !DIExpression(), !2647)
  %cmp = icmp samesign ult i32 %len.043, 128, !dbg !2695
  br i1 %cmp, label %for.cond1.preheader, label %for.body30, !dbg !2651, !llvm.loop !2696

for.body30:                                       ; preds = %for.inc25, %for.body30
  %j.144 = phi i32 [ %inc37, %for.body30 ], [ 0, %for.inc25 ]
    #dbg_value(i32 %j.144, !2664, !DIExpression(), !2647)
  %arrayidx31 = getelementptr inbounds nuw i32, ptr %a, i32 %j.144, !dbg !2698
  %4 = load i32, ptr %arrayidx31, align 4, !dbg !2698
  %conv32 = sext i32 %4 to i64, !dbg !2698
  %mul33 = mul nsw i64 %conv32, 41978, !dbg !2702
    #dbg_value(i64 %mul33, !945, !DIExpression(), !2703)
  %5 = trunc i64 %mul33 to i32, !dbg !2705
  %conv2.i33 = mul i32 %5, 58728449, !dbg !2705
    #dbg_value(i32 %conv2.i33, !953, !DIExpression(), !2703)
  %conv3.i34 = sext i32 %conv2.i33 to i64, !dbg !2706
  %mul4.neg.i35 = mul nsw i64 %conv3.i34, -8380417, !dbg !2707
  %sub.i36 = add nsw i64 %mul4.neg.i35, %mul33, !dbg !2708
  %shr.i37 = lshr i64 %sub.i36, 32, !dbg !2709
  %conv5.i38 = trunc nuw i64 %shr.i37 to i32, !dbg !2710
    #dbg_value(i32 %conv5.i38, !953, !DIExpression(), !2703)
  store i32 %conv5.i38, ptr %arrayidx31, align 4, !dbg !2711
  %inc37 = add nuw nsw i32 %j.144, 1, !dbg !2712
    #dbg_value(i32 %inc37, !2664, !DIExpression(), !2647)
  %exitcond.not = icmp eq i32 %inc37, 256, !dbg !2713
  br i1 %exitcond.not, label %for.end38, label %for.body30, !dbg !2714, !llvm.loop !2715

for.end38:                                        ; preds = %for.body30
  ret void, !dbg !2717
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @pqcrystals_dilithium5_ref_montgomery_reduce(i64 noundef %a) local_unnamed_addr #4 !dbg !946 {
entry:
    #dbg_value(i64 %a, !945, !DIExpression(), !2718)
  %0 = trunc i64 %a to i32, !dbg !2719
  %conv2 = mul i32 %0, 58728449, !dbg !2719
    #dbg_value(i32 %conv2, !953, !DIExpression(), !2718)
  %conv3 = sext i32 %conv2 to i64, !dbg !2720
  %mul4.neg = mul nsw i64 %conv3, -8380417, !dbg !2721
  %sub = add i64 %mul4.neg, %a, !dbg !2722
  %shr = lshr i64 %sub, 32, !dbg !2723
  %conv5 = trunc nuw i64 %shr to i32, !dbg !2724
    #dbg_value(i32 %conv5, !953, !DIExpression(), !2718)
  ret i32 %conv5, !dbg !2725
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @pqcrystals_dilithium5_ref_reduce32(i32 noundef %a) local_unnamed_addr #4 !dbg !1054 {
entry:
    #dbg_value(i32 %a, !1053, !DIExpression(), !2726)
  %add = add nsw i32 %a, 4194304, !dbg !2727
  %shr = ashr i32 %add, 23, !dbg !2728
    #dbg_value(i32 %shr, !1061, !DIExpression(), !2726)
  %mul.neg = mul nsw i32 %shr, -8380417, !dbg !2729
  %sub = add i32 %mul.neg, %a, !dbg !2730
    #dbg_value(i32 %sub, !1061, !DIExpression(), !2726)
  ret i32 %sub, !dbg !2731
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 -2139103231, -2147483648) i32 @pqcrystals_dilithium5_ref_caddq(i32 noundef %a) local_unnamed_addr #4 !dbg !1235 {
entry:
    #dbg_value(i32 %a, !1234, !DIExpression(), !2732)
  %isneg = icmp slt i32 %a, 0, !dbg !2733
  %and = select i1 %isneg, i32 8380417, i32 0, !dbg !2733
  %add = add nsw i32 %and, %a, !dbg !2734
    #dbg_value(i32 %add, !1234, !DIExpression(), !2732)
  ret i32 %add, !dbg !2735
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 -2139103231, -2147483648) i32 @pqcrystals_dilithium5_ref_freeze(i32 noundef %a) local_unnamed_addr #4 !dbg !2736 {
entry:
    #dbg_value(i32 %a, !2737, !DIExpression(), !2738)
    #dbg_value(i32 %a, !1053, !DIExpression(), !2739)
  %add.i = add nsw i32 %a, 4194304, !dbg !2741
  %shr.i = ashr i32 %add.i, 23, !dbg !2742
    #dbg_value(i32 %shr.i, !1061, !DIExpression(), !2739)
  %mul.neg.i = mul nsw i32 %shr.i, -8380417, !dbg !2743
  %sub.i = add i32 %mul.neg.i, %a, !dbg !2744
    #dbg_value(i32 %sub.i, !1061, !DIExpression(), !2739)
    #dbg_value(i32 %sub.i, !2737, !DIExpression(), !2738)
    #dbg_value(i32 %sub.i, !1234, !DIExpression(), !2745)
  %isneg.i = icmp slt i32 %sub.i, 0, !dbg !2747
  %and.i = select i1 %isneg.i, i32 8380417, i32 0, !dbg !2747
  %add.i3 = add nsw i32 %and.i, %sub.i, !dbg !2748
    #dbg_value(i32 %add.i3, !1234, !DIExpression(), !2745)
    #dbg_value(i32 %add.i3, !2737, !DIExpression(), !2738)
  ret i32 %add.i3, !dbg !2749
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_init(ptr nocapture noundef writeonly initializes((0, 208)) %state) local_unnamed_addr #5 !dbg !2750 {
entry:
    #dbg_value(ptr %state, !2751, !DIExpression(), !2752)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !2753
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !2754
  store i64 0, ptr %arrayidx, align 8, !dbg !2755
  ret void, !dbg !2756
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define internal fastcc void @keccak_init(ptr nocapture noundef writeonly initializes((0, 200)) %s) unnamed_addr #5 !dbg !399 {
entry:
    #dbg_value(ptr %s, !398, !DIExpression(), !2757)
    #dbg_value(i32 0, !405, !DIExpression(), !2757)
    #dbg_value(i32 0, !405, !DIExpression(), !2757)
  store i64 0, ptr %s, align 8, !dbg !2758
    #dbg_value(i32 1, !405, !DIExpression(), !2757)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !2759
  store i64 0, ptr %arrayidx.1, align 8, !dbg !2758
    #dbg_value(i32 2, !405, !DIExpression(), !2757)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !2759
  store i64 0, ptr %arrayidx.2, align 8, !dbg !2758
    #dbg_value(i32 3, !405, !DIExpression(), !2757)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !2759
  store i64 0, ptr %arrayidx.3, align 8, !dbg !2758
    #dbg_value(i32 4, !405, !DIExpression(), !2757)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %s, i32 32, !dbg !2759
  store i64 0, ptr %arrayidx.4, align 8, !dbg !2758
    #dbg_value(i32 5, !405, !DIExpression(), !2757)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %s, i32 40, !dbg !2759
  store i64 0, ptr %arrayidx.5, align 8, !dbg !2758
    #dbg_value(i32 6, !405, !DIExpression(), !2757)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %s, i32 48, !dbg !2759
  store i64 0, ptr %arrayidx.6, align 8, !dbg !2758
    #dbg_value(i32 7, !405, !DIExpression(), !2757)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %s, i32 56, !dbg !2759
  store i64 0, ptr %arrayidx.7, align 8, !dbg !2758
    #dbg_value(i32 8, !405, !DIExpression(), !2757)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %s, i32 64, !dbg !2759
  store i64 0, ptr %arrayidx.8, align 8, !dbg !2758
    #dbg_value(i32 9, !405, !DIExpression(), !2757)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %s, i32 72, !dbg !2759
  store i64 0, ptr %arrayidx.9, align 8, !dbg !2758
    #dbg_value(i32 10, !405, !DIExpression(), !2757)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %s, i32 80, !dbg !2759
  store i64 0, ptr %arrayidx.10, align 8, !dbg !2758
    #dbg_value(i32 11, !405, !DIExpression(), !2757)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %s, i32 88, !dbg !2759
  store i64 0, ptr %arrayidx.11, align 8, !dbg !2758
    #dbg_value(i32 12, !405, !DIExpression(), !2757)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %s, i32 96, !dbg !2759
  store i64 0, ptr %arrayidx.12, align 8, !dbg !2758
    #dbg_value(i32 13, !405, !DIExpression(), !2757)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %s, i32 104, !dbg !2759
  store i64 0, ptr %arrayidx.13, align 8, !dbg !2758
    #dbg_value(i32 14, !405, !DIExpression(), !2757)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %s, i32 112, !dbg !2759
  store i64 0, ptr %arrayidx.14, align 8, !dbg !2758
    #dbg_value(i32 15, !405, !DIExpression(), !2757)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %s, i32 120, !dbg !2759
  store i64 0, ptr %arrayidx.15, align 8, !dbg !2758
    #dbg_value(i32 16, !405, !DIExpression(), !2757)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %s, i32 128, !dbg !2759
  store i64 0, ptr %arrayidx.16, align 8, !dbg !2758
    #dbg_value(i32 17, !405, !DIExpression(), !2757)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %s, i32 136, !dbg !2759
  store i64 0, ptr %arrayidx.17, align 8, !dbg !2758
    #dbg_value(i32 18, !405, !DIExpression(), !2757)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %s, i32 144, !dbg !2759
  store i64 0, ptr %arrayidx.18, align 8, !dbg !2758
    #dbg_value(i32 19, !405, !DIExpression(), !2757)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %s, i32 152, !dbg !2759
  store i64 0, ptr %arrayidx.19, align 8, !dbg !2758
    #dbg_value(i32 20, !405, !DIExpression(), !2757)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %s, i32 160, !dbg !2759
  store i64 0, ptr %arrayidx.20, align 8, !dbg !2758
    #dbg_value(i32 21, !405, !DIExpression(), !2757)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %s, i32 168, !dbg !2759
  store i64 0, ptr %arrayidx.21, align 8, !dbg !2758
    #dbg_value(i32 22, !405, !DIExpression(), !2757)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %s, i32 176, !dbg !2759
  store i64 0, ptr %arrayidx.22, align 8, !dbg !2758
    #dbg_value(i32 23, !405, !DIExpression(), !2757)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %s, i32 184, !dbg !2759
  store i64 0, ptr %arrayidx.23, align 8, !dbg !2758
    #dbg_value(i32 24, !405, !DIExpression(), !2757)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %s, i32 192, !dbg !2759
  store i64 0, ptr %arrayidx.24, align 8, !dbg !2758
    #dbg_value(i32 25, !405, !DIExpression(), !2757)
  ret void, !dbg !2760
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_absorb(ptr nocapture noundef %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !2761 {
entry:
    #dbg_value(ptr %state, !2762, !DIExpression(), !2763)
    #dbg_value(ptr %in, !2764, !DIExpression(), !2763)
    #dbg_value(i32 %inlen, !2765, !DIExpression(), !2763)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !2766
  %0 = load i64, ptr %arrayidx, align 8, !dbg !2766
  %conv = trunc i64 %0 to i32, !dbg !2767
  %call = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %conv, i32 noundef 168, ptr noundef %in, i32 noundef %inlen) #10, !dbg !2768
    #dbg_value(i32 %call, !2769, !DIExpression(), !2763)
  %conv1 = zext i32 %call to i64, !dbg !2770
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !2771
  ret void, !dbg !2772
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @keccak_absorb(ptr nocapture noundef %s, i32 noundef %pos, i32 noundef range(i32 136, 169) %r, ptr nocapture noundef readonly %in, i32 noundef %inlen) unnamed_addr #2 !dbg !2773 {
entry:
    #dbg_value(ptr %s, !2776, !DIExpression(), !2777)
    #dbg_value(i32 %pos, !2778, !DIExpression(), !2777)
    #dbg_value(i32 %r, !2779, !DIExpression(), !2777)
    #dbg_value(ptr %in, !2780, !DIExpression(), !2777)
    #dbg_value(i32 %inlen, !2781, !DIExpression(), !2777)
  %add25 = add i32 %inlen, %pos, !dbg !2782
  %cmp.not26 = icmp ult i32 %add25, %r, !dbg !2783
  br i1 %cmp.not26, label %for.cond3.preheader, label %for.cond.preheader, !dbg !2784

for.cond.preheader:                               ; preds = %entry, %for.end
  %inlen.addr.029 = phi i32 [ %sub2, %for.end ], [ %inlen, %entry ]
  %in.addr.028 = phi ptr [ %in.addr.1.lcssa, %for.end ], [ %in, %entry ]
  %pos.addr.027 = phi i32 [ 0, %for.end ], [ %pos, %entry ]
    #dbg_value(i32 %inlen.addr.029, !2781, !DIExpression(), !2777)
    #dbg_value(i32 %pos.addr.027, !2778, !DIExpression(), !2777)
    #dbg_value(i32 %pos.addr.027, !2785, !DIExpression(), !2777)
    #dbg_value(ptr %in.addr.028, !2780, !DIExpression(), !2777)
  %cmp122 = icmp ult i32 %pos.addr.027, %r, !dbg !2786
  br i1 %cmp122, label %for.body, label %for.end, !dbg !2790

for.cond3.preheader:                              ; preds = %for.end, %entry
  %pos.addr.0.lcssa = phi i32 [ %pos, %entry ], [ 0, %for.end ]
  %in.addr.0.lcssa = phi ptr [ %in, %entry ], [ %in.addr.1.lcssa, %for.end ]
  %add.lcssa = phi i32 [ %add25, %entry ], [ %sub2, %for.end ], !dbg !2782
    #dbg_value(i32 %pos.addr.0.lcssa, !2785, !DIExpression(), !2777)
    #dbg_value(ptr %in.addr.0.lcssa, !2780, !DIExpression(), !2777)
  %cmp533 = icmp ult i32 %pos.addr.0.lcssa, %add.lcssa, !dbg !2791
  br i1 %cmp533, label %for.body7, label %for.end19, !dbg !2794

for.body:                                         ; preds = %for.cond.preheader, %for.body
  %i.024 = phi i32 [ %inc, %for.body ], [ %pos.addr.027, %for.cond.preheader ]
  %in.addr.123 = phi ptr [ %incdec.ptr, %for.body ], [ %in.addr.028, %for.cond.preheader ]
    #dbg_value(i32 %i.024, !2785, !DIExpression(), !2777)
    #dbg_value(ptr %in.addr.123, !2780, !DIExpression(), !2777)
  %incdec.ptr = getelementptr inbounds nuw i8, ptr %in.addr.123, i32 1, !dbg !2795
    #dbg_value(ptr %incdec.ptr, !2780, !DIExpression(), !2777)
  %0 = load i8, ptr %in.addr.123, align 1, !dbg !2796
  %conv = zext i8 %0 to i64, !dbg !2797
  %rem = shl i32 %i.024, 3, !dbg !2798
  %mul = and i32 %rem, 56, !dbg !2798
  %sh_prom = zext nneg i32 %mul to i64, !dbg !2799
  %shl = shl nuw i64 %conv, %sh_prom, !dbg !2799
  %div21 = lshr i32 %i.024, 3, !dbg !2800
  %arrayidx = getelementptr inbounds nuw i64, ptr %s, i32 %div21, !dbg !2801
  %1 = load i64, ptr %arrayidx, align 8, !dbg !2802
  %xor = xor i64 %shl, %1, !dbg !2802
  store i64 %xor, ptr %arrayidx, align 8, !dbg !2802
  %inc = add nuw nsw i32 %i.024, 1, !dbg !2803
    #dbg_value(i32 %inc, !2785, !DIExpression(), !2777)
  %exitcond.not = icmp eq i32 %inc, %r, !dbg !2786
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !2790, !llvm.loop !2804

for.end:                                          ; preds = %for.body, %for.cond.preheader
  %in.addr.1.lcssa = phi ptr [ %in.addr.028, %for.cond.preheader ], [ %incdec.ptr, %for.body ]
  %sub.neg = sub i32 %pos.addr.027, %r, !dbg !2806
  %sub2 = add i32 %sub.neg, %inlen.addr.029, !dbg !2807
    #dbg_value(i32 %sub2, !2781, !DIExpression(), !2777)
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef %s) #10, !dbg !2808
    #dbg_value(ptr %in.addr.1.lcssa, !2780, !DIExpression(), !2777)
    #dbg_value(i32 0, !2778, !DIExpression(), !2777)
  %cmp.not = icmp ult i32 %sub2, %r, !dbg !2783
  br i1 %cmp.not, label %for.cond3.preheader, label %for.cond.preheader, !dbg !2784, !llvm.loop !2809

for.body7:                                        ; preds = %for.cond3.preheader, %for.body7
  %i.135 = phi i32 [ %inc18, %for.body7 ], [ %pos.addr.0.lcssa, %for.cond3.preheader ]
  %in.addr.234 = phi ptr [ %incdec.ptr8, %for.body7 ], [ %in.addr.0.lcssa, %for.cond3.preheader ]
    #dbg_value(i32 %i.135, !2785, !DIExpression(), !2777)
    #dbg_value(ptr %in.addr.234, !2780, !DIExpression(), !2777)
  %incdec.ptr8 = getelementptr inbounds nuw i8, ptr %in.addr.234, i32 1, !dbg !2811
    #dbg_value(ptr %incdec.ptr8, !2780, !DIExpression(), !2777)
  %2 = load i8, ptr %in.addr.234, align 1, !dbg !2812
  %conv9 = zext i8 %2 to i64, !dbg !2813
  %rem10 = shl i32 %i.135, 3, !dbg !2814
  %mul11 = and i32 %rem10, 56, !dbg !2814
  %sh_prom12 = zext nneg i32 %mul11 to i64, !dbg !2815
  %shl13 = shl nuw i64 %conv9, %sh_prom12, !dbg !2815
  %div1420 = lshr i32 %i.135, 3, !dbg !2816
  %arrayidx15 = getelementptr inbounds nuw i64, ptr %s, i32 %div1420, !dbg !2817
  %3 = load i64, ptr %arrayidx15, align 8, !dbg !2818
  %xor16 = xor i64 %shl13, %3, !dbg !2818
  store i64 %xor16, ptr %arrayidx15, align 8, !dbg !2818
  %inc18 = add nuw nsw i32 %i.135, 1, !dbg !2819
    #dbg_value(i32 %inc18, !2785, !DIExpression(), !2777)
  %exitcond37.not = icmp eq i32 %inc18, %add.lcssa, !dbg !2791
  br i1 %exitcond37.not, label %for.end19, label %for.body7, !dbg !2794, !llvm.loop !2820

for.end19:                                        ; preds = %for.body7, %for.cond3.preheader
  %i.1.lcssa = phi i32 [ %pos.addr.0.lcssa, %for.cond3.preheader ], [ %add.lcssa, %for.body7 ], !dbg !2822
  ret i32 %i.1.lcssa, !dbg !2823
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc void @KeccakF1600_StatePermute(ptr nocapture noundef %state) unnamed_addr #2 !dbg !2824 {
entry:
    #dbg_value(ptr %state, !2825, !DIExpression(), !2826)
  %0 = load i64, ptr %state, align 8, !dbg !2827
    #dbg_value(i64 %0, !2828, !DIExpression(), !2826)
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %state, i32 8, !dbg !2829
  %1 = load i64, ptr %arrayidx1, align 8, !dbg !2829
    #dbg_value(i64 %1, !2830, !DIExpression(), !2826)
  %arrayidx2 = getelementptr inbounds nuw i8, ptr %state, i32 16, !dbg !2831
  %2 = load i64, ptr %arrayidx2, align 8, !dbg !2831
    #dbg_value(i64 %2, !2832, !DIExpression(), !2826)
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %state, i32 24, !dbg !2833
  %3 = load i64, ptr %arrayidx3, align 8, !dbg !2833
    #dbg_value(i64 %3, !2834, !DIExpression(), !2826)
  %arrayidx4 = getelementptr inbounds nuw i8, ptr %state, i32 32, !dbg !2835
  %4 = load i64, ptr %arrayidx4, align 8, !dbg !2835
    #dbg_value(i64 %4, !2836, !DIExpression(), !2826)
  %arrayidx5 = getelementptr inbounds nuw i8, ptr %state, i32 40, !dbg !2837
  %5 = load i64, ptr %arrayidx5, align 8, !dbg !2837
    #dbg_value(i64 %5, !2838, !DIExpression(), !2826)
  %arrayidx6 = getelementptr inbounds nuw i8, ptr %state, i32 48, !dbg !2839
  %6 = load i64, ptr %arrayidx6, align 8, !dbg !2839
    #dbg_value(i64 %6, !2840, !DIExpression(), !2826)
  %arrayidx7 = getelementptr inbounds nuw i8, ptr %state, i32 56, !dbg !2841
  %7 = load i64, ptr %arrayidx7, align 8, !dbg !2841
    #dbg_value(i64 %7, !2842, !DIExpression(), !2826)
  %arrayidx8 = getelementptr inbounds nuw i8, ptr %state, i32 64, !dbg !2843
  %8 = load i64, ptr %arrayidx8, align 8, !dbg !2843
    #dbg_value(i64 %8, !2844, !DIExpression(), !2826)
  %arrayidx9 = getelementptr inbounds nuw i8, ptr %state, i32 72, !dbg !2845
  %9 = load i64, ptr %arrayidx9, align 8, !dbg !2845
    #dbg_value(i64 %9, !2846, !DIExpression(), !2826)
  %arrayidx10 = getelementptr inbounds nuw i8, ptr %state, i32 80, !dbg !2847
  %10 = load i64, ptr %arrayidx10, align 8, !dbg !2847
    #dbg_value(i64 %10, !2848, !DIExpression(), !2826)
  %arrayidx11 = getelementptr inbounds nuw i8, ptr %state, i32 88, !dbg !2849
  %11 = load i64, ptr %arrayidx11, align 8, !dbg !2849
    #dbg_value(i64 %11, !2850, !DIExpression(), !2826)
  %arrayidx12 = getelementptr inbounds nuw i8, ptr %state, i32 96, !dbg !2851
  %12 = load i64, ptr %arrayidx12, align 8, !dbg !2851
    #dbg_value(i64 %12, !2852, !DIExpression(), !2826)
  %arrayidx13 = getelementptr inbounds nuw i8, ptr %state, i32 104, !dbg !2853
  %13 = load i64, ptr %arrayidx13, align 8, !dbg !2853
    #dbg_value(i64 %13, !2854, !DIExpression(), !2826)
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %state, i32 112, !dbg !2855
  %14 = load i64, ptr %arrayidx14, align 8, !dbg !2855
    #dbg_value(i64 %14, !2856, !DIExpression(), !2826)
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %state, i32 120, !dbg !2857
  %15 = load i64, ptr %arrayidx15, align 8, !dbg !2857
    #dbg_value(i64 %15, !2858, !DIExpression(), !2826)
  %arrayidx16 = getelementptr inbounds nuw i8, ptr %state, i32 128, !dbg !2859
  %16 = load i64, ptr %arrayidx16, align 8, !dbg !2859
    #dbg_value(i64 %16, !2860, !DIExpression(), !2826)
  %arrayidx17 = getelementptr inbounds nuw i8, ptr %state, i32 136, !dbg !2861
  %17 = load i64, ptr %arrayidx17, align 8, !dbg !2861
    #dbg_value(i64 %17, !2862, !DIExpression(), !2826)
  %arrayidx18 = getelementptr inbounds nuw i8, ptr %state, i32 144, !dbg !2863
  %18 = load i64, ptr %arrayidx18, align 8, !dbg !2863
    #dbg_value(i64 %18, !2864, !DIExpression(), !2826)
  %arrayidx19 = getelementptr inbounds nuw i8, ptr %state, i32 152, !dbg !2865
  %19 = load i64, ptr %arrayidx19, align 8, !dbg !2865
    #dbg_value(i64 %19, !2866, !DIExpression(), !2826)
  %arrayidx20 = getelementptr inbounds nuw i8, ptr %state, i32 160, !dbg !2867
  %20 = load i64, ptr %arrayidx20, align 8, !dbg !2867
    #dbg_value(i64 %20, !2868, !DIExpression(), !2826)
  %arrayidx21 = getelementptr inbounds nuw i8, ptr %state, i32 168, !dbg !2869
  %21 = load i64, ptr %arrayidx21, align 8, !dbg !2869
    #dbg_value(i64 %21, !2870, !DIExpression(), !2826)
  %arrayidx22 = getelementptr inbounds nuw i8, ptr %state, i32 176, !dbg !2871
  %22 = load i64, ptr %arrayidx22, align 8, !dbg !2871
    #dbg_value(i64 %22, !2872, !DIExpression(), !2826)
  %arrayidx23 = getelementptr inbounds nuw i8, ptr %state, i32 184, !dbg !2873
  %23 = load i64, ptr %arrayidx23, align 8, !dbg !2873
    #dbg_value(i64 %23, !2874, !DIExpression(), !2826)
  %arrayidx24 = getelementptr inbounds nuw i8, ptr %state, i32 192, !dbg !2875
  %24 = load i64, ptr %arrayidx24, align 8, !dbg !2875
    #dbg_value(i64 %24, !2876, !DIExpression(), !2826)
    #dbg_value(i32 0, !2877, !DIExpression(), !2826)
    #dbg_value(i64 %0, !2828, !DIExpression(), !2826)
    #dbg_value(i64 %1, !2830, !DIExpression(), !2826)
    #dbg_value(i64 %2, !2832, !DIExpression(), !2826)
    #dbg_value(i64 %3, !2834, !DIExpression(), !2826)
    #dbg_value(i64 %4, !2836, !DIExpression(), !2826)
    #dbg_value(i64 %5, !2838, !DIExpression(), !2826)
    #dbg_value(i64 %6, !2840, !DIExpression(), !2826)
    #dbg_value(i64 %7, !2842, !DIExpression(), !2826)
    #dbg_value(i64 %8, !2844, !DIExpression(), !2826)
    #dbg_value(i64 %9, !2846, !DIExpression(), !2826)
    #dbg_value(i64 %10, !2848, !DIExpression(), !2826)
    #dbg_value(i64 %11, !2850, !DIExpression(), !2826)
    #dbg_value(i64 %12, !2852, !DIExpression(), !2826)
    #dbg_value(i64 %13, !2854, !DIExpression(), !2826)
    #dbg_value(i64 %14, !2856, !DIExpression(), !2826)
    #dbg_value(i64 %15, !2858, !DIExpression(), !2826)
    #dbg_value(i64 %16, !2860, !DIExpression(), !2826)
    #dbg_value(i64 %17, !2862, !DIExpression(), !2826)
    #dbg_value(i64 %18, !2864, !DIExpression(), !2826)
    #dbg_value(i64 %19, !2866, !DIExpression(), !2826)
    #dbg_value(i64 %20, !2868, !DIExpression(), !2826)
    #dbg_value(i64 %21, !2870, !DIExpression(), !2826)
    #dbg_value(i64 %22, !2872, !DIExpression(), !2826)
    #dbg_value(i64 %23, !2874, !DIExpression(), !2826)
  br label %for.body, !dbg !2878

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
    #dbg_value(i32 %round.0473, !2877, !DIExpression(), !2826)
    #dbg_value(i64 %Aba.0472, !2828, !DIExpression(), !2826)
    #dbg_value(i64 %Abe.0471, !2830, !DIExpression(), !2826)
    #dbg_value(i64 %Abi.0470, !2832, !DIExpression(), !2826)
    #dbg_value(i64 %Abo.0469, !2834, !DIExpression(), !2826)
    #dbg_value(i64 %Abu.0468, !2836, !DIExpression(), !2826)
    #dbg_value(i64 %Aga.0467, !2838, !DIExpression(), !2826)
    #dbg_value(i64 %Age.0466, !2840, !DIExpression(), !2826)
    #dbg_value(i64 %Agi.0465, !2842, !DIExpression(), !2826)
    #dbg_value(i64 %Ago.0464, !2844, !DIExpression(), !2826)
    #dbg_value(i64 %Agu.0463, !2846, !DIExpression(), !2826)
    #dbg_value(i64 %Aka.0462, !2848, !DIExpression(), !2826)
    #dbg_value(i64 %Ake.0461, !2850, !DIExpression(), !2826)
    #dbg_value(i64 %Aki.0460, !2852, !DIExpression(), !2826)
    #dbg_value(i64 %Ako.0459, !2854, !DIExpression(), !2826)
    #dbg_value(i64 %Aku.0458, !2856, !DIExpression(), !2826)
    #dbg_value(i64 %Ama.0457, !2858, !DIExpression(), !2826)
    #dbg_value(i64 %Ame.0456, !2860, !DIExpression(), !2826)
    #dbg_value(i64 %Ami.0455, !2862, !DIExpression(), !2826)
    #dbg_value(i64 %Amo.0454, !2864, !DIExpression(), !2826)
    #dbg_value(i64 %Amu.0453, !2866, !DIExpression(), !2826)
    #dbg_value(i64 %Asa.0452, !2868, !DIExpression(), !2826)
    #dbg_value(i64 %Ase.0451, !2870, !DIExpression(), !2826)
    #dbg_value(i64 %Asi.0450, !2872, !DIExpression(), !2826)
    #dbg_value(i64 %Aso.0449, !2874, !DIExpression(), !2826)
    #dbg_value(i64 %Asu.0448, !2876, !DIExpression(), !2826)
  %xor = xor i64 %Ama.0457, %Asa.0452, !dbg !2880
  %xor25 = xor i64 %xor, %Aka.0462, !dbg !2883
  %xor26 = xor i64 %xor25, %Aga.0467, !dbg !2884
  %xor27 = xor i64 %xor26, %Aba.0472, !dbg !2885
    #dbg_value(i64 %xor27, !2886, !DIExpression(), !2826)
  %xor28 = xor i64 %Ame.0456, %Ase.0451, !dbg !2887
  %xor29 = xor i64 %xor28, %Ake.0461, !dbg !2888
  %xor30 = xor i64 %xor29, %Age.0466, !dbg !2889
  %xor31 = xor i64 %xor30, %Abe.0471, !dbg !2890
    #dbg_value(i64 %xor31, !2891, !DIExpression(), !2826)
  %xor32 = xor i64 %Ami.0455, %Asi.0450, !dbg !2892
  %xor33 = xor i64 %xor32, %Aki.0460, !dbg !2893
  %xor34 = xor i64 %xor33, %Agi.0465, !dbg !2894
  %xor35 = xor i64 %xor34, %Abi.0470, !dbg !2895
    #dbg_value(i64 %xor35, !2896, !DIExpression(), !2826)
  %xor36 = xor i64 %Amo.0454, %Aso.0449, !dbg !2897
  %xor37 = xor i64 %xor36, %Ako.0459, !dbg !2898
  %xor38 = xor i64 %xor37, %Ago.0464, !dbg !2899
  %xor39 = xor i64 %xor38, %Abo.0469, !dbg !2900
    #dbg_value(i64 %xor39, !2901, !DIExpression(), !2826)
  %xor40 = xor i64 %Amu.0453, %Asu.0448, !dbg !2902
  %xor41 = xor i64 %xor40, %Aku.0458, !dbg !2903
  %xor42 = xor i64 %xor41, %Agu.0463, !dbg !2904
  %xor43 = xor i64 %xor42, %Abu.0468, !dbg !2905
    #dbg_value(i64 %xor43, !2906, !DIExpression(), !2826)
  %25 = shl i64 %xor31, 1, !dbg !2907
  %26 = lshr i64 %xor31, 63, !dbg !2907
  %27 = or i64 %25, %26, !dbg !2907
  %xor45 = xor i64 %27, %xor43, !dbg !2908
    #dbg_value(i64 %xor45, !2909, !DIExpression(), !2826)
  %28 = shl i64 %xor35, 1, !dbg !2910
  %29 = lshr i64 %xor35, 63, !dbg !2910
  %30 = or i64 %28, %29, !dbg !2910
  %xor49 = xor i64 %xor27, %30, !dbg !2911
    #dbg_value(i64 %xor49, !2912, !DIExpression(), !2826)
  %31 = shl i64 %xor39, 1, !dbg !2913
  %32 = lshr i64 %xor39, 63, !dbg !2913
  %33 = or i64 %31, %32, !dbg !2913
  %xor53 = xor i64 %xor31, %33, !dbg !2914
    #dbg_value(i64 %xor53, !2915, !DIExpression(), !2826)
  %34 = shl i64 %xor43, 1, !dbg !2916
  %35 = lshr i64 %xor43, 63, !dbg !2916
  %36 = or i64 %34, %35, !dbg !2916
  %xor57 = xor i64 %xor35, %36, !dbg !2917
    #dbg_value(i64 %xor57, !2918, !DIExpression(), !2826)
  %37 = shl i64 %xor27, 1, !dbg !2919
  %38 = lshr i64 %xor27, 63, !dbg !2919
  %39 = or i64 %37, %38, !dbg !2919
  %xor61 = xor i64 %39, %xor39, !dbg !2920
    #dbg_value(i64 %xor61, !2921, !DIExpression(), !2826)
  %xor62 = xor i64 %xor45, %Aba.0472, !dbg !2922
    #dbg_value(i64 %xor62, !2828, !DIExpression(), !2826)
    #dbg_value(i64 %xor62, !2886, !DIExpression(), !2826)
  %xor63 = xor i64 %xor49, %Age.0466, !dbg !2923
    #dbg_value(i64 %xor63, !2840, !DIExpression(), !2826)
  %40 = shl i64 %xor63, 44, !dbg !2924
  %41 = lshr i64 %xor63, 20, !dbg !2924
  %42 = or i64 %40, %41, !dbg !2924
    #dbg_value(i64 %42, !2891, !DIExpression(), !2826)
  %xor67 = xor i64 %xor53, %Aki.0460, !dbg !2925
    #dbg_value(i64 %xor67, !2852, !DIExpression(), !2826)
  %43 = shl i64 %xor67, 43, !dbg !2926
  %44 = lshr i64 %xor67, 21, !dbg !2926
  %45 = or i64 %43, %44, !dbg !2926
    #dbg_value(i64 %45, !2896, !DIExpression(), !2826)
  %xor71 = xor i64 %xor57, %Amo.0454, !dbg !2927
    #dbg_value(i64 %xor71, !2864, !DIExpression(), !2826)
  %46 = shl i64 %xor71, 21, !dbg !2928
  %47 = lshr i64 %xor71, 43, !dbg !2928
  %48 = or i64 %46, %47, !dbg !2928
    #dbg_value(i64 %48, !2901, !DIExpression(), !2826)
  %xor75 = xor i64 %xor61, %Asu.0448, !dbg !2929
    #dbg_value(i64 %xor75, !2876, !DIExpression(), !2826)
  %49 = shl i64 %xor75, 14, !dbg !2930
  %50 = lshr i64 %xor75, 50, !dbg !2930
  %51 = or i64 %49, %50, !dbg !2930
    #dbg_value(i64 %51, !2906, !DIExpression(), !2826)
  %not = xor i64 %42, -1, !dbg !2931
  %and = and i64 %45, %not, !dbg !2932
    #dbg_value(!DIArgList(i64 %xor62, i64 %and), !2933, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !2826)
  %arrayidx80 = getelementptr inbounds nuw [24 x i64], ptr @pqcrystals_dilithium_fips202_ref_KeccakF_RoundConstants, i32 0, i32 %round.0473, !dbg !2934
  %52 = load i64, ptr %arrayidx80, align 8, !dbg !2934
  %53 = xor i64 %and, %52, !dbg !2935
  %xor81 = xor i64 %53, %xor62, !dbg !2935
    #dbg_value(i64 %xor81, !2933, !DIExpression(), !2826)
  %not82 = xor i64 %45, -1, !dbg !2936
  %and83 = and i64 %48, %not82, !dbg !2937
  %xor84 = xor i64 %42, %and83, !dbg !2938
    #dbg_value(i64 %xor84, !2939, !DIExpression(), !2826)
  %not85 = xor i64 %48, -1, !dbg !2940
  %and86 = and i64 %51, %not85, !dbg !2941
  %xor87 = xor i64 %and86, %45, !dbg !2942
    #dbg_value(i64 %xor87, !2943, !DIExpression(), !2826)
  %not88 = xor i64 %51, -1, !dbg !2944
  %and89 = and i64 %xor62, %not88, !dbg !2945
  %xor90 = xor i64 %and89, %48, !dbg !2946
    #dbg_value(i64 %xor90, !2947, !DIExpression(), !2826)
  %not91 = xor i64 %xor62, -1, !dbg !2948
  %and92 = and i64 %42, %not91, !dbg !2949
  %xor93 = xor i64 %51, %and92, !dbg !2950
    #dbg_value(i64 %xor93, !2951, !DIExpression(), !2826)
  %xor94 = xor i64 %xor57, %Abo.0469, !dbg !2952
    #dbg_value(i64 %xor94, !2834, !DIExpression(), !2826)
  %54 = shl i64 %xor94, 28, !dbg !2953
  %55 = lshr i64 %xor94, 36, !dbg !2953
  %56 = or i64 %54, %55, !dbg !2953
    #dbg_value(i64 %56, !2886, !DIExpression(), !2826)
  %xor98 = xor i64 %xor61, %Agu.0463, !dbg !2954
    #dbg_value(i64 %xor98, !2846, !DIExpression(), !2826)
  %57 = shl i64 %xor98, 20, !dbg !2955
  %58 = lshr i64 %xor98, 44, !dbg !2955
  %59 = or i64 %57, %58, !dbg !2955
    #dbg_value(i64 %59, !2891, !DIExpression(), !2826)
  %xor102 = xor i64 %xor45, %Aka.0462, !dbg !2956
    #dbg_value(i64 %xor102, !2848, !DIExpression(), !2826)
  %60 = shl i64 %xor102, 3, !dbg !2957
  %61 = lshr i64 %xor102, 61, !dbg !2957
  %62 = or i64 %60, %61, !dbg !2957
    #dbg_value(i64 %62, !2896, !DIExpression(), !2826)
  %xor106 = xor i64 %xor49, %Ame.0456, !dbg !2958
    #dbg_value(i64 %xor106, !2860, !DIExpression(), !2826)
  %63 = shl i64 %xor106, 45, !dbg !2959
  %64 = lshr i64 %xor106, 19, !dbg !2959
  %65 = or i64 %63, %64, !dbg !2959
    #dbg_value(i64 %65, !2901, !DIExpression(), !2826)
  %xor110 = xor i64 %xor53, %Asi.0450, !dbg !2960
    #dbg_value(i64 %xor110, !2872, !DIExpression(), !2826)
  %66 = shl i64 %xor110, 61, !dbg !2961
  %67 = lshr i64 %xor110, 3, !dbg !2961
  %68 = or i64 %66, %67, !dbg !2961
    #dbg_value(i64 %68, !2906, !DIExpression(), !2826)
  %not114 = xor i64 %59, -1, !dbg !2962
  %and115 = and i64 %62, %not114, !dbg !2963
  %xor116 = xor i64 %and115, %56, !dbg !2964
    #dbg_value(i64 %xor116, !2965, !DIExpression(), !2826)
  %not117 = xor i64 %62, -1, !dbg !2966
  %and118 = and i64 %65, %not117, !dbg !2967
  %xor119 = xor i64 %59, %and118, !dbg !2968
    #dbg_value(i64 %xor119, !2969, !DIExpression(), !2826)
  %not120 = xor i64 %65, -1, !dbg !2970
  %and121 = and i64 %68, %not120, !dbg !2971
  %xor122 = xor i64 %and121, %62, !dbg !2972
    #dbg_value(i64 %xor122, !2973, !DIExpression(), !2826)
  %not123 = xor i64 %68, -1, !dbg !2974
  %and124 = and i64 %56, %not123, !dbg !2975
  %xor125 = xor i64 %65, %and124, !dbg !2976
    #dbg_value(i64 %xor125, !2977, !DIExpression(), !2826)
  %not126 = xor i64 %56, -1, !dbg !2978
  %and127 = and i64 %59, %not126, !dbg !2979
  %xor128 = xor i64 %and127, %68, !dbg !2980
    #dbg_value(i64 %xor128, !2981, !DIExpression(), !2826)
  %xor129 = xor i64 %xor49, %Abe.0471, !dbg !2982
    #dbg_value(i64 %xor129, !2830, !DIExpression(), !2826)
  %69 = shl i64 %xor129, 1, !dbg !2983
  %70 = lshr i64 %xor129, 63, !dbg !2983
  %71 = or i64 %69, %70, !dbg !2983
    #dbg_value(i64 %71, !2886, !DIExpression(), !2826)
  %xor133 = xor i64 %xor53, %Agi.0465, !dbg !2984
    #dbg_value(i64 %xor133, !2842, !DIExpression(), !2826)
  %72 = shl i64 %xor133, 6, !dbg !2985
  %73 = lshr i64 %xor133, 58, !dbg !2985
  %74 = or i64 %72, %73, !dbg !2985
    #dbg_value(i64 %74, !2891, !DIExpression(), !2826)
  %xor137 = xor i64 %xor57, %Ako.0459, !dbg !2986
    #dbg_value(i64 %xor137, !2854, !DIExpression(), !2826)
  %75 = shl i64 %xor137, 25, !dbg !2987
  %76 = lshr i64 %xor137, 39, !dbg !2987
  %77 = or i64 %75, %76, !dbg !2987
    #dbg_value(i64 %77, !2896, !DIExpression(), !2826)
  %xor141 = xor i64 %xor61, %Amu.0453, !dbg !2988
    #dbg_value(i64 %xor141, !2866, !DIExpression(), !2826)
  %78 = shl i64 %xor141, 8, !dbg !2989
  %79 = lshr i64 %xor141, 56, !dbg !2989
  %80 = or i64 %78, %79, !dbg !2989
    #dbg_value(i64 %80, !2901, !DIExpression(), !2826)
  %xor145 = xor i64 %xor45, %Asa.0452, !dbg !2990
    #dbg_value(i64 %xor145, !2868, !DIExpression(), !2826)
  %81 = shl i64 %xor145, 18, !dbg !2991
  %82 = lshr i64 %xor145, 46, !dbg !2991
  %83 = or i64 %81, %82, !dbg !2991
    #dbg_value(i64 %83, !2906, !DIExpression(), !2826)
  %not149 = xor i64 %74, -1, !dbg !2992
  %and150 = and i64 %77, %not149, !dbg !2993
  %xor151 = xor i64 %71, %and150, !dbg !2994
    #dbg_value(i64 %xor151, !2995, !DIExpression(), !2826)
  %not152 = xor i64 %77, -1, !dbg !2996
  %and153 = and i64 %80, %not152, !dbg !2997
  %xor154 = xor i64 %and153, %74, !dbg !2998
    #dbg_value(i64 %xor154, !2999, !DIExpression(), !2826)
  %not155 = xor i64 %80, -1, !dbg !3000
  %and156 = and i64 %83, %not155, !dbg !3001
  %xor157 = xor i64 %and156, %77, !dbg !3002
    #dbg_value(i64 %xor157, !3003, !DIExpression(), !2826)
  %not158 = xor i64 %83, -1, !dbg !3004
  %and159 = and i64 %71, %not158, !dbg !3005
  %xor160 = xor i64 %80, %and159, !dbg !3006
    #dbg_value(i64 %xor160, !3007, !DIExpression(), !2826)
  %not161 = xor i64 %71, -1, !dbg !3008
  %and162 = and i64 %74, %not161, !dbg !3009
  %xor163 = xor i64 %and162, %83, !dbg !3010
    #dbg_value(i64 %xor163, !3011, !DIExpression(), !2826)
  %xor164 = xor i64 %xor61, %Abu.0468, !dbg !3012
    #dbg_value(i64 %xor164, !2836, !DIExpression(), !2826)
  %84 = shl i64 %xor164, 27, !dbg !3013
  %85 = lshr i64 %xor164, 37, !dbg !3013
  %86 = or i64 %84, %85, !dbg !3013
    #dbg_value(i64 %86, !2886, !DIExpression(), !2826)
  %xor168 = xor i64 %xor45, %Aga.0467, !dbg !3014
    #dbg_value(i64 %xor168, !2838, !DIExpression(), !2826)
  %87 = shl i64 %xor168, 36, !dbg !3015
  %88 = lshr i64 %xor168, 28, !dbg !3015
  %89 = or i64 %87, %88, !dbg !3015
    #dbg_value(i64 %89, !2891, !DIExpression(), !2826)
  %xor172 = xor i64 %xor49, %Ake.0461, !dbg !3016
    #dbg_value(i64 %xor172, !2850, !DIExpression(), !2826)
  %90 = shl i64 %xor172, 10, !dbg !3017
  %91 = lshr i64 %xor172, 54, !dbg !3017
  %92 = or i64 %90, %91, !dbg !3017
    #dbg_value(i64 %92, !2896, !DIExpression(), !2826)
  %xor176 = xor i64 %xor53, %Ami.0455, !dbg !3018
    #dbg_value(i64 %xor176, !2862, !DIExpression(), !2826)
  %93 = shl i64 %xor176, 15, !dbg !3019
  %94 = lshr i64 %xor176, 49, !dbg !3019
  %95 = or i64 %93, %94, !dbg !3019
    #dbg_value(i64 %95, !2901, !DIExpression(), !2826)
  %xor180 = xor i64 %xor57, %Aso.0449, !dbg !3020
    #dbg_value(i64 %xor180, !2874, !DIExpression(), !2826)
  %96 = shl i64 %xor180, 56, !dbg !3021
  %97 = lshr i64 %xor180, 8, !dbg !3021
  %98 = or i64 %96, %97, !dbg !3021
    #dbg_value(i64 %98, !2906, !DIExpression(), !2826)
  %not184 = xor i64 %89, -1, !dbg !3022
  %and185 = and i64 %92, %not184, !dbg !3023
  %xor186 = xor i64 %86, %and185, !dbg !3024
    #dbg_value(i64 %xor186, !3025, !DIExpression(), !2826)
  %not187 = xor i64 %92, -1, !dbg !3026
  %and188 = and i64 %95, %not187, !dbg !3027
  %xor189 = xor i64 %and188, %89, !dbg !3028
    #dbg_value(i64 %xor189, !3029, !DIExpression(), !2826)
  %not190 = xor i64 %95, -1, !dbg !3030
  %and191 = and i64 %98, %not190, !dbg !3031
  %xor192 = xor i64 %92, %and191, !dbg !3032
    #dbg_value(i64 %xor192, !3033, !DIExpression(), !2826)
  %not193 = xor i64 %98, -1, !dbg !3034
  %and194 = and i64 %86, %not193, !dbg !3035
  %xor195 = xor i64 %and194, %95, !dbg !3036
    #dbg_value(i64 %xor195, !3037, !DIExpression(), !2826)
  %not196 = xor i64 %86, -1, !dbg !3038
  %and197 = and i64 %89, %not196, !dbg !3039
  %xor198 = xor i64 %and197, %98, !dbg !3040
    #dbg_value(i64 %xor198, !3041, !DIExpression(), !2826)
  %xor199 = xor i64 %xor53, %Abi.0470, !dbg !3042
    #dbg_value(i64 %xor199, !2832, !DIExpression(), !2826)
  %99 = shl i64 %xor199, 62, !dbg !3043
  %100 = lshr i64 %xor199, 2, !dbg !3043
  %101 = or i64 %99, %100, !dbg !3043
    #dbg_value(i64 %101, !2886, !DIExpression(), !2826)
  %xor203 = xor i64 %xor57, %Ago.0464, !dbg !3044
    #dbg_value(i64 %xor203, !2844, !DIExpression(), !2826)
  %102 = shl i64 %xor203, 55, !dbg !3045
  %103 = lshr i64 %xor203, 9, !dbg !3045
  %104 = or i64 %102, %103, !dbg !3045
    #dbg_value(i64 %104, !2891, !DIExpression(), !2826)
  %xor207 = xor i64 %xor61, %Aku.0458, !dbg !3046
    #dbg_value(i64 %xor207, !2856, !DIExpression(), !2826)
  %105 = shl i64 %xor207, 39, !dbg !3047
  %106 = lshr i64 %xor207, 25, !dbg !3047
  %107 = or i64 %105, %106, !dbg !3047
    #dbg_value(i64 %107, !2896, !DIExpression(), !2826)
  %xor211 = xor i64 %xor45, %Ama.0457, !dbg !3048
    #dbg_value(i64 %xor211, !2858, !DIExpression(), !2826)
  %108 = shl i64 %xor211, 41, !dbg !3049
  %109 = lshr i64 %xor211, 23, !dbg !3049
  %110 = or i64 %108, %109, !dbg !3049
    #dbg_value(i64 %110, !2901, !DIExpression(), !2826)
  %xor215 = xor i64 %xor49, %Ase.0451, !dbg !3050
    #dbg_value(i64 %xor215, !2870, !DIExpression(), !2826)
  %111 = shl i64 %xor215, 2, !dbg !3051
  %112 = lshr i64 %xor215, 62, !dbg !3051
  %113 = or i64 %111, %112, !dbg !3051
    #dbg_value(i64 %113, !2906, !DIExpression(), !2826)
  %not219 = xor i64 %104, -1, !dbg !3052
  %and220 = and i64 %107, %not219, !dbg !3053
  %xor221 = xor i64 %and220, %101, !dbg !3054
    #dbg_value(i64 %xor221, !3055, !DIExpression(), !2826)
  %not222 = xor i64 %107, -1, !dbg !3056
  %and223 = and i64 %110, %not222, !dbg !3057
  %xor224 = xor i64 %and223, %104, !dbg !3058
    #dbg_value(i64 %xor224, !3059, !DIExpression(), !2826)
  %not225 = xor i64 %110, -1, !dbg !3060
  %and226 = and i64 %113, %not225, !dbg !3061
  %xor227 = xor i64 %107, %and226, !dbg !3062
    #dbg_value(i64 %xor227, !3063, !DIExpression(), !2826)
  %not228 = xor i64 %113, -1, !dbg !3064
  %and229 = and i64 %101, %not228, !dbg !3065
  %xor230 = xor i64 %and229, %110, !dbg !3066
    #dbg_value(i64 %xor230, !3067, !DIExpression(), !2826)
  %not231 = xor i64 %101, -1, !dbg !3068
  %and232 = and i64 %104, %not231, !dbg !3069
  %xor233 = xor i64 %113, %and232, !dbg !3070
    #dbg_value(i64 %xor233, !3071, !DIExpression(), !2826)
  %xor234 = xor i64 %xor186, %xor151, !dbg !3072
  %xor235 = xor i64 %xor234, %xor116, !dbg !3073
  %xor236 = xor i64 %xor235, %xor221, !dbg !3074
  %xor237 = xor i64 %xor236, %xor81, !dbg !3075
    #dbg_value(i64 %xor237, !2886, !DIExpression(), !2826)
  %xor238 = xor i64 %xor119, %xor84, !dbg !3076
  %xor239 = xor i64 %xor238, %xor189, !dbg !3077
  %xor240 = xor i64 %xor239, %xor154, !dbg !3078
  %xor241 = xor i64 %xor240, %xor224, !dbg !3079
    #dbg_value(i64 %xor241, !2891, !DIExpression(), !2826)
  %xor242 = xor i64 %xor122, %xor192, !dbg !3080
  %xor243 = xor i64 %xor242, %xor227, !dbg !3081
  %xor244 = xor i64 %xor243, %xor87, !dbg !3082
  %xor245 = xor i64 %xor244, %xor157, !dbg !3083
    #dbg_value(i64 %xor245, !2896, !DIExpression(), !2826)
  %xor246 = xor i64 %xor160, %xor125, !dbg !3084
  %xor247 = xor i64 %xor246, %xor230, !dbg !3085
  %xor248 = xor i64 %xor247, %xor90, !dbg !3086
  %xor249 = xor i64 %xor248, %xor195, !dbg !3087
    #dbg_value(i64 %xor249, !2901, !DIExpression(), !2826)
  %xor250 = xor i64 %xor93, %xor233, !dbg !3088
  %xor251 = xor i64 %xor250, %xor163, !dbg !3089
  %xor252 = xor i64 %xor251, %xor128, !dbg !3090
  %xor253 = xor i64 %xor252, %xor198, !dbg !3091
    #dbg_value(i64 %xor253, !2906, !DIExpression(), !2826)
  %114 = shl i64 %xor241, 1, !dbg !3092
  %115 = lshr i64 %xor241, 63, !dbg !3092
  %116 = or i64 %114, %115, !dbg !3092
  %xor257 = xor i64 %xor253, %116, !dbg !3093
    #dbg_value(i64 %xor257, !2909, !DIExpression(), !2826)
  %117 = shl i64 %xor245, 1, !dbg !3094
  %118 = lshr i64 %xor245, 63, !dbg !3094
  %119 = or i64 %117, %118, !dbg !3094
  %xor261 = xor i64 %xor237, %119, !dbg !3095
    #dbg_value(i64 %xor261, !2912, !DIExpression(), !2826)
  %120 = shl i64 %xor249, 1, !dbg !3096
  %121 = lshr i64 %xor249, 63, !dbg !3096
  %122 = or i64 %120, %121, !dbg !3096
  %xor265 = xor i64 %122, %xor241, !dbg !3097
    #dbg_value(i64 %xor265, !2915, !DIExpression(), !2826)
  %123 = shl i64 %xor253, 1, !dbg !3098
  %124 = lshr i64 %xor253, 63, !dbg !3098
  %125 = or i64 %123, %124, !dbg !3098
  %xor269 = xor i64 %125, %xor245, !dbg !3099
    #dbg_value(i64 %xor269, !2918, !DIExpression(), !2826)
  %126 = shl i64 %xor237, 1, !dbg !3100
  %127 = lshr i64 %xor237, 63, !dbg !3100
  %128 = or i64 %126, %127, !dbg !3100
  %xor273 = xor i64 %128, %xor249, !dbg !3101
    #dbg_value(i64 %xor273, !2921, !DIExpression(), !2826)
  %xor274 = xor i64 %xor81, %xor257, !dbg !3102
    #dbg_value(i64 %xor274, !2933, !DIExpression(), !2826)
    #dbg_value(i64 %xor274, !2886, !DIExpression(), !2826)
  %xor275 = xor i64 %xor261, %xor119, !dbg !3103
    #dbg_value(i64 %xor275, !2969, !DIExpression(), !2826)
  %129 = shl i64 %xor275, 44, !dbg !3104
  %130 = lshr i64 %xor275, 20, !dbg !3104
  %131 = or i64 %129, %130, !dbg !3104
    #dbg_value(i64 %131, !2891, !DIExpression(), !2826)
  %xor279 = xor i64 %xor265, %xor157, !dbg !3105
    #dbg_value(i64 %xor279, !3003, !DIExpression(), !2826)
  %132 = shl i64 %xor279, 43, !dbg !3106
  %133 = lshr i64 %xor279, 21, !dbg !3106
  %134 = or i64 %132, %133, !dbg !3106
    #dbg_value(i64 %134, !2896, !DIExpression(), !2826)
  %xor283 = xor i64 %xor269, %xor195, !dbg !3107
    #dbg_value(i64 %xor283, !3037, !DIExpression(), !2826)
  %135 = shl i64 %xor283, 21, !dbg !3108
  %136 = lshr i64 %xor283, 43, !dbg !3108
  %137 = or i64 %135, %136, !dbg !3108
    #dbg_value(i64 %137, !2901, !DIExpression(), !2826)
  %xor287 = xor i64 %xor273, %xor233, !dbg !3109
    #dbg_value(i64 %xor287, !3071, !DIExpression(), !2826)
  %138 = shl i64 %xor287, 14, !dbg !3110
  %139 = lshr i64 %xor287, 50, !dbg !3110
  %140 = or i64 %138, %139, !dbg !3110
    #dbg_value(i64 %140, !2906, !DIExpression(), !2826)
  %not291 = xor i64 %131, -1, !dbg !3111
  %and292 = and i64 %134, %not291, !dbg !3112
    #dbg_value(!DIArgList(i64 %xor274, i64 %and292), !2828, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !2826)
  %add = or disjoint i32 %round.0473, 1, !dbg !3113
  %arrayidx294 = getelementptr inbounds nuw [24 x i64], ptr @pqcrystals_dilithium_fips202_ref_KeccakF_RoundConstants, i32 0, i32 %add, !dbg !3114
  %141 = load i64, ptr %arrayidx294, align 8, !dbg !3114
  %142 = xor i64 %141, %and292, !dbg !3115
  %xor295 = xor i64 %142, %xor274, !dbg !3115
    #dbg_value(i64 %xor295, !2828, !DIExpression(), !2826)
  %not296 = xor i64 %134, -1, !dbg !3116
  %and297 = and i64 %137, %not296, !dbg !3117
  %xor298 = xor i64 %131, %and297, !dbg !3118
    #dbg_value(i64 %xor298, !2830, !DIExpression(), !2826)
  %not299 = xor i64 %137, -1, !dbg !3119
  %and300 = and i64 %140, %not299, !dbg !3120
  %xor301 = xor i64 %and300, %134, !dbg !3121
    #dbg_value(i64 %xor301, !2832, !DIExpression(), !2826)
  %not302 = xor i64 %140, -1, !dbg !3122
  %and303 = and i64 %xor274, %not302, !dbg !3123
  %xor304 = xor i64 %and303, %137, !dbg !3124
    #dbg_value(i64 %xor304, !2834, !DIExpression(), !2826)
  %not305 = xor i64 %xor274, -1, !dbg !3125
  %and306 = and i64 %131, %not305, !dbg !3126
  %xor307 = xor i64 %140, %and306, !dbg !3127
    #dbg_value(i64 %xor307, !2836, !DIExpression(), !2826)
  %xor308 = xor i64 %xor269, %xor90, !dbg !3128
    #dbg_value(i64 %xor308, !2947, !DIExpression(), !2826)
  %143 = shl i64 %xor308, 28, !dbg !3129
  %144 = lshr i64 %xor308, 36, !dbg !3129
  %145 = or i64 %143, %144, !dbg !3129
    #dbg_value(i64 %145, !2886, !DIExpression(), !2826)
  %xor312 = xor i64 %xor273, %xor128, !dbg !3130
    #dbg_value(i64 %xor312, !2981, !DIExpression(), !2826)
  %146 = shl i64 %xor312, 20, !dbg !3131
  %147 = lshr i64 %xor312, 44, !dbg !3131
  %148 = or i64 %146, %147, !dbg !3131
    #dbg_value(i64 %148, !2891, !DIExpression(), !2826)
  %xor316 = xor i64 %xor257, %xor151, !dbg !3132
    #dbg_value(i64 %xor316, !2995, !DIExpression(), !2826)
  %149 = shl i64 %xor316, 3, !dbg !3133
  %150 = lshr i64 %xor316, 61, !dbg !3133
  %151 = or i64 %149, %150, !dbg !3133
    #dbg_value(i64 %151, !2896, !DIExpression(), !2826)
  %xor320 = xor i64 %xor261, %xor189, !dbg !3134
    #dbg_value(i64 %xor320, !3029, !DIExpression(), !2826)
  %152 = shl i64 %xor320, 45, !dbg !3135
  %153 = lshr i64 %xor320, 19, !dbg !3135
  %154 = or i64 %152, %153, !dbg !3135
    #dbg_value(i64 %154, !2901, !DIExpression(), !2826)
  %xor324 = xor i64 %xor265, %xor227, !dbg !3136
    #dbg_value(i64 %xor324, !3063, !DIExpression(), !2826)
  %155 = shl i64 %xor324, 61, !dbg !3137
  %156 = lshr i64 %xor324, 3, !dbg !3137
  %157 = or i64 %155, %156, !dbg !3137
    #dbg_value(i64 %157, !2906, !DIExpression(), !2826)
  %not328 = xor i64 %148, -1, !dbg !3138
  %and329 = and i64 %151, %not328, !dbg !3139
  %xor330 = xor i64 %and329, %145, !dbg !3140
    #dbg_value(i64 %xor330, !2838, !DIExpression(), !2826)
  %not331 = xor i64 %151, -1, !dbg !3141
  %and332 = and i64 %154, %not331, !dbg !3142
  %xor333 = xor i64 %148, %and332, !dbg !3143
    #dbg_value(i64 %xor333, !2840, !DIExpression(), !2826)
  %not334 = xor i64 %154, -1, !dbg !3144
  %and335 = and i64 %157, %not334, !dbg !3145
  %xor336 = xor i64 %and335, %151, !dbg !3146
    #dbg_value(i64 %xor336, !2842, !DIExpression(), !2826)
  %not337 = xor i64 %157, -1, !dbg !3147
  %and338 = and i64 %145, %not337, !dbg !3148
  %xor339 = xor i64 %154, %and338, !dbg !3149
    #dbg_value(i64 %xor339, !2844, !DIExpression(), !2826)
  %not340 = xor i64 %145, -1, !dbg !3150
  %and341 = and i64 %148, %not340, !dbg !3151
  %xor342 = xor i64 %and341, %157, !dbg !3152
    #dbg_value(i64 %xor342, !2846, !DIExpression(), !2826)
  %xor343 = xor i64 %xor261, %xor84, !dbg !3153
    #dbg_value(i64 %xor343, !2939, !DIExpression(), !2826)
  %158 = shl i64 %xor343, 1, !dbg !3154
  %159 = lshr i64 %xor343, 63, !dbg !3154
  %160 = or i64 %158, %159, !dbg !3154
    #dbg_value(i64 %160, !2886, !DIExpression(), !2826)
  %xor347 = xor i64 %xor265, %xor122, !dbg !3155
    #dbg_value(i64 %xor347, !2973, !DIExpression(), !2826)
  %161 = shl i64 %xor347, 6, !dbg !3156
  %162 = lshr i64 %xor347, 58, !dbg !3156
  %163 = or i64 %161, %162, !dbg !3156
    #dbg_value(i64 %163, !2891, !DIExpression(), !2826)
  %xor351 = xor i64 %xor269, %xor160, !dbg !3157
    #dbg_value(i64 %xor351, !3007, !DIExpression(), !2826)
  %164 = shl i64 %xor351, 25, !dbg !3158
  %165 = lshr i64 %xor351, 39, !dbg !3158
  %166 = or i64 %164, %165, !dbg !3158
    #dbg_value(i64 %166, !2896, !DIExpression(), !2826)
  %xor355 = xor i64 %xor273, %xor198, !dbg !3159
    #dbg_value(i64 %xor355, !3041, !DIExpression(), !2826)
  %167 = shl i64 %xor355, 8, !dbg !3160
  %168 = lshr i64 %xor355, 56, !dbg !3160
  %169 = or i64 %167, %168, !dbg !3160
    #dbg_value(i64 %169, !2901, !DIExpression(), !2826)
  %xor359 = xor i64 %xor257, %xor221, !dbg !3161
    #dbg_value(i64 %xor359, !3055, !DIExpression(), !2826)
  %170 = shl i64 %xor359, 18, !dbg !3162
  %171 = lshr i64 %xor359, 46, !dbg !3162
  %172 = or i64 %170, %171, !dbg !3162
    #dbg_value(i64 %172, !2906, !DIExpression(), !2826)
  %not363 = xor i64 %163, -1, !dbg !3163
  %and364 = and i64 %166, %not363, !dbg !3164
  %xor365 = xor i64 %160, %and364, !dbg !3165
    #dbg_value(i64 %xor365, !2848, !DIExpression(), !2826)
  %not366 = xor i64 %166, -1, !dbg !3166
  %and367 = and i64 %169, %not366, !dbg !3167
  %xor368 = xor i64 %and367, %163, !dbg !3168
    #dbg_value(i64 %xor368, !2850, !DIExpression(), !2826)
  %not369 = xor i64 %169, -1, !dbg !3169
  %and370 = and i64 %172, %not369, !dbg !3170
  %xor371 = xor i64 %and370, %166, !dbg !3171
    #dbg_value(i64 %xor371, !2852, !DIExpression(), !2826)
  %not372 = xor i64 %172, -1, !dbg !3172
  %and373 = and i64 %160, %not372, !dbg !3173
  %xor374 = xor i64 %169, %and373, !dbg !3174
    #dbg_value(i64 %xor374, !2854, !DIExpression(), !2826)
  %not375 = xor i64 %160, -1, !dbg !3175
  %and376 = and i64 %163, %not375, !dbg !3176
  %xor377 = xor i64 %and376, %172, !dbg !3177
    #dbg_value(i64 %xor377, !2856, !DIExpression(), !2826)
  %xor378 = xor i64 %xor273, %xor93, !dbg !3178
    #dbg_value(i64 %xor378, !2951, !DIExpression(), !2826)
  %173 = shl i64 %xor378, 27, !dbg !3179
  %174 = lshr i64 %xor378, 37, !dbg !3179
  %175 = or i64 %173, %174, !dbg !3179
    #dbg_value(i64 %175, !2886, !DIExpression(), !2826)
  %xor382 = xor i64 %xor257, %xor116, !dbg !3180
    #dbg_value(i64 %xor382, !2965, !DIExpression(), !2826)
  %176 = shl i64 %xor382, 36, !dbg !3181
  %177 = lshr i64 %xor382, 28, !dbg !3181
  %178 = or i64 %176, %177, !dbg !3181
    #dbg_value(i64 %178, !2891, !DIExpression(), !2826)
  %xor386 = xor i64 %xor261, %xor154, !dbg !3182
    #dbg_value(i64 %xor386, !2999, !DIExpression(), !2826)
  %179 = shl i64 %xor386, 10, !dbg !3183
  %180 = lshr i64 %xor386, 54, !dbg !3183
  %181 = or i64 %179, %180, !dbg !3183
    #dbg_value(i64 %181, !2896, !DIExpression(), !2826)
  %xor390 = xor i64 %xor265, %xor192, !dbg !3184
    #dbg_value(i64 %xor390, !3033, !DIExpression(), !2826)
  %182 = shl i64 %xor390, 15, !dbg !3185
  %183 = lshr i64 %xor390, 49, !dbg !3185
  %184 = or i64 %182, %183, !dbg !3185
    #dbg_value(i64 %184, !2901, !DIExpression(), !2826)
  %xor394 = xor i64 %xor269, %xor230, !dbg !3186
    #dbg_value(i64 %xor394, !3067, !DIExpression(), !2826)
  %185 = shl i64 %xor394, 56, !dbg !3187
  %186 = lshr i64 %xor394, 8, !dbg !3187
  %187 = or i64 %185, %186, !dbg !3187
    #dbg_value(i64 %187, !2906, !DIExpression(), !2826)
  %not398 = xor i64 %178, -1, !dbg !3188
  %and399 = and i64 %181, %not398, !dbg !3189
  %xor400 = xor i64 %175, %and399, !dbg !3190
    #dbg_value(i64 %xor400, !2858, !DIExpression(), !2826)
  %not401 = xor i64 %181, -1, !dbg !3191
  %and402 = and i64 %184, %not401, !dbg !3192
  %xor403 = xor i64 %and402, %178, !dbg !3193
    #dbg_value(i64 %xor403, !2860, !DIExpression(), !2826)
  %not404 = xor i64 %184, -1, !dbg !3194
  %and405 = and i64 %187, %not404, !dbg !3195
  %xor406 = xor i64 %181, %and405, !dbg !3196
    #dbg_value(i64 %xor406, !2862, !DIExpression(), !2826)
  %not407 = xor i64 %187, -1, !dbg !3197
  %and408 = and i64 %175, %not407, !dbg !3198
  %xor409 = xor i64 %and408, %184, !dbg !3199
    #dbg_value(i64 %xor409, !2864, !DIExpression(), !2826)
  %not410 = xor i64 %175, -1, !dbg !3200
  %and411 = and i64 %178, %not410, !dbg !3201
  %xor412 = xor i64 %and411, %187, !dbg !3202
    #dbg_value(i64 %xor412, !2866, !DIExpression(), !2826)
  %xor413 = xor i64 %xor265, %xor87, !dbg !3203
    #dbg_value(i64 %xor413, !2943, !DIExpression(), !2826)
  %188 = shl i64 %xor413, 62, !dbg !3204
  %189 = lshr i64 %xor413, 2, !dbg !3204
  %190 = or i64 %188, %189, !dbg !3204
    #dbg_value(i64 %190, !2886, !DIExpression(), !2826)
  %xor417 = xor i64 %xor269, %xor125, !dbg !3205
    #dbg_value(i64 %xor417, !2977, !DIExpression(), !2826)
  %191 = shl i64 %xor417, 55, !dbg !3206
  %192 = lshr i64 %xor417, 9, !dbg !3206
  %193 = or i64 %191, %192, !dbg !3206
    #dbg_value(i64 %193, !2891, !DIExpression(), !2826)
  %xor421 = xor i64 %xor273, %xor163, !dbg !3207
    #dbg_value(i64 %xor421, !3011, !DIExpression(), !2826)
  %194 = shl i64 %xor421, 39, !dbg !3208
  %195 = lshr i64 %xor421, 25, !dbg !3208
  %196 = or i64 %194, %195, !dbg !3208
    #dbg_value(i64 %196, !2896, !DIExpression(), !2826)
  %xor425 = xor i64 %xor257, %xor186, !dbg !3209
    #dbg_value(i64 %xor425, !3025, !DIExpression(), !2826)
  %197 = shl i64 %xor425, 41, !dbg !3210
  %198 = lshr i64 %xor425, 23, !dbg !3210
  %199 = or i64 %197, %198, !dbg !3210
    #dbg_value(i64 %199, !2901, !DIExpression(), !2826)
  %xor429 = xor i64 %xor261, %xor224, !dbg !3211
    #dbg_value(i64 %xor429, !3059, !DIExpression(), !2826)
  %200 = shl i64 %xor429, 2, !dbg !3212
  %201 = lshr i64 %xor429, 62, !dbg !3212
  %202 = or i64 %200, %201, !dbg !3212
    #dbg_value(i64 %202, !2906, !DIExpression(), !2826)
  %not433 = xor i64 %193, -1, !dbg !3213
  %and434 = and i64 %196, %not433, !dbg !3214
  %xor435 = xor i64 %and434, %190, !dbg !3215
    #dbg_value(i64 %xor435, !2868, !DIExpression(), !2826)
  %not436 = xor i64 %196, -1, !dbg !3216
  %and437 = and i64 %199, %not436, !dbg !3217
  %xor438 = xor i64 %and437, %193, !dbg !3218
    #dbg_value(i64 %xor438, !2870, !DIExpression(), !2826)
  %not439 = xor i64 %199, -1, !dbg !3219
  %and440 = and i64 %202, %not439, !dbg !3220
  %xor441 = xor i64 %196, %and440, !dbg !3221
    #dbg_value(i64 %xor441, !2872, !DIExpression(), !2826)
  %not442 = xor i64 %202, -1, !dbg !3222
  %and443 = and i64 %190, %not442, !dbg !3223
  %xor444 = xor i64 %and443, %199, !dbg !3224
    #dbg_value(i64 %xor444, !2874, !DIExpression(), !2826)
  %not445 = xor i64 %190, -1, !dbg !3225
  %and446 = and i64 %193, %not445, !dbg !3226
  %xor447 = xor i64 %202, %and446, !dbg !3227
    #dbg_value(i64 %xor447, !2876, !DIExpression(), !2826)
  %add448 = add nuw nsw i32 %round.0473, 2, !dbg !3228
    #dbg_value(i32 %add448, !2877, !DIExpression(), !2826)
  %cmp = icmp samesign ult i32 %round.0473, 22, !dbg !3229
  br i1 %cmp, label %for.body, label %for.end, !dbg !2878, !llvm.loop !3230

for.end:                                          ; preds = %for.body
  store i64 %xor295, ptr %state, align 8, !dbg !3232
  store i64 %xor298, ptr %arrayidx1, align 8, !dbg !3233
  store i64 %xor301, ptr %arrayidx2, align 8, !dbg !3234
  store i64 %xor304, ptr %arrayidx3, align 8, !dbg !3235
  store i64 %xor307, ptr %arrayidx4, align 8, !dbg !3236
  store i64 %xor330, ptr %arrayidx5, align 8, !dbg !3237
  store i64 %xor333, ptr %arrayidx6, align 8, !dbg !3238
  store i64 %xor336, ptr %arrayidx7, align 8, !dbg !3239
  store i64 %xor339, ptr %arrayidx8, align 8, !dbg !3240
  store i64 %xor342, ptr %arrayidx9, align 8, !dbg !3241
  store i64 %xor365, ptr %arrayidx10, align 8, !dbg !3242
  store i64 %xor368, ptr %arrayidx11, align 8, !dbg !3243
  store i64 %xor371, ptr %arrayidx12, align 8, !dbg !3244
  store i64 %xor374, ptr %arrayidx13, align 8, !dbg !3245
  store i64 %xor377, ptr %arrayidx14, align 8, !dbg !3246
  store i64 %xor400, ptr %arrayidx15, align 8, !dbg !3247
  store i64 %xor403, ptr %arrayidx16, align 8, !dbg !3248
  store i64 %xor406, ptr %arrayidx17, align 8, !dbg !3249
  store i64 %xor409, ptr %arrayidx18, align 8, !dbg !3250
  store i64 %xor412, ptr %arrayidx19, align 8, !dbg !3251
  store i64 %xor435, ptr %arrayidx20, align 8, !dbg !3252
  store i64 %xor438, ptr %arrayidx21, align 8, !dbg !3253
  store i64 %xor441, ptr %arrayidx22, align 8, !dbg !3254
  store i64 %xor444, ptr %arrayidx23, align 8, !dbg !3255
  store i64 %xor447, ptr %arrayidx24, align 8, !dbg !3256
  ret void, !dbg !3257
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_finalize(ptr nocapture noundef %state) local_unnamed_addr #6 !dbg !3258 {
entry:
    #dbg_value(ptr %state, !3259, !DIExpression(), !3260)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3261
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3261
  %conv = trunc i64 %0 to i32, !dbg !3262
    #dbg_value(ptr %state, !438, !DIExpression(), !3263)
    #dbg_value(i32 %conv, !444, !DIExpression(), !3263)
    #dbg_value(i32 168, !445, !DIExpression(), !3263)
    #dbg_value(i8 31, !446, !DIExpression(), !3263)
  %rem.i = shl i32 %conv, 3, !dbg !3265
  %mul.i = and i32 %rem.i, 56, !dbg !3265
  %sh_prom.i = zext nneg i32 %mul.i to i64, !dbg !3266
  %shl.i = shl nuw nsw i64 31, %sh_prom.i, !dbg !3266
  %div3.i = lshr i32 %conv, 3, !dbg !3267
  %arrayidx.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i, !dbg !3268
  %1 = load i64, ptr %arrayidx.i, align 8, !dbg !3269
  %xor.i = xor i64 %shl.i, %1, !dbg !3269
  store i64 %xor.i, ptr %arrayidx.i, align 8, !dbg !3269
  %arrayidx2.i = getelementptr i8, ptr %state, i32 160, !dbg !3270
  %2 = load i64, ptr %arrayidx2.i, align 8, !dbg !3271
  %xor3.i = xor i64 %2, -9223372036854775808, !dbg !3271
  store i64 %xor3.i, ptr %arrayidx2.i, align 8, !dbg !3271
  store i64 168, ptr %arrayidx, align 8, !dbg !3272
  ret void, !dbg !3273
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_squeeze(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !3274 {
entry:
    #dbg_value(ptr %out, !3275, !DIExpression(), !3276)
    #dbg_value(i32 %outlen, !3277, !DIExpression(), !3276)
    #dbg_value(ptr %state, !3278, !DIExpression(), !3276)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3279
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3279
  %conv = trunc i64 %0 to i32, !dbg !3280
  %call = tail call fastcc i32 @keccak_squeeze(ptr noundef %out, i32 noundef %outlen, ptr noundef %state, i32 noundef %conv, i32 noundef 168) #10, !dbg !3281
    #dbg_value(i32 %call, !3282, !DIExpression(), !3276)
  %conv1 = zext i32 %call to i64, !dbg !3283
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !3284
  ret void, !dbg !3285
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc i32 @keccak_squeeze(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef %s, i32 noundef %pos, i32 noundef range(i32 136, 169) %r) unnamed_addr #2 !dbg !3286 {
entry:
    #dbg_value(ptr %out, !3289, !DIExpression(), !3290)
    #dbg_value(i32 %outlen, !3291, !DIExpression(), !3290)
    #dbg_value(ptr %s, !3292, !DIExpression(), !3290)
    #dbg_value(i32 %pos, !3293, !DIExpression(), !3290)
    #dbg_value(i32 %r, !3294, !DIExpression(), !3290)
  %tobool.not20 = icmp eq i32 %outlen, 0, !dbg !3295
  br i1 %tobool.not20, label %while.end, label %while.body, !dbg !3295

while.body:                                       ; preds = %entry, %for.end
  %out.addr.023 = phi ptr [ %out.addr.1.lcssa, %for.end ], [ %out, %entry ]
  %pos.addr.022 = phi i32 [ %i.0.lcssa, %for.end ], [ %pos, %entry ]
  %outlen.addr.021 = phi i32 [ %sub3, %for.end ], [ %outlen, %entry ]
    #dbg_value(ptr %out.addr.023, !3289, !DIExpression(), !3290)
    #dbg_value(i32 %pos.addr.022, !3293, !DIExpression(), !3290)
    #dbg_value(i32 %outlen.addr.021, !3291, !DIExpression(), !3290)
  %cmp = icmp eq i32 %pos.addr.022, %r, !dbg !3296
  br i1 %cmp, label %if.then, label %if.end, !dbg !3296

if.then:                                          ; preds = %while.body
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef %s) #10, !dbg !3299
    #dbg_value(i32 0, !3293, !DIExpression(), !3290)
  br label %if.end, !dbg !3301

if.end:                                           ; preds = %if.then, %while.body
  %pos.addr.1 = phi i32 [ 0, %if.then ], [ %pos.addr.022, %while.body ]
    #dbg_value(i32 %pos.addr.1, !3293, !DIExpression(), !3290)
    #dbg_value(i32 %pos.addr.1, !3302, !DIExpression(), !3290)
  %add = add i32 %pos.addr.1, %outlen.addr.021
  %0 = icmp ult i32 %r, %add, !dbg !3303
  %1 = select i1 %0, i32 %r, i32 %add, !dbg !3303
    #dbg_value(ptr %out.addr.023, !3289, !DIExpression(), !3290)
  %or.cond16 = icmp ult i32 %pos.addr.1, %1, !dbg !3305
  br i1 %or.cond16, label %for.body, label %for.end, !dbg !3305

for.body:                                         ; preds = %if.end, %for.body
  %i.018 = phi i32 [ %inc, %for.body ], [ %pos.addr.1, %if.end ]
  %out.addr.117 = phi ptr [ %incdec.ptr, %for.body ], [ %out.addr.023, %if.end ]
    #dbg_value(i32 %i.018, !3302, !DIExpression(), !3290)
    #dbg_value(ptr %out.addr.117, !3289, !DIExpression(), !3290)
  %div15 = lshr i32 %i.018, 3, !dbg !3307
  %arrayidx = getelementptr inbounds nuw i64, ptr %s, i32 %div15, !dbg !3308
  %2 = load i64, ptr %arrayidx, align 8, !dbg !3308
  %rem = shl i32 %i.018, 3, !dbg !3309
  %mul = and i32 %rem, 56, !dbg !3309
  %sh_prom = zext nneg i32 %mul to i64, !dbg !3310
  %shr = lshr i64 %2, %sh_prom, !dbg !3310
  %conv = trunc i64 %shr to i8, !dbg !3308
  %incdec.ptr = getelementptr inbounds nuw i8, ptr %out.addr.117, i32 1, !dbg !3311
    #dbg_value(ptr %incdec.ptr, !3289, !DIExpression(), !3290)
  store i8 %conv, ptr %out.addr.117, align 1, !dbg !3312
  %inc = add nuw nsw i32 %i.018, 1, !dbg !3313
    #dbg_value(i32 %inc, !3302, !DIExpression(), !3290)
  %exitcond.not = icmp eq i32 %inc, %1, !dbg !3305
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !3305, !llvm.loop !3314

for.end:                                          ; preds = %for.body, %if.end
  %out.addr.1.lcssa = phi ptr [ %out.addr.023, %if.end ], [ %incdec.ptr, %for.body ]
  %i.0.lcssa = phi i32 [ %pos.addr.1, %if.end ], [ %1, %for.body ], !dbg !3317
  %sub3 = sub i32 %add, %i.0.lcssa, !dbg !3318
    #dbg_value(ptr %out.addr.1.lcssa, !3289, !DIExpression(), !3290)
    #dbg_value(i32 %i.0.lcssa, !3293, !DIExpression(), !3290)
    #dbg_value(i32 %sub3, !3291, !DIExpression(), !3290)
  %tobool.not = icmp eq i32 %sub3, 0, !dbg !3295
  br i1 %tobool.not, label %while.end, label %while.body, !dbg !3295, !llvm.loop !3319

while.end:                                        ; preds = %for.end, %entry
  %pos.addr.0.lcssa = phi i32 [ %pos, %entry ], [ %i.0.lcssa, %for.end ]
  ret i32 %pos.addr.0.lcssa, !dbg !3321
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_absorb_once(ptr nocapture noundef initializes((0, 200)) %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3322 {
entry:
    #dbg_value(ptr %state, !3323, !DIExpression(), !3324)
    #dbg_value(ptr %in, !3325, !DIExpression(), !3324)
    #dbg_value(i32 %inlen, !3326, !DIExpression(), !3324)
  tail call fastcc void @keccak_absorb_once(ptr noundef %state, i32 noundef 168, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3327
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3328
  store i64 168, ptr %arrayidx, align 8, !dbg !3329
  ret void, !dbg !3330
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc void @keccak_absorb_once(ptr nocapture noundef initializes((0, 200)) %s, i32 noundef range(i32 72, 169) %r, ptr nocapture noundef readonly %in, i32 noundef %inlen, i8 noundef zeroext range(i8 6, 32) %p) unnamed_addr #2 !dbg !3331 {
entry:
    #dbg_value(ptr %s, !3334, !DIExpression(), !3335)
    #dbg_value(i32 %r, !3336, !DIExpression(), !3335)
    #dbg_value(ptr %in, !3337, !DIExpression(), !3335)
    #dbg_value(i32 %inlen, !3338, !DIExpression(), !3335)
    #dbg_value(i8 %p, !3339, !DIExpression(), !3335)
    #dbg_value(i32 0, !3340, !DIExpression(), !3335)
  store i64 0, ptr %s, align 8, !dbg !3341
    #dbg_value(i32 1, !3340, !DIExpression(), !3335)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !3344
  store i64 0, ptr %arrayidx.1, align 8, !dbg !3341
    #dbg_value(i32 2, !3340, !DIExpression(), !3335)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !3344
  store i64 0, ptr %arrayidx.2, align 8, !dbg !3341
    #dbg_value(i32 3, !3340, !DIExpression(), !3335)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !3344
  store i64 0, ptr %arrayidx.3, align 8, !dbg !3341
    #dbg_value(i32 4, !3340, !DIExpression(), !3335)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %s, i32 32, !dbg !3344
  store i64 0, ptr %arrayidx.4, align 8, !dbg !3341
    #dbg_value(i32 5, !3340, !DIExpression(), !3335)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %s, i32 40, !dbg !3344
  store i64 0, ptr %arrayidx.5, align 8, !dbg !3341
    #dbg_value(i32 6, !3340, !DIExpression(), !3335)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %s, i32 48, !dbg !3344
  store i64 0, ptr %arrayidx.6, align 8, !dbg !3341
    #dbg_value(i32 7, !3340, !DIExpression(), !3335)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %s, i32 56, !dbg !3344
  store i64 0, ptr %arrayidx.7, align 8, !dbg !3341
    #dbg_value(i32 8, !3340, !DIExpression(), !3335)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %s, i32 64, !dbg !3344
  store i64 0, ptr %arrayidx.8, align 8, !dbg !3341
    #dbg_value(i32 9, !3340, !DIExpression(), !3335)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %s, i32 72, !dbg !3344
  store i64 0, ptr %arrayidx.9, align 8, !dbg !3341
    #dbg_value(i32 10, !3340, !DIExpression(), !3335)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %s, i32 80, !dbg !3344
  store i64 0, ptr %arrayidx.10, align 8, !dbg !3341
    #dbg_value(i32 11, !3340, !DIExpression(), !3335)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %s, i32 88, !dbg !3344
  store i64 0, ptr %arrayidx.11, align 8, !dbg !3341
    #dbg_value(i32 12, !3340, !DIExpression(), !3335)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %s, i32 96, !dbg !3344
  store i64 0, ptr %arrayidx.12, align 8, !dbg !3341
    #dbg_value(i32 13, !3340, !DIExpression(), !3335)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %s, i32 104, !dbg !3344
  store i64 0, ptr %arrayidx.13, align 8, !dbg !3341
    #dbg_value(i32 14, !3340, !DIExpression(), !3335)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %s, i32 112, !dbg !3344
  store i64 0, ptr %arrayidx.14, align 8, !dbg !3341
    #dbg_value(i32 15, !3340, !DIExpression(), !3335)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %s, i32 120, !dbg !3344
  store i64 0, ptr %arrayidx.15, align 8, !dbg !3341
    #dbg_value(i32 16, !3340, !DIExpression(), !3335)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %s, i32 128, !dbg !3344
  store i64 0, ptr %arrayidx.16, align 8, !dbg !3341
    #dbg_value(i32 17, !3340, !DIExpression(), !3335)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %s, i32 136, !dbg !3344
  store i64 0, ptr %arrayidx.17, align 8, !dbg !3341
    #dbg_value(i32 18, !3340, !DIExpression(), !3335)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %s, i32 144, !dbg !3344
  store i64 0, ptr %arrayidx.18, align 8, !dbg !3341
    #dbg_value(i32 19, !3340, !DIExpression(), !3335)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %s, i32 152, !dbg !3344
  store i64 0, ptr %arrayidx.19, align 8, !dbg !3341
    #dbg_value(i32 20, !3340, !DIExpression(), !3335)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %s, i32 160, !dbg !3344
  store i64 0, ptr %arrayidx.20, align 8, !dbg !3341
    #dbg_value(i32 21, !3340, !DIExpression(), !3335)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %s, i32 168, !dbg !3344
  store i64 0, ptr %arrayidx.21, align 8, !dbg !3341
    #dbg_value(i32 22, !3340, !DIExpression(), !3335)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %s, i32 176, !dbg !3344
  store i64 0, ptr %arrayidx.22, align 8, !dbg !3341
    #dbg_value(i32 23, !3340, !DIExpression(), !3335)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %s, i32 184, !dbg !3344
  store i64 0, ptr %arrayidx.23, align 8, !dbg !3341
    #dbg_value(i32 24, !3340, !DIExpression(), !3335)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %s, i32 192, !dbg !3344
  store i64 0, ptr %arrayidx.24, align 8, !dbg !3341
    #dbg_value(i32 25, !3340, !DIExpression(), !3335)
  %cmp1.not34 = icmp ult i32 %inlen, %r, !dbg !3345
  br i1 %cmp1.not34, label %for.cond10.preheader, label %for.cond2.preheader.lr.ph, !dbg !3346

for.cond2.preheader.lr.ph:                        ; preds = %entry
  %div30 = lshr i32 %r, 3
  br label %for.body4.preheader, !dbg !3346

for.body4.preheader:                              ; preds = %for.end8, %for.cond2.preheader.lr.ph
  %in.addr.036 = phi ptr [ %in, %for.cond2.preheader.lr.ph ], [ %add.ptr9, %for.end8 ]
  %inlen.addr.035 = phi i32 [ %inlen, %for.cond2.preheader.lr.ph ], [ %sub, %for.end8 ]
    #dbg_value(ptr %in.addr.036, !3337, !DIExpression(), !3335)
    #dbg_value(i32 %inlen.addr.035, !3338, !DIExpression(), !3335)
    #dbg_value(i32 0, !3340, !DIExpression(), !3335)
  br label %for.body4, !dbg !3347

for.cond10.preheader:                             ; preds = %for.end8, %entry
  %inlen.addr.0.lcssa = phi i32 [ %inlen, %entry ], [ %sub, %for.end8 ]
  %in.addr.0.lcssa = phi ptr [ %in, %entry ], [ %add.ptr9, %for.end8 ]
    #dbg_value(i32 0, !3340, !DIExpression(), !3335)
  %cmp1138.not = icmp eq i32 %inlen.addr.0.lcssa, 0, !dbg !3350
  br i1 %cmp1138.not, label %for.end20, label %for.body12, !dbg !3353

for.body4:                                        ; preds = %for.body4.preheader, %for.body4
  %i.133 = phi i32 [ %inc7, %for.body4 ], [ 0, %for.body4.preheader ]
    #dbg_value(i32 %i.133, !3340, !DIExpression(), !3335)
  %mul = shl nuw nsw i32 %i.133, 3, !dbg !3354
  %add.ptr = getelementptr inbounds nuw i8, ptr %in.addr.036, i32 %mul, !dbg !3356
    #dbg_value(ptr %add.ptr, !3357, !DIExpression(), !3361)
    #dbg_value(i64 0, !3363, !DIExpression(), !3361)
    #dbg_value(i32 0, !3364, !DIExpression(), !3361)
  %0 = load i8, ptr %add.ptr, align 1, !dbg !3365
  %conv.i = zext i8 %0 to i64, !dbg !3368
    #dbg_value(i64 %conv.i, !3363, !DIExpression(), !3361)
    #dbg_value(i32 1, !3364, !DIExpression(), !3361)
  %arrayidx.1.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 1, !dbg !3365
  %1 = load i8, ptr %arrayidx.1.i, align 1, !dbg !3365
  %conv.1.i = zext i8 %1 to i64, !dbg !3368
  %shl.1.i = shl nuw nsw i64 %conv.1.i, 8, !dbg !3369
  %or.1.i = or disjoint i64 %shl.1.i, %conv.i, !dbg !3370
    #dbg_value(i64 %or.1.i, !3363, !DIExpression(), !3361)
    #dbg_value(i32 2, !3364, !DIExpression(), !3361)
  %arrayidx.2.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 2, !dbg !3365
  %2 = load i8, ptr %arrayidx.2.i, align 1, !dbg !3365
  %conv.2.i = zext i8 %2 to i64, !dbg !3368
  %shl.2.i = shl nuw nsw i64 %conv.2.i, 16, !dbg !3369
  %or.2.i = or disjoint i64 %or.1.i, %shl.2.i, !dbg !3370
    #dbg_value(i64 %or.2.i, !3363, !DIExpression(), !3361)
    #dbg_value(i32 3, !3364, !DIExpression(), !3361)
  %arrayidx.3.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 3, !dbg !3365
  %3 = load i8, ptr %arrayidx.3.i, align 1, !dbg !3365
  %conv.3.i = zext i8 %3 to i64, !dbg !3368
  %shl.3.i = shl nuw nsw i64 %conv.3.i, 24, !dbg !3369
  %or.3.i = or disjoint i64 %or.2.i, %shl.3.i, !dbg !3370
    #dbg_value(i64 %or.3.i, !3363, !DIExpression(), !3361)
    #dbg_value(i32 4, !3364, !DIExpression(), !3361)
  %arrayidx.4.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 4, !dbg !3365
  %4 = load i8, ptr %arrayidx.4.i, align 1, !dbg !3365
  %conv.4.i = zext i8 %4 to i64, !dbg !3368
  %shl.4.i = shl nuw nsw i64 %conv.4.i, 32, !dbg !3369
  %or.4.i = or disjoint i64 %or.3.i, %shl.4.i, !dbg !3370
    #dbg_value(i64 %or.4.i, !3363, !DIExpression(), !3361)
    #dbg_value(i32 5, !3364, !DIExpression(), !3361)
  %arrayidx.5.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 5, !dbg !3365
  %5 = load i8, ptr %arrayidx.5.i, align 1, !dbg !3365
  %conv.5.i = zext i8 %5 to i64, !dbg !3368
  %shl.5.i = shl nuw nsw i64 %conv.5.i, 40, !dbg !3369
  %or.5.i = or i64 %or.4.i, %shl.5.i, !dbg !3370
    #dbg_value(i64 %or.5.i, !3363, !DIExpression(), !3361)
    #dbg_value(i32 6, !3364, !DIExpression(), !3361)
  %arrayidx.6.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 6, !dbg !3365
  %6 = load i8, ptr %arrayidx.6.i, align 1, !dbg !3365
  %conv.6.i = zext i8 %6 to i64, !dbg !3368
  %shl.6.i = shl nuw nsw i64 %conv.6.i, 48, !dbg !3369
  %or.6.i = or i64 %or.5.i, %shl.6.i, !dbg !3370
    #dbg_value(i64 %or.6.i, !3363, !DIExpression(), !3361)
    #dbg_value(i32 7, !3364, !DIExpression(), !3361)
  %arrayidx.7.i = getelementptr inbounds nuw i8, ptr %add.ptr, i32 7, !dbg !3365
  %7 = load i8, ptr %arrayidx.7.i, align 1, !dbg !3365
  %conv.7.i = zext i8 %7 to i64, !dbg !3368
  %shl.7.i = shl nuw i64 %conv.7.i, 56, !dbg !3369
  %or.7.i = or i64 %or.6.i, %shl.7.i, !dbg !3370
    #dbg_value(i64 %or.7.i, !3363, !DIExpression(), !3361)
    #dbg_value(i32 8, !3364, !DIExpression(), !3361)
  %arrayidx5 = getelementptr inbounds nuw i64, ptr %s, i32 %i.133, !dbg !3371
  %8 = load i64, ptr %arrayidx5, align 8, !dbg !3372
  %xor = xor i64 %or.7.i, %8, !dbg !3372
  store i64 %xor, ptr %arrayidx5, align 8, !dbg !3372
  %inc7 = add nuw nsw i32 %i.133, 1, !dbg !3373
    #dbg_value(i32 %inc7, !3340, !DIExpression(), !3335)
  %exitcond.not = icmp eq i32 %inc7, %div30, !dbg !3374
  br i1 %exitcond.not, label %for.end8, label %for.body4, !dbg !3347, !llvm.loop !3375

for.end8:                                         ; preds = %for.body4
  %add.ptr9 = getelementptr inbounds nuw i8, ptr %in.addr.036, i32 %r, !dbg !3377
    #dbg_value(ptr %add.ptr9, !3337, !DIExpression(), !3335)
  %sub = sub i32 %inlen.addr.035, %r, !dbg !3378
    #dbg_value(i32 %sub, !3338, !DIExpression(), !3335)
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef nonnull %s) #10, !dbg !3379
  %cmp1.not = icmp ult i32 %sub, %r, !dbg !3345
  br i1 %cmp1.not, label %for.cond10.preheader, label %for.body4.preheader, !dbg !3346, !llvm.loop !3380

for.body12:                                       ; preds = %for.cond10.preheader, %for.body12
  %i.239 = phi i32 [ %inc19, %for.body12 ], [ 0, %for.cond10.preheader ]
    #dbg_value(i32 %i.239, !3340, !DIExpression(), !3335)
  %arrayidx13 = getelementptr inbounds nuw i8, ptr %in.addr.0.lcssa, i32 %i.239, !dbg !3382
  %9 = load i8, ptr %arrayidx13, align 1, !dbg !3382
  %conv = zext i8 %9 to i64, !dbg !3383
  %rem = shl i32 %i.239, 3, !dbg !3384
  %mul14 = and i32 %rem, 56, !dbg !3384
  %sh_prom = zext nneg i32 %mul14 to i64, !dbg !3385
  %shl = shl nuw i64 %conv, %sh_prom, !dbg !3385
  %div1529 = lshr i32 %i.239, 3, !dbg !3386
  %arrayidx16 = getelementptr inbounds nuw i64, ptr %s, i32 %div1529, !dbg !3387
  %10 = load i64, ptr %arrayidx16, align 8, !dbg !3388
  %xor17 = xor i64 %shl, %10, !dbg !3388
  store i64 %xor17, ptr %arrayidx16, align 8, !dbg !3388
  %inc19 = add nuw nsw i32 %i.239, 1, !dbg !3389
    #dbg_value(i32 %inc19, !3340, !DIExpression(), !3335)
  %exitcond41.not = icmp eq i32 %inc19, %inlen.addr.0.lcssa, !dbg !3350
  br i1 %exitcond41.not, label %for.end20, label %for.body12, !dbg !3353, !llvm.loop !3390

for.end20:                                        ; preds = %for.body12, %for.cond10.preheader
  %conv21 = zext nneg i8 %p to i64, !dbg !3392
  %rem22 = shl i32 %inlen.addr.0.lcssa, 3, !dbg !3393
  %mul23 = and i32 %rem22, 56, !dbg !3393
  %sh_prom24 = zext nneg i32 %mul23 to i64, !dbg !3394
  %shl25 = shl nuw nsw i64 %conv21, %sh_prom24, !dbg !3394
  %div2627 = lshr i32 %inlen.addr.0.lcssa, 3, !dbg !3395
  %arrayidx27 = getelementptr inbounds nuw i64, ptr %s, i32 %div2627, !dbg !3396
  %11 = load i64, ptr %arrayidx27, align 8, !dbg !3397
  %xor28 = xor i64 %11, %shl25, !dbg !3397
  store i64 %xor28, ptr %arrayidx27, align 8, !dbg !3397
  %sub29 = add nsw i32 %r, -1, !dbg !3398
  %div3028 = lshr i32 %sub29, 3, !dbg !3399
  %arrayidx31 = getelementptr inbounds nuw i64, ptr %s, i32 %div3028, !dbg !3400
  %12 = load i64, ptr %arrayidx31, align 8, !dbg !3401
  %xor32 = xor i64 %12, -9223372036854775808, !dbg !3401
  store i64 %xor32, ptr %arrayidx31, align 8, !dbg !3401
  ret void, !dbg !3402
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128_squeezeblocks(ptr nocapture noundef writeonly %out, i32 noundef %nblocks, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !1779 {
entry:
    #dbg_value(ptr %out, !1778, !DIExpression(), !3403)
    #dbg_value(i32 %nblocks, !1782, !DIExpression(), !3403)
    #dbg_value(ptr %state, !1783, !DIExpression(), !3403)
  tail call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %nblocks, ptr noundef %state, i32 noundef 168) #10, !dbg !3404
  ret void, !dbg !3405
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc void @keccak_squeezeblocks(ptr nocapture noundef writeonly %out, i32 noundef %nblocks, ptr nocapture noundef %s, i32 noundef range(i32 136, 169) %r) unnamed_addr #2 !dbg !3406 {
entry:
    #dbg_value(ptr %out, !3409, !DIExpression(), !3410)
    #dbg_value(i32 %nblocks, !3411, !DIExpression(), !3410)
    #dbg_value(ptr %s, !3412, !DIExpression(), !3410)
    #dbg_value(i32 %r, !3413, !DIExpression(), !3410)
  %tobool.not10 = icmp eq i32 %nblocks, 0, !dbg !3414
  br i1 %tobool.not10, label %while.end, label %while.body.lr.ph, !dbg !3414

while.body.lr.ph:                                 ; preds = %entry
  %div8 = lshr i32 %r, 3
  br label %while.body, !dbg !3414

while.body:                                       ; preds = %while.body.lr.ph, %for.end
  %out.addr.012 = phi ptr [ %out, %while.body.lr.ph ], [ %add.ptr1, %for.end ]
  %nblocks.addr.011 = phi i32 [ %nblocks, %while.body.lr.ph ], [ %sub, %for.end ]
    #dbg_value(ptr %out.addr.012, !3409, !DIExpression(), !3410)
    #dbg_value(i32 %nblocks.addr.011, !3411, !DIExpression(), !3410)
  tail call fastcc void @KeccakF1600_StatePermute(ptr noundef %s) #10, !dbg !3415
    #dbg_value(i32 0, !3417, !DIExpression(), !3410)
  br label %for.body, !dbg !3418

for.body:                                         ; preds = %while.body, %for.body
  %i.09 = phi i32 [ 0, %while.body ], [ %inc, %for.body ]
    #dbg_value(i32 %i.09, !3417, !DIExpression(), !3410)
  %mul = shl nuw nsw i32 %i.09, 3, !dbg !3420
  %add.ptr = getelementptr inbounds nuw i8, ptr %out.addr.012, i32 %mul, !dbg !3422
  %arrayidx = getelementptr inbounds nuw i64, ptr %s, i32 %i.09, !dbg !3423
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3423
  tail call fastcc void @store64(ptr noundef %add.ptr, i64 noundef %0) #10, !dbg !3424
  %inc = add nuw nsw i32 %i.09, 1, !dbg !3425
    #dbg_value(i32 %inc, !3417, !DIExpression(), !3410)
  %exitcond.not = icmp eq i32 %inc, %div8, !dbg !3426
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !3418, !llvm.loop !3427

for.end:                                          ; preds = %for.body
  %add.ptr1 = getelementptr inbounds nuw i8, ptr %out.addr.012, i32 %r, !dbg !3429
    #dbg_value(ptr %add.ptr1, !3409, !DIExpression(), !3410)
  %sub = add i32 %nblocks.addr.011, -1, !dbg !3430
    #dbg_value(i32 %sub, !3411, !DIExpression(), !3410)
  %tobool.not = icmp eq i32 %sub, 0, !dbg !3414
  br i1 %tobool.not, label %while.end, label %while.body, !dbg !3414, !llvm.loop !3431

while.end:                                        ; preds = %for.end, %entry
  ret void, !dbg !3433
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define internal fastcc void @store64(ptr nocapture noundef writeonly initializes((0, 8)) %x, i64 noundef %u) unnamed_addr #5 !dbg !3434 {
entry:
    #dbg_value(ptr %x, !3437, !DIExpression(), !3438)
    #dbg_value(i64 %u, !3439, !DIExpression(), !3438)
    #dbg_value(i32 0, !3440, !DIExpression(), !3438)
    #dbg_value(i32 0, !3440, !DIExpression(), !3438)
  %conv = trunc i64 %u to i8, !dbg !3441
  store i8 %conv, ptr %x, align 1, !dbg !3444
    #dbg_value(i32 1, !3440, !DIExpression(), !3438)
  %shr.1 = lshr i64 %u, 8, !dbg !3445
  %conv.1 = trunc i64 %shr.1 to i8, !dbg !3441
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %x, i32 1, !dbg !3446
  store i8 %conv.1, ptr %arrayidx.1, align 1, !dbg !3444
    #dbg_value(i32 2, !3440, !DIExpression(), !3438)
  %shr.2 = lshr i64 %u, 16, !dbg !3445
  %conv.2 = trunc i64 %shr.2 to i8, !dbg !3441
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %x, i32 2, !dbg !3446
  store i8 %conv.2, ptr %arrayidx.2, align 1, !dbg !3444
    #dbg_value(i32 3, !3440, !DIExpression(), !3438)
  %shr.3 = lshr i64 %u, 24, !dbg !3445
  %conv.3 = trunc i64 %shr.3 to i8, !dbg !3441
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %x, i32 3, !dbg !3446
  store i8 %conv.3, ptr %arrayidx.3, align 1, !dbg !3444
    #dbg_value(i32 4, !3440, !DIExpression(), !3438)
  %shr.4 = lshr i64 %u, 32, !dbg !3445
  %conv.4 = trunc i64 %shr.4 to i8, !dbg !3441
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %x, i32 4, !dbg !3446
  store i8 %conv.4, ptr %arrayidx.4, align 1, !dbg !3444
    #dbg_value(i32 5, !3440, !DIExpression(), !3438)
  %shr.5 = lshr i64 %u, 40, !dbg !3445
  %conv.5 = trunc i64 %shr.5 to i8, !dbg !3441
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %x, i32 5, !dbg !3446
  store i8 %conv.5, ptr %arrayidx.5, align 1, !dbg !3444
    #dbg_value(i32 6, !3440, !DIExpression(), !3438)
  %shr.6 = lshr i64 %u, 48, !dbg !3445
  %conv.6 = trunc i64 %shr.6 to i8, !dbg !3441
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %x, i32 6, !dbg !3446
  store i8 %conv.6, ptr %arrayidx.6, align 1, !dbg !3444
    #dbg_value(i32 7, !3440, !DIExpression(), !3438)
  %shr.7 = lshr i64 %u, 56, !dbg !3445
  %conv.7 = trunc nuw i64 %shr.7 to i8, !dbg !3441
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %x, i32 7, !dbg !3446
  store i8 %conv.7, ptr %arrayidx.7, align 1, !dbg !3444
    #dbg_value(i32 8, !3440, !DIExpression(), !3438)
  ret void, !dbg !3447
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_init(ptr nocapture noundef writeonly initializes((0, 208)) %state) local_unnamed_addr #5 !dbg !392 {
entry:
    #dbg_value(ptr %state, !391, !DIExpression(), !3448)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !3449
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3450
  store i64 0, ptr %arrayidx, align 8, !dbg !3451
  ret void, !dbg !3452
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_absorb(ptr nocapture noundef %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !413 {
entry:
    #dbg_value(ptr %state, !412, !DIExpression(), !3453)
    #dbg_value(ptr %in, !418, !DIExpression(), !3453)
    #dbg_value(i32 %inlen, !419, !DIExpression(), !3453)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3454
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3454
  %conv = trunc i64 %0 to i32, !dbg !3455
  %call = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %conv, i32 noundef 136, ptr noundef %in, i32 noundef %inlen) #10, !dbg !3456
    #dbg_value(i32 %call, !421, !DIExpression(), !3453)
  %conv1 = zext i32 %call to i64, !dbg !3457
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !3458
  ret void, !dbg !3459
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_finalize(ptr nocapture noundef %state) local_unnamed_addr #6 !dbg !435 {
entry:
    #dbg_value(ptr %state, !434, !DIExpression(), !3460)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3461
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3461
  %conv = trunc i64 %0 to i32, !dbg !3462
    #dbg_value(ptr %state, !438, !DIExpression(), !3463)
    #dbg_value(i32 %conv, !444, !DIExpression(), !3463)
    #dbg_value(i32 136, !445, !DIExpression(), !3463)
    #dbg_value(i8 31, !446, !DIExpression(), !3463)
  %rem.i = shl i32 %conv, 3, !dbg !3465
  %mul.i = and i32 %rem.i, 56, !dbg !3465
  %sh_prom.i = zext nneg i32 %mul.i to i64, !dbg !3466
  %shl.i = shl nuw nsw i64 31, %sh_prom.i, !dbg !3466
  %div3.i = lshr i32 %conv, 3, !dbg !3467
  %arrayidx.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i, !dbg !3468
  %1 = load i64, ptr %arrayidx.i, align 8, !dbg !3469
  %xor.i = xor i64 %shl.i, %1, !dbg !3469
  store i64 %xor.i, ptr %arrayidx.i, align 8, !dbg !3469
  %arrayidx2.i = getelementptr i8, ptr %state, i32 128, !dbg !3470
  %2 = load i64, ptr %arrayidx2.i, align 8, !dbg !3471
  %xor3.i = xor i64 %2, -9223372036854775808, !dbg !3471
  store i64 %xor3.i, ptr %arrayidx2.i, align 8, !dbg !3471
  store i64 136, ptr %arrayidx, align 8, !dbg !3472
  ret void, !dbg !3473
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_squeeze(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !455 {
entry:
    #dbg_value(ptr %out, !454, !DIExpression(), !3474)
    #dbg_value(i32 %outlen, !460, !DIExpression(), !3474)
    #dbg_value(ptr %state, !461, !DIExpression(), !3474)
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3475
  %0 = load i64, ptr %arrayidx, align 8, !dbg !3475
  %conv = trunc i64 %0 to i32, !dbg !3476
  %call = tail call fastcc i32 @keccak_squeeze(ptr noundef %out, i32 noundef %outlen, ptr noundef %state, i32 noundef %conv, i32 noundef 136) #10, !dbg !3477
    #dbg_value(i32 %call, !463, !DIExpression(), !3474)
  %conv1 = zext i32 %call to i64, !dbg !3478
  store i64 %conv1, ptr %arrayidx, align 8, !dbg !3479
  ret void, !dbg !3480
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_absorb_once(ptr nocapture noundef initializes((0, 200)) %state, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3481 {
entry:
    #dbg_value(ptr %state, !3482, !DIExpression(), !3483)
    #dbg_value(ptr %in, !3484, !DIExpression(), !3483)
    #dbg_value(i32 %inlen, !3485, !DIExpression(), !3483)
  tail call fastcc void @keccak_absorb_once(ptr noundef %state, i32 noundef 136, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3486
  %arrayidx = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3487
  store i64 136, ptr %arrayidx, align 8, !dbg !3488
  ret void, !dbg !3489
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256_squeezeblocks(ptr nocapture noundef writeonly %out, i32 noundef %nblocks, ptr nocapture noundef %state) local_unnamed_addr #2 !dbg !1864 {
entry:
    #dbg_value(ptr %out, !1863, !DIExpression(), !3490)
    #dbg_value(i32 %nblocks, !1867, !DIExpression(), !3490)
    #dbg_value(ptr %state, !1868, !DIExpression(), !3490)
  tail call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %nblocks, ptr noundef %state, i32 noundef 136) #10, !dbg !3491
  ret void, !dbg !3492
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake128(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3493 {
entry:
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %out, !3496, !DIExpression(), !3497)
    #dbg_value(i32 %outlen, !3498, !DIExpression(), !3497)
    #dbg_value(ptr %in, !3499, !DIExpression(), !3497)
    #dbg_value(i32 %inlen, !3500, !DIExpression(), !3497)
    #dbg_declare(ptr %state, !3501, !DIExpression(), !3502)
    #dbg_value(ptr %state, !3323, !DIExpression(), !3503)
    #dbg_value(ptr %in, !3325, !DIExpression(), !3503)
    #dbg_value(i32 %inlen, !3326, !DIExpression(), !3503)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %state, i32 noundef 168, ptr noundef readonly %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3505
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3506
  store i64 168, ptr %arrayidx.i, align 8, !dbg !3507
  %div = udiv i32 %outlen, 168, !dbg !3508
    #dbg_value(i32 %div, !3509, !DIExpression(), !3497)
    #dbg_value(ptr %out, !1778, !DIExpression(), !3510)
    #dbg_value(i32 %div, !1782, !DIExpression(), !3510)
    #dbg_value(ptr %state, !1783, !DIExpression(), !3510)
  call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %div, ptr noundef nonnull %state, i32 noundef 168) #10, !dbg !3512
  %mul = mul nuw i32 %div, 168, !dbg !3513
  %sub = sub i32 %outlen, %mul, !dbg !3514
    #dbg_value(i32 %sub, !3498, !DIExpression(), !3497)
  %add.ptr = getelementptr inbounds nuw i8, ptr %out, i32 %mul, !dbg !3515
    #dbg_value(ptr %add.ptr, !3496, !DIExpression(), !3497)
    #dbg_value(ptr %add.ptr, !3275, !DIExpression(), !3516)
    #dbg_value(i32 %sub, !3277, !DIExpression(), !3516)
    #dbg_value(ptr %state, !3278, !DIExpression(), !3516)
  %0 = load i64, ptr %arrayidx.i, align 8, !dbg !3518
  %conv.i = trunc i64 %0 to i32, !dbg !3519
  %call.i = call fastcc i32 @keccak_squeeze(ptr noundef %add.ptr, i32 noundef %sub, ptr noundef nonnull %state, i32 noundef %conv.i, i32 noundef 168) #10, !dbg !3520
    #dbg_value(i32 %call.i, !3282, !DIExpression(), !3516)
  ret void, !dbg !3521
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_shake256(ptr nocapture noundef writeonly %out, i32 noundef %outlen, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3522 {
entry:
  %state = alloca [26 x i64], align 8
    #dbg_value(ptr %out, !3523, !DIExpression(), !3524)
    #dbg_value(i32 %outlen, !3525, !DIExpression(), !3524)
    #dbg_value(ptr %in, !3526, !DIExpression(), !3524)
    #dbg_value(i32 %inlen, !3527, !DIExpression(), !3524)
    #dbg_declare(ptr %state, !3528, !DIExpression(), !3529)
    #dbg_value(ptr %state, !3482, !DIExpression(), !3530)
    #dbg_value(ptr %in, !3484, !DIExpression(), !3530)
    #dbg_value(i32 %inlen, !3485, !DIExpression(), !3530)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %state, i32 noundef 136, ptr noundef readonly %in, i32 noundef %inlen, i8 noundef zeroext 31) #10, !dbg !3532
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3533
  store i64 136, ptr %arrayidx.i, align 8, !dbg !3534
  %div = udiv i32 %outlen, 136, !dbg !3535
    #dbg_value(i32 %div, !3536, !DIExpression(), !3524)
    #dbg_value(ptr %out, !1863, !DIExpression(), !3537)
    #dbg_value(i32 %div, !1867, !DIExpression(), !3537)
    #dbg_value(ptr %state, !1868, !DIExpression(), !3537)
  call fastcc void @keccak_squeezeblocks(ptr noundef %out, i32 noundef %div, ptr noundef nonnull %state, i32 noundef 136) #10, !dbg !3539
  %mul = mul nuw i32 %div, 136, !dbg !3540
  %sub = sub i32 %outlen, %mul, !dbg !3541
    #dbg_value(i32 %sub, !3525, !DIExpression(), !3524)
  %add.ptr = getelementptr inbounds nuw i8, ptr %out, i32 %mul, !dbg !3542
    #dbg_value(ptr %add.ptr, !3523, !DIExpression(), !3524)
    #dbg_value(ptr %add.ptr, !454, !DIExpression(), !3543)
    #dbg_value(i32 %sub, !460, !DIExpression(), !3543)
    #dbg_value(ptr %state, !461, !DIExpression(), !3543)
  %0 = load i64, ptr %arrayidx.i, align 8, !dbg !3545
  %conv.i = trunc i64 %0 to i32, !dbg !3546
  %call.i = call fastcc i32 @keccak_squeeze(ptr noundef %add.ptr, i32 noundef %sub, ptr noundef nonnull %state, i32 noundef %conv.i, i32 noundef 136) #10, !dbg !3547
    #dbg_value(i32 %call.i, !463, !DIExpression(), !3543)
  ret void, !dbg !3548
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_sha3_256(ptr nocapture noundef writeonly initializes((0, 32)) %h, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3549 {
entry:
  %s = alloca [25 x i64], align 8
    #dbg_value(ptr %h, !3552, !DIExpression(), !3553)
    #dbg_value(ptr %in, !3554, !DIExpression(), !3553)
    #dbg_value(i32 %inlen, !3555, !DIExpression(), !3553)
    #dbg_declare(ptr %s, !3556, !DIExpression(), !3560)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %s, i32 noundef 136, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 6) #10, !dbg !3561
  call fastcc void @KeccakF1600_StatePermute(ptr noundef nonnull %s) #10, !dbg !3562
    #dbg_value(i32 0, !3563, !DIExpression(), !3553)
    #dbg_value(i32 0, !3563, !DIExpression(), !3553)
  %0 = load i64, ptr %s, align 8, !dbg !3564
  tail call fastcc void @store64(ptr noundef %h, i64 noundef %0) #10, !dbg !3567
    #dbg_value(i32 1, !3563, !DIExpression(), !3553)
  %add.ptr.1 = getelementptr inbounds nuw i8, ptr %h, i32 8, !dbg !3568
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !3564
  %1 = load i64, ptr %arrayidx.1, align 8, !dbg !3564
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.1, i64 noundef %1) #10, !dbg !3567
    #dbg_value(i32 2, !3563, !DIExpression(), !3553)
  %add.ptr.2 = getelementptr inbounds nuw i8, ptr %h, i32 16, !dbg !3568
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !3564
  %2 = load i64, ptr %arrayidx.2, align 8, !dbg !3564
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.2, i64 noundef %2) #10, !dbg !3567
    #dbg_value(i32 3, !3563, !DIExpression(), !3553)
  %add.ptr.3 = getelementptr inbounds nuw i8, ptr %h, i32 24, !dbg !3568
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !3564
  %3 = load i64, ptr %arrayidx.3, align 8, !dbg !3564
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.3, i64 noundef %3) #10, !dbg !3567
    #dbg_value(i32 4, !3563, !DIExpression(), !3553)
  ret void, !dbg !3569
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium_fips202_ref_sha3_512(ptr nocapture noundef writeonly initializes((0, 64)) %h, ptr nocapture noundef readonly %in, i32 noundef %inlen) local_unnamed_addr #2 !dbg !3570 {
entry:
  %s = alloca [25 x i64], align 8
    #dbg_value(ptr %h, !3571, !DIExpression(), !3572)
    #dbg_value(ptr %in, !3573, !DIExpression(), !3572)
    #dbg_value(i32 %inlen, !3574, !DIExpression(), !3572)
    #dbg_declare(ptr %s, !3575, !DIExpression(), !3576)
  call fastcc void @keccak_absorb_once(ptr noundef nonnull %s, i32 noundef 72, ptr noundef %in, i32 noundef %inlen, i8 noundef zeroext 6) #10, !dbg !3577
  call fastcc void @KeccakF1600_StatePermute(ptr noundef nonnull %s) #10, !dbg !3578
    #dbg_value(i32 0, !3579, !DIExpression(), !3572)
    #dbg_value(i32 0, !3579, !DIExpression(), !3572)
  %0 = load i64, ptr %s, align 8, !dbg !3580
  tail call fastcc void @store64(ptr noundef %h, i64 noundef %0) #10, !dbg !3583
    #dbg_value(i32 1, !3579, !DIExpression(), !3572)
  %add.ptr.1 = getelementptr inbounds nuw i8, ptr %h, i32 8, !dbg !3584
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %s, i32 8, !dbg !3580
  %1 = load i64, ptr %arrayidx.1, align 8, !dbg !3580
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.1, i64 noundef %1) #10, !dbg !3583
    #dbg_value(i32 2, !3579, !DIExpression(), !3572)
  %add.ptr.2 = getelementptr inbounds nuw i8, ptr %h, i32 16, !dbg !3584
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %s, i32 16, !dbg !3580
  %2 = load i64, ptr %arrayidx.2, align 8, !dbg !3580
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.2, i64 noundef %2) #10, !dbg !3583
    #dbg_value(i32 3, !3579, !DIExpression(), !3572)
  %add.ptr.3 = getelementptr inbounds nuw i8, ptr %h, i32 24, !dbg !3584
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %s, i32 24, !dbg !3580
  %3 = load i64, ptr %arrayidx.3, align 8, !dbg !3580
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.3, i64 noundef %3) #10, !dbg !3583
    #dbg_value(i32 4, !3579, !DIExpression(), !3572)
  %add.ptr.4 = getelementptr inbounds nuw i8, ptr %h, i32 32, !dbg !3584
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %s, i32 32, !dbg !3580
  %4 = load i64, ptr %arrayidx.4, align 8, !dbg !3580
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.4, i64 noundef %4) #10, !dbg !3583
    #dbg_value(i32 5, !3579, !DIExpression(), !3572)
  %add.ptr.5 = getelementptr inbounds nuw i8, ptr %h, i32 40, !dbg !3584
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %s, i32 40, !dbg !3580
  %5 = load i64, ptr %arrayidx.5, align 8, !dbg !3580
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.5, i64 noundef %5) #10, !dbg !3583
    #dbg_value(i32 6, !3579, !DIExpression(), !3572)
  %add.ptr.6 = getelementptr inbounds nuw i8, ptr %h, i32 48, !dbg !3584
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %s, i32 48, !dbg !3580
  %6 = load i64, ptr %arrayidx.6, align 8, !dbg !3580
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.6, i64 noundef %6) #10, !dbg !3583
    #dbg_value(i32 7, !3579, !DIExpression(), !3572)
  %add.ptr.7 = getelementptr inbounds nuw i8, ptr %h, i32 56, !dbg !3584
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %s, i32 56, !dbg !3580
  %7 = load i64, ptr %arrayidx.7, align 8, !dbg !3580
  tail call fastcc void @store64(ptr noundef nonnull %add.ptr.7, i64 noundef %7) #10, !dbg !3583
    #dbg_value(i32 8, !3579, !DIExpression(), !3572)
  ret void, !dbg !3585
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_dilithium_shake128_stream_init(ptr nocapture noundef initializes((0, 208)) %state, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !3586 {
entry:
  %t = alloca [2 x i8], align 1
    #dbg_value(ptr %state, !3590, !DIExpression(), !3591)
    #dbg_value(ptr %seed, !3592, !DIExpression(), !3591)
    #dbg_value(i16 %nonce, !3593, !DIExpression(), !3591)
    #dbg_declare(ptr %t, !3594, !DIExpression(), !3598)
  %conv = trunc i16 %nonce to i8, !dbg !3599
  store i8 %conv, ptr %t, align 1, !dbg !3600
  %0 = lshr i16 %nonce, 8, !dbg !3601
  %conv2 = trunc nuw i16 %0 to i8, !dbg !3602
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %t, i32 1, !dbg !3603
  store i8 %conv2, ptr %arrayidx3, align 1, !dbg !3604
    #dbg_value(ptr %state, !2751, !DIExpression(), !3605)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !3607
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3608
  store i64 0, ptr %arrayidx.i, align 8, !dbg !3609
    #dbg_value(ptr %state, !2762, !DIExpression(), !3610)
    #dbg_value(ptr %seed, !2764, !DIExpression(), !3610)
    #dbg_value(i32 32, !2765, !DIExpression(), !3610)
  %call.i = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef 0, i32 noundef 168, ptr noundef readonly %seed, i32 noundef 32) #10, !dbg !3612
    #dbg_value(i32 %call.i, !2769, !DIExpression(), !3610)
  %conv1.i = zext i32 %call.i to i64, !dbg !3613
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !3614
    #dbg_value(ptr %state, !2762, !DIExpression(), !3615)
    #dbg_value(ptr %t, !2764, !DIExpression(), !3615)
    #dbg_value(i32 2, !2765, !DIExpression(), !3615)
  %call.i8 = call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %call.i, i32 noundef 168, ptr noundef nonnull readonly %t, i32 noundef 2) #10, !dbg !3617
    #dbg_value(i32 %call.i8, !2769, !DIExpression(), !3615)
  %conv1.i9 = zext i32 %call.i8 to i64, !dbg !3618
  store i64 %conv1.i9, ptr %arrayidx.i, align 8, !dbg !3619
    #dbg_value(ptr %state, !3259, !DIExpression(), !3620)
    #dbg_value(ptr %state, !438, !DIExpression(), !3622)
    #dbg_value(i32 %call.i8, !444, !DIExpression(), !3622)
    #dbg_value(i32 168, !445, !DIExpression(), !3622)
    #dbg_value(i8 31, !446, !DIExpression(), !3622)
  %rem.i.i = shl i32 %call.i8, 3, !dbg !3624
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !3624
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !3625
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !3625
  %div3.i.i = lshr i32 %call.i8, 3, !dbg !3626
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !3627
  %1 = load i64, ptr %arrayidx.i.i, align 8, !dbg !3628
  %xor.i.i = xor i64 %shl.i.i, %1, !dbg !3628
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !3628
  %arrayidx2.i.i = getelementptr i8, ptr %state, i32 160, !dbg !3629
  %2 = load i64, ptr %arrayidx2.i.i, align 8, !dbg !3630
  %xor3.i.i = xor i64 %2, -9223372036854775808, !dbg !3630
  store i64 %xor3.i.i, ptr %arrayidx2.i.i, align 8, !dbg !3630
  store i64 168, ptr %arrayidx.i, align 8, !dbg !3631
  ret void, !dbg !3632
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_dilithium_shake256_stream_init(ptr nocapture noundef initializes((0, 208)) %state, ptr nocapture noundef readonly %seed, i16 noundef zeroext %nonce) local_unnamed_addr #2 !dbg !3633 {
entry:
  %t = alloca [2 x i8], align 1
    #dbg_value(ptr %state, !3634, !DIExpression(), !3635)
    #dbg_value(ptr %seed, !3636, !DIExpression(), !3635)
    #dbg_value(i16 %nonce, !3637, !DIExpression(), !3635)
    #dbg_declare(ptr %t, !3638, !DIExpression(), !3639)
  %conv = trunc i16 %nonce to i8, !dbg !3640
  store i8 %conv, ptr %t, align 1, !dbg !3641
  %0 = lshr i16 %nonce, 8, !dbg !3642
  %conv2 = trunc nuw i16 %0 to i8, !dbg !3643
  %arrayidx3 = getelementptr inbounds nuw i8, ptr %t, i32 1, !dbg !3644
  store i8 %conv2, ptr %arrayidx3, align 1, !dbg !3645
    #dbg_value(ptr %state, !391, !DIExpression(), !3646)
  tail call fastcc void @keccak_init(ptr noundef %state) #10, !dbg !3648
  %arrayidx.i = getelementptr inbounds nuw i8, ptr %state, i32 200, !dbg !3649
  store i64 0, ptr %arrayidx.i, align 8, !dbg !3650
    #dbg_value(ptr %state, !412, !DIExpression(), !3651)
    #dbg_value(ptr %seed, !418, !DIExpression(), !3651)
    #dbg_value(i32 64, !419, !DIExpression(), !3651)
  %call.i = tail call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef 0, i32 noundef 136, ptr noundef readonly %seed, i32 noundef 64) #10, !dbg !3653
    #dbg_value(i32 %call.i, !421, !DIExpression(), !3651)
  %conv1.i = zext i32 %call.i to i64, !dbg !3654
  store i64 %conv1.i, ptr %arrayidx.i, align 8, !dbg !3655
    #dbg_value(ptr %state, !412, !DIExpression(), !3656)
    #dbg_value(ptr %t, !418, !DIExpression(), !3656)
    #dbg_value(i32 2, !419, !DIExpression(), !3656)
  %call.i8 = call fastcc i32 @keccak_absorb(ptr noundef %state, i32 noundef %call.i, i32 noundef 136, ptr noundef nonnull readonly %t, i32 noundef 2) #10, !dbg !3658
    #dbg_value(i32 %call.i8, !421, !DIExpression(), !3656)
  %conv1.i9 = zext i32 %call.i8 to i64, !dbg !3659
  store i64 %conv1.i9, ptr %arrayidx.i, align 8, !dbg !3660
    #dbg_value(ptr %state, !434, !DIExpression(), !3661)
    #dbg_value(ptr %state, !438, !DIExpression(), !3663)
    #dbg_value(i32 %call.i8, !444, !DIExpression(), !3663)
    #dbg_value(i32 136, !445, !DIExpression(), !3663)
    #dbg_value(i8 31, !446, !DIExpression(), !3663)
  %rem.i.i = shl i32 %call.i8, 3, !dbg !3665
  %mul.i.i = and i32 %rem.i.i, 56, !dbg !3665
  %sh_prom.i.i = zext nneg i32 %mul.i.i to i64, !dbg !3666
  %shl.i.i = shl nuw nsw i64 31, %sh_prom.i.i, !dbg !3666
  %div3.i.i = lshr i32 %call.i8, 3, !dbg !3667
  %arrayidx.i.i = getelementptr inbounds nuw i64, ptr %state, i32 %div3.i.i, !dbg !3668
  %1 = load i64, ptr %arrayidx.i.i, align 8, !dbg !3669
  %xor.i.i = xor i64 %shl.i.i, %1, !dbg !3669
  store i64 %xor.i.i, ptr %arrayidx.i.i, align 8, !dbg !3669
  %arrayidx2.i.i = getelementptr i8, ptr %state, i32 128, !dbg !3670
  %2 = load i64, ptr %arrayidx2.i.i, align 8, !dbg !3671
  %xor3.i.i = xor i64 %2, -9223372036854775808, !dbg !3671
  store i64 %xor3.i.i, ptr %arrayidx2.i.i, align 8, !dbg !3671
  store i64 136, ptr %arrayidx.i, align 8, !dbg !3672
  ret void, !dbg !3673
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_pack_pk(ptr nocapture noundef writeonly initializes((0, 32)) %pk, ptr nocapture noundef readonly %rho, ptr nocapture noundef readonly %t1) local_unnamed_addr #2 !dbg !3674 {
entry:
    #dbg_value(ptr %pk, !3678, !DIExpression(), !3679)
    #dbg_value(ptr %rho, !3680, !DIExpression(), !3679)
    #dbg_value(ptr %t1, !3681, !DIExpression(), !3679)
    #dbg_value(i32 0, !3682, !DIExpression(), !3679)
    #dbg_value(i32 0, !3682, !DIExpression(), !3679)
  %0 = load i8, ptr %rho, align 1, !dbg !3683
  store i8 %0, ptr %pk, align 1, !dbg !3686
    #dbg_value(i32 1, !3682, !DIExpression(), !3679)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3683
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3683
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %pk, i32 1, !dbg !3687
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3686
    #dbg_value(i32 2, !3682, !DIExpression(), !3679)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3683
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3683
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %pk, i32 2, !dbg !3687
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3686
    #dbg_value(i32 3, !3682, !DIExpression(), !3679)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3683
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3683
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %pk, i32 3, !dbg !3687
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3686
    #dbg_value(i32 4, !3682, !DIExpression(), !3679)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3683
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3683
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %pk, i32 4, !dbg !3687
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3686
    #dbg_value(i32 5, !3682, !DIExpression(), !3679)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3683
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3683
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %pk, i32 5, !dbg !3687
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3686
    #dbg_value(i32 6, !3682, !DIExpression(), !3679)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3683
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3683
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %pk, i32 6, !dbg !3687
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3686
    #dbg_value(i32 7, !3682, !DIExpression(), !3679)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3683
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3683
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %pk, i32 7, !dbg !3687
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3686
    #dbg_value(i32 8, !3682, !DIExpression(), !3679)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3683
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3683
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %pk, i32 8, !dbg !3687
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3686
    #dbg_value(i32 9, !3682, !DIExpression(), !3679)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3683
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3683
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %pk, i32 9, !dbg !3687
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3686
    #dbg_value(i32 10, !3682, !DIExpression(), !3679)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3683
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3683
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %pk, i32 10, !dbg !3687
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3686
    #dbg_value(i32 11, !3682, !DIExpression(), !3679)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3683
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3683
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %pk, i32 11, !dbg !3687
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3686
    #dbg_value(i32 12, !3682, !DIExpression(), !3679)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3683
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3683
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %pk, i32 12, !dbg !3687
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3686
    #dbg_value(i32 13, !3682, !DIExpression(), !3679)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3683
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3683
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %pk, i32 13, !dbg !3687
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3686
    #dbg_value(i32 14, !3682, !DIExpression(), !3679)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3683
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3683
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %pk, i32 14, !dbg !3687
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3686
    #dbg_value(i32 15, !3682, !DIExpression(), !3679)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3683
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3683
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %pk, i32 15, !dbg !3687
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3686
    #dbg_value(i32 16, !3682, !DIExpression(), !3679)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3683
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3683
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %pk, i32 16, !dbg !3687
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3686
    #dbg_value(i32 17, !3682, !DIExpression(), !3679)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3683
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3683
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %pk, i32 17, !dbg !3687
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3686
    #dbg_value(i32 18, !3682, !DIExpression(), !3679)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3683
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3683
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %pk, i32 18, !dbg !3687
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3686
    #dbg_value(i32 19, !3682, !DIExpression(), !3679)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3683
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3683
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %pk, i32 19, !dbg !3687
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3686
    #dbg_value(i32 20, !3682, !DIExpression(), !3679)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3683
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3683
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %pk, i32 20, !dbg !3687
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3686
    #dbg_value(i32 21, !3682, !DIExpression(), !3679)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3683
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3683
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %pk, i32 21, !dbg !3687
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3686
    #dbg_value(i32 22, !3682, !DIExpression(), !3679)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3683
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3683
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %pk, i32 22, !dbg !3687
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3686
    #dbg_value(i32 23, !3682, !DIExpression(), !3679)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3683
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3683
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %pk, i32 23, !dbg !3687
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3686
    #dbg_value(i32 24, !3682, !DIExpression(), !3679)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3683
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3683
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %pk, i32 24, !dbg !3687
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3686
    #dbg_value(i32 25, !3682, !DIExpression(), !3679)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3683
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3683
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %pk, i32 25, !dbg !3687
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3686
    #dbg_value(i32 26, !3682, !DIExpression(), !3679)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3683
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3683
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %pk, i32 26, !dbg !3687
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3686
    #dbg_value(i32 27, !3682, !DIExpression(), !3679)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3683
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3683
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %pk, i32 27, !dbg !3687
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3686
    #dbg_value(i32 28, !3682, !DIExpression(), !3679)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3683
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3683
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %pk, i32 28, !dbg !3687
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3686
    #dbg_value(i32 29, !3682, !DIExpression(), !3679)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3683
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3683
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %pk, i32 29, !dbg !3687
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3686
    #dbg_value(i32 30, !3682, !DIExpression(), !3679)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3683
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3683
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %pk, i32 30, !dbg !3687
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3686
    #dbg_value(i32 31, !3682, !DIExpression(), !3679)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3683
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3683
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %pk, i32 31, !dbg !3687
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3686
    #dbg_value(i32 32, !3682, !DIExpression(), !3679)
  %add.ptr = getelementptr inbounds nuw i8, ptr %pk, i32 32, !dbg !3688
    #dbg_value(ptr %add.ptr, !3678, !DIExpression(), !3679)
    #dbg_value(i32 0, !3682, !DIExpression(), !3679)
    #dbg_value(i32 0, !3682, !DIExpression(), !3679)
  tail call void @pqcrystals_dilithium5_ref_polyt1_pack(ptr noundef nonnull %add.ptr, ptr noundef %t1) #10, !dbg !3689
    #dbg_value(i32 1, !3682, !DIExpression(), !3679)
  %add.ptr5.1 = getelementptr inbounds nuw i8, ptr %pk, i32 352, !dbg !3692
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %t1, i32 1024, !dbg !3693
  tail call void @pqcrystals_dilithium5_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.1, ptr noundef nonnull %arrayidx6.1) #10, !dbg !3689
    #dbg_value(i32 2, !3682, !DIExpression(), !3679)
  %add.ptr5.2 = getelementptr inbounds nuw i8, ptr %pk, i32 672, !dbg !3692
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %t1, i32 2048, !dbg !3693
  tail call void @pqcrystals_dilithium5_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.2, ptr noundef nonnull %arrayidx6.2) #10, !dbg !3689
    #dbg_value(i32 3, !3682, !DIExpression(), !3679)
  %add.ptr5.3 = getelementptr inbounds nuw i8, ptr %pk, i32 992, !dbg !3692
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %t1, i32 3072, !dbg !3693
  tail call void @pqcrystals_dilithium5_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.3, ptr noundef nonnull %arrayidx6.3) #10, !dbg !3689
    #dbg_value(i32 4, !3682, !DIExpression(), !3679)
  %add.ptr5.4 = getelementptr inbounds nuw i8, ptr %pk, i32 1312, !dbg !3692
  %arrayidx6.4 = getelementptr inbounds nuw i8, ptr %t1, i32 4096, !dbg !3693
  tail call void @pqcrystals_dilithium5_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.4, ptr noundef nonnull %arrayidx6.4) #10, !dbg !3689
    #dbg_value(i32 5, !3682, !DIExpression(), !3679)
  %add.ptr5.5 = getelementptr inbounds nuw i8, ptr %pk, i32 1632, !dbg !3692
  %arrayidx6.5 = getelementptr inbounds nuw i8, ptr %t1, i32 5120, !dbg !3693
  tail call void @pqcrystals_dilithium5_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.5, ptr noundef nonnull %arrayidx6.5) #10, !dbg !3689
    #dbg_value(i32 6, !3682, !DIExpression(), !3679)
  %add.ptr5.6 = getelementptr inbounds nuw i8, ptr %pk, i32 1952, !dbg !3692
  %arrayidx6.6 = getelementptr inbounds nuw i8, ptr %t1, i32 6144, !dbg !3693
  tail call void @pqcrystals_dilithium5_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.6, ptr noundef nonnull %arrayidx6.6) #10, !dbg !3689
    #dbg_value(i32 7, !3682, !DIExpression(), !3679)
  %add.ptr5.7 = getelementptr inbounds nuw i8, ptr %pk, i32 2272, !dbg !3692
  %arrayidx6.7 = getelementptr inbounds nuw i8, ptr %t1, i32 7168, !dbg !3693
  tail call void @pqcrystals_dilithium5_ref_polyt1_pack(ptr noundef nonnull %add.ptr5.7, ptr noundef nonnull %arrayidx6.7) #10, !dbg !3689
    #dbg_value(i32 8, !3682, !DIExpression(), !3679)
  ret void, !dbg !3694
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_unpack_pk(ptr nocapture noundef writeonly initializes((0, 32)) %rho, ptr nocapture noundef writeonly %t1, ptr nocapture noundef readonly %pk) local_unnamed_addr #2 !dbg !3695 {
entry:
    #dbg_value(ptr %rho, !3698, !DIExpression(), !3699)
    #dbg_value(ptr %t1, !3700, !DIExpression(), !3699)
    #dbg_value(ptr %pk, !3701, !DIExpression(), !3699)
    #dbg_value(i32 0, !3702, !DIExpression(), !3699)
    #dbg_value(i32 0, !3702, !DIExpression(), !3699)
  %0 = load i8, ptr %pk, align 1, !dbg !3703
  store i8 %0, ptr %rho, align 1, !dbg !3706
    #dbg_value(i32 1, !3702, !DIExpression(), !3699)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %pk, i32 1, !dbg !3703
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3703
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3707
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3706
    #dbg_value(i32 2, !3702, !DIExpression(), !3699)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %pk, i32 2, !dbg !3703
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3703
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3707
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3706
    #dbg_value(i32 3, !3702, !DIExpression(), !3699)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %pk, i32 3, !dbg !3703
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3703
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3707
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3706
    #dbg_value(i32 4, !3702, !DIExpression(), !3699)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %pk, i32 4, !dbg !3703
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3703
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3707
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3706
    #dbg_value(i32 5, !3702, !DIExpression(), !3699)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %pk, i32 5, !dbg !3703
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3703
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3707
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3706
    #dbg_value(i32 6, !3702, !DIExpression(), !3699)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %pk, i32 6, !dbg !3703
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3703
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3707
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3706
    #dbg_value(i32 7, !3702, !DIExpression(), !3699)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %pk, i32 7, !dbg !3703
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3703
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3707
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3706
    #dbg_value(i32 8, !3702, !DIExpression(), !3699)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %pk, i32 8, !dbg !3703
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3703
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3707
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3706
    #dbg_value(i32 9, !3702, !DIExpression(), !3699)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %pk, i32 9, !dbg !3703
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3703
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3707
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3706
    #dbg_value(i32 10, !3702, !DIExpression(), !3699)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %pk, i32 10, !dbg !3703
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3703
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3707
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3706
    #dbg_value(i32 11, !3702, !DIExpression(), !3699)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %pk, i32 11, !dbg !3703
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3703
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3707
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3706
    #dbg_value(i32 12, !3702, !DIExpression(), !3699)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %pk, i32 12, !dbg !3703
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3703
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3707
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3706
    #dbg_value(i32 13, !3702, !DIExpression(), !3699)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %pk, i32 13, !dbg !3703
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3703
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3707
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3706
    #dbg_value(i32 14, !3702, !DIExpression(), !3699)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %pk, i32 14, !dbg !3703
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3703
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3707
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3706
    #dbg_value(i32 15, !3702, !DIExpression(), !3699)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %pk, i32 15, !dbg !3703
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3703
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3707
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3706
    #dbg_value(i32 16, !3702, !DIExpression(), !3699)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %pk, i32 16, !dbg !3703
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3703
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3707
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3706
    #dbg_value(i32 17, !3702, !DIExpression(), !3699)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %pk, i32 17, !dbg !3703
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3703
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3707
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3706
    #dbg_value(i32 18, !3702, !DIExpression(), !3699)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %pk, i32 18, !dbg !3703
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3703
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3707
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3706
    #dbg_value(i32 19, !3702, !DIExpression(), !3699)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %pk, i32 19, !dbg !3703
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3703
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3707
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3706
    #dbg_value(i32 20, !3702, !DIExpression(), !3699)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %pk, i32 20, !dbg !3703
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3703
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3707
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3706
    #dbg_value(i32 21, !3702, !DIExpression(), !3699)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %pk, i32 21, !dbg !3703
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3703
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3707
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3706
    #dbg_value(i32 22, !3702, !DIExpression(), !3699)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %pk, i32 22, !dbg !3703
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3703
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3707
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3706
    #dbg_value(i32 23, !3702, !DIExpression(), !3699)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %pk, i32 23, !dbg !3703
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3703
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3707
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3706
    #dbg_value(i32 24, !3702, !DIExpression(), !3699)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %pk, i32 24, !dbg !3703
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3703
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3707
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3706
    #dbg_value(i32 25, !3702, !DIExpression(), !3699)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %pk, i32 25, !dbg !3703
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3703
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3707
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3706
    #dbg_value(i32 26, !3702, !DIExpression(), !3699)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %pk, i32 26, !dbg !3703
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3703
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3707
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3706
    #dbg_value(i32 27, !3702, !DIExpression(), !3699)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %pk, i32 27, !dbg !3703
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3703
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3707
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3706
    #dbg_value(i32 28, !3702, !DIExpression(), !3699)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %pk, i32 28, !dbg !3703
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3703
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3707
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3706
    #dbg_value(i32 29, !3702, !DIExpression(), !3699)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %pk, i32 29, !dbg !3703
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3703
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3707
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3706
    #dbg_value(i32 30, !3702, !DIExpression(), !3699)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %pk, i32 30, !dbg !3703
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3703
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3707
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3706
    #dbg_value(i32 31, !3702, !DIExpression(), !3699)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %pk, i32 31, !dbg !3703
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3703
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3707
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3706
    #dbg_value(i32 32, !3702, !DIExpression(), !3699)
  %add.ptr = getelementptr inbounds nuw i8, ptr %pk, i32 32, !dbg !3708
    #dbg_value(ptr %add.ptr, !3701, !DIExpression(), !3699)
    #dbg_value(i32 0, !3702, !DIExpression(), !3699)
    #dbg_value(i32 0, !3702, !DIExpression(), !3699)
  tail call void @pqcrystals_dilithium5_ref_polyt1_unpack(ptr noundef %t1, ptr noundef nonnull %add.ptr) #10, !dbg !3709
    #dbg_value(i32 1, !3702, !DIExpression(), !3699)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %t1, i32 1024, !dbg !3712
  %add.ptr6.1 = getelementptr inbounds nuw i8, ptr %pk, i32 352, !dbg !3713
  tail call void @pqcrystals_dilithium5_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.1, ptr noundef nonnull %add.ptr6.1) #10, !dbg !3709
    #dbg_value(i32 2, !3702, !DIExpression(), !3699)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %t1, i32 2048, !dbg !3712
  %add.ptr6.2 = getelementptr inbounds nuw i8, ptr %pk, i32 672, !dbg !3713
  tail call void @pqcrystals_dilithium5_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.2, ptr noundef nonnull %add.ptr6.2) #10, !dbg !3709
    #dbg_value(i32 3, !3702, !DIExpression(), !3699)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %t1, i32 3072, !dbg !3712
  %add.ptr6.3 = getelementptr inbounds nuw i8, ptr %pk, i32 992, !dbg !3713
  tail call void @pqcrystals_dilithium5_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.3, ptr noundef nonnull %add.ptr6.3) #10, !dbg !3709
    #dbg_value(i32 4, !3702, !DIExpression(), !3699)
  %arrayidx5.4 = getelementptr inbounds nuw i8, ptr %t1, i32 4096, !dbg !3712
  %add.ptr6.4 = getelementptr inbounds nuw i8, ptr %pk, i32 1312, !dbg !3713
  tail call void @pqcrystals_dilithium5_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.4, ptr noundef nonnull %add.ptr6.4) #10, !dbg !3709
    #dbg_value(i32 5, !3702, !DIExpression(), !3699)
  %arrayidx5.5 = getelementptr inbounds nuw i8, ptr %t1, i32 5120, !dbg !3712
  %add.ptr6.5 = getelementptr inbounds nuw i8, ptr %pk, i32 1632, !dbg !3713
  tail call void @pqcrystals_dilithium5_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.5, ptr noundef nonnull %add.ptr6.5) #10, !dbg !3709
    #dbg_value(i32 6, !3702, !DIExpression(), !3699)
  %arrayidx5.6 = getelementptr inbounds nuw i8, ptr %t1, i32 6144, !dbg !3712
  %add.ptr6.6 = getelementptr inbounds nuw i8, ptr %pk, i32 1952, !dbg !3713
  tail call void @pqcrystals_dilithium5_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.6, ptr noundef nonnull %add.ptr6.6) #10, !dbg !3709
    #dbg_value(i32 7, !3702, !DIExpression(), !3699)
  %arrayidx5.7 = getelementptr inbounds nuw i8, ptr %t1, i32 7168, !dbg !3712
  %add.ptr6.7 = getelementptr inbounds nuw i8, ptr %pk, i32 2272, !dbg !3713
  tail call void @pqcrystals_dilithium5_ref_polyt1_unpack(ptr noundef nonnull %arrayidx5.7, ptr noundef nonnull %add.ptr6.7) #10, !dbg !3709
    #dbg_value(i32 8, !3702, !DIExpression(), !3699)
  ret void, !dbg !3714
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_pack_sk(ptr nocapture noundef writeonly initializes((0, 64)) %sk, ptr nocapture noundef readonly %rho, ptr nocapture noundef readonly %tr, ptr nocapture noundef readonly %key, ptr nocapture noundef readonly %t0, ptr nocapture noundef readonly %s1, ptr nocapture noundef readonly %s2) local_unnamed_addr #2 !dbg !3715 {
entry:
    #dbg_value(ptr %sk, !3718, !DIExpression(), !3719)
    #dbg_value(ptr %rho, !3720, !DIExpression(), !3719)
    #dbg_value(ptr %tr, !3721, !DIExpression(), !3719)
    #dbg_value(ptr %key, !3722, !DIExpression(), !3719)
    #dbg_value(ptr %t0, !3723, !DIExpression(), !3719)
    #dbg_value(ptr %s1, !3724, !DIExpression(), !3719)
    #dbg_value(ptr %s2, !3725, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
  %0 = load i8, ptr %rho, align 1, !dbg !3727
  store i8 %0, ptr %sk, align 1, !dbg !3730
    #dbg_value(i32 1, !3726, !DIExpression(), !3719)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3727
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3727
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1, !dbg !3731
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3730
    #dbg_value(i32 2, !3726, !DIExpression(), !3719)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3727
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3727
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %sk, i32 2, !dbg !3731
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3730
    #dbg_value(i32 3, !3726, !DIExpression(), !3719)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3727
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3727
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %sk, i32 3, !dbg !3731
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3730
    #dbg_value(i32 4, !3726, !DIExpression(), !3719)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3727
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3727
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %sk, i32 4, !dbg !3731
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3730
    #dbg_value(i32 5, !3726, !DIExpression(), !3719)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3727
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3727
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %sk, i32 5, !dbg !3731
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3730
    #dbg_value(i32 6, !3726, !DIExpression(), !3719)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3727
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3727
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %sk, i32 6, !dbg !3731
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3730
    #dbg_value(i32 7, !3726, !DIExpression(), !3719)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3727
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3727
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %sk, i32 7, !dbg !3731
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3730
    #dbg_value(i32 8, !3726, !DIExpression(), !3719)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3727
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3727
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %sk, i32 8, !dbg !3731
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3730
    #dbg_value(i32 9, !3726, !DIExpression(), !3719)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3727
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3727
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %sk, i32 9, !dbg !3731
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3730
    #dbg_value(i32 10, !3726, !DIExpression(), !3719)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3727
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3727
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %sk, i32 10, !dbg !3731
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3730
    #dbg_value(i32 11, !3726, !DIExpression(), !3719)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3727
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3727
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %sk, i32 11, !dbg !3731
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3730
    #dbg_value(i32 12, !3726, !DIExpression(), !3719)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3727
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3727
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %sk, i32 12, !dbg !3731
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3730
    #dbg_value(i32 13, !3726, !DIExpression(), !3719)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3727
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3727
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %sk, i32 13, !dbg !3731
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3730
    #dbg_value(i32 14, !3726, !DIExpression(), !3719)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3727
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3727
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %sk, i32 14, !dbg !3731
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3730
    #dbg_value(i32 15, !3726, !DIExpression(), !3719)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3727
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3727
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %sk, i32 15, !dbg !3731
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3730
    #dbg_value(i32 16, !3726, !DIExpression(), !3719)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3727
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3727
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %sk, i32 16, !dbg !3731
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3730
    #dbg_value(i32 17, !3726, !DIExpression(), !3719)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3727
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3727
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %sk, i32 17, !dbg !3731
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3730
    #dbg_value(i32 18, !3726, !DIExpression(), !3719)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3727
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3727
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %sk, i32 18, !dbg !3731
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3730
    #dbg_value(i32 19, !3726, !DIExpression(), !3719)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3727
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3727
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %sk, i32 19, !dbg !3731
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3730
    #dbg_value(i32 20, !3726, !DIExpression(), !3719)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3727
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3727
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %sk, i32 20, !dbg !3731
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3730
    #dbg_value(i32 21, !3726, !DIExpression(), !3719)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3727
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3727
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %sk, i32 21, !dbg !3731
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3730
    #dbg_value(i32 22, !3726, !DIExpression(), !3719)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3727
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3727
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %sk, i32 22, !dbg !3731
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3730
    #dbg_value(i32 23, !3726, !DIExpression(), !3719)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3727
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3727
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %sk, i32 23, !dbg !3731
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3730
    #dbg_value(i32 24, !3726, !DIExpression(), !3719)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3727
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3727
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %sk, i32 24, !dbg !3731
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3730
    #dbg_value(i32 25, !3726, !DIExpression(), !3719)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3727
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3727
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %sk, i32 25, !dbg !3731
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3730
    #dbg_value(i32 26, !3726, !DIExpression(), !3719)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3727
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3727
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %sk, i32 26, !dbg !3731
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3730
    #dbg_value(i32 27, !3726, !DIExpression(), !3719)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3727
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3727
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %sk, i32 27, !dbg !3731
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3730
    #dbg_value(i32 28, !3726, !DIExpression(), !3719)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3727
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3727
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %sk, i32 28, !dbg !3731
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3730
    #dbg_value(i32 29, !3726, !DIExpression(), !3719)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3727
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3727
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %sk, i32 29, !dbg !3731
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3730
    #dbg_value(i32 30, !3726, !DIExpression(), !3719)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3727
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3727
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %sk, i32 30, !dbg !3731
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3730
    #dbg_value(i32 31, !3726, !DIExpression(), !3719)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3727
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3727
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %sk, i32 31, !dbg !3731
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3730
    #dbg_value(i32 32, !3726, !DIExpression(), !3719)
  %add.ptr = getelementptr inbounds nuw i8, ptr %sk, i32 32, !dbg !3732
    #dbg_value(ptr %add.ptr, !3718, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
  %32 = load i8, ptr %key, align 1, !dbg !3733
  store i8 %32, ptr %add.ptr, align 1, !dbg !3736
    #dbg_value(i32 1, !3726, !DIExpression(), !3719)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %key, i32 1, !dbg !3733
  %33 = load i8, ptr %arrayidx5.1, align 1, !dbg !3733
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %sk, i32 33, !dbg !3737
  store i8 %33, ptr %arrayidx6.1, align 1, !dbg !3736
    #dbg_value(i32 2, !3726, !DIExpression(), !3719)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %key, i32 2, !dbg !3733
  %34 = load i8, ptr %arrayidx5.2, align 1, !dbg !3733
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %sk, i32 34, !dbg !3737
  store i8 %34, ptr %arrayidx6.2, align 1, !dbg !3736
    #dbg_value(i32 3, !3726, !DIExpression(), !3719)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %key, i32 3, !dbg !3733
  %35 = load i8, ptr %arrayidx5.3, align 1, !dbg !3733
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %sk, i32 35, !dbg !3737
  store i8 %35, ptr %arrayidx6.3, align 1, !dbg !3736
    #dbg_value(i32 4, !3726, !DIExpression(), !3719)
  %arrayidx5.4 = getelementptr inbounds nuw i8, ptr %key, i32 4, !dbg !3733
  %36 = load i8, ptr %arrayidx5.4, align 1, !dbg !3733
  %arrayidx6.4 = getelementptr inbounds nuw i8, ptr %sk, i32 36, !dbg !3737
  store i8 %36, ptr %arrayidx6.4, align 1, !dbg !3736
    #dbg_value(i32 5, !3726, !DIExpression(), !3719)
  %arrayidx5.5 = getelementptr inbounds nuw i8, ptr %key, i32 5, !dbg !3733
  %37 = load i8, ptr %arrayidx5.5, align 1, !dbg !3733
  %arrayidx6.5 = getelementptr inbounds nuw i8, ptr %sk, i32 37, !dbg !3737
  store i8 %37, ptr %arrayidx6.5, align 1, !dbg !3736
    #dbg_value(i32 6, !3726, !DIExpression(), !3719)
  %arrayidx5.6 = getelementptr inbounds nuw i8, ptr %key, i32 6, !dbg !3733
  %38 = load i8, ptr %arrayidx5.6, align 1, !dbg !3733
  %arrayidx6.6 = getelementptr inbounds nuw i8, ptr %sk, i32 38, !dbg !3737
  store i8 %38, ptr %arrayidx6.6, align 1, !dbg !3736
    #dbg_value(i32 7, !3726, !DIExpression(), !3719)
  %arrayidx5.7 = getelementptr inbounds nuw i8, ptr %key, i32 7, !dbg !3733
  %39 = load i8, ptr %arrayidx5.7, align 1, !dbg !3733
  %arrayidx6.7 = getelementptr inbounds nuw i8, ptr %sk, i32 39, !dbg !3737
  store i8 %39, ptr %arrayidx6.7, align 1, !dbg !3736
    #dbg_value(i32 8, !3726, !DIExpression(), !3719)
  %arrayidx5.8 = getelementptr inbounds nuw i8, ptr %key, i32 8, !dbg !3733
  %40 = load i8, ptr %arrayidx5.8, align 1, !dbg !3733
  %arrayidx6.8 = getelementptr inbounds nuw i8, ptr %sk, i32 40, !dbg !3737
  store i8 %40, ptr %arrayidx6.8, align 1, !dbg !3736
    #dbg_value(i32 9, !3726, !DIExpression(), !3719)
  %arrayidx5.9 = getelementptr inbounds nuw i8, ptr %key, i32 9, !dbg !3733
  %41 = load i8, ptr %arrayidx5.9, align 1, !dbg !3733
  %arrayidx6.9 = getelementptr inbounds nuw i8, ptr %sk, i32 41, !dbg !3737
  store i8 %41, ptr %arrayidx6.9, align 1, !dbg !3736
    #dbg_value(i32 10, !3726, !DIExpression(), !3719)
  %arrayidx5.10 = getelementptr inbounds nuw i8, ptr %key, i32 10, !dbg !3733
  %42 = load i8, ptr %arrayidx5.10, align 1, !dbg !3733
  %arrayidx6.10 = getelementptr inbounds nuw i8, ptr %sk, i32 42, !dbg !3737
  store i8 %42, ptr %arrayidx6.10, align 1, !dbg !3736
    #dbg_value(i32 11, !3726, !DIExpression(), !3719)
  %arrayidx5.11 = getelementptr inbounds nuw i8, ptr %key, i32 11, !dbg !3733
  %43 = load i8, ptr %arrayidx5.11, align 1, !dbg !3733
  %arrayidx6.11 = getelementptr inbounds nuw i8, ptr %sk, i32 43, !dbg !3737
  store i8 %43, ptr %arrayidx6.11, align 1, !dbg !3736
    #dbg_value(i32 12, !3726, !DIExpression(), !3719)
  %arrayidx5.12 = getelementptr inbounds nuw i8, ptr %key, i32 12, !dbg !3733
  %44 = load i8, ptr %arrayidx5.12, align 1, !dbg !3733
  %arrayidx6.12 = getelementptr inbounds nuw i8, ptr %sk, i32 44, !dbg !3737
  store i8 %44, ptr %arrayidx6.12, align 1, !dbg !3736
    #dbg_value(i32 13, !3726, !DIExpression(), !3719)
  %arrayidx5.13 = getelementptr inbounds nuw i8, ptr %key, i32 13, !dbg !3733
  %45 = load i8, ptr %arrayidx5.13, align 1, !dbg !3733
  %arrayidx6.13 = getelementptr inbounds nuw i8, ptr %sk, i32 45, !dbg !3737
  store i8 %45, ptr %arrayidx6.13, align 1, !dbg !3736
    #dbg_value(i32 14, !3726, !DIExpression(), !3719)
  %arrayidx5.14 = getelementptr inbounds nuw i8, ptr %key, i32 14, !dbg !3733
  %46 = load i8, ptr %arrayidx5.14, align 1, !dbg !3733
  %arrayidx6.14 = getelementptr inbounds nuw i8, ptr %sk, i32 46, !dbg !3737
  store i8 %46, ptr %arrayidx6.14, align 1, !dbg !3736
    #dbg_value(i32 15, !3726, !DIExpression(), !3719)
  %arrayidx5.15 = getelementptr inbounds nuw i8, ptr %key, i32 15, !dbg !3733
  %47 = load i8, ptr %arrayidx5.15, align 1, !dbg !3733
  %arrayidx6.15 = getelementptr inbounds nuw i8, ptr %sk, i32 47, !dbg !3737
  store i8 %47, ptr %arrayidx6.15, align 1, !dbg !3736
    #dbg_value(i32 16, !3726, !DIExpression(), !3719)
  %arrayidx5.16 = getelementptr inbounds nuw i8, ptr %key, i32 16, !dbg !3733
  %48 = load i8, ptr %arrayidx5.16, align 1, !dbg !3733
  %arrayidx6.16 = getelementptr inbounds nuw i8, ptr %sk, i32 48, !dbg !3737
  store i8 %48, ptr %arrayidx6.16, align 1, !dbg !3736
    #dbg_value(i32 17, !3726, !DIExpression(), !3719)
  %arrayidx5.17 = getelementptr inbounds nuw i8, ptr %key, i32 17, !dbg !3733
  %49 = load i8, ptr %arrayidx5.17, align 1, !dbg !3733
  %arrayidx6.17 = getelementptr inbounds nuw i8, ptr %sk, i32 49, !dbg !3737
  store i8 %49, ptr %arrayidx6.17, align 1, !dbg !3736
    #dbg_value(i32 18, !3726, !DIExpression(), !3719)
  %arrayidx5.18 = getelementptr inbounds nuw i8, ptr %key, i32 18, !dbg !3733
  %50 = load i8, ptr %arrayidx5.18, align 1, !dbg !3733
  %arrayidx6.18 = getelementptr inbounds nuw i8, ptr %sk, i32 50, !dbg !3737
  store i8 %50, ptr %arrayidx6.18, align 1, !dbg !3736
    #dbg_value(i32 19, !3726, !DIExpression(), !3719)
  %arrayidx5.19 = getelementptr inbounds nuw i8, ptr %key, i32 19, !dbg !3733
  %51 = load i8, ptr %arrayidx5.19, align 1, !dbg !3733
  %arrayidx6.19 = getelementptr inbounds nuw i8, ptr %sk, i32 51, !dbg !3737
  store i8 %51, ptr %arrayidx6.19, align 1, !dbg !3736
    #dbg_value(i32 20, !3726, !DIExpression(), !3719)
  %arrayidx5.20 = getelementptr inbounds nuw i8, ptr %key, i32 20, !dbg !3733
  %52 = load i8, ptr %arrayidx5.20, align 1, !dbg !3733
  %arrayidx6.20 = getelementptr inbounds nuw i8, ptr %sk, i32 52, !dbg !3737
  store i8 %52, ptr %arrayidx6.20, align 1, !dbg !3736
    #dbg_value(i32 21, !3726, !DIExpression(), !3719)
  %arrayidx5.21 = getelementptr inbounds nuw i8, ptr %key, i32 21, !dbg !3733
  %53 = load i8, ptr %arrayidx5.21, align 1, !dbg !3733
  %arrayidx6.21 = getelementptr inbounds nuw i8, ptr %sk, i32 53, !dbg !3737
  store i8 %53, ptr %arrayidx6.21, align 1, !dbg !3736
    #dbg_value(i32 22, !3726, !DIExpression(), !3719)
  %arrayidx5.22 = getelementptr inbounds nuw i8, ptr %key, i32 22, !dbg !3733
  %54 = load i8, ptr %arrayidx5.22, align 1, !dbg !3733
  %arrayidx6.22 = getelementptr inbounds nuw i8, ptr %sk, i32 54, !dbg !3737
  store i8 %54, ptr %arrayidx6.22, align 1, !dbg !3736
    #dbg_value(i32 23, !3726, !DIExpression(), !3719)
  %arrayidx5.23 = getelementptr inbounds nuw i8, ptr %key, i32 23, !dbg !3733
  %55 = load i8, ptr %arrayidx5.23, align 1, !dbg !3733
  %arrayidx6.23 = getelementptr inbounds nuw i8, ptr %sk, i32 55, !dbg !3737
  store i8 %55, ptr %arrayidx6.23, align 1, !dbg !3736
    #dbg_value(i32 24, !3726, !DIExpression(), !3719)
  %arrayidx5.24 = getelementptr inbounds nuw i8, ptr %key, i32 24, !dbg !3733
  %56 = load i8, ptr %arrayidx5.24, align 1, !dbg !3733
  %arrayidx6.24 = getelementptr inbounds nuw i8, ptr %sk, i32 56, !dbg !3737
  store i8 %56, ptr %arrayidx6.24, align 1, !dbg !3736
    #dbg_value(i32 25, !3726, !DIExpression(), !3719)
  %arrayidx5.25 = getelementptr inbounds nuw i8, ptr %key, i32 25, !dbg !3733
  %57 = load i8, ptr %arrayidx5.25, align 1, !dbg !3733
  %arrayidx6.25 = getelementptr inbounds nuw i8, ptr %sk, i32 57, !dbg !3737
  store i8 %57, ptr %arrayidx6.25, align 1, !dbg !3736
    #dbg_value(i32 26, !3726, !DIExpression(), !3719)
  %arrayidx5.26 = getelementptr inbounds nuw i8, ptr %key, i32 26, !dbg !3733
  %58 = load i8, ptr %arrayidx5.26, align 1, !dbg !3733
  %arrayidx6.26 = getelementptr inbounds nuw i8, ptr %sk, i32 58, !dbg !3737
  store i8 %58, ptr %arrayidx6.26, align 1, !dbg !3736
    #dbg_value(i32 27, !3726, !DIExpression(), !3719)
  %arrayidx5.27 = getelementptr inbounds nuw i8, ptr %key, i32 27, !dbg !3733
  %59 = load i8, ptr %arrayidx5.27, align 1, !dbg !3733
  %arrayidx6.27 = getelementptr inbounds nuw i8, ptr %sk, i32 59, !dbg !3737
  store i8 %59, ptr %arrayidx6.27, align 1, !dbg !3736
    #dbg_value(i32 28, !3726, !DIExpression(), !3719)
  %arrayidx5.28 = getelementptr inbounds nuw i8, ptr %key, i32 28, !dbg !3733
  %60 = load i8, ptr %arrayidx5.28, align 1, !dbg !3733
  %arrayidx6.28 = getelementptr inbounds nuw i8, ptr %sk, i32 60, !dbg !3737
  store i8 %60, ptr %arrayidx6.28, align 1, !dbg !3736
    #dbg_value(i32 29, !3726, !DIExpression(), !3719)
  %arrayidx5.29 = getelementptr inbounds nuw i8, ptr %key, i32 29, !dbg !3733
  %61 = load i8, ptr %arrayidx5.29, align 1, !dbg !3733
  %arrayidx6.29 = getelementptr inbounds nuw i8, ptr %sk, i32 61, !dbg !3737
  store i8 %61, ptr %arrayidx6.29, align 1, !dbg !3736
    #dbg_value(i32 30, !3726, !DIExpression(), !3719)
  %arrayidx5.30 = getelementptr inbounds nuw i8, ptr %key, i32 30, !dbg !3733
  %62 = load i8, ptr %arrayidx5.30, align 1, !dbg !3733
  %arrayidx6.30 = getelementptr inbounds nuw i8, ptr %sk, i32 62, !dbg !3737
  store i8 %62, ptr %arrayidx6.30, align 1, !dbg !3736
    #dbg_value(i32 31, !3726, !DIExpression(), !3719)
  %arrayidx5.31 = getelementptr inbounds nuw i8, ptr %key, i32 31, !dbg !3733
  %63 = load i8, ptr %arrayidx5.31, align 1, !dbg !3733
  %arrayidx6.31 = getelementptr inbounds nuw i8, ptr %sk, i32 63, !dbg !3737
  store i8 %63, ptr %arrayidx6.31, align 1, !dbg !3736
    #dbg_value(i32 32, !3726, !DIExpression(), !3719)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sk, i32 64, !dbg !3738
    #dbg_value(ptr %add.ptr10, !3718, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
  %sk43 = ptrtoint ptr %sk to i32, !dbg !3727
  %tr44 = ptrtoint ptr %tr to i32, !dbg !3727
  %64 = add i32 %sk43, 64, !dbg !3739
  %65 = sub i32 %64, %tr44, !dbg !3739
  %diff.check = icmp ult i32 %65, 4, !dbg !3739
  br i1 %diff.check, label %for.body13, label %vector.body, !dbg !3739

vector.body:                                      ; preds = %entry
  %wide.load = load <4 x i8>, ptr %tr, align 1, !dbg !3741
  store <4 x i8> %wide.load, ptr %add.ptr10, align 1, !dbg !3743
  %66 = getelementptr inbounds nuw i8, ptr %tr, i32 4, !dbg !3741
  %wide.load.1 = load <4 x i8>, ptr %66, align 1, !dbg !3741
  %67 = getelementptr inbounds nuw i8, ptr %sk, i32 68, !dbg !3744
  store <4 x i8> %wide.load.1, ptr %67, align 1, !dbg !3743
  %68 = getelementptr inbounds nuw i8, ptr %tr, i32 8, !dbg !3741
  %wide.load.2 = load <4 x i8>, ptr %68, align 1, !dbg !3741
  %69 = getelementptr inbounds nuw i8, ptr %sk, i32 72, !dbg !3744
  store <4 x i8> %wide.load.2, ptr %69, align 1, !dbg !3743
  %70 = getelementptr inbounds nuw i8, ptr %tr, i32 12, !dbg !3741
  %wide.load.3 = load <4 x i8>, ptr %70, align 1, !dbg !3741
  %71 = getelementptr inbounds nuw i8, ptr %sk, i32 76, !dbg !3744
  store <4 x i8> %wide.load.3, ptr %71, align 1, !dbg !3743
  %72 = getelementptr inbounds nuw i8, ptr %tr, i32 16, !dbg !3741
  %wide.load.4 = load <4 x i8>, ptr %72, align 1, !dbg !3741
  %73 = getelementptr inbounds nuw i8, ptr %sk, i32 80, !dbg !3744
  store <4 x i8> %wide.load.4, ptr %73, align 1, !dbg !3743
  %74 = getelementptr inbounds nuw i8, ptr %tr, i32 20, !dbg !3741
  %wide.load.5 = load <4 x i8>, ptr %74, align 1, !dbg !3741
  %75 = getelementptr inbounds nuw i8, ptr %sk, i32 84, !dbg !3744
  store <4 x i8> %wide.load.5, ptr %75, align 1, !dbg !3743
  %76 = getelementptr inbounds nuw i8, ptr %tr, i32 24, !dbg !3741
  %wide.load.6 = load <4 x i8>, ptr %76, align 1, !dbg !3741
  %77 = getelementptr inbounds nuw i8, ptr %sk, i32 88, !dbg !3744
  store <4 x i8> %wide.load.6, ptr %77, align 1, !dbg !3743
  %78 = getelementptr inbounds nuw i8, ptr %tr, i32 28, !dbg !3741
  %wide.load.7 = load <4 x i8>, ptr %78, align 1, !dbg !3741
  %79 = getelementptr inbounds nuw i8, ptr %sk, i32 92, !dbg !3744
  store <4 x i8> %wide.load.7, ptr %79, align 1, !dbg !3743
  %80 = getelementptr inbounds nuw i8, ptr %tr, i32 32, !dbg !3741
  %wide.load.8 = load <4 x i8>, ptr %80, align 1, !dbg !3741
  %81 = getelementptr inbounds nuw i8, ptr %sk, i32 96, !dbg !3744
  store <4 x i8> %wide.load.8, ptr %81, align 1, !dbg !3743
  %82 = getelementptr inbounds nuw i8, ptr %tr, i32 36, !dbg !3741
  %wide.load.9 = load <4 x i8>, ptr %82, align 1, !dbg !3741
  %83 = getelementptr inbounds nuw i8, ptr %sk, i32 100, !dbg !3744
  store <4 x i8> %wide.load.9, ptr %83, align 1, !dbg !3743
  %84 = getelementptr inbounds nuw i8, ptr %tr, i32 40, !dbg !3741
  %wide.load.10 = load <4 x i8>, ptr %84, align 1, !dbg !3741
  %85 = getelementptr inbounds nuw i8, ptr %sk, i32 104, !dbg !3744
  store <4 x i8> %wide.load.10, ptr %85, align 1, !dbg !3743
  %86 = getelementptr inbounds nuw i8, ptr %tr, i32 44, !dbg !3741
  %wide.load.11 = load <4 x i8>, ptr %86, align 1, !dbg !3741
  %87 = getelementptr inbounds nuw i8, ptr %sk, i32 108, !dbg !3744
  store <4 x i8> %wide.load.11, ptr %87, align 1, !dbg !3743
  %88 = getelementptr inbounds nuw i8, ptr %tr, i32 48, !dbg !3741
  %wide.load.12 = load <4 x i8>, ptr %88, align 1, !dbg !3741
  %89 = getelementptr inbounds nuw i8, ptr %sk, i32 112, !dbg !3744
  store <4 x i8> %wide.load.12, ptr %89, align 1, !dbg !3743
  %90 = getelementptr inbounds nuw i8, ptr %tr, i32 52, !dbg !3741
  %wide.load.13 = load <4 x i8>, ptr %90, align 1, !dbg !3741
  %91 = getelementptr inbounds nuw i8, ptr %sk, i32 116, !dbg !3744
  store <4 x i8> %wide.load.13, ptr %91, align 1, !dbg !3743
  %92 = getelementptr inbounds nuw i8, ptr %tr, i32 56, !dbg !3741
  %wide.load.14 = load <4 x i8>, ptr %92, align 1, !dbg !3741
  %93 = getelementptr inbounds nuw i8, ptr %sk, i32 120, !dbg !3744
  store <4 x i8> %wide.load.14, ptr %93, align 1, !dbg !3743
  %94 = getelementptr inbounds nuw i8, ptr %tr, i32 60, !dbg !3741
  %wide.load.15 = load <4 x i8>, ptr %94, align 1, !dbg !3741
  %95 = getelementptr inbounds nuw i8, ptr %sk, i32 124, !dbg !3744
  store <4 x i8> %wide.load.15, ptr %95, align 1, !dbg !3743
  br label %for.end18, !dbg !3745

for.body13:                                       ; preds = %entry, %for.body13
  %i.236 = phi i32 [ %inc17, %for.body13 ], [ 0, %entry ]
    #dbg_value(i32 %i.236, !3726, !DIExpression(), !3719)
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %tr, i32 %i.236, !dbg !3741
  %96 = load i8, ptr %arrayidx14, align 1, !dbg !3741
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %i.236, !dbg !3744
  store i8 %96, ptr %arrayidx15, align 1, !dbg !3743
  %inc17 = add nuw nsw i32 %i.236, 1, !dbg !3746
    #dbg_value(i32 %inc17, !3726, !DIExpression(), !3719)
  %exitcond.not = icmp eq i32 %inc17, 64, !dbg !3747
  br i1 %exitcond.not, label %for.end18, label %for.body13, !dbg !3739, !llvm.loop !3748

for.end18:                                        ; preds = %for.body13, %vector.body
  %add.ptr19 = getelementptr inbounds nuw i8, ptr %sk, i32 128, !dbg !3745
    #dbg_value(ptr %add.ptr19, !3718, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr19, ptr noundef %s1) #10, !dbg !3750
    #dbg_value(i32 1, !3726, !DIExpression(), !3719)
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr %sk, i32 224, !dbg !3753
  %arrayidx24.1 = getelementptr inbounds nuw i8, ptr %s1, i32 1024, !dbg !3754
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr23.1, ptr noundef nonnull %arrayidx24.1) #10, !dbg !3750
    #dbg_value(i32 2, !3726, !DIExpression(), !3719)
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr %sk, i32 320, !dbg !3753
  %arrayidx24.2 = getelementptr inbounds nuw i8, ptr %s1, i32 2048, !dbg !3754
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr23.2, ptr noundef nonnull %arrayidx24.2) #10, !dbg !3750
    #dbg_value(i32 3, !3726, !DIExpression(), !3719)
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr %sk, i32 416, !dbg !3753
  %arrayidx24.3 = getelementptr inbounds nuw i8, ptr %s1, i32 3072, !dbg !3754
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr23.3, ptr noundef nonnull %arrayidx24.3) #10, !dbg !3750
    #dbg_value(i32 4, !3726, !DIExpression(), !3719)
  %add.ptr23.4 = getelementptr inbounds nuw i8, ptr %sk, i32 512, !dbg !3753
  %arrayidx24.4 = getelementptr inbounds nuw i8, ptr %s1, i32 4096, !dbg !3754
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr23.4, ptr noundef nonnull %arrayidx24.4) #10, !dbg !3750
    #dbg_value(i32 5, !3726, !DIExpression(), !3719)
  %add.ptr23.5 = getelementptr inbounds nuw i8, ptr %sk, i32 608, !dbg !3753
  %arrayidx24.5 = getelementptr inbounds nuw i8, ptr %s1, i32 5120, !dbg !3754
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr23.5, ptr noundef nonnull %arrayidx24.5) #10, !dbg !3750
    #dbg_value(i32 6, !3726, !DIExpression(), !3719)
  %add.ptr23.6 = getelementptr inbounds nuw i8, ptr %sk, i32 704, !dbg !3753
  %arrayidx24.6 = getelementptr inbounds nuw i8, ptr %s1, i32 6144, !dbg !3754
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr23.6, ptr noundef nonnull %arrayidx24.6) #10, !dbg !3750
    #dbg_value(i32 7, !3726, !DIExpression(), !3719)
  %add.ptr28 = getelementptr inbounds nuw i8, ptr %sk, i32 800, !dbg !3755
    #dbg_value(ptr %add.ptr28, !3718, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr28, ptr noundef %s2) #10, !dbg !3756
    #dbg_value(i32 1, !3726, !DIExpression(), !3719)
  %add.ptr33.1 = getelementptr inbounds nuw i8, ptr %sk, i32 896, !dbg !3759
  %arrayidx34.1 = getelementptr inbounds nuw i8, ptr %s2, i32 1024, !dbg !3760
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr33.1, ptr noundef nonnull %arrayidx34.1) #10, !dbg !3756
    #dbg_value(i32 2, !3726, !DIExpression(), !3719)
  %add.ptr33.2 = getelementptr inbounds nuw i8, ptr %sk, i32 992, !dbg !3759
  %arrayidx34.2 = getelementptr inbounds nuw i8, ptr %s2, i32 2048, !dbg !3760
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr33.2, ptr noundef nonnull %arrayidx34.2) #10, !dbg !3756
    #dbg_value(i32 3, !3726, !DIExpression(), !3719)
  %add.ptr33.3 = getelementptr inbounds nuw i8, ptr %sk, i32 1088, !dbg !3759
  %arrayidx34.3 = getelementptr inbounds nuw i8, ptr %s2, i32 3072, !dbg !3760
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr33.3, ptr noundef nonnull %arrayidx34.3) #10, !dbg !3756
    #dbg_value(i32 4, !3726, !DIExpression(), !3719)
  %add.ptr33.4 = getelementptr inbounds nuw i8, ptr %sk, i32 1184, !dbg !3759
  %arrayidx34.4 = getelementptr inbounds nuw i8, ptr %s2, i32 4096, !dbg !3760
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr33.4, ptr noundef nonnull %arrayidx34.4) #10, !dbg !3756
    #dbg_value(i32 5, !3726, !DIExpression(), !3719)
  %add.ptr33.5 = getelementptr inbounds nuw i8, ptr %sk, i32 1280, !dbg !3759
  %arrayidx34.5 = getelementptr inbounds nuw i8, ptr %s2, i32 5120, !dbg !3760
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr33.5, ptr noundef nonnull %arrayidx34.5) #10, !dbg !3756
    #dbg_value(i32 6, !3726, !DIExpression(), !3719)
  %add.ptr33.6 = getelementptr inbounds nuw i8, ptr %sk, i32 1376, !dbg !3759
  %arrayidx34.6 = getelementptr inbounds nuw i8, ptr %s2, i32 6144, !dbg !3760
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr33.6, ptr noundef nonnull %arrayidx34.6) #10, !dbg !3756
    #dbg_value(i32 7, !3726, !DIExpression(), !3719)
  %add.ptr33.7 = getelementptr inbounds nuw i8, ptr %sk, i32 1472, !dbg !3759
  %arrayidx34.7 = getelementptr inbounds nuw i8, ptr %s2, i32 7168, !dbg !3760
  tail call void @pqcrystals_dilithium5_ref_polyeta_pack(ptr noundef nonnull %add.ptr33.7, ptr noundef nonnull %arrayidx34.7) #10, !dbg !3756
    #dbg_value(i32 8, !3726, !DIExpression(), !3719)
  %add.ptr38 = getelementptr inbounds nuw i8, ptr %sk, i32 1568, !dbg !3761
    #dbg_value(ptr %add.ptr38, !3718, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
    #dbg_value(i32 0, !3726, !DIExpression(), !3719)
  tail call void @pqcrystals_dilithium5_ref_polyt0_pack(ptr noundef nonnull %add.ptr38, ptr noundef %t0) #10, !dbg !3762
    #dbg_value(i32 1, !3726, !DIExpression(), !3719)
  %add.ptr43.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1984, !dbg !3765
  %arrayidx44.1 = getelementptr inbounds nuw i8, ptr %t0, i32 1024, !dbg !3766
  tail call void @pqcrystals_dilithium5_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.1, ptr noundef nonnull %arrayidx44.1) #10, !dbg !3762
    #dbg_value(i32 2, !3726, !DIExpression(), !3719)
  %add.ptr43.2 = getelementptr inbounds nuw i8, ptr %sk, i32 2400, !dbg !3765
  %arrayidx44.2 = getelementptr inbounds nuw i8, ptr %t0, i32 2048, !dbg !3766
  tail call void @pqcrystals_dilithium5_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.2, ptr noundef nonnull %arrayidx44.2) #10, !dbg !3762
    #dbg_value(i32 3, !3726, !DIExpression(), !3719)
  %add.ptr43.3 = getelementptr inbounds nuw i8, ptr %sk, i32 2816, !dbg !3765
  %arrayidx44.3 = getelementptr inbounds nuw i8, ptr %t0, i32 3072, !dbg !3766
  tail call void @pqcrystals_dilithium5_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.3, ptr noundef nonnull %arrayidx44.3) #10, !dbg !3762
    #dbg_value(i32 4, !3726, !DIExpression(), !3719)
  %add.ptr43.4 = getelementptr inbounds nuw i8, ptr %sk, i32 3232, !dbg !3765
  %arrayidx44.4 = getelementptr inbounds nuw i8, ptr %t0, i32 4096, !dbg !3766
  tail call void @pqcrystals_dilithium5_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.4, ptr noundef nonnull %arrayidx44.4) #10, !dbg !3762
    #dbg_value(i32 5, !3726, !DIExpression(), !3719)
  %add.ptr43.5 = getelementptr inbounds nuw i8, ptr %sk, i32 3648, !dbg !3765
  %arrayidx44.5 = getelementptr inbounds nuw i8, ptr %t0, i32 5120, !dbg !3766
  tail call void @pqcrystals_dilithium5_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.5, ptr noundef nonnull %arrayidx44.5) #10, !dbg !3762
    #dbg_value(i32 6, !3726, !DIExpression(), !3719)
  %add.ptr43.6 = getelementptr inbounds nuw i8, ptr %sk, i32 4064, !dbg !3765
  %arrayidx44.6 = getelementptr inbounds nuw i8, ptr %t0, i32 6144, !dbg !3766
  tail call void @pqcrystals_dilithium5_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.6, ptr noundef nonnull %arrayidx44.6) #10, !dbg !3762
    #dbg_value(i32 7, !3726, !DIExpression(), !3719)
  %add.ptr43.7 = getelementptr inbounds nuw i8, ptr %sk, i32 4480, !dbg !3765
  %arrayidx44.7 = getelementptr inbounds nuw i8, ptr %t0, i32 7168, !dbg !3766
  tail call void @pqcrystals_dilithium5_ref_polyt0_pack(ptr noundef nonnull %add.ptr43.7, ptr noundef nonnull %arrayidx44.7) #10, !dbg !3762
    #dbg_value(i32 8, !3726, !DIExpression(), !3719)
  ret void, !dbg !3767
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_unpack_sk(ptr nocapture noundef writeonly initializes((0, 32)) %rho, ptr nocapture noundef writeonly %tr, ptr nocapture noundef writeonly initializes((0, 32)) %key, ptr nocapture noundef writeonly %t0, ptr nocapture noundef writeonly %s1, ptr nocapture noundef writeonly %s2, ptr nocapture noundef readonly %sk) local_unnamed_addr #2 !dbg !3768 {
entry:
    #dbg_value(ptr %rho, !3771, !DIExpression(), !3772)
    #dbg_value(ptr %tr, !3773, !DIExpression(), !3772)
    #dbg_value(ptr %key, !3774, !DIExpression(), !3772)
    #dbg_value(ptr %t0, !3775, !DIExpression(), !3772)
    #dbg_value(ptr %s1, !3776, !DIExpression(), !3772)
    #dbg_value(ptr %s2, !3777, !DIExpression(), !3772)
    #dbg_value(ptr %sk, !3778, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
  %0 = load i8, ptr %sk, align 1, !dbg !3780
  store i8 %0, ptr %rho, align 1, !dbg !3783
    #dbg_value(i32 1, !3779, !DIExpression(), !3772)
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1, !dbg !3780
  %1 = load i8, ptr %arrayidx.1, align 1, !dbg !3780
  %arrayidx1.1 = getelementptr inbounds nuw i8, ptr %rho, i32 1, !dbg !3784
  store i8 %1, ptr %arrayidx1.1, align 1, !dbg !3783
    #dbg_value(i32 2, !3779, !DIExpression(), !3772)
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr %sk, i32 2, !dbg !3780
  %2 = load i8, ptr %arrayidx.2, align 1, !dbg !3780
  %arrayidx1.2 = getelementptr inbounds nuw i8, ptr %rho, i32 2, !dbg !3784
  store i8 %2, ptr %arrayidx1.2, align 1, !dbg !3783
    #dbg_value(i32 3, !3779, !DIExpression(), !3772)
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr %sk, i32 3, !dbg !3780
  %3 = load i8, ptr %arrayidx.3, align 1, !dbg !3780
  %arrayidx1.3 = getelementptr inbounds nuw i8, ptr %rho, i32 3, !dbg !3784
  store i8 %3, ptr %arrayidx1.3, align 1, !dbg !3783
    #dbg_value(i32 4, !3779, !DIExpression(), !3772)
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr %sk, i32 4, !dbg !3780
  %4 = load i8, ptr %arrayidx.4, align 1, !dbg !3780
  %arrayidx1.4 = getelementptr inbounds nuw i8, ptr %rho, i32 4, !dbg !3784
  store i8 %4, ptr %arrayidx1.4, align 1, !dbg !3783
    #dbg_value(i32 5, !3779, !DIExpression(), !3772)
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr %sk, i32 5, !dbg !3780
  %5 = load i8, ptr %arrayidx.5, align 1, !dbg !3780
  %arrayidx1.5 = getelementptr inbounds nuw i8, ptr %rho, i32 5, !dbg !3784
  store i8 %5, ptr %arrayidx1.5, align 1, !dbg !3783
    #dbg_value(i32 6, !3779, !DIExpression(), !3772)
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr %sk, i32 6, !dbg !3780
  %6 = load i8, ptr %arrayidx.6, align 1, !dbg !3780
  %arrayidx1.6 = getelementptr inbounds nuw i8, ptr %rho, i32 6, !dbg !3784
  store i8 %6, ptr %arrayidx1.6, align 1, !dbg !3783
    #dbg_value(i32 7, !3779, !DIExpression(), !3772)
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr %sk, i32 7, !dbg !3780
  %7 = load i8, ptr %arrayidx.7, align 1, !dbg !3780
  %arrayidx1.7 = getelementptr inbounds nuw i8, ptr %rho, i32 7, !dbg !3784
  store i8 %7, ptr %arrayidx1.7, align 1, !dbg !3783
    #dbg_value(i32 8, !3779, !DIExpression(), !3772)
  %arrayidx.8 = getelementptr inbounds nuw i8, ptr %sk, i32 8, !dbg !3780
  %8 = load i8, ptr %arrayidx.8, align 1, !dbg !3780
  %arrayidx1.8 = getelementptr inbounds nuw i8, ptr %rho, i32 8, !dbg !3784
  store i8 %8, ptr %arrayidx1.8, align 1, !dbg !3783
    #dbg_value(i32 9, !3779, !DIExpression(), !3772)
  %arrayidx.9 = getelementptr inbounds nuw i8, ptr %sk, i32 9, !dbg !3780
  %9 = load i8, ptr %arrayidx.9, align 1, !dbg !3780
  %arrayidx1.9 = getelementptr inbounds nuw i8, ptr %rho, i32 9, !dbg !3784
  store i8 %9, ptr %arrayidx1.9, align 1, !dbg !3783
    #dbg_value(i32 10, !3779, !DIExpression(), !3772)
  %arrayidx.10 = getelementptr inbounds nuw i8, ptr %sk, i32 10, !dbg !3780
  %10 = load i8, ptr %arrayidx.10, align 1, !dbg !3780
  %arrayidx1.10 = getelementptr inbounds nuw i8, ptr %rho, i32 10, !dbg !3784
  store i8 %10, ptr %arrayidx1.10, align 1, !dbg !3783
    #dbg_value(i32 11, !3779, !DIExpression(), !3772)
  %arrayidx.11 = getelementptr inbounds nuw i8, ptr %sk, i32 11, !dbg !3780
  %11 = load i8, ptr %arrayidx.11, align 1, !dbg !3780
  %arrayidx1.11 = getelementptr inbounds nuw i8, ptr %rho, i32 11, !dbg !3784
  store i8 %11, ptr %arrayidx1.11, align 1, !dbg !3783
    #dbg_value(i32 12, !3779, !DIExpression(), !3772)
  %arrayidx.12 = getelementptr inbounds nuw i8, ptr %sk, i32 12, !dbg !3780
  %12 = load i8, ptr %arrayidx.12, align 1, !dbg !3780
  %arrayidx1.12 = getelementptr inbounds nuw i8, ptr %rho, i32 12, !dbg !3784
  store i8 %12, ptr %arrayidx1.12, align 1, !dbg !3783
    #dbg_value(i32 13, !3779, !DIExpression(), !3772)
  %arrayidx.13 = getelementptr inbounds nuw i8, ptr %sk, i32 13, !dbg !3780
  %13 = load i8, ptr %arrayidx.13, align 1, !dbg !3780
  %arrayidx1.13 = getelementptr inbounds nuw i8, ptr %rho, i32 13, !dbg !3784
  store i8 %13, ptr %arrayidx1.13, align 1, !dbg !3783
    #dbg_value(i32 14, !3779, !DIExpression(), !3772)
  %arrayidx.14 = getelementptr inbounds nuw i8, ptr %sk, i32 14, !dbg !3780
  %14 = load i8, ptr %arrayidx.14, align 1, !dbg !3780
  %arrayidx1.14 = getelementptr inbounds nuw i8, ptr %rho, i32 14, !dbg !3784
  store i8 %14, ptr %arrayidx1.14, align 1, !dbg !3783
    #dbg_value(i32 15, !3779, !DIExpression(), !3772)
  %arrayidx.15 = getelementptr inbounds nuw i8, ptr %sk, i32 15, !dbg !3780
  %15 = load i8, ptr %arrayidx.15, align 1, !dbg !3780
  %arrayidx1.15 = getelementptr inbounds nuw i8, ptr %rho, i32 15, !dbg !3784
  store i8 %15, ptr %arrayidx1.15, align 1, !dbg !3783
    #dbg_value(i32 16, !3779, !DIExpression(), !3772)
  %arrayidx.16 = getelementptr inbounds nuw i8, ptr %sk, i32 16, !dbg !3780
  %16 = load i8, ptr %arrayidx.16, align 1, !dbg !3780
  %arrayidx1.16 = getelementptr inbounds nuw i8, ptr %rho, i32 16, !dbg !3784
  store i8 %16, ptr %arrayidx1.16, align 1, !dbg !3783
    #dbg_value(i32 17, !3779, !DIExpression(), !3772)
  %arrayidx.17 = getelementptr inbounds nuw i8, ptr %sk, i32 17, !dbg !3780
  %17 = load i8, ptr %arrayidx.17, align 1, !dbg !3780
  %arrayidx1.17 = getelementptr inbounds nuw i8, ptr %rho, i32 17, !dbg !3784
  store i8 %17, ptr %arrayidx1.17, align 1, !dbg !3783
    #dbg_value(i32 18, !3779, !DIExpression(), !3772)
  %arrayidx.18 = getelementptr inbounds nuw i8, ptr %sk, i32 18, !dbg !3780
  %18 = load i8, ptr %arrayidx.18, align 1, !dbg !3780
  %arrayidx1.18 = getelementptr inbounds nuw i8, ptr %rho, i32 18, !dbg !3784
  store i8 %18, ptr %arrayidx1.18, align 1, !dbg !3783
    #dbg_value(i32 19, !3779, !DIExpression(), !3772)
  %arrayidx.19 = getelementptr inbounds nuw i8, ptr %sk, i32 19, !dbg !3780
  %19 = load i8, ptr %arrayidx.19, align 1, !dbg !3780
  %arrayidx1.19 = getelementptr inbounds nuw i8, ptr %rho, i32 19, !dbg !3784
  store i8 %19, ptr %arrayidx1.19, align 1, !dbg !3783
    #dbg_value(i32 20, !3779, !DIExpression(), !3772)
  %arrayidx.20 = getelementptr inbounds nuw i8, ptr %sk, i32 20, !dbg !3780
  %20 = load i8, ptr %arrayidx.20, align 1, !dbg !3780
  %arrayidx1.20 = getelementptr inbounds nuw i8, ptr %rho, i32 20, !dbg !3784
  store i8 %20, ptr %arrayidx1.20, align 1, !dbg !3783
    #dbg_value(i32 21, !3779, !DIExpression(), !3772)
  %arrayidx.21 = getelementptr inbounds nuw i8, ptr %sk, i32 21, !dbg !3780
  %21 = load i8, ptr %arrayidx.21, align 1, !dbg !3780
  %arrayidx1.21 = getelementptr inbounds nuw i8, ptr %rho, i32 21, !dbg !3784
  store i8 %21, ptr %arrayidx1.21, align 1, !dbg !3783
    #dbg_value(i32 22, !3779, !DIExpression(), !3772)
  %arrayidx.22 = getelementptr inbounds nuw i8, ptr %sk, i32 22, !dbg !3780
  %22 = load i8, ptr %arrayidx.22, align 1, !dbg !3780
  %arrayidx1.22 = getelementptr inbounds nuw i8, ptr %rho, i32 22, !dbg !3784
  store i8 %22, ptr %arrayidx1.22, align 1, !dbg !3783
    #dbg_value(i32 23, !3779, !DIExpression(), !3772)
  %arrayidx.23 = getelementptr inbounds nuw i8, ptr %sk, i32 23, !dbg !3780
  %23 = load i8, ptr %arrayidx.23, align 1, !dbg !3780
  %arrayidx1.23 = getelementptr inbounds nuw i8, ptr %rho, i32 23, !dbg !3784
  store i8 %23, ptr %arrayidx1.23, align 1, !dbg !3783
    #dbg_value(i32 24, !3779, !DIExpression(), !3772)
  %arrayidx.24 = getelementptr inbounds nuw i8, ptr %sk, i32 24, !dbg !3780
  %24 = load i8, ptr %arrayidx.24, align 1, !dbg !3780
  %arrayidx1.24 = getelementptr inbounds nuw i8, ptr %rho, i32 24, !dbg !3784
  store i8 %24, ptr %arrayidx1.24, align 1, !dbg !3783
    #dbg_value(i32 25, !3779, !DIExpression(), !3772)
  %arrayidx.25 = getelementptr inbounds nuw i8, ptr %sk, i32 25, !dbg !3780
  %25 = load i8, ptr %arrayidx.25, align 1, !dbg !3780
  %arrayidx1.25 = getelementptr inbounds nuw i8, ptr %rho, i32 25, !dbg !3784
  store i8 %25, ptr %arrayidx1.25, align 1, !dbg !3783
    #dbg_value(i32 26, !3779, !DIExpression(), !3772)
  %arrayidx.26 = getelementptr inbounds nuw i8, ptr %sk, i32 26, !dbg !3780
  %26 = load i8, ptr %arrayidx.26, align 1, !dbg !3780
  %arrayidx1.26 = getelementptr inbounds nuw i8, ptr %rho, i32 26, !dbg !3784
  store i8 %26, ptr %arrayidx1.26, align 1, !dbg !3783
    #dbg_value(i32 27, !3779, !DIExpression(), !3772)
  %arrayidx.27 = getelementptr inbounds nuw i8, ptr %sk, i32 27, !dbg !3780
  %27 = load i8, ptr %arrayidx.27, align 1, !dbg !3780
  %arrayidx1.27 = getelementptr inbounds nuw i8, ptr %rho, i32 27, !dbg !3784
  store i8 %27, ptr %arrayidx1.27, align 1, !dbg !3783
    #dbg_value(i32 28, !3779, !DIExpression(), !3772)
  %arrayidx.28 = getelementptr inbounds nuw i8, ptr %sk, i32 28, !dbg !3780
  %28 = load i8, ptr %arrayidx.28, align 1, !dbg !3780
  %arrayidx1.28 = getelementptr inbounds nuw i8, ptr %rho, i32 28, !dbg !3784
  store i8 %28, ptr %arrayidx1.28, align 1, !dbg !3783
    #dbg_value(i32 29, !3779, !DIExpression(), !3772)
  %arrayidx.29 = getelementptr inbounds nuw i8, ptr %sk, i32 29, !dbg !3780
  %29 = load i8, ptr %arrayidx.29, align 1, !dbg !3780
  %arrayidx1.29 = getelementptr inbounds nuw i8, ptr %rho, i32 29, !dbg !3784
  store i8 %29, ptr %arrayidx1.29, align 1, !dbg !3783
    #dbg_value(i32 30, !3779, !DIExpression(), !3772)
  %arrayidx.30 = getelementptr inbounds nuw i8, ptr %sk, i32 30, !dbg !3780
  %30 = load i8, ptr %arrayidx.30, align 1, !dbg !3780
  %arrayidx1.30 = getelementptr inbounds nuw i8, ptr %rho, i32 30, !dbg !3784
  store i8 %30, ptr %arrayidx1.30, align 1, !dbg !3783
    #dbg_value(i32 31, !3779, !DIExpression(), !3772)
  %arrayidx.31 = getelementptr inbounds nuw i8, ptr %sk, i32 31, !dbg !3780
  %31 = load i8, ptr %arrayidx.31, align 1, !dbg !3780
  %arrayidx1.31 = getelementptr inbounds nuw i8, ptr %rho, i32 31, !dbg !3784
  store i8 %31, ptr %arrayidx1.31, align 1, !dbg !3783
    #dbg_value(i32 32, !3779, !DIExpression(), !3772)
  %add.ptr = getelementptr inbounds nuw i8, ptr %sk, i32 32, !dbg !3785
    #dbg_value(ptr %add.ptr, !3778, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
  %32 = load i8, ptr %add.ptr, align 1, !dbg !3786
  store i8 %32, ptr %key, align 1, !dbg !3789
    #dbg_value(i32 1, !3779, !DIExpression(), !3772)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %sk, i32 33, !dbg !3786
  %33 = load i8, ptr %arrayidx5.1, align 1, !dbg !3786
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %key, i32 1, !dbg !3790
  store i8 %33, ptr %arrayidx6.1, align 1, !dbg !3789
    #dbg_value(i32 2, !3779, !DIExpression(), !3772)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %sk, i32 34, !dbg !3786
  %34 = load i8, ptr %arrayidx5.2, align 1, !dbg !3786
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %key, i32 2, !dbg !3790
  store i8 %34, ptr %arrayidx6.2, align 1, !dbg !3789
    #dbg_value(i32 3, !3779, !DIExpression(), !3772)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %sk, i32 35, !dbg !3786
  %35 = load i8, ptr %arrayidx5.3, align 1, !dbg !3786
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %key, i32 3, !dbg !3790
  store i8 %35, ptr %arrayidx6.3, align 1, !dbg !3789
    #dbg_value(i32 4, !3779, !DIExpression(), !3772)
  %arrayidx5.4 = getelementptr inbounds nuw i8, ptr %sk, i32 36, !dbg !3786
  %36 = load i8, ptr %arrayidx5.4, align 1, !dbg !3786
  %arrayidx6.4 = getelementptr inbounds nuw i8, ptr %key, i32 4, !dbg !3790
  store i8 %36, ptr %arrayidx6.4, align 1, !dbg !3789
    #dbg_value(i32 5, !3779, !DIExpression(), !3772)
  %arrayidx5.5 = getelementptr inbounds nuw i8, ptr %sk, i32 37, !dbg !3786
  %37 = load i8, ptr %arrayidx5.5, align 1, !dbg !3786
  %arrayidx6.5 = getelementptr inbounds nuw i8, ptr %key, i32 5, !dbg !3790
  store i8 %37, ptr %arrayidx6.5, align 1, !dbg !3789
    #dbg_value(i32 6, !3779, !DIExpression(), !3772)
  %arrayidx5.6 = getelementptr inbounds nuw i8, ptr %sk, i32 38, !dbg !3786
  %38 = load i8, ptr %arrayidx5.6, align 1, !dbg !3786
  %arrayidx6.6 = getelementptr inbounds nuw i8, ptr %key, i32 6, !dbg !3790
  store i8 %38, ptr %arrayidx6.6, align 1, !dbg !3789
    #dbg_value(i32 7, !3779, !DIExpression(), !3772)
  %arrayidx5.7 = getelementptr inbounds nuw i8, ptr %sk, i32 39, !dbg !3786
  %39 = load i8, ptr %arrayidx5.7, align 1, !dbg !3786
  %arrayidx6.7 = getelementptr inbounds nuw i8, ptr %key, i32 7, !dbg !3790
  store i8 %39, ptr %arrayidx6.7, align 1, !dbg !3789
    #dbg_value(i32 8, !3779, !DIExpression(), !3772)
  %arrayidx5.8 = getelementptr inbounds nuw i8, ptr %sk, i32 40, !dbg !3786
  %40 = load i8, ptr %arrayidx5.8, align 1, !dbg !3786
  %arrayidx6.8 = getelementptr inbounds nuw i8, ptr %key, i32 8, !dbg !3790
  store i8 %40, ptr %arrayidx6.8, align 1, !dbg !3789
    #dbg_value(i32 9, !3779, !DIExpression(), !3772)
  %arrayidx5.9 = getelementptr inbounds nuw i8, ptr %sk, i32 41, !dbg !3786
  %41 = load i8, ptr %arrayidx5.9, align 1, !dbg !3786
  %arrayidx6.9 = getelementptr inbounds nuw i8, ptr %key, i32 9, !dbg !3790
  store i8 %41, ptr %arrayidx6.9, align 1, !dbg !3789
    #dbg_value(i32 10, !3779, !DIExpression(), !3772)
  %arrayidx5.10 = getelementptr inbounds nuw i8, ptr %sk, i32 42, !dbg !3786
  %42 = load i8, ptr %arrayidx5.10, align 1, !dbg !3786
  %arrayidx6.10 = getelementptr inbounds nuw i8, ptr %key, i32 10, !dbg !3790
  store i8 %42, ptr %arrayidx6.10, align 1, !dbg !3789
    #dbg_value(i32 11, !3779, !DIExpression(), !3772)
  %arrayidx5.11 = getelementptr inbounds nuw i8, ptr %sk, i32 43, !dbg !3786
  %43 = load i8, ptr %arrayidx5.11, align 1, !dbg !3786
  %arrayidx6.11 = getelementptr inbounds nuw i8, ptr %key, i32 11, !dbg !3790
  store i8 %43, ptr %arrayidx6.11, align 1, !dbg !3789
    #dbg_value(i32 12, !3779, !DIExpression(), !3772)
  %arrayidx5.12 = getelementptr inbounds nuw i8, ptr %sk, i32 44, !dbg !3786
  %44 = load i8, ptr %arrayidx5.12, align 1, !dbg !3786
  %arrayidx6.12 = getelementptr inbounds nuw i8, ptr %key, i32 12, !dbg !3790
  store i8 %44, ptr %arrayidx6.12, align 1, !dbg !3789
    #dbg_value(i32 13, !3779, !DIExpression(), !3772)
  %arrayidx5.13 = getelementptr inbounds nuw i8, ptr %sk, i32 45, !dbg !3786
  %45 = load i8, ptr %arrayidx5.13, align 1, !dbg !3786
  %arrayidx6.13 = getelementptr inbounds nuw i8, ptr %key, i32 13, !dbg !3790
  store i8 %45, ptr %arrayidx6.13, align 1, !dbg !3789
    #dbg_value(i32 14, !3779, !DIExpression(), !3772)
  %arrayidx5.14 = getelementptr inbounds nuw i8, ptr %sk, i32 46, !dbg !3786
  %46 = load i8, ptr %arrayidx5.14, align 1, !dbg !3786
  %arrayidx6.14 = getelementptr inbounds nuw i8, ptr %key, i32 14, !dbg !3790
  store i8 %46, ptr %arrayidx6.14, align 1, !dbg !3789
    #dbg_value(i32 15, !3779, !DIExpression(), !3772)
  %arrayidx5.15 = getelementptr inbounds nuw i8, ptr %sk, i32 47, !dbg !3786
  %47 = load i8, ptr %arrayidx5.15, align 1, !dbg !3786
  %arrayidx6.15 = getelementptr inbounds nuw i8, ptr %key, i32 15, !dbg !3790
  store i8 %47, ptr %arrayidx6.15, align 1, !dbg !3789
    #dbg_value(i32 16, !3779, !DIExpression(), !3772)
  %arrayidx5.16 = getelementptr inbounds nuw i8, ptr %sk, i32 48, !dbg !3786
  %48 = load i8, ptr %arrayidx5.16, align 1, !dbg !3786
  %arrayidx6.16 = getelementptr inbounds nuw i8, ptr %key, i32 16, !dbg !3790
  store i8 %48, ptr %arrayidx6.16, align 1, !dbg !3789
    #dbg_value(i32 17, !3779, !DIExpression(), !3772)
  %arrayidx5.17 = getelementptr inbounds nuw i8, ptr %sk, i32 49, !dbg !3786
  %49 = load i8, ptr %arrayidx5.17, align 1, !dbg !3786
  %arrayidx6.17 = getelementptr inbounds nuw i8, ptr %key, i32 17, !dbg !3790
  store i8 %49, ptr %arrayidx6.17, align 1, !dbg !3789
    #dbg_value(i32 18, !3779, !DIExpression(), !3772)
  %arrayidx5.18 = getelementptr inbounds nuw i8, ptr %sk, i32 50, !dbg !3786
  %50 = load i8, ptr %arrayidx5.18, align 1, !dbg !3786
  %arrayidx6.18 = getelementptr inbounds nuw i8, ptr %key, i32 18, !dbg !3790
  store i8 %50, ptr %arrayidx6.18, align 1, !dbg !3789
    #dbg_value(i32 19, !3779, !DIExpression(), !3772)
  %arrayidx5.19 = getelementptr inbounds nuw i8, ptr %sk, i32 51, !dbg !3786
  %51 = load i8, ptr %arrayidx5.19, align 1, !dbg !3786
  %arrayidx6.19 = getelementptr inbounds nuw i8, ptr %key, i32 19, !dbg !3790
  store i8 %51, ptr %arrayidx6.19, align 1, !dbg !3789
    #dbg_value(i32 20, !3779, !DIExpression(), !3772)
  %arrayidx5.20 = getelementptr inbounds nuw i8, ptr %sk, i32 52, !dbg !3786
  %52 = load i8, ptr %arrayidx5.20, align 1, !dbg !3786
  %arrayidx6.20 = getelementptr inbounds nuw i8, ptr %key, i32 20, !dbg !3790
  store i8 %52, ptr %arrayidx6.20, align 1, !dbg !3789
    #dbg_value(i32 21, !3779, !DIExpression(), !3772)
  %arrayidx5.21 = getelementptr inbounds nuw i8, ptr %sk, i32 53, !dbg !3786
  %53 = load i8, ptr %arrayidx5.21, align 1, !dbg !3786
  %arrayidx6.21 = getelementptr inbounds nuw i8, ptr %key, i32 21, !dbg !3790
  store i8 %53, ptr %arrayidx6.21, align 1, !dbg !3789
    #dbg_value(i32 22, !3779, !DIExpression(), !3772)
  %arrayidx5.22 = getelementptr inbounds nuw i8, ptr %sk, i32 54, !dbg !3786
  %54 = load i8, ptr %arrayidx5.22, align 1, !dbg !3786
  %arrayidx6.22 = getelementptr inbounds nuw i8, ptr %key, i32 22, !dbg !3790
  store i8 %54, ptr %arrayidx6.22, align 1, !dbg !3789
    #dbg_value(i32 23, !3779, !DIExpression(), !3772)
  %arrayidx5.23 = getelementptr inbounds nuw i8, ptr %sk, i32 55, !dbg !3786
  %55 = load i8, ptr %arrayidx5.23, align 1, !dbg !3786
  %arrayidx6.23 = getelementptr inbounds nuw i8, ptr %key, i32 23, !dbg !3790
  store i8 %55, ptr %arrayidx6.23, align 1, !dbg !3789
    #dbg_value(i32 24, !3779, !DIExpression(), !3772)
  %arrayidx5.24 = getelementptr inbounds nuw i8, ptr %sk, i32 56, !dbg !3786
  %56 = load i8, ptr %arrayidx5.24, align 1, !dbg !3786
  %arrayidx6.24 = getelementptr inbounds nuw i8, ptr %key, i32 24, !dbg !3790
  store i8 %56, ptr %arrayidx6.24, align 1, !dbg !3789
    #dbg_value(i32 25, !3779, !DIExpression(), !3772)
  %arrayidx5.25 = getelementptr inbounds nuw i8, ptr %sk, i32 57, !dbg !3786
  %57 = load i8, ptr %arrayidx5.25, align 1, !dbg !3786
  %arrayidx6.25 = getelementptr inbounds nuw i8, ptr %key, i32 25, !dbg !3790
  store i8 %57, ptr %arrayidx6.25, align 1, !dbg !3789
    #dbg_value(i32 26, !3779, !DIExpression(), !3772)
  %arrayidx5.26 = getelementptr inbounds nuw i8, ptr %sk, i32 58, !dbg !3786
  %58 = load i8, ptr %arrayidx5.26, align 1, !dbg !3786
  %arrayidx6.26 = getelementptr inbounds nuw i8, ptr %key, i32 26, !dbg !3790
  store i8 %58, ptr %arrayidx6.26, align 1, !dbg !3789
    #dbg_value(i32 27, !3779, !DIExpression(), !3772)
  %arrayidx5.27 = getelementptr inbounds nuw i8, ptr %sk, i32 59, !dbg !3786
  %59 = load i8, ptr %arrayidx5.27, align 1, !dbg !3786
  %arrayidx6.27 = getelementptr inbounds nuw i8, ptr %key, i32 27, !dbg !3790
  store i8 %59, ptr %arrayidx6.27, align 1, !dbg !3789
    #dbg_value(i32 28, !3779, !DIExpression(), !3772)
  %arrayidx5.28 = getelementptr inbounds nuw i8, ptr %sk, i32 60, !dbg !3786
  %60 = load i8, ptr %arrayidx5.28, align 1, !dbg !3786
  %arrayidx6.28 = getelementptr inbounds nuw i8, ptr %key, i32 28, !dbg !3790
  store i8 %60, ptr %arrayidx6.28, align 1, !dbg !3789
    #dbg_value(i32 29, !3779, !DIExpression(), !3772)
  %arrayidx5.29 = getelementptr inbounds nuw i8, ptr %sk, i32 61, !dbg !3786
  %61 = load i8, ptr %arrayidx5.29, align 1, !dbg !3786
  %arrayidx6.29 = getelementptr inbounds nuw i8, ptr %key, i32 29, !dbg !3790
  store i8 %61, ptr %arrayidx6.29, align 1, !dbg !3789
    #dbg_value(i32 30, !3779, !DIExpression(), !3772)
  %arrayidx5.30 = getelementptr inbounds nuw i8, ptr %sk, i32 62, !dbg !3786
  %62 = load i8, ptr %arrayidx5.30, align 1, !dbg !3786
  %arrayidx6.30 = getelementptr inbounds nuw i8, ptr %key, i32 30, !dbg !3790
  store i8 %62, ptr %arrayidx6.30, align 1, !dbg !3789
    #dbg_value(i32 31, !3779, !DIExpression(), !3772)
  %arrayidx5.31 = getelementptr inbounds nuw i8, ptr %sk, i32 63, !dbg !3786
  %63 = load i8, ptr %arrayidx5.31, align 1, !dbg !3786
  %arrayidx6.31 = getelementptr inbounds nuw i8, ptr %key, i32 31, !dbg !3790
  store i8 %63, ptr %arrayidx6.31, align 1, !dbg !3789
    #dbg_value(i32 32, !3779, !DIExpression(), !3772)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sk, i32 64, !dbg !3791
    #dbg_value(ptr %add.ptr10, !3778, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
  %tr43 = ptrtoint ptr %tr to i32, !dbg !3780
  %sk44 = ptrtoint ptr %sk to i32, !dbg !3780
  %64 = add i32 %tr43, -64, !dbg !3792
  %65 = sub i32 %64, %sk44, !dbg !3792
  %diff.check = icmp ult i32 %65, 4, !dbg !3792
  br i1 %diff.check, label %for.body13, label %vector.body, !dbg !3792

vector.body:                                      ; preds = %entry
  %wide.load = load <4 x i8>, ptr %add.ptr10, align 1, !dbg !3794
  store <4 x i8> %wide.load, ptr %tr, align 1, !dbg !3796
  %66 = getelementptr inbounds nuw i8, ptr %sk, i32 68, !dbg !3794
  %wide.load.1 = load <4 x i8>, ptr %66, align 1, !dbg !3794
  %67 = getelementptr inbounds nuw i8, ptr %tr, i32 4, !dbg !3797
  store <4 x i8> %wide.load.1, ptr %67, align 1, !dbg !3796
  %68 = getelementptr inbounds nuw i8, ptr %sk, i32 72, !dbg !3794
  %wide.load.2 = load <4 x i8>, ptr %68, align 1, !dbg !3794
  %69 = getelementptr inbounds nuw i8, ptr %tr, i32 8, !dbg !3797
  store <4 x i8> %wide.load.2, ptr %69, align 1, !dbg !3796
  %70 = getelementptr inbounds nuw i8, ptr %sk, i32 76, !dbg !3794
  %wide.load.3 = load <4 x i8>, ptr %70, align 1, !dbg !3794
  %71 = getelementptr inbounds nuw i8, ptr %tr, i32 12, !dbg !3797
  store <4 x i8> %wide.load.3, ptr %71, align 1, !dbg !3796
  %72 = getelementptr inbounds nuw i8, ptr %sk, i32 80, !dbg !3794
  %wide.load.4 = load <4 x i8>, ptr %72, align 1, !dbg !3794
  %73 = getelementptr inbounds nuw i8, ptr %tr, i32 16, !dbg !3797
  store <4 x i8> %wide.load.4, ptr %73, align 1, !dbg !3796
  %74 = getelementptr inbounds nuw i8, ptr %sk, i32 84, !dbg !3794
  %wide.load.5 = load <4 x i8>, ptr %74, align 1, !dbg !3794
  %75 = getelementptr inbounds nuw i8, ptr %tr, i32 20, !dbg !3797
  store <4 x i8> %wide.load.5, ptr %75, align 1, !dbg !3796
  %76 = getelementptr inbounds nuw i8, ptr %sk, i32 88, !dbg !3794
  %wide.load.6 = load <4 x i8>, ptr %76, align 1, !dbg !3794
  %77 = getelementptr inbounds nuw i8, ptr %tr, i32 24, !dbg !3797
  store <4 x i8> %wide.load.6, ptr %77, align 1, !dbg !3796
  %78 = getelementptr inbounds nuw i8, ptr %sk, i32 92, !dbg !3794
  %wide.load.7 = load <4 x i8>, ptr %78, align 1, !dbg !3794
  %79 = getelementptr inbounds nuw i8, ptr %tr, i32 28, !dbg !3797
  store <4 x i8> %wide.load.7, ptr %79, align 1, !dbg !3796
  %80 = getelementptr inbounds nuw i8, ptr %sk, i32 96, !dbg !3794
  %wide.load.8 = load <4 x i8>, ptr %80, align 1, !dbg !3794
  %81 = getelementptr inbounds nuw i8, ptr %tr, i32 32, !dbg !3797
  store <4 x i8> %wide.load.8, ptr %81, align 1, !dbg !3796
  %82 = getelementptr inbounds nuw i8, ptr %sk, i32 100, !dbg !3794
  %wide.load.9 = load <4 x i8>, ptr %82, align 1, !dbg !3794
  %83 = getelementptr inbounds nuw i8, ptr %tr, i32 36, !dbg !3797
  store <4 x i8> %wide.load.9, ptr %83, align 1, !dbg !3796
  %84 = getelementptr inbounds nuw i8, ptr %sk, i32 104, !dbg !3794
  %wide.load.10 = load <4 x i8>, ptr %84, align 1, !dbg !3794
  %85 = getelementptr inbounds nuw i8, ptr %tr, i32 40, !dbg !3797
  store <4 x i8> %wide.load.10, ptr %85, align 1, !dbg !3796
  %86 = getelementptr inbounds nuw i8, ptr %sk, i32 108, !dbg !3794
  %wide.load.11 = load <4 x i8>, ptr %86, align 1, !dbg !3794
  %87 = getelementptr inbounds nuw i8, ptr %tr, i32 44, !dbg !3797
  store <4 x i8> %wide.load.11, ptr %87, align 1, !dbg !3796
  %88 = getelementptr inbounds nuw i8, ptr %sk, i32 112, !dbg !3794
  %wide.load.12 = load <4 x i8>, ptr %88, align 1, !dbg !3794
  %89 = getelementptr inbounds nuw i8, ptr %tr, i32 48, !dbg !3797
  store <4 x i8> %wide.load.12, ptr %89, align 1, !dbg !3796
  %90 = getelementptr inbounds nuw i8, ptr %sk, i32 116, !dbg !3794
  %wide.load.13 = load <4 x i8>, ptr %90, align 1, !dbg !3794
  %91 = getelementptr inbounds nuw i8, ptr %tr, i32 52, !dbg !3797
  store <4 x i8> %wide.load.13, ptr %91, align 1, !dbg !3796
  %92 = getelementptr inbounds nuw i8, ptr %sk, i32 120, !dbg !3794
  %wide.load.14 = load <4 x i8>, ptr %92, align 1, !dbg !3794
  %93 = getelementptr inbounds nuw i8, ptr %tr, i32 56, !dbg !3797
  store <4 x i8> %wide.load.14, ptr %93, align 1, !dbg !3796
  %94 = getelementptr inbounds nuw i8, ptr %sk, i32 124, !dbg !3794
  %wide.load.15 = load <4 x i8>, ptr %94, align 1, !dbg !3794
  %95 = getelementptr inbounds nuw i8, ptr %tr, i32 60, !dbg !3797
  store <4 x i8> %wide.load.15, ptr %95, align 1, !dbg !3796
  br label %for.end18, !dbg !3798

for.body13:                                       ; preds = %entry, %for.body13
  %i.236 = phi i32 [ %inc17, %for.body13 ], [ 0, %entry ]
    #dbg_value(i32 %i.236, !3779, !DIExpression(), !3772)
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %i.236, !dbg !3794
  %96 = load i8, ptr %arrayidx14, align 1, !dbg !3794
  %arrayidx15 = getelementptr inbounds nuw i8, ptr %tr, i32 %i.236, !dbg !3797
  store i8 %96, ptr %arrayidx15, align 1, !dbg !3796
  %inc17 = add nuw nsw i32 %i.236, 1, !dbg !3799
    #dbg_value(i32 %inc17, !3779, !DIExpression(), !3772)
  %exitcond.not = icmp eq i32 %inc17, 64, !dbg !3800
  br i1 %exitcond.not, label %for.end18, label %for.body13, !dbg !3792, !llvm.loop !3801

for.end18:                                        ; preds = %for.body13, %vector.body
  %add.ptr19 = getelementptr inbounds nuw i8, ptr %sk, i32 128, !dbg !3798
    #dbg_value(ptr %add.ptr19, !3778, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef %s1, ptr noundef nonnull %add.ptr19) #10, !dbg !3803
    #dbg_value(i32 1, !3779, !DIExpression(), !3772)
  %arrayidx23.1 = getelementptr inbounds nuw i8, ptr %s1, i32 1024, !dbg !3806
  %add.ptr24.1 = getelementptr inbounds nuw i8, ptr %sk, i32 224, !dbg !3807
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.1, ptr noundef nonnull %add.ptr24.1) #10, !dbg !3803
    #dbg_value(i32 2, !3779, !DIExpression(), !3772)
  %arrayidx23.2 = getelementptr inbounds nuw i8, ptr %s1, i32 2048, !dbg !3806
  %add.ptr24.2 = getelementptr inbounds nuw i8, ptr %sk, i32 320, !dbg !3807
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.2, ptr noundef nonnull %add.ptr24.2) #10, !dbg !3803
    #dbg_value(i32 3, !3779, !DIExpression(), !3772)
  %arrayidx23.3 = getelementptr inbounds nuw i8, ptr %s1, i32 3072, !dbg !3806
  %add.ptr24.3 = getelementptr inbounds nuw i8, ptr %sk, i32 416, !dbg !3807
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.3, ptr noundef nonnull %add.ptr24.3) #10, !dbg !3803
    #dbg_value(i32 4, !3779, !DIExpression(), !3772)
  %arrayidx23.4 = getelementptr inbounds nuw i8, ptr %s1, i32 4096, !dbg !3806
  %add.ptr24.4 = getelementptr inbounds nuw i8, ptr %sk, i32 512, !dbg !3807
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.4, ptr noundef nonnull %add.ptr24.4) #10, !dbg !3803
    #dbg_value(i32 5, !3779, !DIExpression(), !3772)
  %arrayidx23.5 = getelementptr inbounds nuw i8, ptr %s1, i32 5120, !dbg !3806
  %add.ptr24.5 = getelementptr inbounds nuw i8, ptr %sk, i32 608, !dbg !3807
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.5, ptr noundef nonnull %add.ptr24.5) #10, !dbg !3803
    #dbg_value(i32 6, !3779, !DIExpression(), !3772)
  %arrayidx23.6 = getelementptr inbounds nuw i8, ptr %s1, i32 6144, !dbg !3806
  %add.ptr24.6 = getelementptr inbounds nuw i8, ptr %sk, i32 704, !dbg !3807
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx23.6, ptr noundef nonnull %add.ptr24.6) #10, !dbg !3803
    #dbg_value(i32 7, !3779, !DIExpression(), !3772)
  %add.ptr28 = getelementptr inbounds nuw i8, ptr %sk, i32 800, !dbg !3808
    #dbg_value(ptr %add.ptr28, !3778, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef %s2, ptr noundef nonnull %add.ptr28) #10, !dbg !3809
    #dbg_value(i32 1, !3779, !DIExpression(), !3772)
  %arrayidx32.1 = getelementptr inbounds nuw i8, ptr %s2, i32 1024, !dbg !3812
  %add.ptr34.1 = getelementptr inbounds nuw i8, ptr %sk, i32 896, !dbg !3813
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.1, ptr noundef nonnull %add.ptr34.1) #10, !dbg !3809
    #dbg_value(i32 2, !3779, !DIExpression(), !3772)
  %arrayidx32.2 = getelementptr inbounds nuw i8, ptr %s2, i32 2048, !dbg !3812
  %add.ptr34.2 = getelementptr inbounds nuw i8, ptr %sk, i32 992, !dbg !3813
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.2, ptr noundef nonnull %add.ptr34.2) #10, !dbg !3809
    #dbg_value(i32 3, !3779, !DIExpression(), !3772)
  %arrayidx32.3 = getelementptr inbounds nuw i8, ptr %s2, i32 3072, !dbg !3812
  %add.ptr34.3 = getelementptr inbounds nuw i8, ptr %sk, i32 1088, !dbg !3813
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.3, ptr noundef nonnull %add.ptr34.3) #10, !dbg !3809
    #dbg_value(i32 4, !3779, !DIExpression(), !3772)
  %arrayidx32.4 = getelementptr inbounds nuw i8, ptr %s2, i32 4096, !dbg !3812
  %add.ptr34.4 = getelementptr inbounds nuw i8, ptr %sk, i32 1184, !dbg !3813
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.4, ptr noundef nonnull %add.ptr34.4) #10, !dbg !3809
    #dbg_value(i32 5, !3779, !DIExpression(), !3772)
  %arrayidx32.5 = getelementptr inbounds nuw i8, ptr %s2, i32 5120, !dbg !3812
  %add.ptr34.5 = getelementptr inbounds nuw i8, ptr %sk, i32 1280, !dbg !3813
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.5, ptr noundef nonnull %add.ptr34.5) #10, !dbg !3809
    #dbg_value(i32 6, !3779, !DIExpression(), !3772)
  %arrayidx32.6 = getelementptr inbounds nuw i8, ptr %s2, i32 6144, !dbg !3812
  %add.ptr34.6 = getelementptr inbounds nuw i8, ptr %sk, i32 1376, !dbg !3813
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.6, ptr noundef nonnull %add.ptr34.6) #10, !dbg !3809
    #dbg_value(i32 7, !3779, !DIExpression(), !3772)
  %arrayidx32.7 = getelementptr inbounds nuw i8, ptr %s2, i32 7168, !dbg !3812
  %add.ptr34.7 = getelementptr inbounds nuw i8, ptr %sk, i32 1472, !dbg !3813
  tail call void @pqcrystals_dilithium5_ref_polyeta_unpack(ptr noundef nonnull %arrayidx32.7, ptr noundef nonnull %add.ptr34.7) #10, !dbg !3809
    #dbg_value(i32 8, !3779, !DIExpression(), !3772)
  %add.ptr38 = getelementptr inbounds nuw i8, ptr %sk, i32 1568, !dbg !3814
    #dbg_value(ptr %add.ptr38, !3778, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
    #dbg_value(i32 0, !3779, !DIExpression(), !3772)
  tail call void @pqcrystals_dilithium5_ref_polyt0_unpack(ptr noundef %t0, ptr noundef nonnull %add.ptr38) #10, !dbg !3815
    #dbg_value(i32 1, !3779, !DIExpression(), !3772)
  %arrayidx42.1 = getelementptr inbounds nuw i8, ptr %t0, i32 1024, !dbg !3818
  %add.ptr44.1 = getelementptr inbounds nuw i8, ptr %sk, i32 1984, !dbg !3819
  tail call void @pqcrystals_dilithium5_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.1, ptr noundef nonnull %add.ptr44.1) #10, !dbg !3815
    #dbg_value(i32 2, !3779, !DIExpression(), !3772)
  %arrayidx42.2 = getelementptr inbounds nuw i8, ptr %t0, i32 2048, !dbg !3818
  %add.ptr44.2 = getelementptr inbounds nuw i8, ptr %sk, i32 2400, !dbg !3819
  tail call void @pqcrystals_dilithium5_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.2, ptr noundef nonnull %add.ptr44.2) #10, !dbg !3815
    #dbg_value(i32 3, !3779, !DIExpression(), !3772)
  %arrayidx42.3 = getelementptr inbounds nuw i8, ptr %t0, i32 3072, !dbg !3818
  %add.ptr44.3 = getelementptr inbounds nuw i8, ptr %sk, i32 2816, !dbg !3819
  tail call void @pqcrystals_dilithium5_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.3, ptr noundef nonnull %add.ptr44.3) #10, !dbg !3815
    #dbg_value(i32 4, !3779, !DIExpression(), !3772)
  %arrayidx42.4 = getelementptr inbounds nuw i8, ptr %t0, i32 4096, !dbg !3818
  %add.ptr44.4 = getelementptr inbounds nuw i8, ptr %sk, i32 3232, !dbg !3819
  tail call void @pqcrystals_dilithium5_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.4, ptr noundef nonnull %add.ptr44.4) #10, !dbg !3815
    #dbg_value(i32 5, !3779, !DIExpression(), !3772)
  %arrayidx42.5 = getelementptr inbounds nuw i8, ptr %t0, i32 5120, !dbg !3818
  %add.ptr44.5 = getelementptr inbounds nuw i8, ptr %sk, i32 3648, !dbg !3819
  tail call void @pqcrystals_dilithium5_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.5, ptr noundef nonnull %add.ptr44.5) #10, !dbg !3815
    #dbg_value(i32 6, !3779, !DIExpression(), !3772)
  %arrayidx42.6 = getelementptr inbounds nuw i8, ptr %t0, i32 6144, !dbg !3818
  %add.ptr44.6 = getelementptr inbounds nuw i8, ptr %sk, i32 4064, !dbg !3819
  tail call void @pqcrystals_dilithium5_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.6, ptr noundef nonnull %add.ptr44.6) #10, !dbg !3815
    #dbg_value(i32 7, !3779, !DIExpression(), !3772)
  %arrayidx42.7 = getelementptr inbounds nuw i8, ptr %t0, i32 7168, !dbg !3818
  %add.ptr44.7 = getelementptr inbounds nuw i8, ptr %sk, i32 4480, !dbg !3819
  tail call void @pqcrystals_dilithium5_ref_polyt0_unpack(ptr noundef nonnull %arrayidx42.7, ptr noundef nonnull %add.ptr44.7) #10, !dbg !3815
    #dbg_value(i32 8, !3779, !DIExpression(), !3772)
  ret void, !dbg !3820
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @pqcrystals_dilithium5_ref_pack_sig(ptr nocapture noundef writeonly %sig, ptr nocapture noundef readonly %c, ptr nocapture noundef readonly %z, ptr nocapture noundef readonly %h) local_unnamed_addr #2 !dbg !3821 {
entry:
    #dbg_value(ptr %sig, !3824, !DIExpression(), !3825)
    #dbg_value(ptr %c, !3826, !DIExpression(), !3825)
    #dbg_value(ptr %z, !3827, !DIExpression(), !3825)
    #dbg_value(ptr %h, !3828, !DIExpression(), !3825)
    #dbg_value(i32 0, !3829, !DIExpression(), !3825)
  %sig36 = ptrtoint ptr %sig to i32, !dbg !3830
  %c37 = ptrtoint ptr %c to i32, !dbg !3830
  %0 = sub i32 %sig36, %c37, !dbg !3830
  %diff.check = icmp ult i32 %0, 4, !dbg !3830
  br i1 %diff.check, label %for.body, label %vector.body, !dbg !3830

vector.body:                                      ; preds = %entry
  %wide.load = load <4 x i8>, ptr %c, align 1, !dbg !3832
  store <4 x i8> %wide.load, ptr %sig, align 1, !dbg !3834
  %1 = getelementptr inbounds nuw i8, ptr %c, i32 4, !dbg !3832
  %wide.load.1 = load <4 x i8>, ptr %1, align 1, !dbg !3832
  %2 = getelementptr inbounds nuw i8, ptr %sig, i32 4, !dbg !3835
  store <4 x i8> %wide.load.1, ptr %2, align 1, !dbg !3834
  %3 = getelementptr inbounds nuw i8, ptr %c, i32 8, !dbg !3832
  %wide.load.2 = load <4 x i8>, ptr %3, align 1, !dbg !3832
  %4 = getelementptr inbounds nuw i8, ptr %sig, i32 8, !dbg !3835
  store <4 x i8> %wide.load.2, ptr %4, align 1, !dbg !3834
  %5 = getelementptr inbounds nuw i8, ptr %c, i32 12, !dbg !3832
  %wide.load.3 = load <4 x i8>, ptr %5, align 1, !dbg !3832
  %6 = getelementptr inbounds nuw i8, ptr %sig, i32 12, !dbg !3835
  store <4 x i8> %wide.load.3, ptr %6, align 1, !dbg !3834
  %7 = getelementptr inbounds nuw i8, ptr %c, i32 16, !dbg !3832
  %wide.load.4 = load <4 x i8>, ptr %7, align 1, !dbg !3832
  %8 = getelementptr inbounds nuw i8, ptr %sig, i32 16, !dbg !3835
  store <4 x i8> %wide.load.4, ptr %8, align 1, !dbg !3834
  %9 = getelementptr inbounds nuw i8, ptr %c, i32 20, !dbg !3832
  %wide.load.5 = load <4 x i8>, ptr %9, align 1, !dbg !3832
  %10 = getelementptr inbounds nuw i8, ptr %sig, i32 20, !dbg !3835
  store <4 x i8> %wide.load.5, ptr %10, align 1, !dbg !3834
  %11 = getelementptr inbounds nuw i8, ptr %c, i32 24, !dbg !3832
  %wide.load.6 = load <4 x i8>, ptr %11, align 1, !dbg !3832
  %12 = getelementptr inbounds nuw i8, ptr %sig, i32 24, !dbg !3835
  store <4 x i8> %wide.load.6, ptr %12, align 1, !dbg !3834
  %13 = getelementptr inbounds nuw i8, ptr %c, i32 28, !dbg !3832
  %wide.load.7 = load <4 x i8>, ptr %13, align 1, !dbg !3832
  %14 = getelementptr inbounds nuw i8, ptr %sig, i32 28, !dbg !3835
  store <4 x i8> %wide.load.7, ptr %14, align 1, !dbg !3834
  %15 = getelementptr inbounds nuw i8, ptr %c, i32 32, !dbg !3832
  %wide.load.8 = load <4 x i8>, ptr %15, align 1, !dbg !3832
  %16 = getelementptr inbounds nuw i8, ptr %sig, i32 32, !dbg !3835
  store <4 x i8> %wide.load.8, ptr %16, align 1, !dbg !3834
  %17 = getelementptr inbounds nuw i8, ptr %c, i32 36, !dbg !3832
  %wide.load.9 = load <4 x i8>, ptr %17, align 1, !dbg !3832
  %18 = getelementptr inbounds nuw i8, ptr %sig, i32 36, !dbg !3835
  store <4 x i8> %wide.load.9, ptr %18, align 1, !dbg !3834
  %19 = getelementptr inbounds nuw i8, ptr %c, i32 40, !dbg !3832
  %wide.load.10 = load <4 x i8>, ptr %19, align 1, !dbg !3832
  %20 = getelementptr inbounds nuw i8, ptr %sig, i32 40, !dbg !3835
  store <4 x i8> %wide.load.10, ptr %20, align 1, !dbg !3834
  %21 = getelementptr inbounds nuw i8, ptr %c, i32 44, !dbg !3832
  %wide.load.11 = load <4 x i8>, ptr %21, align 1, !dbg !3832
  %22 = getelementptr inbounds nuw i8, ptr %sig, i32 44, !dbg !3835
  store <4 x i8> %wide.load.11, ptr %22, align 1, !dbg !3834
  %23 = getelementptr inbounds nuw i8, ptr %c, i32 48, !dbg !3832
  %wide.load.12 = load <4 x i8>, ptr %23, align 1, !dbg !3832
  %24 = getelementptr inbounds nuw i8, ptr %sig, i32 48, !dbg !3835
  store <4 x i8> %wide.load.12, ptr %24, align 1, !dbg !3834
  %25 = getelementptr inbounds nuw i8, ptr %c, i32 52, !dbg !3832
  %wide.load.13 = load <4 x i8>, ptr %25, align 1, !dbg !3832
  %26 = getelementptr inbounds nuw i8, ptr %sig, i32 52, !dbg !3835
  store <4 x i8> %wide.load.13, ptr %26, align 1, !dbg !3834
  %27 = getelementptr inbounds nuw i8, ptr %c, i32 56, !dbg !3832
  %wide.load.14 = load <4 x i8>, ptr %27, align 1, !dbg !3832
  %28 = getelementptr inbounds nuw i8, ptr %sig, i32 56, !dbg !3835
  store <4 x i8> %wide.load.14, ptr %28, align 1, !dbg !3834
  %29 = getelementptr inbounds nuw i8, ptr %c, i32 60, !dbg !3832
  %wide.load.15 = load <4 x i8>, ptr %29, align 1, !dbg !3832
  %30 = getelementptr inbounds nuw i8, ptr %sig, i32 60, !dbg !3835
  store <4 x i8> %wide.load.15, ptr %30, align 1, !dbg !3834
  br label %for.end, !dbg !3836

for.body:                                         ; preds = %entry, %for.body
  %i.025 = phi i32 [ %inc, %for.body ], [ 0, %entry ]
    #dbg_value(i32 %i.025, !3829, !DIExpression(), !3825)
  %arrayidx = getelementptr inbounds nuw i8, ptr %c, i32 %i.025, !dbg !3832
  %31 = load i8, ptr %arrayidx, align 1, !dbg !3832
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %sig, i32 %i.025, !dbg !3835
  store i8 %31, ptr %arrayidx1, align 1, !dbg !3834
  %inc = add nuw nsw i32 %i.025, 1, !dbg !3837
    #dbg_value(i32 %inc, !3829, !DIExpression(), !3825)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !3838
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !3830, !llvm.loop !3839

for.end:                                          ; preds = %for.body, %vector.body
  %add.ptr = getelementptr inbounds nuw i8, ptr %sig, i32 64, !dbg !3836
    #dbg_value(ptr %add.ptr, !3824, !DIExpression(), !3825)
    #dbg_value(i32 0, !3829, !DIExpression(), !3825)
    #dbg_value(i32 0, !3829, !DIExpression(), !3825)
  tail call void @pqcrystals_dilithium5_ref_polyz_pack(ptr noundef nonnull %add.ptr, ptr noundef %z) #10, !dbg !3841
    #dbg_value(i32 1, !3829, !DIExpression(), !3825)
  %add.ptr5.1 = getelementptr inbounds nuw i8, ptr %sig, i32 704, !dbg !3844
  %arrayidx6.1 = getelementptr inbounds nuw i8, ptr %z, i32 1024, !dbg !3845
  tail call void @pqcrystals_dilithium5_ref_polyz_pack(ptr noundef nonnull %add.ptr5.1, ptr noundef nonnull %arrayidx6.1) #10, !dbg !3841
    #dbg_value(i32 2, !3829, !DIExpression(), !3825)
  %add.ptr5.2 = getelementptr inbounds nuw i8, ptr %sig, i32 1344, !dbg !3844
  %arrayidx6.2 = getelementptr inbounds nuw i8, ptr %z, i32 2048, !dbg !3845
  tail call void @pqcrystals_dilithium5_ref_polyz_pack(ptr noundef nonnull %add.ptr5.2, ptr noundef nonnull %arrayidx6.2) #10, !dbg !3841
    #dbg_value(i32 3, !3829, !DIExpression(), !3825)
  %add.ptr5.3 = getelementptr inbounds nuw i8, ptr %sig, i32 1984, !dbg !3844
  %arrayidx6.3 = getelementptr inbounds nuw i8, ptr %z, i32 3072, !dbg !3845
  tail call void @pqcrystals_dilithium5_ref_polyz_pack(ptr noundef nonnull %add.ptr5.3, ptr noundef nonnull %arrayidx6.3) #10, !dbg !3841
    #dbg_value(i32 4, !3829, !DIExpression(), !3825)
  %add.ptr5.4 = getelementptr inbounds nuw i8, ptr %sig, i32 2624, !dbg !3844
  %arrayidx6.4 = getelementptr inbounds nuw i8, ptr %z, i32 4096, !dbg !3845
  tail call void @pqcrystals_dilithium5_ref_polyz_pack(ptr noundef nonnull %add.ptr5.4, ptr noundef nonnull %arrayidx6.4) #10, !dbg !3841
    #dbg_value(i32 5, !3829, !DIExpression(), !3825)
  %add.ptr5.5 = getelementptr inbounds nuw i8, ptr %sig, i32 3264, !dbg !3844
  %arrayidx6.5 = getelementptr inbounds nuw i8, ptr %z, i32 5120, !dbg !3845
  tail call void @pqcrystals_dilithium5_ref_polyz_pack(ptr noundef nonnull %add.ptr5.5, ptr noundef nonnull %arrayidx6.5) #10, !dbg !3841
    #dbg_value(i32 6, !3829, !DIExpression(), !3825)
  %add.ptr5.6 = getelementptr inbounds nuw i8, ptr %sig, i32 3904, !dbg !3844
  %arrayidx6.6 = getelementptr inbounds nuw i8, ptr %z, i32 6144, !dbg !3845
  tail call void @pqcrystals_dilithium5_ref_polyz_pack(ptr noundef nonnull %add.ptr5.6, ptr noundef nonnull %arrayidx6.6) #10, !dbg !3841
    #dbg_value(i32 7, !3829, !DIExpression(), !3825)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sig, i32 4544, !dbg !3846
    #dbg_value(ptr %add.ptr10, !3824, !DIExpression(), !3825)
    #dbg_value(i32 0, !3829, !DIExpression(), !3825)
  store <4 x i8> zeroinitializer, ptr %add.ptr10, align 1, !dbg !3847
  %32 = getelementptr inbounds nuw i8, ptr %sig, i32 4548, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %32, align 1, !dbg !3847
  %33 = getelementptr inbounds nuw i8, ptr %sig, i32 4552, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %33, align 1, !dbg !3847
  %34 = getelementptr inbounds nuw i8, ptr %sig, i32 4556, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %34, align 1, !dbg !3847
  %35 = getelementptr inbounds nuw i8, ptr %sig, i32 4560, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %35, align 1, !dbg !3847
  %36 = getelementptr inbounds nuw i8, ptr %sig, i32 4564, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %36, align 1, !dbg !3847
  %37 = getelementptr inbounds nuw i8, ptr %sig, i32 4568, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %37, align 1, !dbg !3847
  %38 = getelementptr inbounds nuw i8, ptr %sig, i32 4572, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %38, align 1, !dbg !3847
  %39 = getelementptr inbounds nuw i8, ptr %sig, i32 4576, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %39, align 1, !dbg !3847
  %40 = getelementptr inbounds nuw i8, ptr %sig, i32 4580, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %40, align 1, !dbg !3847
  %41 = getelementptr inbounds nuw i8, ptr %sig, i32 4584, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %41, align 1, !dbg !3847
  %42 = getelementptr inbounds nuw i8, ptr %sig, i32 4588, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %42, align 1, !dbg !3847
  %43 = getelementptr inbounds nuw i8, ptr %sig, i32 4592, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %43, align 1, !dbg !3847
  %44 = getelementptr inbounds nuw i8, ptr %sig, i32 4596, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %44, align 1, !dbg !3847
  %45 = getelementptr inbounds nuw i8, ptr %sig, i32 4600, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %45, align 1, !dbg !3847
  %46 = getelementptr inbounds nuw i8, ptr %sig, i32 4604, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %46, align 1, !dbg !3847
  %47 = getelementptr inbounds nuw i8, ptr %sig, i32 4608, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %47, align 1, !dbg !3847
  %48 = getelementptr inbounds nuw i8, ptr %sig, i32 4612, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %48, align 1, !dbg !3847
  %49 = getelementptr inbounds nuw i8, ptr %sig, i32 4616, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %49, align 1, !dbg !3847
  %50 = getelementptr inbounds nuw i8, ptr %sig, i32 4620, !dbg !3850
  store <4 x i8> zeroinitializer, ptr %50, align 1, !dbg !3847
    #dbg_value(i32 80, !3829, !DIExpression(), !3825)
  %arrayidx14 = getelementptr inbounds nuw i8, ptr %sig, i32 4624, !dbg !3850
  store i8 0, ptr %arrayidx14, align 1, !dbg !3847
    #dbg_value(i32 81, !3829, !DIExpression(), !3825)
  %arrayidx14.1 = getelementptr inbounds nuw i8, ptr %sig, i32 4625, !dbg !3850
  store i8 0, ptr %arrayidx14.1, align 1, !dbg !3847
    #dbg_value(i32 82, !3829, !DIExpression(), !3825)
  %arrayidx14.2 = getelementptr inbounds nuw i8, ptr %sig, i32 4626, !dbg !3850
  store i8 0, ptr %arrayidx14.2, align 1, !dbg !3847
    #dbg_value(i32 83, !3829, !DIExpression(), !3825)
  %invariant.gep = getelementptr inbounds nuw i8, ptr %sig, i32 4619, !dbg !3851
    #dbg_value(i32 0, !3829, !DIExpression(), !3825)
    #dbg_value(i32 0, !3853, !DIExpression(), !3825)
    #dbg_value(i32 0, !3854, !DIExpression(), !3825)
  br label %for.body23, !dbg !3855

for.body23:                                       ; preds = %for.end, %for.inc29
  %k.129 = phi i32 [ 0, %for.end ], [ %k.2, %for.inc29 ]
  %j.028 = phi i32 [ 0, %for.end ], [ %inc30, %for.inc29 ]
    #dbg_value(i32 %k.129, !3853, !DIExpression(), !3825)
    #dbg_value(i32 %j.028, !3854, !DIExpression(), !3825)
  %arrayidx25 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 0, i32 %j.028, !dbg !3859
  %51 = load i32, ptr %arrayidx25, align 4, !dbg !3859
  %cmp26.not = icmp eq i32 %51, 0, !dbg !3862
  br i1 %cmp26.not, label %for.inc29, label %if.then, !dbg !3862

if.then:                                          ; preds = %for.body23
  %conv = trunc nuw i32 %j.028 to i8, !dbg !3863
  %inc27 = add i32 %k.129, 1, !dbg !3864
    #dbg_value(i32 %inc27, !3853, !DIExpression(), !3825)
  %arrayidx28 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129, !dbg !3865
  store i8 %conv, ptr %arrayidx28, align 1, !dbg !3866
  br label %for.inc29, !dbg !3865

for.inc29:                                        ; preds = %for.body23, %if.then
  %k.2 = phi i32 [ %inc27, %if.then ], [ %k.129, %for.body23 ], !dbg !3825
    #dbg_value(i32 %k.2, !3853, !DIExpression(), !3825)
  %inc30 = add nuw nsw i32 %j.028, 1, !dbg !3867
    #dbg_value(i32 %inc30, !3854, !DIExpression(), !3825)
  %exitcond34.not = icmp eq i32 %inc30, 256, !dbg !3868
  br i1 %exitcond34.not, label %for.end31, label %for.body23, !dbg !3855, !llvm.loop !3869

for.end31:                                        ; preds = %for.inc29
  %conv32 = trunc i32 %k.2 to i8, !dbg !3871
  store i8 %conv32, ptr %invariant.gep, align 1, !dbg !3872
    #dbg_value(i32 %k.2, !3853, !DIExpression(), !3825)
    #dbg_value(i32 1, !3829, !DIExpression(), !3825)
    #dbg_value(i32 0, !3854, !DIExpression(), !3825)
  br label %for.body23.1, !dbg !3855

for.body23.1:                                     ; preds = %for.inc29.1, %for.end31
  %k.129.1 = phi i32 [ %k.2, %for.end31 ], [ %k.2.1, %for.inc29.1 ]
  %j.028.1 = phi i32 [ 0, %for.end31 ], [ %inc30.1, %for.inc29.1 ]
    #dbg_value(i32 %k.129.1, !3853, !DIExpression(), !3825)
    #dbg_value(i32 %j.028.1, !3854, !DIExpression(), !3825)
  %arrayidx25.1 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 1, i32 %j.028.1, !dbg !3859
  %52 = load i32, ptr %arrayidx25.1, align 4, !dbg !3859
  %cmp26.not.1 = icmp eq i32 %52, 0, !dbg !3862
  br i1 %cmp26.not.1, label %for.inc29.1, label %if.then.1, !dbg !3862

if.then.1:                                        ; preds = %for.body23.1
  %conv.1 = trunc nuw i32 %j.028.1 to i8, !dbg !3863
  %inc27.1 = add i32 %k.129.1, 1, !dbg !3864
    #dbg_value(i32 %inc27.1, !3853, !DIExpression(), !3825)
  %arrayidx28.1 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.1, !dbg !3865
  store i8 %conv.1, ptr %arrayidx28.1, align 1, !dbg !3866
  br label %for.inc29.1, !dbg !3865

for.inc29.1:                                      ; preds = %if.then.1, %for.body23.1
  %k.2.1 = phi i32 [ %inc27.1, %if.then.1 ], [ %k.129.1, %for.body23.1 ], !dbg !3825
    #dbg_value(i32 %k.2.1, !3853, !DIExpression(), !3825)
  %inc30.1 = add nuw nsw i32 %j.028.1, 1, !dbg !3867
    #dbg_value(i32 %inc30.1, !3854, !DIExpression(), !3825)
  %exitcond34.1.not = icmp eq i32 %inc30.1, 256, !dbg !3868
  br i1 %exitcond34.1.not, label %for.end31.1, label %for.body23.1, !dbg !3855, !llvm.loop !3869

for.end31.1:                                      ; preds = %for.inc29.1
  %conv32.1 = trunc i32 %k.2.1 to i8, !dbg !3871
  %gep.1 = getelementptr inbounds nuw i8, ptr %sig, i32 4620, !dbg !3873
  store i8 %conv32.1, ptr %gep.1, align 1, !dbg !3872
    #dbg_value(i32 %k.2.1, !3853, !DIExpression(), !3825)
    #dbg_value(i32 2, !3829, !DIExpression(), !3825)
    #dbg_value(i32 0, !3854, !DIExpression(), !3825)
  br label %for.body23.2, !dbg !3855

for.body23.2:                                     ; preds = %for.inc29.2, %for.end31.1
  %k.129.2 = phi i32 [ %k.2.1, %for.end31.1 ], [ %k.2.2, %for.inc29.2 ]
  %j.028.2 = phi i32 [ 0, %for.end31.1 ], [ %inc30.2, %for.inc29.2 ]
    #dbg_value(i32 %k.129.2, !3853, !DIExpression(), !3825)
    #dbg_value(i32 %j.028.2, !3854, !DIExpression(), !3825)
  %arrayidx25.2 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 2, i32 %j.028.2, !dbg !3859
  %53 = load i32, ptr %arrayidx25.2, align 4, !dbg !3859
  %cmp26.not.2 = icmp eq i32 %53, 0, !dbg !3862
  br i1 %cmp26.not.2, label %for.inc29.2, label %if.then.2, !dbg !3862

if.then.2:                                        ; preds = %for.body23.2
  %conv.2 = trunc nuw i32 %j.028.2 to i8, !dbg !3863
  %inc27.2 = add i32 %k.129.2, 1, !dbg !3864
    #dbg_value(i32 %inc27.2, !3853, !DIExpression(), !3825)
  %arrayidx28.2 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.2, !dbg !3865
  store i8 %conv.2, ptr %arrayidx28.2, align 1, !dbg !3866
  br label %for.inc29.2, !dbg !3865

for.inc29.2:                                      ; preds = %if.then.2, %for.body23.2
  %k.2.2 = phi i32 [ %inc27.2, %if.then.2 ], [ %k.129.2, %for.body23.2 ], !dbg !3825
    #dbg_value(i32 %k.2.2, !3853, !DIExpression(), !3825)
  %inc30.2 = add nuw nsw i32 %j.028.2, 1, !dbg !3867
    #dbg_value(i32 %inc30.2, !3854, !DIExpression(), !3825)
  %exitcond34.2.not = icmp eq i32 %inc30.2, 256, !dbg !3868
  br i1 %exitcond34.2.not, label %for.end31.2, label %for.body23.2, !dbg !3855, !llvm.loop !3869

for.end31.2:                                      ; preds = %for.inc29.2
  %conv32.2 = trunc i32 %k.2.2 to i8, !dbg !3871
  %gep.2 = getelementptr inbounds nuw i8, ptr %sig, i32 4621, !dbg !3873
  store i8 %conv32.2, ptr %gep.2, align 1, !dbg !3872
    #dbg_value(i32 %k.2.2, !3853, !DIExpression(), !3825)
    #dbg_value(i32 3, !3829, !DIExpression(), !3825)
    #dbg_value(i32 0, !3854, !DIExpression(), !3825)
  br label %for.body23.3, !dbg !3855

for.body23.3:                                     ; preds = %for.inc29.3, %for.end31.2
  %k.129.3 = phi i32 [ %k.2.2, %for.end31.2 ], [ %k.2.3, %for.inc29.3 ]
  %j.028.3 = phi i32 [ 0, %for.end31.2 ], [ %inc30.3, %for.inc29.3 ]
    #dbg_value(i32 %k.129.3, !3853, !DIExpression(), !3825)
    #dbg_value(i32 %j.028.3, !3854, !DIExpression(), !3825)
  %arrayidx25.3 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 3, i32 %j.028.3, !dbg !3859
  %54 = load i32, ptr %arrayidx25.3, align 4, !dbg !3859
  %cmp26.not.3 = icmp eq i32 %54, 0, !dbg !3862
  br i1 %cmp26.not.3, label %for.inc29.3, label %if.then.3, !dbg !3862

if.then.3:                                        ; preds = %for.body23.3
  %conv.3 = trunc nuw i32 %j.028.3 to i8, !dbg !3863
  %inc27.3 = add i32 %k.129.3, 1, !dbg !3864
    #dbg_value(i32 %inc27.3, !3853, !DIExpression(), !3825)
  %arrayidx28.3 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.3, !dbg !3865
  store i8 %conv.3, ptr %arrayidx28.3, align 1, !dbg !3866
  br label %for.inc29.3, !dbg !3865

for.inc29.3:                                      ; preds = %if.then.3, %for.body23.3
  %k.2.3 = phi i32 [ %inc27.3, %if.then.3 ], [ %k.129.3, %for.body23.3 ], !dbg !3825
    #dbg_value(i32 %k.2.3, !3853, !DIExpression(), !3825)
  %inc30.3 = add nuw nsw i32 %j.028.3, 1, !dbg !3867
    #dbg_value(i32 %inc30.3, !3854, !DIExpression(), !3825)
  %exitcond34.3.not = icmp eq i32 %inc30.3, 256, !dbg !3868
  br i1 %exitcond34.3.not, label %for.end31.3, label %for.body23.3, !dbg !3855, !llvm.loop !3869

for.end31.3:                                      ; preds = %for.inc29.3
  %conv32.3 = trunc i32 %k.2.3 to i8, !dbg !3871
  %gep.3 = getelementptr inbounds nuw i8, ptr %sig, i32 4622, !dbg !3873
  store i8 %conv32.3, ptr %gep.3, align 1, !dbg !3872
    #dbg_value(i32 %k.2.3, !3853, !DIExpression(), !3825)
    #dbg_value(i32 4, !3829, !DIExpression(), !3825)
    #dbg_value(i32 0, !3854, !DIExpression(), !3825)
  br label %for.body23.4, !dbg !3855

for.body23.4:                                     ; preds = %for.inc29.4, %for.end31.3
  %k.129.4 = phi i32 [ %k.2.3, %for.end31.3 ], [ %k.2.4, %for.inc29.4 ]
  %j.028.4 = phi i32 [ 0, %for.end31.3 ], [ %inc30.4, %for.inc29.4 ]
    #dbg_value(i32 %k.129.4, !3853, !DIExpression(), !3825)
    #dbg_value(i32 %j.028.4, !3854, !DIExpression(), !3825)
  %arrayidx25.4 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 4, i32 %j.028.4, !dbg !3859
  %55 = load i32, ptr %arrayidx25.4, align 4, !dbg !3859
  %cmp26.not.4 = icmp eq i32 %55, 0, !dbg !3862
  br i1 %cmp26.not.4, label %for.inc29.4, label %if.then.4, !dbg !3862

if.then.4:                                        ; preds = %for.body23.4
  %conv.4 = trunc nuw i32 %j.028.4 to i8, !dbg !3863
  %inc27.4 = add i32 %k.129.4, 1, !dbg !3864
    #dbg_value(i32 %inc27.4, !3853, !DIExpression(), !3825)
  %arrayidx28.4 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.4, !dbg !3865
  store i8 %conv.4, ptr %arrayidx28.4, align 1, !dbg !3866
  br label %for.inc29.4, !dbg !3865

for.inc29.4:                                      ; preds = %if.then.4, %for.body23.4
  %k.2.4 = phi i32 [ %inc27.4, %if.then.4 ], [ %k.129.4, %for.body23.4 ], !dbg !3825
    #dbg_value(i32 %k.2.4, !3853, !DIExpression(), !3825)
  %inc30.4 = add nuw nsw i32 %j.028.4, 1, !dbg !3867
    #dbg_value(i32 %inc30.4, !3854, !DIExpression(), !3825)
  %exitcond34.4.not = icmp eq i32 %inc30.4, 256, !dbg !3868
  br i1 %exitcond34.4.not, label %for.end31.4, label %for.body23.4, !dbg !3855, !llvm.loop !3869

for.end31.4:                                      ; preds = %for.inc29.4
  %conv32.4 = trunc i32 %k.2.4 to i8, !dbg !3871
  %gep.4 = getelementptr inbounds nuw i8, ptr %sig, i32 4623, !dbg !3873
  store i8 %conv32.4, ptr %gep.4, align 1, !dbg !3872
    #dbg_value(i32 %k.2.4, !3853, !DIExpression(), !3825)
    #dbg_value(i32 5, !3829, !DIExpression(), !3825)
    #dbg_value(i32 0, !3854, !DIExpression(), !3825)
  br label %for.body23.5, !dbg !3855

for.body23.5:                                     ; preds = %for.inc29.5, %for.end31.4
  %k.129.5 = phi i32 [ %k.2.4, %for.end31.4 ], [ %k.2.5, %for.inc29.5 ]
  %j.028.5 = phi i32 [ 0, %for.end31.4 ], [ %inc30.5, %for.inc29.5 ]
    #dbg_value(i32 %k.129.5, !3853, !DIExpression(), !3825)
    #dbg_value(i32 %j.028.5, !3854, !DIExpression(), !3825)
  %arrayidx25.5 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 5, i32 %j.028.5, !dbg !3859
  %56 = load i32, ptr %arrayidx25.5, align 4, !dbg !3859
  %cmp26.not.5 = icmp eq i32 %56, 0, !dbg !3862
  br i1 %cmp26.not.5, label %for.inc29.5, label %if.then.5, !dbg !3862

if.then.5:                                        ; preds = %for.body23.5
  %conv.5 = trunc nuw i32 %j.028.5 to i8, !dbg !3863
  %inc27.5 = add i32 %k.129.5, 1, !dbg !3864
    #dbg_value(i32 %inc27.5, !3853, !DIExpression(), !3825)
  %arrayidx28.5 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.5, !dbg !3865
  store i8 %conv.5, ptr %arrayidx28.5, align 1, !dbg !3866
  br label %for.inc29.5, !dbg !3865

for.inc29.5:                                      ; preds = %if.then.5, %for.body23.5
  %k.2.5 = phi i32 [ %inc27.5, %if.then.5 ], [ %k.129.5, %for.body23.5 ], !dbg !3825
    #dbg_value(i32 %k.2.5, !3853, !DIExpression(), !3825)
  %inc30.5 = add nuw nsw i32 %j.028.5, 1, !dbg !3867
    #dbg_value(i32 %inc30.5, !3854, !DIExpression(), !3825)
  %exitcond34.5.not = icmp eq i32 %inc30.5, 256, !dbg !3868
  br i1 %exitcond34.5.not, label %for.end31.5, label %for.body23.5, !dbg !3855, !llvm.loop !3869

for.end31.5:                                      ; preds = %for.inc29.5
  %conv32.5 = trunc i32 %k.2.5 to i8, !dbg !3871
  %gep.5 = getelementptr inbounds nuw i8, ptr %sig, i32 4624, !dbg !3873
  store i8 %conv32.5, ptr %gep.5, align 1, !dbg !3872
    #dbg_value(i32 %k.2.5, !3853, !DIExpression(), !3825)
    #dbg_value(i32 6, !3829, !DIExpression(), !3825)
    #dbg_value(i32 0, !3854, !DIExpression(), !3825)
  br label %for.body23.6, !dbg !3855

for.body23.6:                                     ; preds = %for.inc29.6, %for.end31.5
  %k.129.6 = phi i32 [ %k.2.5, %for.end31.5 ], [ %k.2.6, %for.inc29.6 ]
  %j.028.6 = phi i32 [ 0, %for.end31.5 ], [ %inc30.6, %for.inc29.6 ]
    #dbg_value(i32 %k.129.6, !3853, !DIExpression(), !3825)
    #dbg_value(i32 %j.028.6, !3854, !DIExpression(), !3825)
  %arrayidx25.6 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 6, i32 %j.028.6, !dbg !3859
  %57 = load i32, ptr %arrayidx25.6, align 4, !dbg !3859
  %cmp26.not.6 = icmp eq i32 %57, 0, !dbg !3862
  br i1 %cmp26.not.6, label %for.inc29.6, label %if.then.6, !dbg !3862

if.then.6:                                        ; preds = %for.body23.6
  %conv.6 = trunc nuw i32 %j.028.6 to i8, !dbg !3863
  %inc27.6 = add i32 %k.129.6, 1, !dbg !3864
    #dbg_value(i32 %inc27.6, !3853, !DIExpression(), !3825)
  %arrayidx28.6 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.6, !dbg !3865
  store i8 %conv.6, ptr %arrayidx28.6, align 1, !dbg !3866
  br label %for.inc29.6, !dbg !3865

for.inc29.6:                                      ; preds = %if.then.6, %for.body23.6
  %k.2.6 = phi i32 [ %inc27.6, %if.then.6 ], [ %k.129.6, %for.body23.6 ], !dbg !3825
    #dbg_value(i32 %k.2.6, !3853, !DIExpression(), !3825)
  %inc30.6 = add nuw nsw i32 %j.028.6, 1, !dbg !3867
    #dbg_value(i32 %inc30.6, !3854, !DIExpression(), !3825)
  %exitcond34.6.not = icmp eq i32 %inc30.6, 256, !dbg !3868
  br i1 %exitcond34.6.not, label %for.end31.6, label %for.body23.6, !dbg !3855, !llvm.loop !3869

for.end31.6:                                      ; preds = %for.inc29.6
  %conv32.6 = trunc i32 %k.2.6 to i8, !dbg !3871
  %gep.6 = getelementptr inbounds nuw i8, ptr %sig, i32 4625, !dbg !3873
  store i8 %conv32.6, ptr %gep.6, align 1, !dbg !3872
    #dbg_value(i32 %k.2.6, !3853, !DIExpression(), !3825)
    #dbg_value(i32 7, !3829, !DIExpression(), !3825)
    #dbg_value(i32 0, !3854, !DIExpression(), !3825)
  br label %for.body23.7, !dbg !3855

for.body23.7:                                     ; preds = %for.inc29.7, %for.end31.6
  %k.129.7 = phi i32 [ %k.2.6, %for.end31.6 ], [ %k.2.7, %for.inc29.7 ]
  %j.028.7 = phi i32 [ 0, %for.end31.6 ], [ %inc30.7, %for.inc29.7 ]
    #dbg_value(i32 %k.129.7, !3853, !DIExpression(), !3825)
    #dbg_value(i32 %j.028.7, !3854, !DIExpression(), !3825)
  %arrayidx25.7 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 7, i32 %j.028.7, !dbg !3859
  %58 = load i32, ptr %arrayidx25.7, align 4, !dbg !3859
  %cmp26.not.7 = icmp eq i32 %58, 0, !dbg !3862
  br i1 %cmp26.not.7, label %for.inc29.7, label %if.then.7, !dbg !3862

if.then.7:                                        ; preds = %for.body23.7
  %conv.7 = trunc nuw i32 %j.028.7 to i8, !dbg !3863
  %inc27.7 = add i32 %k.129.7, 1, !dbg !3864
    #dbg_value(i32 %inc27.7, !3853, !DIExpression(), !3825)
  %arrayidx28.7 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.129.7, !dbg !3865
  store i8 %conv.7, ptr %arrayidx28.7, align 1, !dbg !3866
  br label %for.inc29.7, !dbg !3865

for.inc29.7:                                      ; preds = %if.then.7, %for.body23.7
  %k.2.7 = phi i32 [ %inc27.7, %if.then.7 ], [ %k.129.7, %for.body23.7 ], !dbg !3825
    #dbg_value(i32 %k.2.7, !3853, !DIExpression(), !3825)
  %inc30.7 = add nuw nsw i32 %j.028.7, 1, !dbg !3867
    #dbg_value(i32 %inc30.7, !3854, !DIExpression(), !3825)
  %exitcond34.7.not = icmp eq i32 %inc30.7, 256, !dbg !3868
  br i1 %exitcond34.7.not, label %for.end31.7, label %for.body23.7, !dbg !3855, !llvm.loop !3869

for.end31.7:                                      ; preds = %for.inc29.7
  %conv32.7 = trunc i32 %k.2.7 to i8, !dbg !3871
  %gep.7 = getelementptr inbounds nuw i8, ptr %sig, i32 4626, !dbg !3873
  store i8 %conv32.7, ptr %gep.7, align 1, !dbg !3872
    #dbg_value(i32 %k.2.7, !3853, !DIExpression(), !3825)
    #dbg_value(i32 8, !3829, !DIExpression(), !3825)
  ret void, !dbg !3874
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium5_ref_unpack_sig(ptr nocapture noundef writeonly %c, ptr nocapture noundef writeonly %z, ptr nocapture noundef writeonly %h, ptr nocapture noundef readonly %sig) local_unnamed_addr #2 !dbg !3875 {
entry:
    #dbg_value(ptr %c, !3878, !DIExpression(), !3879)
    #dbg_value(ptr %z, !3880, !DIExpression(), !3879)
    #dbg_value(ptr %h, !3881, !DIExpression(), !3879)
    #dbg_value(ptr %sig, !3882, !DIExpression(), !3879)
    #dbg_value(i32 0, !3883, !DIExpression(), !3879)
  %c75 = ptrtoint ptr %c to i32, !dbg !3884
  %sig76 = ptrtoint ptr %sig to i32, !dbg !3884
  %0 = sub i32 %c75, %sig76, !dbg !3884
  %diff.check = icmp ult i32 %0, 4, !dbg !3884
  br i1 %diff.check, label %for.body, label %vector.body, !dbg !3884

vector.body:                                      ; preds = %entry
  %wide.load = load <4 x i8>, ptr %sig, align 1, !dbg !3886
  store <4 x i8> %wide.load, ptr %c, align 1, !dbg !3888
  %1 = getelementptr inbounds nuw i8, ptr %sig, i32 4, !dbg !3886
  %wide.load.1 = load <4 x i8>, ptr %1, align 1, !dbg !3886
  %2 = getelementptr inbounds nuw i8, ptr %c, i32 4, !dbg !3889
  store <4 x i8> %wide.load.1, ptr %2, align 1, !dbg !3888
  %3 = getelementptr inbounds nuw i8, ptr %sig, i32 8, !dbg !3886
  %wide.load.2 = load <4 x i8>, ptr %3, align 1, !dbg !3886
  %4 = getelementptr inbounds nuw i8, ptr %c, i32 8, !dbg !3889
  store <4 x i8> %wide.load.2, ptr %4, align 1, !dbg !3888
  %5 = getelementptr inbounds nuw i8, ptr %sig, i32 12, !dbg !3886
  %wide.load.3 = load <4 x i8>, ptr %5, align 1, !dbg !3886
  %6 = getelementptr inbounds nuw i8, ptr %c, i32 12, !dbg !3889
  store <4 x i8> %wide.load.3, ptr %6, align 1, !dbg !3888
  %7 = getelementptr inbounds nuw i8, ptr %sig, i32 16, !dbg !3886
  %wide.load.4 = load <4 x i8>, ptr %7, align 1, !dbg !3886
  %8 = getelementptr inbounds nuw i8, ptr %c, i32 16, !dbg !3889
  store <4 x i8> %wide.load.4, ptr %8, align 1, !dbg !3888
  %9 = getelementptr inbounds nuw i8, ptr %sig, i32 20, !dbg !3886
  %wide.load.5 = load <4 x i8>, ptr %9, align 1, !dbg !3886
  %10 = getelementptr inbounds nuw i8, ptr %c, i32 20, !dbg !3889
  store <4 x i8> %wide.load.5, ptr %10, align 1, !dbg !3888
  %11 = getelementptr inbounds nuw i8, ptr %sig, i32 24, !dbg !3886
  %wide.load.6 = load <4 x i8>, ptr %11, align 1, !dbg !3886
  %12 = getelementptr inbounds nuw i8, ptr %c, i32 24, !dbg !3889
  store <4 x i8> %wide.load.6, ptr %12, align 1, !dbg !3888
  %13 = getelementptr inbounds nuw i8, ptr %sig, i32 28, !dbg !3886
  %wide.load.7 = load <4 x i8>, ptr %13, align 1, !dbg !3886
  %14 = getelementptr inbounds nuw i8, ptr %c, i32 28, !dbg !3889
  store <4 x i8> %wide.load.7, ptr %14, align 1, !dbg !3888
  %15 = getelementptr inbounds nuw i8, ptr %sig, i32 32, !dbg !3886
  %wide.load.8 = load <4 x i8>, ptr %15, align 1, !dbg !3886
  %16 = getelementptr inbounds nuw i8, ptr %c, i32 32, !dbg !3889
  store <4 x i8> %wide.load.8, ptr %16, align 1, !dbg !3888
  %17 = getelementptr inbounds nuw i8, ptr %sig, i32 36, !dbg !3886
  %wide.load.9 = load <4 x i8>, ptr %17, align 1, !dbg !3886
  %18 = getelementptr inbounds nuw i8, ptr %c, i32 36, !dbg !3889
  store <4 x i8> %wide.load.9, ptr %18, align 1, !dbg !3888
  %19 = getelementptr inbounds nuw i8, ptr %sig, i32 40, !dbg !3886
  %wide.load.10 = load <4 x i8>, ptr %19, align 1, !dbg !3886
  %20 = getelementptr inbounds nuw i8, ptr %c, i32 40, !dbg !3889
  store <4 x i8> %wide.load.10, ptr %20, align 1, !dbg !3888
  %21 = getelementptr inbounds nuw i8, ptr %sig, i32 44, !dbg !3886
  %wide.load.11 = load <4 x i8>, ptr %21, align 1, !dbg !3886
  %22 = getelementptr inbounds nuw i8, ptr %c, i32 44, !dbg !3889
  store <4 x i8> %wide.load.11, ptr %22, align 1, !dbg !3888
  %23 = getelementptr inbounds nuw i8, ptr %sig, i32 48, !dbg !3886
  %wide.load.12 = load <4 x i8>, ptr %23, align 1, !dbg !3886
  %24 = getelementptr inbounds nuw i8, ptr %c, i32 48, !dbg !3889
  store <4 x i8> %wide.load.12, ptr %24, align 1, !dbg !3888
  %25 = getelementptr inbounds nuw i8, ptr %sig, i32 52, !dbg !3886
  %wide.load.13 = load <4 x i8>, ptr %25, align 1, !dbg !3886
  %26 = getelementptr inbounds nuw i8, ptr %c, i32 52, !dbg !3889
  store <4 x i8> %wide.load.13, ptr %26, align 1, !dbg !3888
  %27 = getelementptr inbounds nuw i8, ptr %sig, i32 56, !dbg !3886
  %wide.load.14 = load <4 x i8>, ptr %27, align 1, !dbg !3886
  %28 = getelementptr inbounds nuw i8, ptr %c, i32 56, !dbg !3889
  store <4 x i8> %wide.load.14, ptr %28, align 1, !dbg !3888
  %29 = getelementptr inbounds nuw i8, ptr %sig, i32 60, !dbg !3886
  %wide.load.15 = load <4 x i8>, ptr %29, align 1, !dbg !3886
  %30 = getelementptr inbounds nuw i8, ptr %c, i32 60, !dbg !3889
  store <4 x i8> %wide.load.15, ptr %30, align 1, !dbg !3888
  br label %for.end, !dbg !3890

for.body:                                         ; preds = %entry, %for.body
  %i.047 = phi i32 [ %inc, %for.body ], [ 0, %entry ]
    #dbg_value(i32 %i.047, !3883, !DIExpression(), !3879)
  %arrayidx = getelementptr inbounds nuw i8, ptr %sig, i32 %i.047, !dbg !3886
  %31 = load i8, ptr %arrayidx, align 1, !dbg !3886
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %c, i32 %i.047, !dbg !3889
  store i8 %31, ptr %arrayidx1, align 1, !dbg !3888
  %inc = add nuw nsw i32 %i.047, 1, !dbg !3891
    #dbg_value(i32 %inc, !3883, !DIExpression(), !3879)
  %exitcond.not = icmp eq i32 %inc, 64, !dbg !3892
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !3884, !llvm.loop !3893

for.end:                                          ; preds = %for.body, %vector.body
  %add.ptr = getelementptr inbounds nuw i8, ptr %sig, i32 64, !dbg !3890
    #dbg_value(ptr %add.ptr, !3882, !DIExpression(), !3879)
    #dbg_value(i32 0, !3883, !DIExpression(), !3879)
  tail call void @pqcrystals_dilithium5_ref_polyz_unpack(ptr noundef %z, ptr noundef nonnull %add.ptr) #10, !dbg !3895
    #dbg_value(i32 1, !3883, !DIExpression(), !3879)
  %arrayidx5.1 = getelementptr inbounds nuw i8, ptr %z, i32 1024, !dbg !3898
  %add.ptr6.1 = getelementptr inbounds nuw i8, ptr %sig, i32 704, !dbg !3899
  tail call void @pqcrystals_dilithium5_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.1, ptr noundef nonnull %add.ptr6.1) #10, !dbg !3895
    #dbg_value(i32 2, !3883, !DIExpression(), !3879)
  %arrayidx5.2 = getelementptr inbounds nuw i8, ptr %z, i32 2048, !dbg !3898
  %add.ptr6.2 = getelementptr inbounds nuw i8, ptr %sig, i32 1344, !dbg !3899
  tail call void @pqcrystals_dilithium5_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.2, ptr noundef nonnull %add.ptr6.2) #10, !dbg !3895
    #dbg_value(i32 3, !3883, !DIExpression(), !3879)
  %arrayidx5.3 = getelementptr inbounds nuw i8, ptr %z, i32 3072, !dbg !3898
  %add.ptr6.3 = getelementptr inbounds nuw i8, ptr %sig, i32 1984, !dbg !3899
  tail call void @pqcrystals_dilithium5_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.3, ptr noundef nonnull %add.ptr6.3) #10, !dbg !3895
    #dbg_value(i32 4, !3883, !DIExpression(), !3879)
  %arrayidx5.4 = getelementptr inbounds nuw i8, ptr %z, i32 4096, !dbg !3898
  %add.ptr6.4 = getelementptr inbounds nuw i8, ptr %sig, i32 2624, !dbg !3899
  tail call void @pqcrystals_dilithium5_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.4, ptr noundef nonnull %add.ptr6.4) #10, !dbg !3895
    #dbg_value(i32 5, !3883, !DIExpression(), !3879)
  %arrayidx5.5 = getelementptr inbounds nuw i8, ptr %z, i32 5120, !dbg !3898
  %add.ptr6.5 = getelementptr inbounds nuw i8, ptr %sig, i32 3264, !dbg !3899
  tail call void @pqcrystals_dilithium5_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.5, ptr noundef nonnull %add.ptr6.5) #10, !dbg !3895
    #dbg_value(i32 6, !3883, !DIExpression(), !3879)
  %arrayidx5.6 = getelementptr inbounds nuw i8, ptr %z, i32 6144, !dbg !3898
  %add.ptr6.6 = getelementptr inbounds nuw i8, ptr %sig, i32 3904, !dbg !3899
  tail call void @pqcrystals_dilithium5_ref_polyz_unpack(ptr noundef nonnull %arrayidx5.6, ptr noundef nonnull %add.ptr6.6) #10, !dbg !3895
    #dbg_value(i32 7, !3883, !DIExpression(), !3879)
  %add.ptr10 = getelementptr inbounds nuw i8, ptr %sig, i32 4544, !dbg !3900
    #dbg_value(ptr %add.ptr10, !3882, !DIExpression(), !3879)
    #dbg_value(i32 0, !3901, !DIExpression(), !3879)
    #dbg_value(i32 0, !3883, !DIExpression(), !3879)
  %invariant.gep = getelementptr inbounds nuw i8, ptr %sig, i32 4619, !dbg !3902
  br label %for.cond14.preheader, !dbg !3904

for.cond14.preheader:                             ; preds = %for.end, %for.end52
  %k.054 = phi i32 [ 0, %for.end ], [ %conv33.lcssa, %for.end52 ]
  %i.253 = phi i32 [ 0, %for.end ], [ %inc57, %for.end52 ]
    #dbg_value(i32 %k.054, !3901, !DIExpression(), !3879)
    #dbg_value(i32 %i.253, !3883, !DIExpression(), !3879)
    #dbg_value(i32 0, !3905, !DIExpression(), !3879)
  br label %for.body16, !dbg !3906

for.cond59.preheader:                             ; preds = %for.end52
    #dbg_value(i32 %conv33.lcssa, !3905, !DIExpression(), !3879)
  %cmp6055 = icmp samesign ult i32 %conv33.lcssa, 75, !dbg !3910
  br i1 %cmp6055, label %for.body62, label %return, !dbg !3913

for.body16:                                       ; preds = %for.cond14.preheader, %for.body16
  %j.049 = phi i32 [ 0, %for.cond14.preheader ], [ %inc20, %for.body16 ]
    #dbg_value(i32 %j.049, !3905, !DIExpression(), !3879)
  %arrayidx18 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 %i.253, i32 %j.049, !dbg !3914
  store i32 0, ptr %arrayidx18, align 4, !dbg !3916
  %inc20 = add nuw nsw i32 %j.049, 1, !dbg !3917
    #dbg_value(i32 %inc20, !3905, !DIExpression(), !3879)
  %exitcond63.not = icmp eq i32 %inc20, 256, !dbg !3918
  br i1 %exitcond63.not, label %for.end21, label %for.body16, !dbg !3906, !llvm.loop !3919

for.end21:                                        ; preds = %for.body16
  %gep = getelementptr inbounds nuw i8, ptr %invariant.gep, i32 %i.253, !dbg !3921
  %32 = load i8, ptr %gep, align 1, !dbg !3921
  %conv = zext i8 %32 to i32, !dbg !3921
  %cmp23 = icmp samesign ugt i32 %k.054, %conv, !dbg !3923
  %cmp28 = icmp ugt i8 %32, 75
  %or.cond = or i1 %cmp28, %cmp23, !dbg !3924
  br i1 %or.cond, label %return, label %for.cond30.preheader, !dbg !3924

for.cond30.preheader:                             ; preds = %for.end21
    #dbg_value(i32 %k.054, !3905, !DIExpression(), !3879)
  %cmp3451 = icmp samesign ult i32 %k.054, %conv, !dbg !3925
  br i1 %cmp3451, label %if.end46.peel, label %for.end52, !dbg !3928

if.end46.peel:                                    ; preds = %for.cond30.preheader
    #dbg_value(i32 %k.054, !3905, !DIExpression(), !3879)
  %arrayidx48.peel.phi.trans.insert = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %k.054
  %.pre = load i8, ptr %arrayidx48.peel.phi.trans.insert, align 1, !dbg !3929
  %idxprom.peel = zext i8 %.pre to i32, !dbg !3931
  %arrayidx49.peel = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 %i.253, i32 %idxprom.peel, !dbg !3931
  store i32 1, ptr %arrayidx49.peel, align 4, !dbg !3932
  %inc51.peel = add nuw nsw i32 %k.054, 1, !dbg !3933
    #dbg_value(i32 %inc51.peel, !3905, !DIExpression(), !3879)
  %33 = load i8, ptr %gep, align 1, !dbg !3934
  %conv33.peel = zext i8 %33 to i32, !dbg !3934
  %cmp34.peel = icmp samesign ult i32 %inc51.peel, %conv33.peel, !dbg !3925
  br i1 %cmp34.peel, label %for.body36, label %for.end52, !dbg !3928

for.body36:                                       ; preds = %if.end46.peel, %if.end46
  %j.152 = phi i32 [ %inc51, %if.end46 ], [ %inc51.peel, %if.end46.peel ]
    #dbg_value(i32 %j.152, !3905, !DIExpression(), !3879)
  %cmp37 = icmp samesign ugt i32 %j.152, %k.054, !dbg !3935
  %arrayidx39 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %j.152
  %34 = load i8, ptr %arrayidx39, align 1, !dbg !3937
  br i1 %cmp37, label %land.lhs.true, label %if.end46, !dbg !3938

land.lhs.true:                                    ; preds = %for.body36
  %arrayidx41 = getelementptr i8, ptr %arrayidx39, i32 -1, !dbg !3939
  %35 = load i8, ptr %arrayidx41, align 1, !dbg !3939
  %cmp43.not = icmp ugt i8 %34, %35, !dbg !3940
  br i1 %cmp43.not, label %if.end46, label %return, !dbg !3938

if.end46:                                         ; preds = %for.body36, %land.lhs.true
  %idxprom = zext i8 %34 to i32, !dbg !3931
  %arrayidx49 = getelementptr inbounds nuw [8 x [256 x i32]], ptr %h, i32 0, i32 %i.253, i32 %idxprom, !dbg !3931
  store i32 1, ptr %arrayidx49, align 4, !dbg !3932
  %inc51 = add nuw nsw i32 %j.152, 1, !dbg !3933
    #dbg_value(i32 %inc51, !3905, !DIExpression(), !3879)
  %36 = load i8, ptr %gep, align 1, !dbg !3934
  %conv33 = zext i8 %36 to i32, !dbg !3934
  %cmp34 = icmp samesign ult i32 %inc51, %conv33, !dbg !3925
  br i1 %cmp34, label %for.body36, label %for.end52, !dbg !3928, !llvm.loop !3941

for.end52:                                        ; preds = %if.end46, %if.end46.peel, %for.cond30.preheader
  %conv33.lcssa = phi i32 [ %conv, %for.cond30.preheader ], [ %conv33.peel, %if.end46.peel ], [ %conv33, %if.end46 ], !dbg !3934
    #dbg_value(i32 %conv33.lcssa, !3901, !DIExpression(), !3879)
  %inc57 = add nuw nsw i32 %i.253, 1, !dbg !3944
    #dbg_value(i32 %inc57, !3883, !DIExpression(), !3879)
  %exitcond66.not = icmp eq i32 %inc57, 8, !dbg !3945
  br i1 %exitcond66.not, label %for.cond59.preheader, label %for.cond14.preheader, !dbg !3904, !llvm.loop !3946

for.cond59:                                       ; preds = %for.body62
  %inc67 = add nuw nsw i32 %j.256, 1, !dbg !3948
    #dbg_value(i32 %inc67, !3905, !DIExpression(), !3879)
  %exitcond67.not = icmp eq i32 %inc67, 75, !dbg !3910
  br i1 %exitcond67.not, label %return, label %for.body62, !dbg !3913, !llvm.loop !3949

for.body62:                                       ; preds = %for.cond59.preheader, %for.cond59
  %j.256 = phi i32 [ %inc67, %for.cond59 ], [ %conv33.lcssa, %for.cond59.preheader ]
    #dbg_value(i32 %j.256, !3905, !DIExpression(), !3879)
  %arrayidx63 = getelementptr inbounds nuw i8, ptr %add.ptr10, i32 %j.256, !dbg !3951
  %37 = load i8, ptr %arrayidx63, align 1, !dbg !3951
  %tobool.not = icmp eq i8 %37, 0, !dbg !3951
    #dbg_value(i32 %j.256, !3905, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3879)
  br i1 %tobool.not, label %for.cond59, label %return, !dbg !3951

return:                                           ; preds = %for.end21, %land.lhs.true, %for.body62, %for.cond59, %for.cond59.preheader
  %retval.0 = phi i32 [ 0, %for.cond59.preheader ], [ 1, %for.body62 ], [ 0, %for.cond59 ], [ 1, %land.lhs.true ], [ 1, %for.end21 ], !dbg !3879
  ret i32 %retval.0, !dbg !3953
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local range(i32 -262144, 262144) i32 @pqcrystals_dilithium5_ref_power2round(ptr nocapture noundef writeonly initializes((0, 4)) %a0, i32 noundef %a) local_unnamed_addr #5 !dbg !1420 {
entry:
    #dbg_value(ptr %a0, !1419, !DIExpression(), !3954)
    #dbg_value(i32 %a, !1427, !DIExpression(), !3954)
  %sub = add nsw i32 %a, 4095, !dbg !3955
  %shr = ashr i32 %sub, 13, !dbg !3956
    #dbg_value(i32 %shr, !1430, !DIExpression(), !3954)
  %shl = and i32 %sub, -8192, !dbg !3957
  %sub1 = sub nsw i32 %a, %shl, !dbg !3958
  store i32 %sub1, ptr %a0, align 4, !dbg !3959
  ret i32 %shr, !dbg !3960
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local range(i32 0, 16) i32 @pqcrystals_dilithium5_ref_decompose(ptr nocapture noundef writeonly initializes((0, 4)) %a0, i32 noundef %a) local_unnamed_addr #5 !dbg !1690 {
entry:
    #dbg_value(ptr %a0, !1689, !DIExpression(), !3961)
    #dbg_value(i32 %a, !1693, !DIExpression(), !3961)
  %add = add nsw i32 %a, 127, !dbg !3962
  %shr = ashr i32 %add, 7, !dbg !3963
    #dbg_value(i32 %shr, !1696, !DIExpression(), !3961)
  %mul = mul nsw i32 %shr, 1025, !dbg !3964
  %add1 = add nsw i32 %mul, 2097152, !dbg !3965
  %shr2 = lshr i32 %add1, 22, !dbg !3966
    #dbg_value(i32 %add1, !1696, !DIExpression(DW_OP_constu, 22, DW_OP_shra, DW_OP_stack_value), !3961)
  %and = and i32 %shr2, 15, !dbg !3967
    #dbg_value(i32 %and, !1696, !DIExpression(), !3961)
  %mul4.neg = mul nsw i32 %and, -523776, !dbg !3968
  %sub = add i32 %mul4.neg, %a, !dbg !3969
  %0 = icmp sgt i32 %sub, 4190208, !dbg !3970
  %and7.neg = select i1 %0, i32 -8380417, i32 0, !dbg !3971
  %sub8 = add i32 %and7.neg, %sub, !dbg !3972
  store i32 %sub8, ptr %a0, align 4, !dbg !3972
  ret i32 %and, !dbg !3973
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 0, 2) i32 @pqcrystals_dilithium5_ref_make_hint(i32 noundef %a0, i32 noundef %a1) local_unnamed_addr #4 !dbg !1480 {
entry:
    #dbg_value(i32 %a0, !1479, !DIExpression(), !3974)
    #dbg_value(i32 %a1, !1485, !DIExpression(), !3974)
  %0 = add i32 %a0, -261889, !dbg !3975
  %or.cond = icmp ult i32 %0, -523777, !dbg !3975
  %cmp3 = icmp eq i32 %a0, -261888, !dbg !3975
  %cmp4 = icmp ne i32 %a1, 0, !dbg !3975
  %or.cond1 = and i1 %cmp3, %cmp4, !dbg !3975
  %narrow = or i1 %or.cond, %or.cond1, !dbg !3975
  %retval.0 = zext i1 %narrow to i32, !dbg !3975
  ret i32 %retval.0, !dbg !3976
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local range(i32 0, 16) i32 @pqcrystals_dilithium5_ref_use_hint(i32 noundef %a, i32 noundef %hint) local_unnamed_addr #4 !dbg !3977 {
entry:
    #dbg_value(i32 %a, !3980, !DIExpression(), !3981)
    #dbg_value(i32 %hint, !3982, !DIExpression(), !3981)
    #dbg_value(ptr undef, !1689, !DIExpression(), !3983)
    #dbg_value(i32 %a, !1693, !DIExpression(), !3983)
  %add.i = add nsw i32 %a, 127, !dbg !3985
  %shr.i = ashr i32 %add.i, 7, !dbg !3986
    #dbg_value(i32 %shr.i, !1696, !DIExpression(), !3983)
  %mul.i = mul nsw i32 %shr.i, 1025, !dbg !3987
  %add1.i = add nsw i32 %mul.i, 2097152, !dbg !3988
  %shr2.i = lshr i32 %add1.i, 22, !dbg !3989
    #dbg_value(i32 %add1.i, !1696, !DIExpression(DW_OP_constu, 22, DW_OP_shra, DW_OP_stack_value), !3983)
  %and.i = and i32 %shr2.i, 15, !dbg !3990
    #dbg_value(i32 %shr2.i, !1696, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !3983)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !3991, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !3981)
    #dbg_value(i32 %shr2.i, !3992, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !3981)
  %cmp = icmp eq i32 %hint, 0, !dbg !3993
  br i1 %cmp, label %return, label %if.end, !dbg !3993

if.end:                                           ; preds = %entry
  %mul4.neg.i = mul nsw i32 %and.i, -523776, !dbg !3995
  %sub.i = add i32 %mul4.neg.i, %a, !dbg !3996
  %0 = icmp sgt i32 %sub.i, 4190208, !dbg !3997
  %and7.neg.i = select i1 %0, i32 -8380417, i32 0, !dbg !3998
    #dbg_value(!DIArgList(i32 %and7.neg.i, i32 %sub.i), !3991, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !3981)
  %sub8.i = add i32 %and7.neg.i, %sub.i, !dbg !3999
    #dbg_value(i32 %sub8.i, !3991, !DIExpression(), !3981)
    #dbg_value(i32 %sub8.i, !3991, !DIExpression(), !3981)
  %cmp1 = icmp sgt i32 %sub8.i, 0, !dbg !4000
  br i1 %cmp1, label %if.then2, label %if.else, !dbg !4000

if.then2:                                         ; preds = %if.end
  %add = add nuw nsw i32 %shr2.i, 1, !dbg !4002
  %and = and i32 %add, 15, !dbg !4003
  br label %return, !dbg !4004

if.else:                                          ; preds = %if.end
  %sub = add nuw nsw i32 %shr2.i, 15, !dbg !4005
  %and3 = and i32 %sub, 15, !dbg !4006
  br label %return, !dbg !4007

return:                                           ; preds = %entry, %if.else, %if.then2
  %retval.0 = phi i32 [ %and, %if.then2 ], [ %and3, %if.else ], [ %and.i, %entry ], !dbg !3981
  ret i32 %retval.0, !dbg !4008
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: write)
define dso_local void @dilithium_memset(ptr nocapture noundef writeonly %dst, i8 noundef zeroext %val, i32 noundef %len) local_unnamed_addr #7 !dbg !4009 {
entry:
    #dbg_value(ptr %dst, !4014, !DIExpression(), !4015)
    #dbg_value(i8 %val, !4016, !DIExpression(), !4015)
    #dbg_value(i32 %len, !4017, !DIExpression(), !4015)
    #dbg_value(ptr %dst, !4018, !DIExpression(), !4015)
    #dbg_value(i32 0, !4019, !DIExpression(), !4021)
  %cmp3.not = icmp eq i32 %len, 0, !dbg !4022
  br i1 %cmp3.not, label %for.end, label %for.body.preheader, !dbg !4024

for.body.preheader:                               ; preds = %entry
  %min.iters.check = icmp ult i32 %len, 4, !dbg !4024
  br i1 %min.iters.check, label %for.body.preheader5, label %vector.ph, !dbg !4024

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %len, -4, !dbg !4024
  %broadcast.splatinsert = insertelement <4 x i8> poison, i8 %val, i64 0, !dbg !4024
  %broadcast.splat = shufflevector <4 x i8> %broadcast.splatinsert, <4 x i8> poison, <4 x i32> zeroinitializer, !dbg !4024
  br label %vector.body, !dbg !4024

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !4025
  %0 = getelementptr inbounds nuw i8, ptr %dst, i32 %index, !dbg !4026
  store <4 x i8> %broadcast.splat, ptr %0, align 1, !dbg !4027
  %index.next = add nuw i32 %index, 4, !dbg !4025
  %1 = icmp eq i32 %index.next, %n.vec, !dbg !4025
  br i1 %1, label %middle.block, label %vector.body, !dbg !4025, !llvm.loop !4028

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %len, %n.vec, !dbg !4024
  br i1 %cmp.n, label %for.end, label %for.body.preheader5, !dbg !4024

for.body.preheader5:                              ; preds = %for.body.preheader, %middle.block
  %i.04.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !4024

for.body:                                         ; preds = %for.body.preheader5, %for.body
  %i.04 = phi i32 [ %inc, %for.body ], [ %i.04.ph, %for.body.preheader5 ]
    #dbg_value(i32 %i.04, !4019, !DIExpression(), !4021)
  %arrayidx = getelementptr inbounds nuw i8, ptr %dst, i32 %i.04, !dbg !4026
  store i8 %val, ptr %arrayidx, align 1, !dbg !4027
  %inc = add nuw i32 %i.04, 1, !dbg !4025
    #dbg_value(i32 %inc, !4019, !DIExpression(), !4021)
  %exitcond.not = icmp eq i32 %inc, %len, !dbg !4022
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !4024, !llvm.loop !4030

for.end:                                          ; preds = %for.body, %middle.block, %entry
  ret void, !dbg !4031
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @dilithium_memcpy(ptr nocapture noundef writeonly %dst, ptr nocapture noundef readonly %src, i32 noundef %len) local_unnamed_addr #2 !dbg !4032 {
entry:
    #dbg_value(ptr %dst, !4037, !DIExpression(), !4038)
    #dbg_value(ptr %src, !4039, !DIExpression(), !4038)
    #dbg_value(i32 %len, !4040, !DIExpression(), !4038)
    #dbg_value(ptr %dst, !4041, !DIExpression(), !4038)
    #dbg_value(ptr %src, !4042, !DIExpression(), !4038)
    #dbg_value(i32 0, !4043, !DIExpression(), !4045)
  %cmp4.not = icmp eq i32 %len, 0, !dbg !4046
  br i1 %cmp4.not, label %for.end, label %for.body.preheader, !dbg !4048

for.body.preheader:                               ; preds = %entry
  %dst6 = ptrtoint ptr %dst to i32, !dbg !4046
  %src7 = ptrtoint ptr %src to i32, !dbg !4046
  %min.iters.check = icmp ult i32 %len, 4, !dbg !4048
  %0 = sub i32 %dst6, %src7, !dbg !4048
  %diff.check = icmp ult i32 %0, 4, !dbg !4048
  %or.cond = or i1 %min.iters.check, %diff.check, !dbg !4048
  br i1 %or.cond, label %for.body.preheader8, label %vector.ph, !dbg !4048

vector.ph:                                        ; preds = %for.body.preheader
  %n.vec = and i32 %len, -4, !dbg !4048
  br label %vector.body, !dbg !4048

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i32 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !4049
  %1 = getelementptr inbounds nuw i8, ptr %src, i32 %index, !dbg !4050
  %wide.load = load <4 x i8>, ptr %1, align 1, !dbg !4050
  %2 = getelementptr inbounds nuw i8, ptr %dst, i32 %index, !dbg !4051
  store <4 x i8> %wide.load, ptr %2, align 1, !dbg !4052
  %index.next = add nuw i32 %index, 4, !dbg !4049
  %3 = icmp eq i32 %index.next, %n.vec, !dbg !4049
  br i1 %3, label %middle.block, label %vector.body, !dbg !4049, !llvm.loop !4053

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i32 %len, %n.vec, !dbg !4048
  br i1 %cmp.n, label %for.end, label %for.body.preheader8, !dbg !4048

for.body.preheader8:                              ; preds = %for.body.preheader, %middle.block
  %i.05.ph = phi i32 [ 0, %for.body.preheader ], [ %n.vec, %middle.block ]
  br label %for.body, !dbg !4048

for.body:                                         ; preds = %for.body.preheader8, %for.body
  %i.05 = phi i32 [ %inc, %for.body ], [ %i.05.ph, %for.body.preheader8 ]
    #dbg_value(i32 %i.05, !4043, !DIExpression(), !4045)
  %arrayidx = getelementptr inbounds nuw i8, ptr %src, i32 %i.05, !dbg !4050
  %4 = load i8, ptr %arrayidx, align 1, !dbg !4050
  %arrayidx1 = getelementptr inbounds nuw i8, ptr %dst, i32 %i.05, !dbg !4051
  store i8 %4, ptr %arrayidx1, align 1, !dbg !4052
  %inc = add nuw i32 %i.05, 1, !dbg !4049
    #dbg_value(i32 %inc, !4043, !DIExpression(), !4045)
  %exitcond.not = icmp eq i32 %inc, %len, !dbg !4046
  br i1 %exitcond.not, label %for.end, label %for.body, !dbg !4048, !llvm.loop !4055

for.end:                                          ; preds = %for.body, %middle.block, %entry
  ret void, !dbg !4056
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
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 37488, elements: !125)
!125 = !{!126}
!126 = !DISubrange(count: 4686)
!127 = !DILocation(line: 18, column: 11, scope: !117)
!128 = !DILocalVariable(name: "m2", scope: !117, file: !2, line: 19, type: !124)
!129 = !DILocation(line: 19, column: 11, scope: !117)
!130 = !DILocalVariable(name: "sm", scope: !117, file: !2, line: 20, type: !124)
!131 = !DILocation(line: 20, column: 11, scope: !117)
!132 = !DILocalVariable(name: "pk", scope: !117, file: !2, line: 21, type: !133)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 20736, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 2592)
!136 = !DILocation(line: 21, column: 11, scope: !117)
!137 = !DILocalVariable(name: "sk", scope: !117, file: !2, line: 22, type: !138)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 39168, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 4896)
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
!265 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_keypair", scope: !266, file: !266, line: 24, type: !267, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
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
!283 = !DICompositeType(tag: DW_TAG_array_type, baseType: !284, size: 458752, elements: !292)
!284 = !DIDerivedType(tag: DW_TAG_typedef, name: "polyvecl", file: !285, line: 13, baseType: !286)
!285 = !DIFile(filename: "../../../ref/polyvec.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!286 = !DICompositeType(tag: DW_TAG_array_type, baseType: !287, size: 57344, elements: !290)
!287 = !DIDerivedType(tag: DW_TAG_typedef, name: "poly", file: !288, line: 11, baseType: !289)
!288 = !DIFile(filename: "../../../ref/poly.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 8192, elements: !79)
!290 = !{!291}
!291 = !DISubrange(count: 7)
!292 = !{!293}
!293 = !DISubrange(count: 8)
!294 = !DILocation(line: 28, column: 12, scope: !265)
!295 = !DILocalVariable(name: "s1", scope: !265, file: !266, line: 29, type: !284)
!296 = !DILocation(line: 29, column: 12, scope: !265)
!297 = !DILocalVariable(name: "s1hat", scope: !265, file: !266, line: 29, type: !284)
!298 = !DILocation(line: 29, column: 16, scope: !265)
!299 = !DILocalVariable(name: "s2", scope: !265, file: !266, line: 30, type: !300)
!300 = !DIDerivedType(tag: DW_TAG_typedef, name: "polyveck", file: !285, line: 49, baseType: !301)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !287, size: 65536, elements: !292)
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
!334 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_signature_internal", scope: !266, file: !266, line: 87, type: !335, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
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
!551 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_ntt", scope: !552, file: !552, line: 122, type: !553, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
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
!584 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_signature", scope: !266, file: !266, line: 205, type: !585, scopeLine: 207, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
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
!631 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref", scope: !266, file: !266, line: 251, type: !585, scopeLine: 252, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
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
!659 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_verify_internal", scope: !266, file: !266, line: 279, type: !660, scopeLine: 282, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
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
!671 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 8192, elements: !672)
!672 = !{!673}
!673 = !DISubrange(count: 1024)
!674 = !DILocation(line: 284, column: 11, scope: !659)
!675 = !DILocalVariable(name: "rho", scope: !659, file: !266, line: 285, type: !601)
!676 = !DILocation(line: 285, column: 11, scope: !659)
!677 = !DILocalVariable(name: "mu", scope: !659, file: !266, line: 286, type: !278)
!678 = !DILocation(line: 286, column: 11, scope: !659)
!679 = !DILocalVariable(name: "c", scope: !659, file: !266, line: 287, type: !278)
!680 = !DILocation(line: 287, column: 11, scope: !659)
!681 = !DILocalVariable(name: "c2", scope: !659, file: !266, line: 288, type: !278)
!682 = !DILocation(line: 288, column: 11, scope: !659)
!683 = !DILocalVariable(name: "cp", scope: !659, file: !266, line: 289, type: !287)
!684 = !DILocation(line: 289, column: 8, scope: !659)
!685 = !DILocalVariable(name: "mat", scope: !659, file: !266, line: 290, type: !283)
!686 = !DILocation(line: 290, column: 12, scope: !659)
!687 = !DILocalVariable(name: "z", scope: !659, file: !266, line: 290, type: !284)
!688 = !DILocation(line: 290, column: 20, scope: !659)
!689 = !DILocalVariable(name: "t1", scope: !659, file: !266, line: 291, type: !300)
!690 = !DILocation(line: 291, column: 12, scope: !659)
!691 = !DILocalVariable(name: "w1", scope: !659, file: !266, line: 291, type: !300)
!692 = !DILocation(line: 291, column: 16, scope: !659)
!693 = !DILocalVariable(name: "h", scope: !659, file: !266, line: 291, type: !300)
!694 = !DILocation(line: 291, column: 20, scope: !659)
!695 = !DILocalVariable(name: "state", scope: !659, file: !266, line: 292, type: !375)
!696 = !DILocation(line: 292, column: 16, scope: !659)
!697 = !DILocation(line: 294, column: 14, scope: !698)
!698 = distinct !DILexicalBlock(scope: !659, file: !266, line: 294, column: 7)
!699 = !DILocation(line: 297, column: 3, scope: !659)
!700 = !DILocation(line: 298, column: 7, scope: !701)
!701 = distinct !DILexicalBlock(scope: !659, file: !266, line: 298, column: 7)
!702 = !DILocation(line: 300, column: 7, scope: !703)
!703 = distinct !DILexicalBlock(scope: !659, file: !266, line: 300, column: 7)
!704 = !DILocation(line: 304, column: 3, scope: !659)
!705 = !DILocation(line: 0, scope: !392, inlinedAt: !706)
!706 = distinct !DILocation(line: 305, column: 3, scope: !659)
!707 = !DILocation(line: 0, scope: !399, inlinedAt: !708)
!708 = distinct !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !706)
!709 = !DILocation(line: 343, column: 10, scope: !407, inlinedAt: !708)
!710 = !DILocation(line: 343, column: 5, scope: !407, inlinedAt: !708)
!711 = !DILocation(line: 593, column: 3, scope: !392, inlinedAt: !706)
!712 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !706)
!713 = !DILocation(line: 0, scope: !413, inlinedAt: !714)
!714 = distinct !DILocation(line: 306, column: 3, scope: !659)
!715 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !714)
!716 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !714)
!717 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !714)
!718 = !DILocation(line: 0, scope: !413, inlinedAt: !719)
!719 = distinct !DILocation(line: 307, column: 3, scope: !659)
!720 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !719)
!721 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !719)
!722 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !719)
!723 = !DILocation(line: 0, scope: !413, inlinedAt: !724)
!724 = distinct !DILocation(line: 308, column: 3, scope: !659)
!725 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !724)
!726 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !724)
!727 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !724)
!728 = !DILocation(line: 0, scope: !435, inlinedAt: !729)
!729 = distinct !DILocation(line: 309, column: 3, scope: !659)
!730 = !DILocation(line: 0, scope: !439, inlinedAt: !731)
!731 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !729)
!732 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !731)
!733 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !731)
!734 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !731)
!735 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !731)
!736 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !731)
!737 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !731)
!738 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !729)
!739 = !DILocation(line: 0, scope: !455, inlinedAt: !740)
!740 = distinct !DILocation(line: 310, column: 3, scope: !659)
!741 = !DILocation(line: 639, column: 7, scope: !455, inlinedAt: !740)
!742 = !DILocation(line: 313, column: 3, scope: !659)
!743 = !DILocation(line: 314, column: 3, scope: !659)
!744 = !DILocation(line: 316, column: 3, scope: !659)
!745 = !DILocation(line: 317, column: 3, scope: !659)
!746 = !DILocation(line: 0, scope: !551, inlinedAt: !747)
!747 = distinct !DILocation(line: 319, column: 3, scope: !659)
!748 = !DILocation(line: 125, column: 3, scope: !551, inlinedAt: !747)
!749 = !DILocation(line: 320, column: 3, scope: !659)
!750 = !DILocation(line: 321, column: 3, scope: !659)
!751 = !DILocation(line: 322, column: 3, scope: !659)
!752 = !DILocation(line: 324, column: 3, scope: !659)
!753 = !DILocation(line: 325, column: 3, scope: !659)
!754 = !DILocation(line: 326, column: 3, scope: !659)
!755 = !DILocation(line: 329, column: 3, scope: !659)
!756 = !DILocation(line: 330, column: 3, scope: !659)
!757 = !DILocation(line: 331, column: 3, scope: !659)
!758 = !DILocation(line: 0, scope: !392, inlinedAt: !759)
!759 = distinct !DILocation(line: 334, column: 3, scope: !659)
!760 = !DILocation(line: 0, scope: !399, inlinedAt: !761)
!761 = distinct !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !759)
!762 = !DILocation(line: 343, column: 10, scope: !407, inlinedAt: !761)
!763 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !759)
!764 = !DILocation(line: 0, scope: !413, inlinedAt: !765)
!765 = distinct !DILocation(line: 335, column: 3, scope: !659)
!766 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !765)
!767 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !765)
!768 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !765)
!769 = !DILocation(line: 0, scope: !413, inlinedAt: !770)
!770 = distinct !DILocation(line: 336, column: 3, scope: !659)
!771 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !770)
!772 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !770)
!773 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !770)
!774 = !DILocation(line: 0, scope: !435, inlinedAt: !775)
!775 = distinct !DILocation(line: 337, column: 3, scope: !659)
!776 = !DILocation(line: 0, scope: !439, inlinedAt: !777)
!777 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !775)
!778 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !777)
!779 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !777)
!780 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !777)
!781 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !777)
!782 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !777)
!783 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !777)
!784 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !775)
!785 = !DILocation(line: 0, scope: !455, inlinedAt: !786)
!786 = distinct !DILocation(line: 338, column: 3, scope: !659)
!787 = !DILocation(line: 639, column: 7, scope: !455, inlinedAt: !786)
!788 = !DILocalVariable(name: "i", scope: !659, file: !266, line: 283, type: !55)
!789 = !DILocation(line: 339, column: 3, scope: !790)
!790 = distinct !DILexicalBlock(scope: !659, file: !266, line: 339, column: 3)
!791 = !DILocation(line: 339, column: 32, scope: !792)
!792 = distinct !DILexicalBlock(scope: !790, file: !266, line: 339, column: 3)
!793 = !DILocation(line: 339, column: 17, scope: !792)
!794 = distinct !{!794, !789, !795, !152}
!795 = !DILocation(line: 341, column: 15, scope: !790)
!796 = !DILocation(line: 340, column: 9, scope: !797)
!797 = distinct !DILexicalBlock(scope: !792, file: !266, line: 340, column: 9)
!798 = !DILocation(line: 340, column: 17, scope: !797)
!799 = !DILocation(line: 340, column: 14, scope: !797)
!800 = !DILocation(line: 344, column: 1, scope: !659)
!801 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_verify", scope: !266, file: !266, line: 361, type: !660, scopeLine: 363, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!802 = !DILocalVariable(name: "sig", arg: 1, scope: !801, file: !266, line: 361, type: !314)
!803 = !DILocation(line: 0, scope: !801)
!804 = !DILocalVariable(name: "siglen", arg: 2, scope: !801, file: !266, line: 361, type: !53)
!805 = !DILocalVariable(name: "m", arg: 3, scope: !801, file: !266, line: 361, type: !314)
!806 = !DILocalVariable(name: "mlen", arg: 4, scope: !801, file: !266, line: 362, type: !53)
!807 = !DILocalVariable(name: "ctx", arg: 5, scope: !801, file: !266, line: 362, type: !314)
!808 = !DILocalVariable(name: "ctxlen", arg: 6, scope: !801, file: !266, line: 362, type: !53)
!809 = !DILocalVariable(name: "pk", arg: 7, scope: !801, file: !266, line: 363, type: !314)
!810 = !DILocalVariable(name: "pre", scope: !801, file: !266, line: 365, type: !596)
!811 = !DILocation(line: 365, column: 11, scope: !801)
!812 = !DILocation(line: 367, column: 14, scope: !813)
!813 = distinct !DILexicalBlock(scope: !801, file: !266, line: 367, column: 7)
!814 = !DILocation(line: 370, column: 10, scope: !801)
!815 = !DILocation(line: 371, column: 12, scope: !801)
!816 = !DILocation(line: 371, column: 3, scope: !801)
!817 = !DILocation(line: 371, column: 10, scope: !801)
!818 = !DILocalVariable(name: "i", scope: !801, file: !266, line: 364, type: !53)
!819 = !DILocation(line: 372, column: 17, scope: !820)
!820 = distinct !DILexicalBlock(scope: !821, file: !266, line: 372, column: 3)
!821 = distinct !DILexicalBlock(scope: !801, file: !266, line: 372, column: 3)
!822 = !DILocation(line: 372, column: 3, scope: !821)
!823 = !DILocation(line: 372, column: 28, scope: !820)
!824 = !DILocation(line: 373, column: 18, scope: !820)
!825 = !DILocation(line: 373, column: 11, scope: !820)
!826 = !DILocation(line: 373, column: 5, scope: !820)
!827 = !DILocation(line: 373, column: 16, scope: !820)
!828 = distinct !{!828, !822, !829, !152, !623, !624}
!829 = !DILocation(line: 373, column: 23, scope: !821)
!830 = distinct !{!830, !822, !829, !152, !624, !623}
!831 = !DILocation(line: 375, column: 67, scope: !801)
!832 = !DILocation(line: 375, column: 10, scope: !801)
!833 = !DILocation(line: 375, column: 3, scope: !801)
!834 = !DILocation(line: 376, column: 1, scope: !801)
!835 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_open", scope: !266, file: !266, line: 394, type: !585, scopeLine: 395, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !64)
!836 = !DILocalVariable(name: "m", arg: 1, scope: !835, file: !266, line: 394, type: !47)
!837 = !DILocation(line: 0, scope: !835)
!838 = !DILocalVariable(name: "mlen", arg: 2, scope: !835, file: !266, line: 394, type: !337)
!839 = !DILocalVariable(name: "sm", arg: 3, scope: !835, file: !266, line: 394, type: !314)
!840 = !DILocalVariable(name: "smlen", arg: 4, scope: !835, file: !266, line: 394, type: !53)
!841 = !DILocalVariable(name: "ctx", arg: 5, scope: !835, file: !266, line: 395, type: !314)
!842 = !DILocalVariable(name: "ctxlen", arg: 6, scope: !835, file: !266, line: 395, type: !53)
!843 = !DILocalVariable(name: "pk", arg: 7, scope: !835, file: !266, line: 395, type: !314)
!844 = !DILocation(line: 398, column: 13, scope: !845)
!845 = distinct !DILexicalBlock(scope: !835, file: !266, line: 398, column: 7)
!846 = !DILocation(line: 401, column: 17, scope: !835)
!847 = !DILocation(line: 401, column: 9, scope: !835)
!848 = !DILocation(line: 402, column: 47, scope: !849)
!849 = distinct !DILexicalBlock(scope: !835, file: !266, line: 402, column: 7)
!850 = !DILocation(line: 402, column: 7, scope: !849)
!851 = !DILabel(scope: !835, name: "badsig", file: !266, line: 412)
!852 = !DILocation(line: 412, column: 1, scope: !835)
!853 = !DILocation(line: 414, column: 9, scope: !835)
!854 = !DILocalVariable(name: "i", scope: !835, file: !266, line: 396, type: !53)
!855 = !DILocation(line: 415, column: 3, scope: !856)
!856 = distinct !DILexicalBlock(scope: !835, file: !266, line: 415, column: 3)
!857 = !DILocation(line: 407, column: 19, scope: !858)
!858 = distinct !DILexicalBlock(scope: !859, file: !266, line: 407, column: 5)
!859 = distinct !DILexicalBlock(scope: !860, file: !266, line: 407, column: 5)
!860 = distinct !DILexicalBlock(scope: !849, file: !266, line: 405, column: 8)
!861 = !DILocation(line: 407, column: 5, scope: !859)
!862 = !DILocation(line: 408, column: 14, scope: !858)
!863 = !DILocation(line: 408, column: 7, scope: !858)
!864 = !DILocation(line: 408, column: 12, scope: !858)
!865 = !DILocation(line: 407, column: 28, scope: !858)
!866 = !DILocation(line: 407, column: 21, scope: !858)
!867 = distinct !{!867, !861, !868, !152}
!868 = !DILocation(line: 408, column: 33, scope: !859)
!869 = !DILocation(line: 415, column: 17, scope: !870)
!870 = distinct !DILexicalBlock(scope: !856, file: !266, line: 415, column: 3)
!871 = !DILocation(line: 415, column: 26, scope: !870)
!872 = !DILocation(line: 416, column: 5, scope: !870)
!873 = !DILocation(line: 416, column: 10, scope: !870)
!874 = distinct !{!874, !855, !875, !152, !623, !624}
!875 = !DILocation(line: 416, column: 12, scope: !856)
!876 = distinct !{!876, !855, !875, !152, !624, !623}
!877 = !DILocation(line: 419, column: 1, scope: !835)
!878 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvec_matrix_expand", scope: !879, file: !879, line: 16, type: !880, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!879 = !DIFile(filename: "../../../ref/polyvec.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!880 = !DISubroutineType(types: !881)
!881 = !{null, !882, !314}
!882 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !284, size: 32)
!883 = !DILocalVariable(name: "mat", arg: 1, scope: !878, file: !879, line: 16, type: !882)
!884 = !DILocation(line: 0, scope: !878)
!885 = !DILocalVariable(name: "rho", arg: 2, scope: !878, file: !879, line: 16, type: !314)
!886 = !DILocalVariable(name: "i", scope: !878, file: !879, line: 17, type: !55)
!887 = !DILocation(line: 19, column: 3, scope: !888)
!888 = distinct !DILexicalBlock(scope: !878, file: !879, line: 19, column: 3)
!889 = !DILocalVariable(name: "j", scope: !878, file: !879, line: 17, type: !55)
!890 = !DILocation(line: 21, column: 21, scope: !891)
!891 = distinct !DILexicalBlock(scope: !892, file: !879, line: 20, column: 5)
!892 = distinct !DILexicalBlock(scope: !893, file: !879, line: 20, column: 5)
!893 = distinct !DILexicalBlock(scope: !888, file: !879, line: 19, column: 3)
!894 = !DILocation(line: 21, column: 37, scope: !891)
!895 = !DILocation(line: 21, column: 7, scope: !891)
!896 = !DILocation(line: 19, column: 22, scope: !893)
!897 = !DILocation(line: 19, column: 17, scope: !893)
!898 = distinct !{!898, !887, !899, !152}
!899 = !DILocation(line: 21, column: 49, scope: !888)
!900 = !DILocation(line: 22, column: 1, scope: !878)
!901 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvec_matrix_pointwise_montgomery", scope: !879, file: !879, line: 24, type: !902, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!902 = !DISubroutineType(types: !903)
!903 = !{null, !904, !905, !905}
!904 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !300, size: 32)
!905 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !906, size: 32)
!906 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !284)
!907 = !DILocalVariable(name: "t", arg: 1, scope: !901, file: !879, line: 24, type: !904)
!908 = !DILocation(line: 0, scope: !901)
!909 = !DILocalVariable(name: "mat", arg: 2, scope: !901, file: !879, line: 24, type: !905)
!910 = !DILocalVariable(name: "v", arg: 3, scope: !901, file: !879, line: 25, type: !905)
!911 = !DILocalVariable(name: "i", scope: !901, file: !879, line: 26, type: !55)
!912 = !DILocation(line: 29, column: 5, scope: !913)
!913 = distinct !DILexicalBlock(scope: !914, file: !879, line: 28, column: 3)
!914 = distinct !DILexicalBlock(scope: !901, file: !879, line: 28, column: 3)
!915 = !DILocation(line: 29, column: 40, scope: !913)
!916 = !DILocation(line: 29, column: 50, scope: !913)
!917 = !DILocation(line: 30, column: 1, scope: !901)
!918 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvecl_pointwise_acc_montgomery", scope: !879, file: !879, line: 117, type: !919, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!919 = !DISubroutineType(types: !920)
!920 = !{null, !555, !905, !905}
!921 = !DILocalVariable(name: "w", arg: 1, scope: !918, file: !879, line: 117, type: !555)
!922 = !DILocation(line: 0, scope: !918)
!923 = !DILocalVariable(name: "u", arg: 2, scope: !918, file: !879, line: 117, type: !905)
!924 = !DILocalVariable(name: "v", arg: 3, scope: !918, file: !879, line: 118, type: !905)
!925 = !DILocalVariable(name: "t", scope: !918, file: !879, line: 120, type: !287)
!926 = !DILocation(line: 120, column: 8, scope: !918)
!927 = !DILocalVariable(name: "c", arg: 1, scope: !928, file: !552, line: 158, type: !555)
!928 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_pointwise_montgomery", scope: !552, file: !552, line: 158, type: !929, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!929 = !DISubroutineType(types: !930)
!930 = !{null, !555, !931, !931}
!931 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !932, size: 32)
!932 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !287)
!933 = !DILocation(line: 0, scope: !928, inlinedAt: !934)
!934 = distinct !DILocation(line: 122, column: 3, scope: !918)
!935 = !DILocalVariable(name: "a", arg: 2, scope: !928, file: !552, line: 158, type: !931)
!936 = !DILocalVariable(name: "b", arg: 3, scope: !928, file: !552, line: 158, type: !931)
!937 = !DILocalVariable(name: "i", scope: !928, file: !552, line: 159, type: !55)
!938 = !DILocation(line: 162, column: 3, scope: !939, inlinedAt: !934)
!939 = distinct !DILexicalBlock(scope: !928, file: !552, line: 162, column: 3)
!940 = !DILocation(line: 163, column: 42, scope: !941, inlinedAt: !934)
!941 = distinct !DILexicalBlock(scope: !939, file: !552, line: 162, column: 3)
!942 = !DILocation(line: 163, column: 33, scope: !941, inlinedAt: !934)
!943 = !DILocation(line: 163, column: 52, scope: !941, inlinedAt: !934)
!944 = !DILocation(line: 163, column: 50, scope: !941, inlinedAt: !934)
!945 = !DILocalVariable(name: "a", arg: 1, scope: !946, file: !947, line: 15, type: !70)
!946 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_montgomery_reduce", scope: !947, file: !947, line: 15, type: !948, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!947 = !DIFile(filename: "../../../ref/reduce.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!948 = !DISubroutineType(types: !949)
!949 = !{!77, !70}
!950 = !DILocation(line: 0, scope: !946, inlinedAt: !951)
!951 = distinct !DILocation(line: 163, column: 15, scope: !941, inlinedAt: !934)
!952 = !DILocation(line: 18, column: 7, scope: !946, inlinedAt: !951)
!953 = !DILocalVariable(name: "t", scope: !946, file: !947, line: 16, type: !77)
!954 = !DILocation(line: 19, column: 12, scope: !946, inlinedAt: !951)
!955 = !DILocation(line: 19, column: 22, scope: !946, inlinedAt: !951)
!956 = !DILocation(line: 19, column: 10, scope: !946, inlinedAt: !951)
!957 = !DILocation(line: 19, column: 26, scope: !946, inlinedAt: !951)
!958 = !DILocation(line: 19, column: 7, scope: !946, inlinedAt: !951)
!959 = !DILocation(line: 163, column: 5, scope: !941, inlinedAt: !934)
!960 = !DILocation(line: 163, column: 13, scope: !941, inlinedAt: !934)
!961 = !DILocation(line: 162, column: 22, scope: !941, inlinedAt: !934)
!962 = !DILocation(line: 162, column: 17, scope: !941, inlinedAt: !934)
!963 = distinct !{!963, !938, !964, !152}
!964 = !DILocation(line: 163, column: 59, scope: !939, inlinedAt: !934)
!965 = !DILocalVariable(name: "i", scope: !918, file: !879, line: 119, type: !55)
!966 = !DILocation(line: 162, column: 3, scope: !939, inlinedAt: !967)
!967 = distinct !DILocation(line: 124, column: 5, scope: !968)
!968 = distinct !DILexicalBlock(scope: !969, file: !879, line: 123, column: 27)
!969 = distinct !DILexicalBlock(scope: !970, file: !879, line: 123, column: 3)
!970 = distinct !DILexicalBlock(scope: !918, file: !879, line: 123, column: 3)
!971 = !DILocation(line: 0, scope: !928, inlinedAt: !967)
!972 = !DILocation(line: 163, column: 42, scope: !941, inlinedAt: !967)
!973 = !DILocation(line: 163, column: 33, scope: !941, inlinedAt: !967)
!974 = !DILocation(line: 163, column: 52, scope: !941, inlinedAt: !967)
!975 = !DILocation(line: 163, column: 50, scope: !941, inlinedAt: !967)
!976 = !DILocation(line: 0, scope: !946, inlinedAt: !977)
!977 = distinct !DILocation(line: 163, column: 15, scope: !941, inlinedAt: !967)
!978 = !DILocation(line: 18, column: 7, scope: !946, inlinedAt: !977)
!979 = !DILocation(line: 19, column: 12, scope: !946, inlinedAt: !977)
!980 = !DILocation(line: 19, column: 22, scope: !946, inlinedAt: !977)
!981 = !DILocation(line: 19, column: 10, scope: !946, inlinedAt: !977)
!982 = !DILocation(line: 19, column: 26, scope: !946, inlinedAt: !977)
!983 = !DILocation(line: 19, column: 7, scope: !946, inlinedAt: !977)
!984 = !DILocation(line: 163, column: 5, scope: !941, inlinedAt: !967)
!985 = !DILocation(line: 163, column: 13, scope: !941, inlinedAt: !967)
!986 = !DILocation(line: 162, column: 22, scope: !941, inlinedAt: !967)
!987 = !DILocation(line: 162, column: 17, scope: !941, inlinedAt: !967)
!988 = distinct !{!988, !966, !989, !152}
!989 = !DILocation(line: 163, column: 59, scope: !939, inlinedAt: !967)
!990 = !DILocalVariable(name: "i", scope: !991, file: !552, line: 66, type: !55)
!991 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_add", scope: !552, file: !552, line: 65, type: !929, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!992 = !DILocation(line: 0, scope: !991, inlinedAt: !993)
!993 = distinct !DILocation(line: 125, column: 5, scope: !968)
!994 = !DILocation(line: 70, column: 15, scope: !995, inlinedAt: !993)
!995 = distinct !DILexicalBlock(scope: !996, file: !552, line: 69, column: 3)
!996 = distinct !DILexicalBlock(scope: !991, file: !552, line: 69, column: 3)
!997 = !DILocation(line: 70, column: 25, scope: !995, inlinedAt: !993)
!998 = !DILocation(line: 70, column: 23, scope: !995, inlinedAt: !993)
!999 = !DILocation(line: 70, column: 13, scope: !995, inlinedAt: !993)
!1000 = !DILocation(line: 69, column: 22, scope: !995, inlinedAt: !993)
!1001 = !DILocation(line: 69, column: 17, scope: !995, inlinedAt: !993)
!1002 = !DILocation(line: 69, column: 3, scope: !996, inlinedAt: !993)
!1003 = distinct !{!1003, !1002, !1004, !152}
!1004 = !DILocation(line: 70, column: 31, scope: !996, inlinedAt: !993)
!1005 = !DILocation(line: 123, column: 22, scope: !969)
!1006 = !DILocation(line: 123, column: 17, scope: !969)
!1007 = !DILocation(line: 123, column: 3, scope: !970)
!1008 = distinct !{!1008, !1007, !1009, !152}
!1009 = !DILocation(line: 126, column: 3, scope: !970)
!1010 = !DILocation(line: 127, column: 1, scope: !918)
!1011 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvecl_uniform_eta", scope: !879, file: !879, line: 36, type: !1012, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1012 = !DISubroutineType(types: !1013)
!1013 = !{null, !882, !314, !351}
!1014 = !DILocalVariable(name: "v", arg: 1, scope: !1011, file: !879, line: 36, type: !882)
!1015 = !DILocation(line: 0, scope: !1011)
!1016 = !DILocalVariable(name: "seed", arg: 2, scope: !1011, file: !879, line: 36, type: !314)
!1017 = !DILocalVariable(name: "nonce", arg: 3, scope: !1011, file: !879, line: 37, type: !351)
!1018 = !DILocalVariable(name: "i", scope: !1011, file: !879, line: 38, type: !55)
!1019 = !DILocation(line: 41, column: 43, scope: !1020)
!1020 = distinct !DILexicalBlock(scope: !1021, file: !879, line: 40, column: 3)
!1021 = distinct !DILexicalBlock(scope: !1011, file: !879, line: 40, column: 3)
!1022 = !DILocation(line: 41, column: 5, scope: !1020)
!1023 = !DILocation(line: 41, column: 23, scope: !1020)
!1024 = !DILocation(line: 42, column: 1, scope: !1011)
!1025 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvecl_uniform_gamma1", scope: !879, file: !879, line: 44, type: !1012, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1026 = !DILocalVariable(name: "v", arg: 1, scope: !1025, file: !879, line: 44, type: !882)
!1027 = !DILocation(line: 0, scope: !1025)
!1028 = !DILocalVariable(name: "seed", arg: 2, scope: !1025, file: !879, line: 44, type: !314)
!1029 = !DILocalVariable(name: "nonce", arg: 3, scope: !1025, file: !879, line: 45, type: !351)
!1030 = !DILocalVariable(name: "i", scope: !1025, file: !879, line: 46, type: !55)
!1031 = !DILocation(line: 49, column: 41, scope: !1032)
!1032 = distinct !DILexicalBlock(scope: !1033, file: !879, line: 48, column: 3)
!1033 = distinct !DILexicalBlock(scope: !1025, file: !879, line: 48, column: 3)
!1034 = !DILocation(line: 49, column: 5, scope: !1032)
!1035 = !DILocation(line: 49, column: 26, scope: !1032)
!1036 = !DILocation(line: 50, column: 1, scope: !1025)
!1037 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvecl_reduce", scope: !879, file: !879, line: 52, type: !1038, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1038 = !DISubroutineType(types: !1039)
!1039 = !{null, !882}
!1040 = !DILocalVariable(name: "v", arg: 1, scope: !1037, file: !879, line: 52, type: !882)
!1041 = !DILocation(line: 0, scope: !1037)
!1042 = !DILocalVariable(name: "i", scope: !1037, file: !879, line: 53, type: !55)
!1043 = !DILocation(line: 32, column: 3, scope: !1044, inlinedAt: !1046)
!1044 = distinct !DILexicalBlock(scope: !1045, file: !552, line: 32, column: 3)
!1045 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_reduce", scope: !552, file: !552, line: 28, type: !553, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1046 = distinct !DILocation(line: 56, column: 5, scope: !1047)
!1047 = distinct !DILexicalBlock(scope: !1048, file: !879, line: 55, column: 3)
!1048 = distinct !DILexicalBlock(scope: !1037, file: !879, line: 55, column: 3)
!1049 = !DILocalVariable(name: "i", scope: !1045, file: !552, line: 29, type: !55)
!1050 = !DILocation(line: 0, scope: !1045, inlinedAt: !1046)
!1051 = !DILocation(line: 33, column: 24, scope: !1052, inlinedAt: !1046)
!1052 = distinct !DILexicalBlock(scope: !1044, file: !552, line: 32, column: 3)
!1053 = !DILocalVariable(name: "a", arg: 1, scope: !1054, file: !947, line: 33, type: !77)
!1054 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_reduce32", scope: !947, file: !947, line: 33, type: !1055, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!1055 = !DISubroutineType(types: !1056)
!1056 = !{!77, !77}
!1057 = !DILocation(line: 0, scope: !1054, inlinedAt: !1058)
!1058 = distinct !DILocation(line: 33, column: 15, scope: !1052, inlinedAt: !1046)
!1059 = !DILocation(line: 36, column: 10, scope: !1054, inlinedAt: !1058)
!1060 = !DILocation(line: 36, column: 23, scope: !1054, inlinedAt: !1058)
!1061 = !DILocalVariable(name: "t", scope: !1054, file: !947, line: 34, type: !77)
!1062 = !DILocation(line: 37, column: 12, scope: !1054, inlinedAt: !1058)
!1063 = !DILocation(line: 37, column: 9, scope: !1054, inlinedAt: !1058)
!1064 = !DILocation(line: 33, column: 13, scope: !1052, inlinedAt: !1046)
!1065 = !DILocation(line: 32, column: 22, scope: !1052, inlinedAt: !1046)
!1066 = !DILocation(line: 32, column: 17, scope: !1052, inlinedAt: !1046)
!1067 = distinct !{!1067, !1043, !1068, !152}
!1068 = !DILocation(line: 33, column: 31, scope: !1044, inlinedAt: !1046)
!1069 = !DILocation(line: 57, column: 1, scope: !1037)
!1070 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvecl_add", scope: !879, file: !879, line: 69, type: !1071, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1071 = !DISubroutineType(types: !1072)
!1072 = !{null, !882, !905, !905}
!1073 = !DILocalVariable(name: "w", arg: 1, scope: !1070, file: !879, line: 69, type: !882)
!1074 = !DILocation(line: 0, scope: !1070)
!1075 = !DILocalVariable(name: "u", arg: 2, scope: !1070, file: !879, line: 69, type: !905)
!1076 = !DILocalVariable(name: "v", arg: 3, scope: !1070, file: !879, line: 69, type: !905)
!1077 = !DILocalVariable(name: "i", scope: !1070, file: !879, line: 70, type: !55)
!1078 = !DILocation(line: 69, column: 3, scope: !996, inlinedAt: !1079)
!1079 = distinct !DILocation(line: 73, column: 5, scope: !1080)
!1080 = distinct !DILexicalBlock(scope: !1081, file: !879, line: 72, column: 3)
!1081 = distinct !DILexicalBlock(scope: !1070, file: !879, line: 72, column: 3)
!1082 = !DILocation(line: 0, scope: !991, inlinedAt: !1079)
!1083 = !DILocation(line: 70, column: 15, scope: !995, inlinedAt: !1079)
!1084 = !DILocation(line: 70, column: 25, scope: !995, inlinedAt: !1079)
!1085 = !DILocation(line: 70, column: 23, scope: !995, inlinedAt: !1079)
!1086 = !DILocation(line: 70, column: 5, scope: !995, inlinedAt: !1079)
!1087 = !DILocation(line: 70, column: 13, scope: !995, inlinedAt: !1079)
!1088 = !DILocation(line: 69, column: 22, scope: !995, inlinedAt: !1079)
!1089 = !DILocation(line: 69, column: 17, scope: !995, inlinedAt: !1079)
!1090 = distinct !{!1090, !1078, !1091, !152}
!1091 = !DILocation(line: 70, column: 31, scope: !996, inlinedAt: !1079)
!1092 = !DILocation(line: 74, column: 1, scope: !1070)
!1093 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvecl_ntt", scope: !879, file: !879, line: 84, type: !1038, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1094 = !DILocalVariable(name: "v", arg: 1, scope: !1093, file: !879, line: 84, type: !882)
!1095 = !DILocation(line: 0, scope: !1093)
!1096 = !DILocalVariable(name: "i", scope: !1093, file: !879, line: 85, type: !55)
!1097 = !DILocation(line: 0, scope: !551, inlinedAt: !1098)
!1098 = distinct !DILocation(line: 88, column: 5, scope: !1099)
!1099 = distinct !DILexicalBlock(scope: !1100, file: !879, line: 87, column: 3)
!1100 = distinct !DILexicalBlock(scope: !1093, file: !879, line: 87, column: 3)
!1101 = !DILocation(line: 125, column: 3, scope: !551, inlinedAt: !1098)
!1102 = !DILocation(line: 88, column: 15, scope: !1099)
!1103 = !DILocation(line: 89, column: 1, scope: !1093)
!1104 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvecl_invntt_tomont", scope: !879, file: !879, line: 91, type: !1038, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1105 = !DILocalVariable(name: "v", arg: 1, scope: !1104, file: !879, line: 91, type: !882)
!1106 = !DILocation(line: 0, scope: !1104)
!1107 = !DILocalVariable(name: "i", scope: !1104, file: !879, line: 92, type: !55)
!1108 = !DILocalVariable(name: "a", arg: 1, scope: !1109, file: !552, line: 139, type: !555)
!1109 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_invntt_tomont", scope: !552, file: !552, line: 139, type: !553, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1110 = !DILocation(line: 0, scope: !1109, inlinedAt: !1111)
!1111 = distinct !DILocation(line: 95, column: 5, scope: !1112)
!1112 = distinct !DILexicalBlock(scope: !1113, file: !879, line: 94, column: 3)
!1113 = distinct !DILexicalBlock(scope: !1104, file: !879, line: 94, column: 3)
!1114 = !DILocation(line: 142, column: 3, scope: !1109, inlinedAt: !1111)
!1115 = !DILocation(line: 95, column: 25, scope: !1112)
!1116 = !DILocation(line: 96, column: 1, scope: !1104)
!1117 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvecl_pointwise_poly_montgomery", scope: !879, file: !879, line: 98, type: !1118, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1118 = !DISubroutineType(types: !1119)
!1119 = !{null, !882, !931, !905}
!1120 = !DILocalVariable(name: "r", arg: 1, scope: !1117, file: !879, line: 98, type: !882)
!1121 = !DILocation(line: 0, scope: !1117)
!1122 = !DILocalVariable(name: "a", arg: 2, scope: !1117, file: !879, line: 98, type: !931)
!1123 = !DILocalVariable(name: "v", arg: 3, scope: !1117, file: !879, line: 99, type: !905)
!1124 = !DILocalVariable(name: "i", scope: !1117, file: !879, line: 100, type: !55)
!1125 = !DILocation(line: 162, column: 3, scope: !939, inlinedAt: !1126)
!1126 = distinct !DILocation(line: 103, column: 5, scope: !1127)
!1127 = distinct !DILexicalBlock(scope: !1128, file: !879, line: 102, column: 3)
!1128 = distinct !DILexicalBlock(scope: !1117, file: !879, line: 102, column: 3)
!1129 = !DILocation(line: 0, scope: !928, inlinedAt: !1126)
!1130 = !DILocation(line: 163, column: 42, scope: !941, inlinedAt: !1126)
!1131 = !DILocation(line: 163, column: 33, scope: !941, inlinedAt: !1126)
!1132 = !DILocation(line: 163, column: 52, scope: !941, inlinedAt: !1126)
!1133 = !DILocation(line: 163, column: 50, scope: !941, inlinedAt: !1126)
!1134 = !DILocation(line: 0, scope: !946, inlinedAt: !1135)
!1135 = distinct !DILocation(line: 163, column: 15, scope: !941, inlinedAt: !1126)
!1136 = !DILocation(line: 18, column: 7, scope: !946, inlinedAt: !1135)
!1137 = !DILocation(line: 19, column: 12, scope: !946, inlinedAt: !1135)
!1138 = !DILocation(line: 19, column: 22, scope: !946, inlinedAt: !1135)
!1139 = !DILocation(line: 19, column: 10, scope: !946, inlinedAt: !1135)
!1140 = !DILocation(line: 19, column: 26, scope: !946, inlinedAt: !1135)
!1141 = !DILocation(line: 19, column: 7, scope: !946, inlinedAt: !1135)
!1142 = !DILocation(line: 163, column: 5, scope: !941, inlinedAt: !1126)
!1143 = !DILocation(line: 163, column: 13, scope: !941, inlinedAt: !1126)
!1144 = !DILocation(line: 162, column: 22, scope: !941, inlinedAt: !1126)
!1145 = !DILocation(line: 162, column: 17, scope: !941, inlinedAt: !1126)
!1146 = distinct !{!1146, !1125, !1147, !152}
!1147 = !DILocation(line: 163, column: 59, scope: !939, inlinedAt: !1126)
!1148 = !DILocation(line: 104, column: 1, scope: !1117)
!1149 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyvecl_chknorm", scope: !879, file: !879, line: 141, type: !1150, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{!65, !905, !77}
!1152 = !DILocalVariable(name: "v", arg: 1, scope: !1149, file: !879, line: 141, type: !905)
!1153 = !DILocation(line: 0, scope: !1149)
!1154 = !DILocalVariable(name: "bound", arg: 2, scope: !1149, file: !879, line: 141, type: !77)
!1155 = !DILocalVariable(name: "i", scope: !1149, file: !879, line: 142, type: !55)
!1156 = !DILocation(line: 274, column: 9, scope: !1157, inlinedAt: !1161)
!1157 = distinct !DILexicalBlock(scope: !1158, file: !552, line: 274, column: 7)
!1158 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_chknorm", scope: !552, file: !552, line: 269, type: !1159, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1159 = !DISubroutineType(types: !1160)
!1160 = !{!65, !931, !77}
!1161 = distinct !DILocation(line: 145, column: 9, scope: !1162)
!1162 = distinct !DILexicalBlock(scope: !1163, file: !879, line: 145, column: 9)
!1163 = distinct !DILexicalBlock(scope: !1164, file: !879, line: 144, column: 3)
!1164 = distinct !DILexicalBlock(scope: !1149, file: !879, line: 144, column: 3)
!1165 = !DILocation(line: 280, column: 22, scope: !1166, inlinedAt: !1161)
!1166 = distinct !DILexicalBlock(scope: !1167, file: !552, line: 280, column: 3)
!1167 = distinct !DILexicalBlock(scope: !1158, file: !552, line: 280, column: 3)
!1168 = !DILocalVariable(name: "i", scope: !1158, file: !552, line: 270, type: !55)
!1169 = !DILocation(line: 0, scope: !1158, inlinedAt: !1161)
!1170 = !DILocation(line: 280, column: 17, scope: !1166, inlinedAt: !1161)
!1171 = !DILocation(line: 280, column: 3, scope: !1167, inlinedAt: !1161)
!1172 = distinct !{!1172, !1171, !1173, !152}
!1173 = !DILocation(line: 289, column: 3, scope: !1167, inlinedAt: !1161)
!1174 = !DILocation(line: 282, column: 9, scope: !1175, inlinedAt: !1161)
!1175 = distinct !DILexicalBlock(scope: !1166, file: !552, line: 280, column: 27)
!1176 = !DILocalVariable(name: "t", scope: !1158, file: !552, line: 271, type: !77)
!1177 = !DILocation(line: 283, column: 22, scope: !1175, inlinedAt: !1161)
!1178 = !DILocation(line: 283, column: 17, scope: !1175, inlinedAt: !1161)
!1179 = !DILocation(line: 285, column: 11, scope: !1180, inlinedAt: !1161)
!1180 = distinct !DILexicalBlock(scope: !1175, file: !552, line: 285, column: 9)
!1181 = !DILocation(line: 149, column: 1, scope: !1149)
!1182 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_uniform_eta", scope: !879, file: !879, line: 155, type: !1183, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1183 = !DISubroutineType(types: !1184)
!1184 = !{null, !904, !314, !351}
!1185 = !DILocalVariable(name: "v", arg: 1, scope: !1182, file: !879, line: 155, type: !904)
!1186 = !DILocation(line: 0, scope: !1182)
!1187 = !DILocalVariable(name: "seed", arg: 2, scope: !1182, file: !879, line: 155, type: !314)
!1188 = !DILocalVariable(name: "nonce", arg: 3, scope: !1182, file: !879, line: 156, type: !351)
!1189 = !DILocalVariable(name: "i", scope: !1182, file: !879, line: 157, type: !55)
!1190 = !DILocation(line: 160, column: 43, scope: !1191)
!1191 = distinct !DILexicalBlock(scope: !1192, file: !879, line: 159, column: 3)
!1192 = distinct !DILexicalBlock(scope: !1182, file: !879, line: 159, column: 3)
!1193 = !DILocation(line: 160, column: 5, scope: !1191)
!1194 = !DILocation(line: 160, column: 23, scope: !1191)
!1195 = !DILocation(line: 161, column: 1, scope: !1182)
!1196 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_reduce", scope: !879, file: !879, line: 171, type: !1197, scopeLine: 171, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1197 = !DISubroutineType(types: !1198)
!1198 = !{null, !904}
!1199 = !DILocalVariable(name: "v", arg: 1, scope: !1196, file: !879, line: 171, type: !904)
!1200 = !DILocation(line: 0, scope: !1196)
!1201 = !DILocalVariable(name: "i", scope: !1196, file: !879, line: 172, type: !55)
!1202 = !DILocation(line: 32, column: 3, scope: !1044, inlinedAt: !1203)
!1203 = distinct !DILocation(line: 175, column: 5, scope: !1204)
!1204 = distinct !DILexicalBlock(scope: !1205, file: !879, line: 174, column: 3)
!1205 = distinct !DILexicalBlock(scope: !1196, file: !879, line: 174, column: 3)
!1206 = !DILocation(line: 0, scope: !1045, inlinedAt: !1203)
!1207 = !DILocation(line: 33, column: 24, scope: !1052, inlinedAt: !1203)
!1208 = !DILocation(line: 0, scope: !1054, inlinedAt: !1209)
!1209 = distinct !DILocation(line: 33, column: 15, scope: !1052, inlinedAt: !1203)
!1210 = !DILocation(line: 36, column: 10, scope: !1054, inlinedAt: !1209)
!1211 = !DILocation(line: 36, column: 23, scope: !1054, inlinedAt: !1209)
!1212 = !DILocation(line: 37, column: 12, scope: !1054, inlinedAt: !1209)
!1213 = !DILocation(line: 37, column: 9, scope: !1054, inlinedAt: !1209)
!1214 = !DILocation(line: 33, column: 13, scope: !1052, inlinedAt: !1203)
!1215 = !DILocation(line: 32, column: 22, scope: !1052, inlinedAt: !1203)
!1216 = !DILocation(line: 32, column: 17, scope: !1052, inlinedAt: !1203)
!1217 = distinct !{!1217, !1202, !1218, !152}
!1218 = !DILocation(line: 33, column: 31, scope: !1044, inlinedAt: !1203)
!1219 = !DILocation(line: 176, column: 1, scope: !1196)
!1220 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_caddq", scope: !879, file: !879, line: 186, type: !1197, scopeLine: 186, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1221 = !DILocalVariable(name: "v", arg: 1, scope: !1220, file: !879, line: 186, type: !904)
!1222 = !DILocation(line: 0, scope: !1220)
!1223 = !DILocalVariable(name: "i", scope: !1220, file: !879, line: 187, type: !55)
!1224 = !DILocation(line: 50, column: 3, scope: !1225, inlinedAt: !1227)
!1225 = distinct !DILexicalBlock(scope: !1226, file: !552, line: 50, column: 3)
!1226 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_caddq", scope: !552, file: !552, line: 46, type: !553, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1227 = distinct !DILocation(line: 190, column: 5, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1229, file: !879, line: 189, column: 3)
!1229 = distinct !DILexicalBlock(scope: !1220, file: !879, line: 189, column: 3)
!1230 = !DILocalVariable(name: "i", scope: !1226, file: !552, line: 47, type: !55)
!1231 = !DILocation(line: 0, scope: !1226, inlinedAt: !1227)
!1232 = !DILocation(line: 51, column: 21, scope: !1233, inlinedAt: !1227)
!1233 = distinct !DILexicalBlock(scope: !1225, file: !552, line: 50, column: 3)
!1234 = !DILocalVariable(name: "a", arg: 1, scope: !1235, file: !947, line: 50, type: !77)
!1235 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_caddq", scope: !947, file: !947, line: 50, type: !1055, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!1236 = !DILocation(line: 0, scope: !1235, inlinedAt: !1237)
!1237 = distinct !DILocation(line: 51, column: 15, scope: !1233, inlinedAt: !1227)
!1238 = !DILocation(line: 51, column: 18, scope: !1235, inlinedAt: !1237)
!1239 = !DILocation(line: 51, column: 5, scope: !1235, inlinedAt: !1237)
!1240 = !DILocation(line: 51, column: 13, scope: !1233, inlinedAt: !1227)
!1241 = !DILocation(line: 50, column: 22, scope: !1233, inlinedAt: !1227)
!1242 = !DILocation(line: 50, column: 17, scope: !1233, inlinedAt: !1227)
!1243 = distinct !{!1243, !1224, !1244, !152}
!1244 = !DILocation(line: 51, column: 28, scope: !1225, inlinedAt: !1227)
!1245 = !DILocation(line: 191, column: 1, scope: !1220)
!1246 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_add", scope: !879, file: !879, line: 203, type: !1247, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1247 = !DISubroutineType(types: !1248)
!1248 = !{null, !904, !1249, !1249}
!1249 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1250, size: 32)
!1250 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !300)
!1251 = !DILocalVariable(name: "w", arg: 1, scope: !1246, file: !879, line: 203, type: !904)
!1252 = !DILocation(line: 0, scope: !1246)
!1253 = !DILocalVariable(name: "u", arg: 2, scope: !1246, file: !879, line: 203, type: !1249)
!1254 = !DILocalVariable(name: "v", arg: 3, scope: !1246, file: !879, line: 203, type: !1249)
!1255 = !DILocalVariable(name: "i", scope: !1246, file: !879, line: 204, type: !55)
!1256 = !DILocation(line: 69, column: 3, scope: !996, inlinedAt: !1257)
!1257 = distinct !DILocation(line: 207, column: 5, scope: !1258)
!1258 = distinct !DILexicalBlock(scope: !1259, file: !879, line: 206, column: 3)
!1259 = distinct !DILexicalBlock(scope: !1246, file: !879, line: 206, column: 3)
!1260 = !DILocation(line: 0, scope: !991, inlinedAt: !1257)
!1261 = !DILocation(line: 70, column: 15, scope: !995, inlinedAt: !1257)
!1262 = !DILocation(line: 70, column: 25, scope: !995, inlinedAt: !1257)
!1263 = !DILocation(line: 70, column: 23, scope: !995, inlinedAt: !1257)
!1264 = !DILocation(line: 70, column: 5, scope: !995, inlinedAt: !1257)
!1265 = !DILocation(line: 70, column: 13, scope: !995, inlinedAt: !1257)
!1266 = !DILocation(line: 69, column: 22, scope: !995, inlinedAt: !1257)
!1267 = !DILocation(line: 69, column: 17, scope: !995, inlinedAt: !1257)
!1268 = distinct !{!1268, !1256, !1269, !152}
!1269 = !DILocation(line: 70, column: 31, scope: !996, inlinedAt: !1257)
!1270 = !DILocation(line: 208, column: 1, scope: !1246)
!1271 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_sub", scope: !879, file: !879, line: 221, type: !1247, scopeLine: 221, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1272 = !DILocalVariable(name: "w", arg: 1, scope: !1271, file: !879, line: 221, type: !904)
!1273 = !DILocation(line: 0, scope: !1271)
!1274 = !DILocalVariable(name: "u", arg: 2, scope: !1271, file: !879, line: 221, type: !1249)
!1275 = !DILocalVariable(name: "v", arg: 3, scope: !1271, file: !879, line: 221, type: !1249)
!1276 = !DILocalVariable(name: "i", scope: !1271, file: !879, line: 222, type: !55)
!1277 = !DILocation(line: 90, column: 3, scope: !1278, inlinedAt: !1280)
!1278 = distinct !DILexicalBlock(scope: !1279, file: !552, line: 90, column: 3)
!1279 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_sub", scope: !552, file: !552, line: 86, type: !929, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1280 = distinct !DILocation(line: 225, column: 5, scope: !1281)
!1281 = distinct !DILexicalBlock(scope: !1282, file: !879, line: 224, column: 3)
!1282 = distinct !DILexicalBlock(scope: !1271, file: !879, line: 224, column: 3)
!1283 = !DILocalVariable(name: "i", scope: !1279, file: !552, line: 87, type: !55)
!1284 = !DILocation(line: 0, scope: !1279, inlinedAt: !1280)
!1285 = !DILocation(line: 91, column: 15, scope: !1286, inlinedAt: !1280)
!1286 = distinct !DILexicalBlock(scope: !1278, file: !552, line: 90, column: 3)
!1287 = !DILocation(line: 91, column: 25, scope: !1286, inlinedAt: !1280)
!1288 = !DILocation(line: 91, column: 23, scope: !1286, inlinedAt: !1280)
!1289 = !DILocation(line: 91, column: 5, scope: !1286, inlinedAt: !1280)
!1290 = !DILocation(line: 91, column: 13, scope: !1286, inlinedAt: !1280)
!1291 = !DILocation(line: 90, column: 22, scope: !1286, inlinedAt: !1280)
!1292 = !DILocation(line: 90, column: 17, scope: !1286, inlinedAt: !1280)
!1293 = distinct !{!1293, !1277, !1294, !152}
!1294 = !DILocation(line: 91, column: 31, scope: !1278, inlinedAt: !1280)
!1295 = !DILocation(line: 226, column: 1, scope: !1271)
!1296 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_shiftl", scope: !879, file: !879, line: 236, type: !1197, scopeLine: 236, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1297 = !DILocalVariable(name: "v", arg: 1, scope: !1296, file: !879, line: 236, type: !904)
!1298 = !DILocation(line: 0, scope: !1296)
!1299 = !DILocalVariable(name: "i", scope: !1296, file: !879, line: 237, type: !55)
!1300 = !DILocation(line: 108, column: 3, scope: !1301, inlinedAt: !1303)
!1301 = distinct !DILexicalBlock(scope: !1302, file: !552, line: 108, column: 3)
!1302 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_shiftl", scope: !552, file: !552, line: 104, type: !553, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1303 = distinct !DILocation(line: 240, column: 5, scope: !1304)
!1304 = distinct !DILexicalBlock(scope: !1305, file: !879, line: 239, column: 3)
!1305 = distinct !DILexicalBlock(scope: !1296, file: !879, line: 239, column: 3)
!1306 = !DILocalVariable(name: "i", scope: !1302, file: !552, line: 105, type: !55)
!1307 = !DILocation(line: 0, scope: !1302, inlinedAt: !1303)
!1308 = !DILocation(line: 109, column: 5, scope: !1309, inlinedAt: !1303)
!1309 = distinct !DILexicalBlock(scope: !1301, file: !552, line: 108, column: 3)
!1310 = !DILocation(line: 109, column: 13, scope: !1309, inlinedAt: !1303)
!1311 = !DILocation(line: 108, column: 22, scope: !1309, inlinedAt: !1303)
!1312 = !DILocation(line: 108, column: 17, scope: !1309, inlinedAt: !1303)
!1313 = distinct !{!1313, !1300, !1314, !152}
!1314 = !DILocation(line: 109, column: 17, scope: !1301, inlinedAt: !1303)
!1315 = !DILocation(line: 241, column: 1, scope: !1296)
!1316 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_ntt", scope: !879, file: !879, line: 251, type: !1197, scopeLine: 251, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1317 = !DILocalVariable(name: "v", arg: 1, scope: !1316, file: !879, line: 251, type: !904)
!1318 = !DILocation(line: 0, scope: !1316)
!1319 = !DILocalVariable(name: "i", scope: !1316, file: !879, line: 252, type: !55)
!1320 = !DILocation(line: 0, scope: !551, inlinedAt: !1321)
!1321 = distinct !DILocation(line: 255, column: 5, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1323, file: !879, line: 254, column: 3)
!1323 = distinct !DILexicalBlock(scope: !1316, file: !879, line: 254, column: 3)
!1324 = !DILocation(line: 125, column: 3, scope: !551, inlinedAt: !1321)
!1325 = !DILocation(line: 255, column: 15, scope: !1322)
!1326 = !DILocation(line: 256, column: 1, scope: !1316)
!1327 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_invntt_tomont", scope: !879, file: !879, line: 267, type: !1197, scopeLine: 267, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1328 = !DILocalVariable(name: "v", arg: 1, scope: !1327, file: !879, line: 267, type: !904)
!1329 = !DILocation(line: 0, scope: !1327)
!1330 = !DILocalVariable(name: "i", scope: !1327, file: !879, line: 268, type: !55)
!1331 = !DILocation(line: 0, scope: !1109, inlinedAt: !1332)
!1332 = distinct !DILocation(line: 271, column: 5, scope: !1333)
!1333 = distinct !DILexicalBlock(scope: !1334, file: !879, line: 270, column: 3)
!1334 = distinct !DILexicalBlock(scope: !1327, file: !879, line: 270, column: 3)
!1335 = !DILocation(line: 142, column: 3, scope: !1109, inlinedAt: !1332)
!1336 = !DILocation(line: 271, column: 25, scope: !1333)
!1337 = !DILocation(line: 272, column: 1, scope: !1327)
!1338 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_pointwise_poly_montgomery", scope: !879, file: !879, line: 274, type: !1339, scopeLine: 275, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1339 = !DISubroutineType(types: !1340)
!1340 = !{null, !904, !931, !1249}
!1341 = !DILocalVariable(name: "r", arg: 1, scope: !1338, file: !879, line: 274, type: !904)
!1342 = !DILocation(line: 0, scope: !1338)
!1343 = !DILocalVariable(name: "a", arg: 2, scope: !1338, file: !879, line: 274, type: !931)
!1344 = !DILocalVariable(name: "v", arg: 3, scope: !1338, file: !879, line: 275, type: !1249)
!1345 = !DILocalVariable(name: "i", scope: !1338, file: !879, line: 276, type: !55)
!1346 = !DILocation(line: 278, column: 3, scope: !1347)
!1347 = distinct !DILexicalBlock(scope: !1338, file: !879, line: 278, column: 3)
!1348 = !DILocation(line: 162, column: 3, scope: !939, inlinedAt: !1349)
!1349 = distinct !DILocation(line: 279, column: 5, scope: !1350)
!1350 = distinct !DILexicalBlock(scope: !1347, file: !879, line: 278, column: 3)
!1351 = !DILocation(line: 0, scope: !928, inlinedAt: !1349)
!1352 = !DILocation(line: 163, column: 42, scope: !941, inlinedAt: !1349)
!1353 = !DILocation(line: 163, column: 33, scope: !941, inlinedAt: !1349)
!1354 = !DILocation(line: 163, column: 52, scope: !941, inlinedAt: !1349)
!1355 = !DILocation(line: 163, column: 50, scope: !941, inlinedAt: !1349)
!1356 = !DILocation(line: 0, scope: !946, inlinedAt: !1357)
!1357 = distinct !DILocation(line: 163, column: 15, scope: !941, inlinedAt: !1349)
!1358 = !DILocation(line: 18, column: 7, scope: !946, inlinedAt: !1357)
!1359 = !DILocation(line: 19, column: 12, scope: !946, inlinedAt: !1357)
!1360 = !DILocation(line: 19, column: 22, scope: !946, inlinedAt: !1357)
!1361 = !DILocation(line: 19, column: 10, scope: !946, inlinedAt: !1357)
!1362 = !DILocation(line: 19, column: 26, scope: !946, inlinedAt: !1357)
!1363 = !DILocation(line: 19, column: 7, scope: !946, inlinedAt: !1357)
!1364 = !DILocation(line: 163, column: 5, scope: !941, inlinedAt: !1349)
!1365 = !DILocation(line: 163, column: 13, scope: !941, inlinedAt: !1349)
!1366 = !DILocation(line: 162, column: 22, scope: !941, inlinedAt: !1349)
!1367 = !DILocation(line: 162, column: 17, scope: !941, inlinedAt: !1349)
!1368 = distinct !{!1368, !1348, !1369, !152}
!1369 = !DILocation(line: 163, column: 59, scope: !939, inlinedAt: !1349)
!1370 = !DILocation(line: 278, column: 22, scope: !1350)
!1371 = !DILocation(line: 278, column: 17, scope: !1350)
!1372 = distinct !{!1372, !1346, !1373, !152}
!1373 = !DILocation(line: 279, column: 52, scope: !1347)
!1374 = !DILocation(line: 280, column: 1, scope: !1338)
!1375 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_chknorm", scope: !879, file: !879, line: 294, type: !1376, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1376 = !DISubroutineType(types: !1377)
!1377 = !{!65, !1249, !77}
!1378 = !DILocalVariable(name: "v", arg: 1, scope: !1375, file: !879, line: 294, type: !1249)
!1379 = !DILocation(line: 0, scope: !1375)
!1380 = !DILocalVariable(name: "bound", arg: 2, scope: !1375, file: !879, line: 294, type: !77)
!1381 = !DILocalVariable(name: "i", scope: !1375, file: !879, line: 295, type: !55)
!1382 = !DILocation(line: 274, column: 9, scope: !1157, inlinedAt: !1383)
!1383 = distinct !DILocation(line: 298, column: 9, scope: !1384)
!1384 = distinct !DILexicalBlock(scope: !1385, file: !879, line: 298, column: 9)
!1385 = distinct !DILexicalBlock(scope: !1386, file: !879, line: 297, column: 3)
!1386 = distinct !DILexicalBlock(scope: !1375, file: !879, line: 297, column: 3)
!1387 = !DILocation(line: 280, column: 22, scope: !1166, inlinedAt: !1383)
!1388 = !DILocation(line: 0, scope: !1158, inlinedAt: !1383)
!1389 = !DILocation(line: 280, column: 17, scope: !1166, inlinedAt: !1383)
!1390 = !DILocation(line: 280, column: 3, scope: !1167, inlinedAt: !1383)
!1391 = distinct !{!1391, !1390, !1392, !152}
!1392 = !DILocation(line: 289, column: 3, scope: !1167, inlinedAt: !1383)
!1393 = !DILocation(line: 282, column: 9, scope: !1175, inlinedAt: !1383)
!1394 = !DILocation(line: 283, column: 22, scope: !1175, inlinedAt: !1383)
!1395 = !DILocation(line: 283, column: 17, scope: !1175, inlinedAt: !1383)
!1396 = !DILocation(line: 285, column: 11, scope: !1180, inlinedAt: !1383)
!1397 = !DILocation(line: 302, column: 1, scope: !1375)
!1398 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_power2round", scope: !879, file: !879, line: 318, type: !1399, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1399 = !DISubroutineType(types: !1400)
!1400 = !{null, !904, !904, !1249}
!1401 = !DILocalVariable(name: "v1", arg: 1, scope: !1398, file: !879, line: 318, type: !904)
!1402 = !DILocation(line: 0, scope: !1398)
!1403 = !DILocalVariable(name: "v0", arg: 2, scope: !1398, file: !879, line: 318, type: !904)
!1404 = !DILocalVariable(name: "v", arg: 3, scope: !1398, file: !879, line: 318, type: !1249)
!1405 = !DILocalVariable(name: "i", scope: !1398, file: !879, line: 319, type: !55)
!1406 = !DILocation(line: 184, column: 3, scope: !1407, inlinedAt: !1411)
!1407 = distinct !DILexicalBlock(scope: !1408, file: !552, line: 184, column: 3)
!1408 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_power2round", scope: !552, file: !552, line: 180, type: !1409, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1409 = !DISubroutineType(types: !1410)
!1410 = !{null, !555, !555, !931}
!1411 = distinct !DILocation(line: 322, column: 5, scope: !1412)
!1412 = distinct !DILexicalBlock(scope: !1413, file: !879, line: 321, column: 3)
!1413 = distinct !DILexicalBlock(scope: !1398, file: !879, line: 321, column: 3)
!1414 = !DILocalVariable(name: "i", scope: !1408, file: !552, line: 181, type: !55)
!1415 = !DILocation(line: 0, scope: !1408, inlinedAt: !1411)
!1416 = !DILocation(line: 185, column: 29, scope: !1417, inlinedAt: !1411)
!1417 = distinct !DILexicalBlock(scope: !1407, file: !552, line: 184, column: 3)
!1418 = !DILocation(line: 185, column: 39, scope: !1417, inlinedAt: !1411)
!1419 = !DILocalVariable(name: "a0", arg: 1, scope: !1420, file: !1421, line: 17, type: !1424)
!1420 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_power2round", scope: !1421, file: !1421, line: 17, type: !1422, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!1421 = !DIFile(filename: "../../../ref/rounding.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!1422 = !DISubroutineType(types: !1423)
!1423 = !{!77, !1424, !77}
!1424 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!1425 = !DILocation(line: 0, scope: !1420, inlinedAt: !1426)
!1426 = distinct !DILocation(line: 185, column: 16, scope: !1417, inlinedAt: !1411)
!1427 = !DILocalVariable(name: "a", arg: 2, scope: !1420, file: !1421, line: 17, type: !77)
!1428 = !DILocation(line: 20, column: 26, scope: !1420, inlinedAt: !1426)
!1429 = !DILocation(line: 20, column: 31, scope: !1420, inlinedAt: !1426)
!1430 = !DILocalVariable(name: "a1", scope: !1420, file: !1421, line: 18, type: !77)
!1431 = !DILocation(line: 21, column: 17, scope: !1420, inlinedAt: !1426)
!1432 = !DILocation(line: 21, column: 11, scope: !1420, inlinedAt: !1426)
!1433 = !DILocation(line: 21, column: 7, scope: !1420, inlinedAt: !1426)
!1434 = !DILocation(line: 185, column: 5, scope: !1417, inlinedAt: !1411)
!1435 = !DILocation(line: 185, column: 14, scope: !1417, inlinedAt: !1411)
!1436 = !DILocation(line: 184, column: 22, scope: !1417, inlinedAt: !1411)
!1437 = !DILocation(line: 184, column: 17, scope: !1417, inlinedAt: !1411)
!1438 = distinct !{!1438, !1406, !1439, !152}
!1439 = !DILocation(line: 185, column: 46, scope: !1407, inlinedAt: !1411)
!1440 = !DILocation(line: 323, column: 1, scope: !1398)
!1441 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_decompose", scope: !879, file: !879, line: 340, type: !1399, scopeLine: 340, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1442 = !DILocalVariable(name: "v1", arg: 1, scope: !1441, file: !879, line: 340, type: !904)
!1443 = !DILocation(line: 0, scope: !1441)
!1444 = !DILocalVariable(name: "v0", arg: 2, scope: !1441, file: !879, line: 340, type: !904)
!1445 = !DILocalVariable(name: "v", arg: 3, scope: !1441, file: !879, line: 340, type: !1249)
!1446 = !DILocalVariable(name: "i", scope: !1441, file: !879, line: 341, type: !55)
!1447 = !DILocation(line: 344, column: 5, scope: !1448)
!1448 = distinct !DILexicalBlock(scope: !1449, file: !879, line: 343, column: 3)
!1449 = distinct !DILexicalBlock(scope: !1441, file: !879, line: 343, column: 3)
!1450 = !DILocation(line: 344, column: 21, scope: !1448)
!1451 = !DILocation(line: 344, column: 32, scope: !1448)
!1452 = !DILocation(line: 344, column: 43, scope: !1448)
!1453 = !DILocation(line: 345, column: 1, scope: !1441)
!1454 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_make_hint", scope: !879, file: !879, line: 358, type: !1455, scopeLine: 359, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1455 = !DISubroutineType(types: !1456)
!1456 = !{!55, !904, !1249, !1249}
!1457 = !DILocalVariable(name: "h", arg: 1, scope: !1454, file: !879, line: 358, type: !904)
!1458 = !DILocation(line: 0, scope: !1454)
!1459 = !DILocalVariable(name: "v0", arg: 2, scope: !1454, file: !879, line: 358, type: !1249)
!1460 = !DILocalVariable(name: "v1", arg: 3, scope: !1454, file: !879, line: 359, type: !1249)
!1461 = !DILocalVariable(name: "s", scope: !1454, file: !879, line: 360, type: !55)
!1462 = !DILocalVariable(name: "i", scope: !1454, file: !879, line: 360, type: !55)
!1463 = !DILocation(line: 362, column: 3, scope: !1464)
!1464 = distinct !DILexicalBlock(scope: !1454, file: !879, line: 362, column: 3)
!1465 = !DILocation(line: 230, column: 3, scope: !1466, inlinedAt: !1470)
!1466 = distinct !DILexicalBlock(scope: !1467, file: !552, line: 230, column: 3)
!1467 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_make_hint", scope: !552, file: !552, line: 226, type: !1468, scopeLine: 226, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1468 = !DISubroutineType(types: !1469)
!1469 = !{!55, !555, !931, !931}
!1470 = distinct !DILocation(line: 363, column: 10, scope: !1471)
!1471 = distinct !DILexicalBlock(scope: !1464, file: !879, line: 362, column: 3)
!1472 = !DILocalVariable(name: "s", scope: !1467, file: !552, line: 227, type: !55)
!1473 = !DILocation(line: 0, scope: !1467, inlinedAt: !1470)
!1474 = !DILocalVariable(name: "i", scope: !1467, file: !552, line: 227, type: !55)
!1475 = !DILocation(line: 231, column: 25, scope: !1476, inlinedAt: !1470)
!1476 = distinct !DILexicalBlock(scope: !1477, file: !552, line: 230, column: 27)
!1477 = distinct !DILexicalBlock(scope: !1466, file: !552, line: 230, column: 3)
!1478 = !DILocation(line: 231, column: 35, scope: !1476, inlinedAt: !1470)
!1479 = !DILocalVariable(name: "a0", arg: 1, scope: !1480, file: !1421, line: 67, type: !77)
!1480 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_make_hint", scope: !1421, file: !1421, line: 67, type: !1481, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!1481 = !DISubroutineType(types: !1482)
!1482 = !{!55, !77, !77}
!1483 = !DILocation(line: 0, scope: !1480, inlinedAt: !1484)
!1484 = distinct !DILocation(line: 231, column: 15, scope: !1476, inlinedAt: !1470)
!1485 = !DILocalVariable(name: "a1", arg: 2, scope: !1480, file: !1421, line: 67, type: !77)
!1486 = !DILocation(line: 68, column: 18, scope: !1487, inlinedAt: !1484)
!1487 = distinct !DILexicalBlock(scope: !1480, file: !1421, line: 68, column: 6)
!1488 = !DILocation(line: 231, column: 5, scope: !1476, inlinedAt: !1470)
!1489 = !DILocation(line: 231, column: 13, scope: !1476, inlinedAt: !1470)
!1490 = !DILocation(line: 232, column: 7, scope: !1476, inlinedAt: !1470)
!1491 = !DILocation(line: 230, column: 22, scope: !1477, inlinedAt: !1470)
!1492 = !DILocation(line: 230, column: 17, scope: !1477, inlinedAt: !1470)
!1493 = distinct !{!1493, !1465, !1494, !152}
!1494 = !DILocation(line: 233, column: 3, scope: !1466, inlinedAt: !1470)
!1495 = !DILocation(line: 363, column: 7, scope: !1471)
!1496 = !DILocation(line: 362, column: 22, scope: !1471)
!1497 = !DILocation(line: 362, column: 17, scope: !1471)
!1498 = distinct !{!1498, !1463, !1499, !152}
!1499 = !DILocation(line: 363, column: 55, scope: !1464)
!1500 = !DILocation(line: 365, column: 3, scope: !1454)
!1501 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_use_hint", scope: !879, file: !879, line: 378, type: !1247, scopeLine: 378, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1502 = !DILocalVariable(name: "w", arg: 1, scope: !1501, file: !879, line: 378, type: !904)
!1503 = !DILocation(line: 0, scope: !1501)
!1504 = !DILocalVariable(name: "u", arg: 2, scope: !1501, file: !879, line: 378, type: !1249)
!1505 = !DILocalVariable(name: "h", arg: 3, scope: !1501, file: !879, line: 378, type: !1249)
!1506 = !DILocalVariable(name: "i", scope: !1501, file: !879, line: 379, type: !55)
!1507 = !DILocation(line: 252, column: 3, scope: !1508, inlinedAt: !1510)
!1508 = distinct !DILexicalBlock(scope: !1509, file: !552, line: 252, column: 3)
!1509 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_use_hint", scope: !552, file: !552, line: 248, type: !929, scopeLine: 248, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1510 = distinct !DILocation(line: 382, column: 5, scope: !1511)
!1511 = distinct !DILexicalBlock(scope: !1512, file: !879, line: 381, column: 3)
!1512 = distinct !DILexicalBlock(scope: !1501, file: !879, line: 381, column: 3)
!1513 = !DILocalVariable(name: "i", scope: !1509, file: !552, line: 249, type: !55)
!1514 = !DILocation(line: 0, scope: !1509, inlinedAt: !1510)
!1515 = !DILocation(line: 253, column: 24, scope: !1516, inlinedAt: !1510)
!1516 = distinct !DILexicalBlock(scope: !1508, file: !552, line: 252, column: 3)
!1517 = !DILocation(line: 253, column: 33, scope: !1516, inlinedAt: !1510)
!1518 = !DILocation(line: 253, column: 15, scope: !1516, inlinedAt: !1510)
!1519 = !DILocation(line: 253, column: 5, scope: !1516, inlinedAt: !1510)
!1520 = !DILocation(line: 253, column: 13, scope: !1516, inlinedAt: !1510)
!1521 = !DILocation(line: 252, column: 22, scope: !1516, inlinedAt: !1510)
!1522 = !DILocation(line: 252, column: 17, scope: !1516, inlinedAt: !1510)
!1523 = distinct !{!1523, !1507, !1524, !152}
!1524 = !DILocation(line: 253, column: 40, scope: !1508, inlinedAt: !1510)
!1525 = !DILocation(line: 383, column: 1, scope: !1501)
!1526 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyveck_pack_w1", scope: !879, file: !879, line: 385, type: !1527, scopeLine: 385, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !64)
!1527 = !DISubroutineType(types: !1528)
!1528 = !{null, !47, !1249}
!1529 = !DILocalVariable(name: "r", arg: 1, scope: !1526, file: !879, line: 385, type: !47)
!1530 = !DILocation(line: 0, scope: !1526)
!1531 = !DILocalVariable(name: "w1", arg: 2, scope: !1526, file: !879, line: 385, type: !1249)
!1532 = !DILocalVariable(name: "i", scope: !1526, file: !879, line: 386, type: !55)
!1533 = !DILocalVariable(name: "r", arg: 1, scope: !1534, file: !552, line: 884, type: !47)
!1534 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyw1_pack", scope: !552, file: !552, line: 884, type: !1535, scopeLine: 884, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1535 = !DISubroutineType(types: !1536)
!1536 = !{null, !47, !931}
!1537 = !DILocation(line: 0, scope: !1534, inlinedAt: !1538)
!1538 = distinct !DILocation(line: 389, column: 5, scope: !1539)
!1539 = distinct !DILexicalBlock(scope: !1540, file: !879, line: 388, column: 3)
!1540 = distinct !DILexicalBlock(scope: !1526, file: !879, line: 388, column: 3)
!1541 = !DILocalVariable(name: "a", arg: 2, scope: !1534, file: !552, line: 884, type: !931)
!1542 = !DILocalVariable(name: "i", scope: !1534, file: !552, line: 885, type: !55)
!1543 = !DILocation(line: 898, column: 3, scope: !1544, inlinedAt: !1538)
!1544 = distinct !DILexicalBlock(scope: !1534, file: !552, line: 898, column: 3)
!1545 = !DILocation(line: 899, column: 19, scope: !1546, inlinedAt: !1538)
!1546 = distinct !DILexicalBlock(scope: !1544, file: !552, line: 898, column: 3)
!1547 = !DILocation(line: 899, column: 12, scope: !1546, inlinedAt: !1538)
!1548 = !DILocation(line: 899, column: 42, scope: !1546, inlinedAt: !1538)
!1549 = !DILocation(line: 899, column: 31, scope: !1546, inlinedAt: !1538)
!1550 = !DILocation(line: 899, column: 47, scope: !1546, inlinedAt: !1538)
!1551 = !DILocation(line: 899, column: 28, scope: !1546, inlinedAt: !1538)
!1552 = !DILocation(line: 899, column: 5, scope: !1546, inlinedAt: !1538)
!1553 = !DILocation(line: 899, column: 10, scope: !1546, inlinedAt: !1538)
!1554 = !DILocation(line: 898, column: 26, scope: !1546, inlinedAt: !1538)
!1555 = !DILocation(line: 898, column: 17, scope: !1546, inlinedAt: !1538)
!1556 = distinct !{!1556, !1543, !1557, !152}
!1557 = !DILocation(line: 899, column: 51, scope: !1544, inlinedAt: !1538)
!1558 = !DILocation(line: 389, column: 18, scope: !1539)
!1559 = !DILocation(line: 390, column: 1, scope: !1526)
!1560 = !DILocalVariable(name: "a", arg: 1, scope: !1045, file: !552, line: 28, type: !555)
!1561 = !DILocation(line: 0, scope: !1045)
!1562 = !DILocation(line: 32, column: 3, scope: !1044)
!1563 = !DILocation(line: 33, column: 24, scope: !1052)
!1564 = !DILocation(line: 0, scope: !1054, inlinedAt: !1565)
!1565 = distinct !DILocation(line: 33, column: 15, scope: !1052)
!1566 = !DILocation(line: 36, column: 10, scope: !1054, inlinedAt: !1565)
!1567 = !DILocation(line: 36, column: 23, scope: !1054, inlinedAt: !1565)
!1568 = !DILocation(line: 37, column: 12, scope: !1054, inlinedAt: !1565)
!1569 = !DILocation(line: 37, column: 9, scope: !1054, inlinedAt: !1565)
!1570 = !DILocation(line: 33, column: 13, scope: !1052)
!1571 = !DILocation(line: 32, column: 22, scope: !1052)
!1572 = !DILocation(line: 32, column: 17, scope: !1052)
!1573 = distinct !{!1573, !1562, !1574, !152}
!1574 = !DILocation(line: 33, column: 31, scope: !1044)
!1575 = !DILocation(line: 36, column: 1, scope: !1045)
!1576 = !DILocalVariable(name: "a", arg: 1, scope: !1226, file: !552, line: 46, type: !555)
!1577 = !DILocation(line: 0, scope: !1226)
!1578 = !DILocation(line: 50, column: 3, scope: !1225)
!1579 = !DILocation(line: 51, column: 21, scope: !1233)
!1580 = !DILocation(line: 0, scope: !1235, inlinedAt: !1581)
!1581 = distinct !DILocation(line: 51, column: 15, scope: !1233)
!1582 = !DILocation(line: 51, column: 18, scope: !1235, inlinedAt: !1581)
!1583 = !DILocation(line: 51, column: 5, scope: !1235, inlinedAt: !1581)
!1584 = !DILocation(line: 51, column: 13, scope: !1233)
!1585 = !DILocation(line: 50, column: 22, scope: !1233)
!1586 = !DILocation(line: 50, column: 17, scope: !1233)
!1587 = distinct !{!1587, !1578, !1588, !152}
!1588 = !DILocation(line: 51, column: 28, scope: !1225)
!1589 = !DILocation(line: 54, column: 1, scope: !1226)
!1590 = !DILocalVariable(name: "c", arg: 1, scope: !991, file: !552, line: 65, type: !555)
!1591 = !DILocation(line: 0, scope: !991)
!1592 = !DILocalVariable(name: "a", arg: 2, scope: !991, file: !552, line: 65, type: !931)
!1593 = !DILocalVariable(name: "b", arg: 3, scope: !991, file: !552, line: 65, type: !931)
!1594 = !DILocation(line: 69, column: 3, scope: !996)
!1595 = !DILocation(line: 70, column: 15, scope: !995)
!1596 = !DILocation(line: 70, column: 25, scope: !995)
!1597 = !DILocation(line: 70, column: 23, scope: !995)
!1598 = !DILocation(line: 70, column: 5, scope: !995)
!1599 = !DILocation(line: 70, column: 13, scope: !995)
!1600 = !DILocation(line: 69, column: 22, scope: !995)
!1601 = !DILocation(line: 69, column: 17, scope: !995)
!1602 = distinct !{!1602, !1594, !1603, !152}
!1603 = !DILocation(line: 70, column: 31, scope: !996)
!1604 = !DILocation(line: 73, column: 1, scope: !991)
!1605 = !DILocalVariable(name: "c", arg: 1, scope: !1279, file: !552, line: 86, type: !555)
!1606 = !DILocation(line: 0, scope: !1279)
!1607 = !DILocalVariable(name: "a", arg: 2, scope: !1279, file: !552, line: 86, type: !931)
!1608 = !DILocalVariable(name: "b", arg: 3, scope: !1279, file: !552, line: 86, type: !931)
!1609 = !DILocation(line: 90, column: 3, scope: !1278)
!1610 = !DILocation(line: 91, column: 15, scope: !1286)
!1611 = !DILocation(line: 91, column: 25, scope: !1286)
!1612 = !DILocation(line: 91, column: 23, scope: !1286)
!1613 = !DILocation(line: 91, column: 5, scope: !1286)
!1614 = !DILocation(line: 91, column: 13, scope: !1286)
!1615 = !DILocation(line: 90, column: 22, scope: !1286)
!1616 = !DILocation(line: 90, column: 17, scope: !1286)
!1617 = distinct !{!1617, !1609, !1618, !152}
!1618 = !DILocation(line: 91, column: 31, scope: !1278)
!1619 = !DILocation(line: 94, column: 1, scope: !1279)
!1620 = !DILocalVariable(name: "a", arg: 1, scope: !1302, file: !552, line: 104, type: !555)
!1621 = !DILocation(line: 0, scope: !1302)
!1622 = !DILocation(line: 108, column: 3, scope: !1301)
!1623 = !DILocation(line: 109, column: 5, scope: !1309)
!1624 = !DILocation(line: 109, column: 13, scope: !1309)
!1625 = !DILocation(line: 108, column: 22, scope: !1309)
!1626 = !DILocation(line: 108, column: 17, scope: !1309)
!1627 = distinct !{!1627, !1622, !1628, !152}
!1628 = !DILocation(line: 109, column: 17, scope: !1301)
!1629 = !DILocation(line: 112, column: 1, scope: !1302)
!1630 = !DILocation(line: 0, scope: !551)
!1631 = !DILocation(line: 125, column: 3, scope: !551)
!1632 = !DILocation(line: 128, column: 1, scope: !551)
!1633 = !DILocation(line: 0, scope: !1109)
!1634 = !DILocation(line: 142, column: 3, scope: !1109)
!1635 = !DILocation(line: 145, column: 1, scope: !1109)
!1636 = !DILocation(line: 0, scope: !928)
!1637 = !DILocation(line: 162, column: 3, scope: !939)
!1638 = !DILocation(line: 163, column: 42, scope: !941)
!1639 = !DILocation(line: 163, column: 33, scope: !941)
!1640 = !DILocation(line: 163, column: 52, scope: !941)
!1641 = !DILocation(line: 163, column: 50, scope: !941)
!1642 = !DILocation(line: 0, scope: !946, inlinedAt: !1643)
!1643 = distinct !DILocation(line: 163, column: 15, scope: !941)
!1644 = !DILocation(line: 18, column: 7, scope: !946, inlinedAt: !1643)
!1645 = !DILocation(line: 19, column: 12, scope: !946, inlinedAt: !1643)
!1646 = !DILocation(line: 19, column: 22, scope: !946, inlinedAt: !1643)
!1647 = !DILocation(line: 19, column: 10, scope: !946, inlinedAt: !1643)
!1648 = !DILocation(line: 19, column: 26, scope: !946, inlinedAt: !1643)
!1649 = !DILocation(line: 19, column: 7, scope: !946, inlinedAt: !1643)
!1650 = !DILocation(line: 163, column: 5, scope: !941)
!1651 = !DILocation(line: 163, column: 13, scope: !941)
!1652 = !DILocation(line: 162, column: 22, scope: !941)
!1653 = !DILocation(line: 162, column: 17, scope: !941)
!1654 = distinct !{!1654, !1637, !1655, !152}
!1655 = !DILocation(line: 163, column: 59, scope: !939)
!1656 = !DILocation(line: 166, column: 1, scope: !928)
!1657 = !DILocalVariable(name: "a1", arg: 1, scope: !1408, file: !552, line: 180, type: !555)
!1658 = !DILocation(line: 0, scope: !1408)
!1659 = !DILocalVariable(name: "a0", arg: 2, scope: !1408, file: !552, line: 180, type: !555)
!1660 = !DILocalVariable(name: "a", arg: 3, scope: !1408, file: !552, line: 180, type: !931)
!1661 = !DILocation(line: 184, column: 3, scope: !1407)
!1662 = !DILocation(line: 185, column: 29, scope: !1417)
!1663 = !DILocation(line: 185, column: 39, scope: !1417)
!1664 = !DILocation(line: 0, scope: !1420, inlinedAt: !1665)
!1665 = distinct !DILocation(line: 185, column: 16, scope: !1417)
!1666 = !DILocation(line: 20, column: 26, scope: !1420, inlinedAt: !1665)
!1667 = !DILocation(line: 20, column: 31, scope: !1420, inlinedAt: !1665)
!1668 = !DILocation(line: 21, column: 17, scope: !1420, inlinedAt: !1665)
!1669 = !DILocation(line: 21, column: 11, scope: !1420, inlinedAt: !1665)
!1670 = !DILocation(line: 21, column: 7, scope: !1420, inlinedAt: !1665)
!1671 = !DILocation(line: 185, column: 5, scope: !1417)
!1672 = !DILocation(line: 185, column: 14, scope: !1417)
!1673 = !DILocation(line: 184, column: 22, scope: !1417)
!1674 = !DILocation(line: 184, column: 17, scope: !1417)
!1675 = distinct !{!1675, !1661, !1676, !152}
!1676 = !DILocation(line: 185, column: 46, scope: !1407)
!1677 = !DILocation(line: 188, column: 1, scope: !1408)
!1678 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_decompose", scope: !552, file: !552, line: 203, type: !1409, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1679 = !DILocalVariable(name: "a1", arg: 1, scope: !1678, file: !552, line: 203, type: !555)
!1680 = !DILocation(line: 0, scope: !1678)
!1681 = !DILocalVariable(name: "a0", arg: 2, scope: !1678, file: !552, line: 203, type: !555)
!1682 = !DILocalVariable(name: "a", arg: 3, scope: !1678, file: !552, line: 203, type: !931)
!1683 = !DILocalVariable(name: "i", scope: !1678, file: !552, line: 204, type: !55)
!1684 = !DILocation(line: 207, column: 3, scope: !1685)
!1685 = distinct !DILexicalBlock(scope: !1678, file: !552, line: 207, column: 3)
!1686 = !DILocation(line: 208, column: 27, scope: !1687)
!1687 = distinct !DILexicalBlock(scope: !1685, file: !552, line: 207, column: 3)
!1688 = !DILocation(line: 208, column: 37, scope: !1687)
!1689 = !DILocalVariable(name: "a0", arg: 1, scope: !1690, file: !1421, line: 39, type: !1424)
!1690 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_decompose", scope: !1421, file: !1421, line: 39, type: !1422, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!1691 = !DILocation(line: 0, scope: !1690, inlinedAt: !1692)
!1692 = distinct !DILocation(line: 208, column: 16, scope: !1687)
!1693 = !DILocalVariable(name: "a", arg: 2, scope: !1690, file: !1421, line: 39, type: !77)
!1694 = !DILocation(line: 42, column: 12, scope: !1690, inlinedAt: !1692)
!1695 = !DILocation(line: 42, column: 19, scope: !1690, inlinedAt: !1692)
!1696 = !DILocalVariable(name: "a1", scope: !1690, file: !1421, line: 40, type: !77)
!1697 = !DILocation(line: 44, column: 12, scope: !1690, inlinedAt: !1692)
!1698 = !DILocation(line: 44, column: 18, scope: !1690, inlinedAt: !1692)
!1699 = !DILocation(line: 44, column: 31, scope: !1690, inlinedAt: !1692)
!1700 = !DILocation(line: 45, column: 6, scope: !1690, inlinedAt: !1692)
!1701 = !DILocation(line: 51, column: 18, scope: !1690, inlinedAt: !1692)
!1702 = !DILocation(line: 51, column: 12, scope: !1690, inlinedAt: !1692)
!1703 = !DILocation(line: 52, column: 27, scope: !1690, inlinedAt: !1692)
!1704 = !DILocation(line: 52, column: 34, scope: !1690, inlinedAt: !1692)
!1705 = !DILocation(line: 52, column: 7, scope: !1690, inlinedAt: !1692)
!1706 = !DILocation(line: 208, column: 5, scope: !1687)
!1707 = !DILocation(line: 208, column: 14, scope: !1687)
!1708 = !DILocation(line: 207, column: 22, scope: !1687)
!1709 = !DILocation(line: 207, column: 17, scope: !1687)
!1710 = distinct !{!1710, !1684, !1711, !152}
!1711 = !DILocation(line: 208, column: 44, scope: !1685)
!1712 = !DILocation(line: 211, column: 1, scope: !1678)
!1713 = !DILocalVariable(name: "h", arg: 1, scope: !1467, file: !552, line: 226, type: !555)
!1714 = !DILocation(line: 0, scope: !1467)
!1715 = !DILocalVariable(name: "a0", arg: 2, scope: !1467, file: !552, line: 226, type: !931)
!1716 = !DILocalVariable(name: "a1", arg: 3, scope: !1467, file: !552, line: 226, type: !931)
!1717 = !DILocation(line: 230, column: 3, scope: !1466)
!1718 = !DILocation(line: 231, column: 25, scope: !1476)
!1719 = !DILocation(line: 231, column: 35, scope: !1476)
!1720 = !DILocation(line: 0, scope: !1480, inlinedAt: !1721)
!1721 = distinct !DILocation(line: 231, column: 15, scope: !1476)
!1722 = !DILocation(line: 68, column: 18, scope: !1487, inlinedAt: !1721)
!1723 = !DILocation(line: 231, column: 5, scope: !1476)
!1724 = !DILocation(line: 231, column: 13, scope: !1476)
!1725 = !DILocation(line: 232, column: 7, scope: !1476)
!1726 = !DILocation(line: 230, column: 22, scope: !1477)
!1727 = !DILocation(line: 230, column: 17, scope: !1477)
!1728 = distinct !{!1728, !1717, !1729, !152}
!1729 = !DILocation(line: 233, column: 3, scope: !1466)
!1730 = !DILocation(line: 236, column: 3, scope: !1467)
!1731 = !DILocalVariable(name: "b", arg: 1, scope: !1509, file: !552, line: 248, type: !555)
!1732 = !DILocation(line: 0, scope: !1509)
!1733 = !DILocalVariable(name: "a", arg: 2, scope: !1509, file: !552, line: 248, type: !931)
!1734 = !DILocalVariable(name: "h", arg: 3, scope: !1509, file: !552, line: 248, type: !931)
!1735 = !DILocation(line: 252, column: 3, scope: !1508)
!1736 = !DILocation(line: 253, column: 24, scope: !1516)
!1737 = !DILocation(line: 253, column: 33, scope: !1516)
!1738 = !DILocation(line: 253, column: 15, scope: !1516)
!1739 = !DILocation(line: 253, column: 5, scope: !1516)
!1740 = !DILocation(line: 253, column: 13, scope: !1516)
!1741 = !DILocation(line: 252, column: 22, scope: !1516)
!1742 = !DILocation(line: 252, column: 17, scope: !1516)
!1743 = distinct !{!1743, !1735, !1744, !152}
!1744 = !DILocation(line: 253, column: 40, scope: !1508)
!1745 = !DILocation(line: 256, column: 1, scope: !1509)
!1746 = !DILocalVariable(name: "a", arg: 1, scope: !1158, file: !552, line: 269, type: !931)
!1747 = !DILocation(line: 0, scope: !1158)
!1748 = !DILocalVariable(name: "B", arg: 2, scope: !1158, file: !552, line: 269, type: !77)
!1749 = !DILocation(line: 274, column: 9, scope: !1157)
!1750 = !DILocation(line: 280, column: 22, scope: !1166)
!1751 = !DILocation(line: 280, column: 17, scope: !1166)
!1752 = !DILocation(line: 280, column: 3, scope: !1167)
!1753 = distinct !{!1753, !1752, !1754, !152}
!1754 = !DILocation(line: 289, column: 3, scope: !1167)
!1755 = !DILocation(line: 282, column: 9, scope: !1175)
!1756 = !DILocation(line: 283, column: 22, scope: !1175)
!1757 = !DILocation(line: 283, column: 17, scope: !1175)
!1758 = !DILocation(line: 285, column: 11, scope: !1180)
!1759 = !DILocation(line: 293, column: 1, scope: !1158)
!1760 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_uniform", scope: !552, file: !552, line: 343, type: !1761, scopeLine: 343, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1761 = !DISubroutineType(types: !1762)
!1762 = !{null, !555, !314, !351}
!1763 = !DILocalVariable(name: "a", arg: 1, scope: !1760, file: !552, line: 343, type: !555)
!1764 = !DILocation(line: 0, scope: !1760)
!1765 = !DILocalVariable(name: "seed", arg: 2, scope: !1760, file: !552, line: 343, type: !314)
!1766 = !DILocalVariable(name: "nonce", arg: 3, scope: !1760, file: !552, line: 343, type: !351)
!1767 = !DILocalVariable(name: "buflen", scope: !1760, file: !552, line: 345, type: !55)
!1768 = !DILocalVariable(name: "buf", scope: !1760, file: !552, line: 346, type: !1769)
!1769 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 6736, elements: !1770)
!1770 = !{!1771}
!1771 = !DISubrange(count: 842)
!1772 = !DILocation(line: 346, column: 11, scope: !1760)
!1773 = !DILocalVariable(name: "state", scope: !1760, file: !552, line: 347, type: !1774)
!1774 = !DIDerivedType(tag: DW_TAG_typedef, name: "stream128_state", file: !1775, line: 9, baseType: !375)
!1775 = !DIFile(filename: "../../../ref/symmetric.h", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!1776 = !DILocation(line: 347, column: 19, scope: !1760)
!1777 = !DILocation(line: 349, column: 3, scope: !1760)
!1778 = !DILocalVariable(name: "out", arg: 1, scope: !1779, file: !89, line: 580, type: !47)
!1779 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_squeezeblocks", scope: !89, file: !89, line: 580, type: !456, scopeLine: 580, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!1780 = !DILocation(line: 0, scope: !1779, inlinedAt: !1781)
!1781 = distinct !DILocation(line: 350, column: 3, scope: !1760)
!1782 = !DILocalVariable(name: "nblocks", arg: 2, scope: !1779, file: !89, line: 580, type: !53)
!1783 = !DILocalVariable(name: "state", arg: 3, scope: !1779, file: !89, line: 580, type: !395)
!1784 = !DILocation(line: 581, column: 3, scope: !1779, inlinedAt: !1781)
!1785 = !DILocation(line: 352, column: 9, scope: !1760)
!1786 = !DILocalVariable(name: "ctr", scope: !1760, file: !552, line: 344, type: !55)
!1787 = !DILocation(line: 354, column: 14, scope: !1760)
!1788 = !DILocation(line: 354, column: 3, scope: !1760)
!1789 = !DILocation(line: 355, column: 18, scope: !1790)
!1790 = distinct !DILexicalBlock(scope: !1760, file: !552, line: 354, column: 19)
!1791 = !DILocalVariable(name: "off", scope: !1760, file: !552, line: 344, type: !55)
!1792 = !DILocalVariable(name: "i", scope: !1760, file: !552, line: 344, type: !55)
!1793 = !DILocation(line: 356, column: 19, scope: !1794)
!1794 = distinct !DILexicalBlock(scope: !1795, file: !552, line: 356, column: 5)
!1795 = distinct !DILexicalBlock(scope: !1790, file: !552, line: 356, column: 5)
!1796 = !DILocation(line: 356, column: 5, scope: !1795)
!1797 = !DILocation(line: 357, column: 33, scope: !1794)
!1798 = !DILocation(line: 357, column: 16, scope: !1794)
!1799 = !DILocation(line: 357, column: 7, scope: !1794)
!1800 = !DILocation(line: 357, column: 14, scope: !1794)
!1801 = !DILocation(line: 356, column: 26, scope: !1794)
!1802 = distinct !{!1802, !1796, !1803, !152, !623}
!1803 = !DILocation(line: 357, column: 36, scope: !1795)
!1804 = !DILocation(line: 359, column: 5, scope: !1790)
!1805 = !DILocation(line: 0, scope: !1779, inlinedAt: !1806)
!1806 = distinct !DILocation(line: 359, column: 5, scope: !1790)
!1807 = !DILocation(line: 581, column: 3, scope: !1779, inlinedAt: !1806)
!1808 = !DILocation(line: 360, column: 35, scope: !1790)
!1809 = !DILocation(line: 361, column: 29, scope: !1790)
!1810 = !DILocation(line: 361, column: 38, scope: !1790)
!1811 = !DILocation(line: 361, column: 12, scope: !1790)
!1812 = !DILocation(line: 361, column: 9, scope: !1790)
!1813 = distinct !{!1813, !1788, !1814, !152}
!1814 = !DILocation(line: 362, column: 3, scope: !1760)
!1815 = !DILocation(line: 363, column: 1, scope: !1760)
!1816 = distinct !DISubprogram(name: "rej_uniform", scope: !552, file: !552, line: 309, type: !1817, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1817 = !DISubroutineType(types: !1818)
!1818 = !{!55, !1424, !55, !314, !55}
!1819 = !DILocalVariable(name: "a", arg: 1, scope: !1816, file: !552, line: 309, type: !1424)
!1820 = !DILocation(line: 0, scope: !1816)
!1821 = !DILocalVariable(name: "len", arg: 2, scope: !1816, file: !552, line: 309, type: !55)
!1822 = !DILocalVariable(name: "buf", arg: 3, scope: !1816, file: !552, line: 310, type: !314)
!1823 = !DILocalVariable(name: "buflen", arg: 4, scope: !1816, file: !552, line: 310, type: !55)
!1824 = !DILocalVariable(name: "pos", scope: !1816, file: !552, line: 311, type: !55)
!1825 = !DILocalVariable(name: "ctr", scope: !1816, file: !552, line: 311, type: !55)
!1826 = !DILocation(line: 316, column: 3, scope: !1816)
!1827 = !DILocation(line: 317, column: 9, scope: !1828)
!1828 = distinct !DILexicalBlock(scope: !1816, file: !552, line: 316, column: 42)
!1829 = !DILocalVariable(name: "t", scope: !1816, file: !552, line: 312, type: !103)
!1830 = !DILocation(line: 318, column: 20, scope: !1828)
!1831 = !DILocation(line: 318, column: 10, scope: !1828)
!1832 = !DILocation(line: 318, column: 31, scope: !1828)
!1833 = !DILocation(line: 318, column: 7, scope: !1828)
!1834 = !DILocation(line: 319, column: 20, scope: !1828)
!1835 = !DILocation(line: 319, column: 10, scope: !1828)
!1836 = !DILocation(line: 319, column: 31, scope: !1828)
!1837 = !DILocation(line: 320, column: 7, scope: !1828)
!1838 = !DILocation(line: 322, column: 11, scope: !1839)
!1839 = distinct !DILexicalBlock(scope: !1828, file: !552, line: 322, column: 9)
!1840 = !DILocation(line: 323, column: 12, scope: !1839)
!1841 = !DILocation(line: 323, column: 7, scope: !1839)
!1842 = !DILocation(line: 323, column: 16, scope: !1839)
!1843 = !DILocation(line: 316, column: 14, scope: !1816)
!1844 = !DILocation(line: 316, column: 20, scope: !1816)
!1845 = distinct !{!1845, !1826, !1846, !152}
!1846 = !DILocation(line: 324, column: 3, scope: !1816)
!1847 = !DILocation(line: 327, column: 3, scope: !1816)
!1848 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_uniform_eta", scope: !552, file: !552, line: 429, type: !1761, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1849 = !DILocalVariable(name: "a", arg: 1, scope: !1848, file: !552, line: 429, type: !555)
!1850 = !DILocation(line: 0, scope: !1848)
!1851 = !DILocalVariable(name: "seed", arg: 2, scope: !1848, file: !552, line: 429, type: !314)
!1852 = !DILocalVariable(name: "nonce", arg: 3, scope: !1848, file: !552, line: 429, type: !351)
!1853 = !DILocalVariable(name: "buflen", scope: !1848, file: !552, line: 431, type: !55)
!1854 = !DILocalVariable(name: "buf", scope: !1848, file: !552, line: 432, type: !1855)
!1855 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 1088, elements: !1856)
!1856 = !{!1857}
!1857 = !DISubrange(count: 136)
!1858 = !DILocation(line: 432, column: 11, scope: !1848)
!1859 = !DILocalVariable(name: "state", scope: !1848, file: !552, line: 433, type: !1860)
!1860 = !DIDerivedType(tag: DW_TAG_typedef, name: "stream256_state", file: !1775, line: 10, baseType: !375)
!1861 = !DILocation(line: 433, column: 19, scope: !1848)
!1862 = !DILocation(line: 435, column: 3, scope: !1848)
!1863 = !DILocalVariable(name: "out", arg: 1, scope: !1864, file: !89, line: 674, type: !47)
!1864 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_squeezeblocks", scope: !89, file: !89, line: 674, type: !456, scopeLine: 674, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!1865 = !DILocation(line: 0, scope: !1864, inlinedAt: !1866)
!1866 = distinct !DILocation(line: 436, column: 3, scope: !1848)
!1867 = !DILocalVariable(name: "nblocks", arg: 2, scope: !1864, file: !89, line: 674, type: !53)
!1868 = !DILocalVariable(name: "state", arg: 3, scope: !1864, file: !89, line: 674, type: !395)
!1869 = !DILocation(line: 675, column: 3, scope: !1864, inlinedAt: !1866)
!1870 = !DILocation(line: 438, column: 9, scope: !1848)
!1871 = !DILocalVariable(name: "ctr", scope: !1848, file: !552, line: 430, type: !55)
!1872 = !DILocation(line: 440, column: 14, scope: !1848)
!1873 = !DILocation(line: 440, column: 3, scope: !1848)
!1874 = !DILocation(line: 0, scope: !1864, inlinedAt: !1875)
!1875 = distinct !DILocation(line: 441, column: 5, scope: !1876)
!1876 = distinct !DILexicalBlock(scope: !1848, file: !552, line: 440, column: 19)
!1877 = !DILocation(line: 675, column: 3, scope: !1864, inlinedAt: !1875)
!1878 = !DILocation(line: 442, column: 25, scope: !1876)
!1879 = !DILocation(line: 442, column: 34, scope: !1876)
!1880 = !DILocation(line: 442, column: 12, scope: !1876)
!1881 = !DILocation(line: 442, column: 9, scope: !1876)
!1882 = distinct !{!1882, !1873, !1883, !152}
!1883 = !DILocation(line: 443, column: 3, scope: !1848)
!1884 = !DILocation(line: 444, column: 1, scope: !1848)
!1885 = distinct !DISubprogram(name: "rej_eta", scope: !552, file: !552, line: 379, type: !1886, scopeLine: 380, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1886 = !DISubroutineType(cc: DW_CC_nocall, types: !1818)
!1887 = !DILocalVariable(name: "a", arg: 1, scope: !1885, file: !552, line: 379, type: !1424)
!1888 = !DILocation(line: 0, scope: !1885)
!1889 = !DILocalVariable(name: "len", arg: 2, scope: !1885, file: !552, line: 379, type: !55)
!1890 = !DILocalVariable(name: "buf", arg: 3, scope: !1885, file: !552, line: 379, type: !314)
!1891 = !DILocalVariable(name: "buflen", arg: 4, scope: !1885, file: !552, line: 380, type: !55)
!1892 = !DILocalVariable(name: "pos", scope: !1885, file: !552, line: 381, type: !55)
!1893 = !DILocalVariable(name: "ctr", scope: !1885, file: !552, line: 381, type: !55)
!1894 = !DILocation(line: 386, column: 3, scope: !1885)
!1895 = !DILocation(line: 387, column: 10, scope: !1896)
!1896 = distinct !DILexicalBlock(scope: !1885, file: !552, line: 386, column: 37)
!1897 = !DILocation(line: 387, column: 19, scope: !1896)
!1898 = !DILocalVariable(name: "t0", scope: !1885, file: !552, line: 382, type: !103)
!1899 = !DILocation(line: 388, column: 17, scope: !1896)
!1900 = !DILocation(line: 388, column: 21, scope: !1896)
!1901 = !DILocalVariable(name: "t1", scope: !1885, file: !552, line: 382, type: !103)
!1902 = !DILocation(line: 391, column: 12, scope: !1903)
!1903 = distinct !DILexicalBlock(scope: !1896, file: !552, line: 391, column: 9)
!1904 = !DILocation(line: 392, column: 22, scope: !1905)
!1905 = distinct !DILexicalBlock(scope: !1903, file: !552, line: 391, column: 18)
!1906 = !DILocation(line: 392, column: 27, scope: !1905)
!1907 = !DILocation(line: 393, column: 20, scope: !1905)
!1908 = !DILocation(line: 393, column: 12, scope: !1905)
!1909 = !DILocation(line: 393, column: 7, scope: !1905)
!1910 = !DILocation(line: 393, column: 16, scope: !1905)
!1911 = !DILocation(line: 394, column: 5, scope: !1905)
!1912 = !DILocation(line: 395, column: 12, scope: !1913)
!1913 = distinct !DILexicalBlock(scope: !1896, file: !552, line: 395, column: 9)
!1914 = !DILocation(line: 395, column: 17, scope: !1913)
!1915 = !DILocation(line: 396, column: 22, scope: !1916)
!1916 = distinct !DILexicalBlock(scope: !1913, file: !552, line: 395, column: 31)
!1917 = !DILocation(line: 396, column: 27, scope: !1916)
!1918 = !DILocation(line: 397, column: 20, scope: !1916)
!1919 = !DILocation(line: 397, column: 12, scope: !1916)
!1920 = !DILocation(line: 397, column: 7, scope: !1916)
!1921 = !DILocation(line: 397, column: 16, scope: !1916)
!1922 = !DILocation(line: 398, column: 5, scope: !1916)
!1923 = !DILocation(line: 0, scope: !1896)
!1924 = !DILocation(line: 386, column: 14, scope: !1885)
!1925 = !DILocation(line: 386, column: 20, scope: !1885)
!1926 = distinct !{!1926, !1894, !1927, !152}
!1927 = !DILocation(line: 405, column: 3, scope: !1885)
!1928 = !DILocation(line: 408, column: 3, scope: !1885)
!1929 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_uniform_gamma1", scope: !552, file: !552, line: 459, type: !1761, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1930 = !DILocalVariable(name: "a", arg: 1, scope: !1929, file: !552, line: 459, type: !555)
!1931 = !DILocation(line: 0, scope: !1929)
!1932 = !DILocalVariable(name: "seed", arg: 2, scope: !1929, file: !552, line: 459, type: !314)
!1933 = !DILocalVariable(name: "nonce", arg: 3, scope: !1929, file: !552, line: 460, type: !351)
!1934 = !DILocalVariable(name: "buf", scope: !1929, file: !552, line: 461, type: !1935)
!1935 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 5440, elements: !1936)
!1936 = !{!1937}
!1937 = !DISubrange(count: 680)
!1938 = !DILocation(line: 461, column: 11, scope: !1929)
!1939 = !DILocalVariable(name: "state", scope: !1929, file: !552, line: 462, type: !1860)
!1940 = !DILocation(line: 462, column: 19, scope: !1929)
!1941 = !DILocation(line: 464, column: 3, scope: !1929)
!1942 = !DILocation(line: 0, scope: !1864, inlinedAt: !1943)
!1943 = distinct !DILocation(line: 465, column: 3, scope: !1929)
!1944 = !DILocation(line: 675, column: 3, scope: !1864, inlinedAt: !1943)
!1945 = !DILocation(line: 466, column: 3, scope: !1929)
!1946 = !DILocation(line: 467, column: 1, scope: !1929)
!1947 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyz_unpack", scope: !552, file: !552, line: 822, type: !1948, scopeLine: 822, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1948 = !DISubroutineType(types: !1949)
!1949 = !{null, !555, !314}
!1950 = !DILocalVariable(name: "r", arg: 1, scope: !1947, file: !552, line: 822, type: !555)
!1951 = !DILocation(line: 0, scope: !1947)
!1952 = !DILocalVariable(name: "a", arg: 2, scope: !1947, file: !552, line: 822, type: !314)
!1953 = !DILocalVariable(name: "i", scope: !1947, file: !552, line: 823, type: !55)
!1954 = !DILocation(line: 854, column: 3, scope: !1955)
!1955 = distinct !DILexicalBlock(scope: !1947, file: !552, line: 854, column: 3)
!1956 = !DILocation(line: 855, column: 27, scope: !1957)
!1957 = distinct !DILexicalBlock(scope: !1958, file: !552, line: 854, column: 31)
!1958 = distinct !DILexicalBlock(scope: !1955, file: !552, line: 854, column: 3)
!1959 = !DILocation(line: 855, column: 23, scope: !1957)
!1960 = !DILocation(line: 855, column: 12, scope: !1957)
!1961 = !DILocation(line: 855, column: 5, scope: !1957)
!1962 = !DILocation(line: 855, column: 21, scope: !1957)
!1963 = !DILocation(line: 856, column: 34, scope: !1957)
!1964 = !DILocation(line: 856, column: 24, scope: !1957)
!1965 = !DILocation(line: 856, column: 47, scope: !1957)
!1966 = !DILocation(line: 856, column: 21, scope: !1957)
!1967 = !DILocation(line: 857, column: 34, scope: !1957)
!1968 = !DILocation(line: 857, column: 24, scope: !1957)
!1969 = !DILocation(line: 857, column: 47, scope: !1957)
!1970 = !DILocation(line: 858, column: 21, scope: !1957)
!1971 = !DILocation(line: 860, column: 23, scope: !1957)
!1972 = !DILocation(line: 860, column: 36, scope: !1957)
!1973 = !DILocation(line: 860, column: 16, scope: !1957)
!1974 = !DILocation(line: 860, column: 5, scope: !1957)
!1975 = !DILocation(line: 860, column: 21, scope: !1957)
!1976 = !DILocation(line: 861, column: 34, scope: !1957)
!1977 = !DILocation(line: 861, column: 24, scope: !1957)
!1978 = !DILocation(line: 861, column: 47, scope: !1957)
!1979 = !DILocation(line: 861, column: 21, scope: !1957)
!1980 = !DILocation(line: 862, column: 34, scope: !1957)
!1981 = !DILocation(line: 862, column: 24, scope: !1957)
!1982 = !DILocation(line: 862, column: 47, scope: !1957)
!1983 = !DILocation(line: 862, column: 21, scope: !1957)
!1984 = !DILocation(line: 866, column: 30, scope: !1957)
!1985 = !DILocation(line: 866, column: 21, scope: !1957)
!1986 = !DILocation(line: 867, column: 30, scope: !1957)
!1987 = !DILocation(line: 867, column: 21, scope: !1957)
!1988 = !DILocation(line: 854, column: 26, scope: !1958)
!1989 = !DILocation(line: 854, column: 17, scope: !1958)
!1990 = distinct !{!1990, !1954, !1991, !152}
!1991 = !DILocation(line: 868, column: 3, scope: !1955)
!1992 = !DILocation(line: 872, column: 1, scope: !1947)
!1993 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_poly_challenge", scope: !552, file: !552, line: 480, type: !1948, scopeLine: 480, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!1994 = !DILocalVariable(name: "c", arg: 1, scope: !1993, file: !552, line: 480, type: !555)
!1995 = !DILocation(line: 0, scope: !1993)
!1996 = !DILocalVariable(name: "seed", arg: 2, scope: !1993, file: !552, line: 480, type: !314)
!1997 = !DILocalVariable(name: "buf", scope: !1993, file: !552, line: 483, type: !1855)
!1998 = !DILocation(line: 483, column: 11, scope: !1993)
!1999 = !DILocalVariable(name: "state", scope: !1993, file: !552, line: 484, type: !375)
!2000 = !DILocation(line: 484, column: 16, scope: !1993)
!2001 = !DILocation(line: 0, scope: !392, inlinedAt: !2002)
!2002 = distinct !DILocation(line: 486, column: 3, scope: !1993)
!2003 = !DILocation(line: 0, scope: !399, inlinedAt: !2004)
!2004 = distinct !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !2002)
!2005 = !DILocation(line: 343, column: 10, scope: !407, inlinedAt: !2004)
!2006 = !DILocation(line: 343, column: 5, scope: !407, inlinedAt: !2004)
!2007 = !DILocation(line: 593, column: 3, scope: !392, inlinedAt: !2002)
!2008 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !2002)
!2009 = !DILocation(line: 0, scope: !413, inlinedAt: !2010)
!2010 = distinct !DILocation(line: 487, column: 3, scope: !1993)
!2011 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !2010)
!2012 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !2010)
!2013 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !2010)
!2014 = !DILocation(line: 0, scope: !435, inlinedAt: !2015)
!2015 = distinct !DILocation(line: 488, column: 3, scope: !1993)
!2016 = !DILocation(line: 0, scope: !439, inlinedAt: !2017)
!2017 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !2015)
!2018 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !2017)
!2019 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !2017)
!2020 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !2017)
!2021 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !2017)
!2022 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !2017)
!2023 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !2017)
!2024 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !2015)
!2025 = !DILocation(line: 0, scope: !1864, inlinedAt: !2026)
!2026 = distinct !DILocation(line: 489, column: 3, scope: !1993)
!2027 = !DILocation(line: 675, column: 3, scope: !1864, inlinedAt: !2026)
!2028 = !DILocalVariable(name: "signs", scope: !1993, file: !552, line: 482, type: !85)
!2029 = !DILocalVariable(name: "i", scope: !1993, file: !552, line: 481, type: !55)
!2030 = !DILocation(line: 493, column: 24, scope: !2031)
!2031 = distinct !DILexicalBlock(scope: !2032, file: !552, line: 492, column: 3)
!2032 = distinct !DILexicalBlock(scope: !1993, file: !552, line: 492, column: 3)
!2033 = !DILocation(line: 493, column: 14, scope: !2031)
!2034 = !DILocation(line: 493, column: 31, scope: !2031)
!2035 = !DILocation(line: 496, column: 3, scope: !2036)
!2036 = distinct !DILexicalBlock(scope: !1993, file: !552, line: 496, column: 3)
!2037 = !DILocation(line: 497, column: 5, scope: !2038)
!2038 = distinct !DILexicalBlock(scope: !2036, file: !552, line: 496, column: 3)
!2039 = !DILocation(line: 497, column: 13, scope: !2038)
!2040 = !DILocation(line: 496, column: 22, scope: !2038)
!2041 = !DILocation(line: 496, column: 17, scope: !2038)
!2042 = distinct !{!2042, !2035, !2043, !152}
!2043 = !DILocation(line: 497, column: 15, scope: !2036)
!2044 = !DILocation(line: 493, column: 11, scope: !2031)
!2045 = !DILocation(line: 498, column: 3, scope: !2046)
!2046 = distinct !DILexicalBlock(scope: !1993, file: !552, line: 498, column: 3)
!2047 = !DILocalVariable(name: "pos", scope: !1993, file: !552, line: 481, type: !55)
!2048 = !DILocation(line: 499, column: 5, scope: !2049)
!2049 = distinct !DILexicalBlock(scope: !2050, file: !552, line: 498, column: 33)
!2050 = distinct !DILexicalBlock(scope: !2046, file: !552, line: 498, column: 3)
!2051 = !DILocation(line: 500, column: 15, scope: !2052)
!2052 = distinct !DILexicalBlock(scope: !2053, file: !552, line: 500, column: 11)
!2053 = distinct !DILexicalBlock(scope: !2049, file: !552, line: 499, column: 8)
!2054 = !DILocation(line: 0, scope: !1864, inlinedAt: !2055)
!2055 = distinct !DILocation(line: 501, column: 9, scope: !2056)
!2056 = distinct !DILexicalBlock(scope: !2052, file: !552, line: 500, column: 33)
!2057 = !DILocation(line: 675, column: 3, scope: !1864, inlinedAt: !2055)
!2058 = !DILocation(line: 503, column: 7, scope: !2056)
!2059 = !DILocation(line: 505, column: 18, scope: !2053)
!2060 = !DILocation(line: 505, column: 11, scope: !2053)
!2061 = !DILocalVariable(name: "b", scope: !1993, file: !552, line: 481, type: !55)
!2062 = !DILocation(line: 506, column: 16, scope: !2049)
!2063 = !DILocation(line: 506, column: 5, scope: !2053)
!2064 = distinct !{!2064, !2048, !2065, !152}
!2065 = !DILocation(line: 506, column: 19, scope: !2049)
!2066 = !DILocation(line: 508, column: 15, scope: !2049)
!2067 = !DILocation(line: 508, column: 5, scope: !2049)
!2068 = !DILocation(line: 508, column: 13, scope: !2049)
!2069 = !DILocation(line: 509, column: 15, scope: !2049)
!2070 = !DILocation(line: 509, column: 13, scope: !2049)
!2071 = !DILocation(line: 510, column: 11, scope: !2049)
!2072 = !DILocation(line: 498, column: 28, scope: !2050)
!2073 = !DILocation(line: 498, column: 23, scope: !2050)
!2074 = distinct !{!2074, !2045, !2075, !152}
!2075 = !DILocation(line: 511, column: 3, scope: !2046)
!2076 = !DILocation(line: 512, column: 1, scope: !1993)
!2077 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyeta_pack", scope: !552, file: !552, line: 523, type: !1535, scopeLine: 523, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2078 = !DILocalVariable(name: "r", arg: 1, scope: !2077, file: !552, line: 523, type: !47)
!2079 = !DILocation(line: 0, scope: !2077)
!2080 = !DILocalVariable(name: "a", arg: 2, scope: !2077, file: !552, line: 523, type: !931)
!2081 = !DILocalVariable(name: "i", scope: !2077, file: !552, line: 524, type: !55)
!2082 = !DILocation(line: 529, column: 3, scope: !2083)
!2083 = distinct !DILexicalBlock(scope: !2077, file: !552, line: 529, column: 3)
!2084 = !DILocation(line: 530, column: 25, scope: !2085)
!2085 = distinct !DILexicalBlock(scope: !2086, file: !552, line: 529, column: 31)
!2086 = distinct !DILexicalBlock(scope: !2083, file: !552, line: 529, column: 3)
!2087 = !DILocation(line: 530, column: 18, scope: !2085)
!2088 = !DILocation(line: 530, column: 12, scope: !2085)
!2089 = !DILocalVariable(name: "t", scope: !2077, file: !552, line: 525, type: !2090)
!2090 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 64, elements: !292)
!2091 = !DILocation(line: 531, column: 29, scope: !2085)
!2092 = !DILocation(line: 531, column: 18, scope: !2085)
!2093 = !DILocation(line: 532, column: 29, scope: !2085)
!2094 = !DILocation(line: 532, column: 18, scope: !2085)
!2095 = !DILocation(line: 532, column: 12, scope: !2085)
!2096 = !DILocation(line: 533, column: 29, scope: !2085)
!2097 = !DILocation(line: 533, column: 18, scope: !2085)
!2098 = !DILocation(line: 534, column: 29, scope: !2085)
!2099 = !DILocation(line: 534, column: 18, scope: !2085)
!2100 = !DILocation(line: 535, column: 29, scope: !2085)
!2101 = !DILocation(line: 535, column: 18, scope: !2085)
!2102 = !DILocation(line: 535, column: 12, scope: !2085)
!2103 = !DILocation(line: 536, column: 29, scope: !2085)
!2104 = !DILocation(line: 536, column: 18, scope: !2085)
!2105 = !DILocation(line: 537, column: 29, scope: !2085)
!2106 = !DILocation(line: 537, column: 18, scope: !2085)
!2107 = !DILocation(line: 539, column: 40, scope: !2085)
!2108 = !DILocation(line: 539, column: 32, scope: !2085)
!2109 = !DILocation(line: 539, column: 49, scope: !2085)
!2110 = !DILocation(line: 539, column: 54, scope: !2085)
!2111 = !DILocation(line: 539, column: 46, scope: !2085)
!2112 = !DILocation(line: 539, column: 20, scope: !2085)
!2113 = !DILocation(line: 539, column: 9, scope: !2085)
!2114 = !DILocation(line: 539, column: 5, scope: !2085)
!2115 = !DILocation(line: 539, column: 18, scope: !2085)
!2116 = !DILocation(line: 540, column: 26, scope: !2085)
!2117 = !DILocation(line: 540, column: 40, scope: !2085)
!2118 = !DILocation(line: 540, column: 32, scope: !2085)
!2119 = !DILocation(line: 540, column: 54, scope: !2085)
!2120 = !DILocation(line: 540, column: 46, scope: !2085)
!2121 = !DILocation(line: 540, column: 63, scope: !2085)
!2122 = !DILocation(line: 540, column: 68, scope: !2085)
!2123 = !DILocation(line: 540, column: 60, scope: !2085)
!2124 = !DILocation(line: 540, column: 20, scope: !2085)
!2125 = !DILocation(line: 540, column: 5, scope: !2085)
!2126 = !DILocation(line: 540, column: 18, scope: !2085)
!2127 = !DILocation(line: 541, column: 26, scope: !2085)
!2128 = !DILocation(line: 541, column: 40, scope: !2085)
!2129 = !DILocation(line: 541, column: 32, scope: !2085)
!2130 = !DILocation(line: 541, column: 54, scope: !2085)
!2131 = !DILocation(line: 541, column: 46, scope: !2085)
!2132 = !DILocation(line: 541, column: 20, scope: !2085)
!2133 = !DILocation(line: 541, column: 5, scope: !2085)
!2134 = !DILocation(line: 541, column: 18, scope: !2085)
!2135 = !DILocation(line: 529, column: 26, scope: !2086)
!2136 = !DILocation(line: 529, column: 17, scope: !2086)
!2137 = distinct !{!2137, !2082, !2138, !152}
!2138 = !DILocation(line: 542, column: 3, scope: !2083)
!2139 = !DILocation(line: 552, column: 1, scope: !2077)
!2140 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyeta_unpack", scope: !552, file: !552, line: 562, type: !1948, scopeLine: 562, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2141 = !DILocalVariable(name: "r", arg: 1, scope: !2140, file: !552, line: 562, type: !555)
!2142 = !DILocation(line: 0, scope: !2140)
!2143 = !DILocalVariable(name: "a", arg: 2, scope: !2140, file: !552, line: 562, type: !314)
!2144 = !DILocalVariable(name: "i", scope: !2140, file: !552, line: 563, type: !55)
!2145 = !DILocation(line: 567, column: 3, scope: !2146)
!2146 = distinct !DILexicalBlock(scope: !2140, file: !552, line: 567, column: 3)
!2147 = !DILocation(line: 568, column: 28, scope: !2148)
!2148 = distinct !DILexicalBlock(scope: !2149, file: !552, line: 567, column: 31)
!2149 = distinct !DILexicalBlock(scope: !2146, file: !552, line: 567, column: 3)
!2150 = !DILocation(line: 568, column: 24, scope: !2148)
!2151 = !DILocation(line: 568, column: 43, scope: !2148)
!2152 = !DILocation(line: 568, column: 12, scope: !2148)
!2153 = !DILocation(line: 568, column: 5, scope: !2148)
!2154 = !DILocation(line: 568, column: 21, scope: !2148)
!2155 = !DILocation(line: 569, column: 24, scope: !2148)
!2156 = !DILocation(line: 569, column: 37, scope: !2148)
!2157 = !DILocation(line: 569, column: 43, scope: !2148)
!2158 = !DILocation(line: 569, column: 16, scope: !2148)
!2159 = !DILocation(line: 569, column: 5, scope: !2148)
!2160 = !DILocation(line: 569, column: 21, scope: !2148)
!2161 = !DILocation(line: 570, column: 25, scope: !2148)
!2162 = !DILocation(line: 570, column: 38, scope: !2148)
!2163 = !DILocation(line: 570, column: 47, scope: !2148)
!2164 = !DILocation(line: 570, column: 60, scope: !2148)
!2165 = !DILocation(line: 570, column: 67, scope: !2148)
!2166 = !DILocation(line: 570, column: 16, scope: !2148)
!2167 = !DILocation(line: 570, column: 5, scope: !2148)
!2168 = !DILocation(line: 570, column: 21, scope: !2148)
!2169 = !DILocation(line: 571, column: 24, scope: !2148)
!2170 = !DILocation(line: 571, column: 37, scope: !2148)
!2171 = !DILocation(line: 571, column: 43, scope: !2148)
!2172 = !DILocation(line: 571, column: 16, scope: !2148)
!2173 = !DILocation(line: 571, column: 5, scope: !2148)
!2174 = !DILocation(line: 571, column: 21, scope: !2148)
!2175 = !DILocation(line: 572, column: 24, scope: !2148)
!2176 = !DILocation(line: 572, column: 37, scope: !2148)
!2177 = !DILocation(line: 572, column: 43, scope: !2148)
!2178 = !DILocation(line: 572, column: 16, scope: !2148)
!2179 = !DILocation(line: 572, column: 5, scope: !2148)
!2180 = !DILocation(line: 572, column: 21, scope: !2148)
!2181 = !DILocation(line: 573, column: 25, scope: !2148)
!2182 = !DILocation(line: 573, column: 38, scope: !2148)
!2183 = !DILocation(line: 573, column: 47, scope: !2148)
!2184 = !DILocation(line: 573, column: 60, scope: !2148)
!2185 = !DILocation(line: 573, column: 67, scope: !2148)
!2186 = !DILocation(line: 573, column: 16, scope: !2148)
!2187 = !DILocation(line: 573, column: 5, scope: !2148)
!2188 = !DILocation(line: 573, column: 21, scope: !2148)
!2189 = !DILocation(line: 574, column: 24, scope: !2148)
!2190 = !DILocation(line: 574, column: 37, scope: !2148)
!2191 = !DILocation(line: 574, column: 43, scope: !2148)
!2192 = !DILocation(line: 574, column: 16, scope: !2148)
!2193 = !DILocation(line: 574, column: 5, scope: !2148)
!2194 = !DILocation(line: 574, column: 21, scope: !2148)
!2195 = !DILocation(line: 575, column: 24, scope: !2148)
!2196 = !DILocation(line: 575, column: 37, scope: !2148)
!2197 = !DILocation(line: 575, column: 16, scope: !2148)
!2198 = !DILocation(line: 575, column: 5, scope: !2148)
!2199 = !DILocation(line: 577, column: 27, scope: !2148)
!2200 = !DILocation(line: 577, column: 21, scope: !2148)
!2201 = !DILocation(line: 578, column: 27, scope: !2148)
!2202 = !DILocation(line: 578, column: 21, scope: !2148)
!2203 = !DILocation(line: 579, column: 27, scope: !2148)
!2204 = !DILocation(line: 579, column: 21, scope: !2148)
!2205 = !DILocation(line: 580, column: 27, scope: !2148)
!2206 = !DILocation(line: 580, column: 21, scope: !2148)
!2207 = !DILocation(line: 581, column: 27, scope: !2148)
!2208 = !DILocation(line: 581, column: 21, scope: !2148)
!2209 = !DILocation(line: 582, column: 27, scope: !2148)
!2210 = !DILocation(line: 582, column: 21, scope: !2148)
!2211 = !DILocation(line: 583, column: 27, scope: !2148)
!2212 = !DILocation(line: 583, column: 21, scope: !2148)
!2213 = !DILocation(line: 584, column: 27, scope: !2148)
!2214 = !DILocation(line: 584, column: 21, scope: !2148)
!2215 = !DILocation(line: 567, column: 26, scope: !2149)
!2216 = !DILocation(line: 567, column: 17, scope: !2149)
!2217 = distinct !{!2217, !2145, !2218, !152}
!2218 = !DILocation(line: 585, column: 3, scope: !2146)
!2219 = !DILocation(line: 596, column: 1, scope: !2140)
!2220 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyt1_pack", scope: !552, file: !552, line: 608, type: !1535, scopeLine: 608, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2221 = !DILocalVariable(name: "r", arg: 1, scope: !2220, file: !552, line: 608, type: !47)
!2222 = !DILocation(line: 0, scope: !2220)
!2223 = !DILocalVariable(name: "a", arg: 2, scope: !2220, file: !552, line: 608, type: !931)
!2224 = !DILocalVariable(name: "i", scope: !2220, file: !552, line: 609, type: !55)
!2225 = !DILocation(line: 612, column: 3, scope: !2226)
!2226 = distinct !DILexicalBlock(scope: !2220, file: !552, line: 612, column: 3)
!2227 = !DILocation(line: 613, column: 28, scope: !2228)
!2228 = distinct !DILexicalBlock(scope: !2229, file: !552, line: 612, column: 31)
!2229 = distinct !DILexicalBlock(scope: !2226, file: !552, line: 612, column: 3)
!2230 = !DILocation(line: 613, column: 21, scope: !2228)
!2231 = !DILocation(line: 613, column: 20, scope: !2228)
!2232 = !DILocation(line: 613, column: 9, scope: !2228)
!2233 = !DILocation(line: 613, column: 5, scope: !2228)
!2234 = !DILocation(line: 613, column: 18, scope: !2228)
!2235 = !DILocation(line: 614, column: 21, scope: !2228)
!2236 = !DILocation(line: 614, column: 37, scope: !2228)
!2237 = !DILocation(line: 614, column: 57, scope: !2228)
!2238 = !DILocation(line: 614, column: 46, scope: !2228)
!2239 = !DILocation(line: 614, column: 62, scope: !2228)
!2240 = !DILocation(line: 614, column: 43, scope: !2228)
!2241 = !DILocation(line: 614, column: 20, scope: !2228)
!2242 = !DILocation(line: 614, column: 5, scope: !2228)
!2243 = !DILocation(line: 614, column: 18, scope: !2228)
!2244 = !DILocation(line: 615, column: 21, scope: !2228)
!2245 = !DILocation(line: 615, column: 37, scope: !2228)
!2246 = !DILocation(line: 615, column: 57, scope: !2228)
!2247 = !DILocation(line: 615, column: 46, scope: !2228)
!2248 = !DILocation(line: 615, column: 62, scope: !2228)
!2249 = !DILocation(line: 615, column: 43, scope: !2228)
!2250 = !DILocation(line: 615, column: 20, scope: !2228)
!2251 = !DILocation(line: 615, column: 5, scope: !2228)
!2252 = !DILocation(line: 615, column: 18, scope: !2228)
!2253 = !DILocation(line: 616, column: 21, scope: !2228)
!2254 = !DILocation(line: 616, column: 37, scope: !2228)
!2255 = !DILocation(line: 616, column: 57, scope: !2228)
!2256 = !DILocation(line: 616, column: 46, scope: !2228)
!2257 = !DILocation(line: 616, column: 62, scope: !2228)
!2258 = !DILocation(line: 616, column: 43, scope: !2228)
!2259 = !DILocation(line: 616, column: 20, scope: !2228)
!2260 = !DILocation(line: 616, column: 5, scope: !2228)
!2261 = !DILocation(line: 616, column: 18, scope: !2228)
!2262 = !DILocation(line: 617, column: 21, scope: !2228)
!2263 = !DILocation(line: 617, column: 37, scope: !2228)
!2264 = !DILocation(line: 617, column: 20, scope: !2228)
!2265 = !DILocation(line: 617, column: 5, scope: !2228)
!2266 = !DILocation(line: 617, column: 18, scope: !2228)
!2267 = !DILocation(line: 612, column: 26, scope: !2229)
!2268 = !DILocation(line: 612, column: 17, scope: !2229)
!2269 = distinct !{!2269, !2225, !2270, !152}
!2270 = !DILocation(line: 618, column: 3, scope: !2226)
!2271 = !DILocation(line: 621, column: 1, scope: !2220)
!2272 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyt1_unpack", scope: !552, file: !552, line: 632, type: !1948, scopeLine: 632, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2273 = !DILocalVariable(name: "r", arg: 1, scope: !2272, file: !552, line: 632, type: !555)
!2274 = !DILocation(line: 0, scope: !2272)
!2275 = !DILocalVariable(name: "a", arg: 2, scope: !2272, file: !552, line: 632, type: !314)
!2276 = !DILocalVariable(name: "i", scope: !2272, file: !552, line: 633, type: !55)
!2277 = !DILocation(line: 636, column: 3, scope: !2278)
!2278 = distinct !DILexicalBlock(scope: !2272, file: !552, line: 636, column: 3)
!2279 = !DILocation(line: 638, column: 15, scope: !2280)
!2280 = distinct !DILexicalBlock(scope: !2281, file: !552, line: 636, column: 31)
!2281 = distinct !DILexicalBlock(scope: !2278, file: !552, line: 636, column: 3)
!2282 = !DILocation(line: 638, column: 11, scope: !2280)
!2283 = !DILocation(line: 638, column: 43, scope: !2280)
!2284 = !DILocation(line: 638, column: 33, scope: !2280)
!2285 = !DILocation(line: 638, column: 56, scope: !2280)
!2286 = !DILocation(line: 638, column: 63, scope: !2280)
!2287 = !DILocation(line: 637, column: 12, scope: !2280)
!2288 = !DILocation(line: 637, column: 5, scope: !2280)
!2289 = !DILocation(line: 637, column: 21, scope: !2280)
!2290 = !DILocation(line: 640, column: 11, scope: !2280)
!2291 = !DILocation(line: 640, column: 24, scope: !2280)
!2292 = !DILocation(line: 640, column: 43, scope: !2280)
!2293 = !DILocation(line: 640, column: 33, scope: !2280)
!2294 = !DILocation(line: 640, column: 56, scope: !2280)
!2295 = !DILocation(line: 640, column: 63, scope: !2280)
!2296 = !DILocation(line: 639, column: 16, scope: !2280)
!2297 = !DILocation(line: 639, column: 5, scope: !2280)
!2298 = !DILocation(line: 639, column: 21, scope: !2280)
!2299 = !DILocation(line: 642, column: 11, scope: !2280)
!2300 = !DILocation(line: 642, column: 24, scope: !2280)
!2301 = !DILocation(line: 642, column: 43, scope: !2280)
!2302 = !DILocation(line: 642, column: 33, scope: !2280)
!2303 = !DILocation(line: 642, column: 56, scope: !2280)
!2304 = !DILocation(line: 642, column: 63, scope: !2280)
!2305 = !DILocation(line: 641, column: 16, scope: !2280)
!2306 = !DILocation(line: 641, column: 5, scope: !2280)
!2307 = !DILocation(line: 641, column: 21, scope: !2280)
!2308 = !DILocation(line: 644, column: 11, scope: !2280)
!2309 = !DILocation(line: 644, column: 24, scope: !2280)
!2310 = !DILocation(line: 644, column: 43, scope: !2280)
!2311 = !DILocation(line: 644, column: 33, scope: !2280)
!2312 = !DILocation(line: 644, column: 56, scope: !2280)
!2313 = !DILocation(line: 644, column: 30, scope: !2280)
!2314 = !DILocation(line: 643, column: 16, scope: !2280)
!2315 = !DILocation(line: 643, column: 5, scope: !2280)
!2316 = !DILocation(line: 643, column: 21, scope: !2280)
!2317 = !DILocation(line: 636, column: 26, scope: !2281)
!2318 = !DILocation(line: 636, column: 17, scope: !2281)
!2319 = distinct !{!2319, !2277, !2320, !152}
!2320 = !DILocation(line: 645, column: 3, scope: !2278)
!2321 = !DILocation(line: 648, column: 1, scope: !2272)
!2322 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyt0_pack", scope: !552, file: !552, line: 659, type: !1535, scopeLine: 659, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2323 = !DILocalVariable(name: "r", arg: 1, scope: !2322, file: !552, line: 659, type: !47)
!2324 = !DILocation(line: 0, scope: !2322)
!2325 = !DILocalVariable(name: "a", arg: 2, scope: !2322, file: !552, line: 659, type: !931)
!2326 = !DILocalVariable(name: "i", scope: !2322, file: !552, line: 660, type: !55)
!2327 = !DILocation(line: 664, column: 3, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !2322, file: !552, line: 664, column: 3)
!2329 = !DILocation(line: 665, column: 36, scope: !2330)
!2330 = distinct !DILexicalBlock(scope: !2331, file: !552, line: 664, column: 31)
!2331 = distinct !DILexicalBlock(scope: !2328, file: !552, line: 664, column: 3)
!2332 = !DILocation(line: 665, column: 29, scope: !2330)
!2333 = !DILocation(line: 665, column: 27, scope: !2330)
!2334 = !DILocalVariable(name: "t", scope: !2322, file: !552, line: 661, type: !2335)
!2335 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 256, elements: !292)
!2336 = !DILocation(line: 666, column: 40, scope: !2330)
!2337 = !DILocation(line: 666, column: 29, scope: !2330)
!2338 = !DILocation(line: 666, column: 27, scope: !2330)
!2339 = !DILocation(line: 667, column: 40, scope: !2330)
!2340 = !DILocation(line: 667, column: 29, scope: !2330)
!2341 = !DILocation(line: 667, column: 27, scope: !2330)
!2342 = !DILocation(line: 668, column: 40, scope: !2330)
!2343 = !DILocation(line: 668, column: 29, scope: !2330)
!2344 = !DILocation(line: 668, column: 27, scope: !2330)
!2345 = !DILocation(line: 669, column: 40, scope: !2330)
!2346 = !DILocation(line: 669, column: 29, scope: !2330)
!2347 = !DILocation(line: 669, column: 27, scope: !2330)
!2348 = !DILocation(line: 670, column: 40, scope: !2330)
!2349 = !DILocation(line: 670, column: 29, scope: !2330)
!2350 = !DILocation(line: 670, column: 27, scope: !2330)
!2351 = !DILocation(line: 671, column: 40, scope: !2330)
!2352 = !DILocation(line: 671, column: 29, scope: !2330)
!2353 = !DILocation(line: 671, column: 27, scope: !2330)
!2354 = !DILocation(line: 672, column: 40, scope: !2330)
!2355 = !DILocation(line: 672, column: 29, scope: !2330)
!2356 = !DILocation(line: 672, column: 27, scope: !2330)
!2357 = !DILocation(line: 674, column: 21, scope: !2330)
!2358 = !DILocation(line: 674, column: 10, scope: !2330)
!2359 = !DILocation(line: 674, column: 5, scope: !2330)
!2360 = !DILocation(line: 674, column: 19, scope: !2330)
!2361 = !DILocation(line: 675, column: 26, scope: !2330)
!2362 = !DILocation(line: 675, column: 5, scope: !2330)
!2363 = !DILocation(line: 676, column: 27, scope: !2330)
!2364 = !DILocation(line: 676, column: 19, scope: !2330)
!2365 = !DILocation(line: 677, column: 26, scope: !2330)
!2366 = !DILocation(line: 677, column: 21, scope: !2330)
!2367 = !DILocation(line: 677, column: 5, scope: !2330)
!2368 = !DILocation(line: 677, column: 19, scope: !2330)
!2369 = !DILocation(line: 678, column: 26, scope: !2330)
!2370 = !DILocation(line: 678, column: 5, scope: !2330)
!2371 = !DILocation(line: 679, column: 27, scope: !2330)
!2372 = !DILocation(line: 679, column: 19, scope: !2330)
!2373 = !DILocation(line: 680, column: 26, scope: !2330)
!2374 = !DILocation(line: 680, column: 5, scope: !2330)
!2375 = !DILocation(line: 681, column: 27, scope: !2330)
!2376 = !DILocation(line: 681, column: 19, scope: !2330)
!2377 = !DILocation(line: 682, column: 26, scope: !2330)
!2378 = !DILocation(line: 682, column: 21, scope: !2330)
!2379 = !DILocation(line: 682, column: 5, scope: !2330)
!2380 = !DILocation(line: 682, column: 19, scope: !2330)
!2381 = !DILocation(line: 683, column: 26, scope: !2330)
!2382 = !DILocation(line: 683, column: 5, scope: !2330)
!2383 = !DILocation(line: 684, column: 27, scope: !2330)
!2384 = !DILocation(line: 684, column: 19, scope: !2330)
!2385 = !DILocation(line: 685, column: 26, scope: !2330)
!2386 = !DILocation(line: 685, column: 21, scope: !2330)
!2387 = !DILocation(line: 685, column: 5, scope: !2330)
!2388 = !DILocation(line: 685, column: 19, scope: !2330)
!2389 = !DILocation(line: 686, column: 26, scope: !2330)
!2390 = !DILocation(line: 686, column: 5, scope: !2330)
!2391 = !DILocation(line: 687, column: 27, scope: !2330)
!2392 = !DILocation(line: 687, column: 19, scope: !2330)
!2393 = !DILocation(line: 688, column: 26, scope: !2330)
!2394 = !DILocation(line: 688, column: 5, scope: !2330)
!2395 = !DILocation(line: 689, column: 27, scope: !2330)
!2396 = !DILocation(line: 689, column: 19, scope: !2330)
!2397 = !DILocation(line: 690, column: 27, scope: !2330)
!2398 = !DILocation(line: 690, column: 22, scope: !2330)
!2399 = !DILocation(line: 690, column: 5, scope: !2330)
!2400 = !DILocation(line: 690, column: 20, scope: !2330)
!2401 = !DILocation(line: 691, column: 27, scope: !2330)
!2402 = !DILocation(line: 691, column: 5, scope: !2330)
!2403 = !DILocation(line: 692, column: 28, scope: !2330)
!2404 = !DILocation(line: 692, column: 20, scope: !2330)
!2405 = !DILocation(line: 693, column: 27, scope: !2330)
!2406 = !DILocation(line: 693, column: 22, scope: !2330)
!2407 = !DILocation(line: 693, column: 5, scope: !2330)
!2408 = !DILocation(line: 693, column: 20, scope: !2330)
!2409 = !DILocation(line: 664, column: 26, scope: !2331)
!2410 = !DILocation(line: 664, column: 17, scope: !2331)
!2411 = distinct !{!2411, !2327, !2412, !152}
!2412 = !DILocation(line: 694, column: 3, scope: !2328)
!2413 = !DILocation(line: 697, column: 1, scope: !2322)
!2414 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyt0_unpack", scope: !552, file: !552, line: 707, type: !1948, scopeLine: 707, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2415 = !DILocalVariable(name: "r", arg: 1, scope: !2414, file: !552, line: 707, type: !555)
!2416 = !DILocation(line: 0, scope: !2414)
!2417 = !DILocalVariable(name: "a", arg: 2, scope: !2414, file: !552, line: 707, type: !314)
!2418 = !DILocalVariable(name: "i", scope: !2414, file: !552, line: 708, type: !55)
!2419 = !DILocation(line: 711, column: 3, scope: !2420)
!2420 = distinct !DILexicalBlock(scope: !2414, file: !552, line: 711, column: 3)
!2421 = !DILocation(line: 712, column: 28, scope: !2422)
!2422 = distinct !DILexicalBlock(scope: !2423, file: !552, line: 711, column: 31)
!2423 = distinct !DILexicalBlock(scope: !2420, file: !552, line: 711, column: 3)
!2424 = !DILocation(line: 712, column: 23, scope: !2422)
!2425 = !DILocation(line: 712, column: 12, scope: !2422)
!2426 = !DILocation(line: 712, column: 5, scope: !2422)
!2427 = !DILocation(line: 712, column: 21, scope: !2422)
!2428 = !DILocation(line: 713, column: 34, scope: !2422)
!2429 = !DILocation(line: 713, column: 24, scope: !2422)
!2430 = !DILocation(line: 713, column: 48, scope: !2422)
!2431 = !DILocation(line: 714, column: 21, scope: !2422)
!2432 = !DILocation(line: 716, column: 23, scope: !2422)
!2433 = !DILocation(line: 716, column: 37, scope: !2422)
!2434 = !DILocation(line: 716, column: 16, scope: !2422)
!2435 = !DILocation(line: 716, column: 5, scope: !2422)
!2436 = !DILocation(line: 716, column: 21, scope: !2422)
!2437 = !DILocation(line: 717, column: 34, scope: !2422)
!2438 = !DILocation(line: 717, column: 24, scope: !2422)
!2439 = !DILocation(line: 717, column: 48, scope: !2422)
!2440 = !DILocation(line: 717, column: 21, scope: !2422)
!2441 = !DILocation(line: 718, column: 34, scope: !2422)
!2442 = !DILocation(line: 718, column: 24, scope: !2422)
!2443 = !DILocation(line: 718, column: 48, scope: !2422)
!2444 = !DILocation(line: 719, column: 21, scope: !2422)
!2445 = !DILocation(line: 721, column: 23, scope: !2422)
!2446 = !DILocation(line: 721, column: 37, scope: !2422)
!2447 = !DILocation(line: 721, column: 16, scope: !2422)
!2448 = !DILocation(line: 721, column: 5, scope: !2422)
!2449 = !DILocation(line: 721, column: 21, scope: !2422)
!2450 = !DILocation(line: 722, column: 34, scope: !2422)
!2451 = !DILocation(line: 722, column: 24, scope: !2422)
!2452 = !DILocation(line: 722, column: 48, scope: !2422)
!2453 = !DILocation(line: 723, column: 21, scope: !2422)
!2454 = !DILocation(line: 725, column: 23, scope: !2422)
!2455 = !DILocation(line: 725, column: 37, scope: !2422)
!2456 = !DILocation(line: 725, column: 16, scope: !2422)
!2457 = !DILocation(line: 725, column: 5, scope: !2422)
!2458 = !DILocation(line: 725, column: 21, scope: !2422)
!2459 = !DILocation(line: 726, column: 34, scope: !2422)
!2460 = !DILocation(line: 726, column: 24, scope: !2422)
!2461 = !DILocation(line: 726, column: 48, scope: !2422)
!2462 = !DILocation(line: 726, column: 21, scope: !2422)
!2463 = !DILocation(line: 727, column: 34, scope: !2422)
!2464 = !DILocation(line: 727, column: 24, scope: !2422)
!2465 = !DILocation(line: 727, column: 48, scope: !2422)
!2466 = !DILocation(line: 728, column: 21, scope: !2422)
!2467 = !DILocation(line: 730, column: 23, scope: !2422)
!2468 = !DILocation(line: 730, column: 37, scope: !2422)
!2469 = !DILocation(line: 730, column: 16, scope: !2422)
!2470 = !DILocation(line: 730, column: 5, scope: !2422)
!2471 = !DILocation(line: 730, column: 21, scope: !2422)
!2472 = !DILocation(line: 731, column: 34, scope: !2422)
!2473 = !DILocation(line: 731, column: 24, scope: !2422)
!2474 = !DILocation(line: 731, column: 48, scope: !2422)
!2475 = !DILocation(line: 731, column: 21, scope: !2422)
!2476 = !DILocation(line: 732, column: 34, scope: !2422)
!2477 = !DILocation(line: 732, column: 24, scope: !2422)
!2478 = !DILocation(line: 732, column: 48, scope: !2422)
!2479 = !DILocation(line: 733, column: 21, scope: !2422)
!2480 = !DILocation(line: 735, column: 23, scope: !2422)
!2481 = !DILocation(line: 735, column: 37, scope: !2422)
!2482 = !DILocation(line: 735, column: 16, scope: !2422)
!2483 = !DILocation(line: 735, column: 5, scope: !2422)
!2484 = !DILocation(line: 735, column: 21, scope: !2422)
!2485 = !DILocation(line: 736, column: 34, scope: !2422)
!2486 = !DILocation(line: 736, column: 24, scope: !2422)
!2487 = !DILocation(line: 736, column: 48, scope: !2422)
!2488 = !DILocation(line: 737, column: 21, scope: !2422)
!2489 = !DILocation(line: 739, column: 23, scope: !2422)
!2490 = !DILocation(line: 739, column: 37, scope: !2422)
!2491 = !DILocation(line: 739, column: 16, scope: !2422)
!2492 = !DILocation(line: 739, column: 5, scope: !2422)
!2493 = !DILocation(line: 739, column: 21, scope: !2422)
!2494 = !DILocation(line: 740, column: 34, scope: !2422)
!2495 = !DILocation(line: 740, column: 24, scope: !2422)
!2496 = !DILocation(line: 740, column: 49, scope: !2422)
!2497 = !DILocation(line: 740, column: 21, scope: !2422)
!2498 = !DILocation(line: 741, column: 34, scope: !2422)
!2499 = !DILocation(line: 741, column: 24, scope: !2422)
!2500 = !DILocation(line: 741, column: 49, scope: !2422)
!2501 = !DILocation(line: 742, column: 21, scope: !2422)
!2502 = !DILocation(line: 744, column: 23, scope: !2422)
!2503 = !DILocation(line: 744, column: 38, scope: !2422)
!2504 = !DILocation(line: 744, column: 16, scope: !2422)
!2505 = !DILocation(line: 744, column: 5, scope: !2422)
!2506 = !DILocation(line: 744, column: 21, scope: !2422)
!2507 = !DILocation(line: 745, column: 34, scope: !2422)
!2508 = !DILocation(line: 745, column: 24, scope: !2422)
!2509 = !DILocation(line: 745, column: 49, scope: !2422)
!2510 = !DILocation(line: 745, column: 21, scope: !2422)
!2511 = !DILocation(line: 748, column: 38, scope: !2422)
!2512 = !DILocation(line: 748, column: 21, scope: !2422)
!2513 = !DILocation(line: 749, column: 38, scope: !2422)
!2514 = !DILocation(line: 749, column: 21, scope: !2422)
!2515 = !DILocation(line: 750, column: 38, scope: !2422)
!2516 = !DILocation(line: 750, column: 21, scope: !2422)
!2517 = !DILocation(line: 751, column: 38, scope: !2422)
!2518 = !DILocation(line: 751, column: 21, scope: !2422)
!2519 = !DILocation(line: 752, column: 38, scope: !2422)
!2520 = !DILocation(line: 752, column: 21, scope: !2422)
!2521 = !DILocation(line: 753, column: 38, scope: !2422)
!2522 = !DILocation(line: 753, column: 21, scope: !2422)
!2523 = !DILocation(line: 754, column: 38, scope: !2422)
!2524 = !DILocation(line: 754, column: 21, scope: !2422)
!2525 = !DILocation(line: 755, column: 38, scope: !2422)
!2526 = !DILocation(line: 755, column: 21, scope: !2422)
!2527 = !DILocation(line: 711, column: 26, scope: !2423)
!2528 = !DILocation(line: 711, column: 17, scope: !2423)
!2529 = distinct !{!2529, !2419, !2530, !152}
!2530 = !DILocation(line: 756, column: 3, scope: !2420)
!2531 = !DILocation(line: 759, column: 1, scope: !2414)
!2532 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_polyz_pack", scope: !552, file: !552, line: 771, type: !1535, scopeLine: 771, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !64)
!2533 = !DILocalVariable(name: "r", arg: 1, scope: !2532, file: !552, line: 771, type: !47)
!2534 = !DILocation(line: 0, scope: !2532)
!2535 = !DILocalVariable(name: "a", arg: 2, scope: !2532, file: !552, line: 771, type: !931)
!2536 = !DILocalVariable(name: "i", scope: !2532, file: !552, line: 772, type: !55)
!2537 = !DILocation(line: 797, column: 3, scope: !2538)
!2538 = distinct !DILexicalBlock(scope: !2532, file: !552, line: 797, column: 3)
!2539 = !DILocation(line: 798, column: 28, scope: !2540)
!2540 = distinct !DILexicalBlock(scope: !2541, file: !552, line: 797, column: 31)
!2541 = distinct !DILexicalBlock(scope: !2538, file: !552, line: 797, column: 3)
!2542 = !DILocation(line: 798, column: 21, scope: !2540)
!2543 = !DILocation(line: 798, column: 19, scope: !2540)
!2544 = !DILocalVariable(name: "t", scope: !2532, file: !552, line: 773, type: !2545)
!2545 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 128, elements: !2546)
!2546 = !{!2547}
!2547 = !DISubrange(count: 4)
!2548 = !DILocation(line: 799, column: 32, scope: !2540)
!2549 = !DILocation(line: 799, column: 21, scope: !2540)
!2550 = !DILocation(line: 799, column: 19, scope: !2540)
!2551 = !DILocation(line: 801, column: 20, scope: !2540)
!2552 = !DILocation(line: 801, column: 9, scope: !2540)
!2553 = !DILocation(line: 801, column: 5, scope: !2540)
!2554 = !DILocation(line: 801, column: 18, scope: !2540)
!2555 = !DILocation(line: 802, column: 25, scope: !2540)
!2556 = !DILocation(line: 802, column: 20, scope: !2540)
!2557 = !DILocation(line: 802, column: 5, scope: !2540)
!2558 = !DILocation(line: 802, column: 18, scope: !2540)
!2559 = !DILocation(line: 803, column: 25, scope: !2540)
!2560 = !DILocation(line: 803, column: 5, scope: !2540)
!2561 = !DILocation(line: 804, column: 26, scope: !2540)
!2562 = !DILocation(line: 804, column: 18, scope: !2540)
!2563 = !DILocation(line: 805, column: 25, scope: !2540)
!2564 = !DILocation(line: 805, column: 20, scope: !2540)
!2565 = !DILocation(line: 805, column: 5, scope: !2540)
!2566 = !DILocation(line: 805, column: 18, scope: !2540)
!2567 = !DILocation(line: 806, column: 25, scope: !2540)
!2568 = !DILocation(line: 806, column: 20, scope: !2540)
!2569 = !DILocation(line: 806, column: 5, scope: !2540)
!2570 = !DILocation(line: 806, column: 18, scope: !2540)
!2571 = !DILocation(line: 797, column: 26, scope: !2541)
!2572 = !DILocation(line: 797, column: 17, scope: !2541)
!2573 = distinct !{!2573, !2537, !2574, !152}
!2574 = !DILocation(line: 807, column: 3, scope: !2538)
!2575 = !DILocation(line: 811, column: 1, scope: !2532)
!2576 = !DILocation(line: 0, scope: !1534)
!2577 = !DILocation(line: 898, column: 3, scope: !1544)
!2578 = !DILocation(line: 899, column: 19, scope: !1546)
!2579 = !DILocation(line: 899, column: 12, scope: !1546)
!2580 = !DILocation(line: 899, column: 42, scope: !1546)
!2581 = !DILocation(line: 899, column: 31, scope: !1546)
!2582 = !DILocation(line: 899, column: 47, scope: !1546)
!2583 = !DILocation(line: 899, column: 28, scope: !1546)
!2584 = !DILocation(line: 899, column: 5, scope: !1546)
!2585 = !DILocation(line: 899, column: 10, scope: !1546)
!2586 = !DILocation(line: 898, column: 26, scope: !1546)
!2587 = !DILocation(line: 898, column: 17, scope: !1546)
!2588 = distinct !{!2588, !2577, !2589, !152}
!2589 = !DILocation(line: 899, column: 51, scope: !1544)
!2590 = !DILocation(line: 903, column: 1, scope: !1534)
!2591 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_ntt", scope: !74, file: !74, line: 49, type: !2592, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !68, retainedNodes: !64)
!2592 = !DISubroutineType(types: !2593)
!2593 = !{null, !1424}
!2594 = !DILocalVariable(name: "a", arg: 1, scope: !2591, file: !74, line: 49, type: !1424)
!2595 = !DILocation(line: 0, scope: !2591)
!2596 = !DILocalVariable(name: "k", scope: !2591, file: !74, line: 50, type: !55)
!2597 = !DILocalVariable(name: "len", scope: !2591, file: !74, line: 50, type: !55)
!2598 = !DILocation(line: 54, column: 3, scope: !2599)
!2599 = distinct !DILexicalBlock(scope: !2591, file: !74, line: 54, column: 3)
!2600 = !DILocalVariable(name: "start", scope: !2591, file: !74, line: 50, type: !55)
!2601 = !DILocation(line: 55, column: 5, scope: !2602)
!2602 = distinct !DILexicalBlock(scope: !2603, file: !74, line: 55, column: 5)
!2603 = distinct !DILexicalBlock(scope: !2604, file: !74, line: 54, column: 38)
!2604 = distinct !DILexicalBlock(scope: !2599, file: !74, line: 54, column: 3)
!2605 = !DILocation(line: 56, column: 20, scope: !2606)
!2606 = distinct !DILexicalBlock(scope: !2607, file: !74, line: 55, column: 48)
!2607 = distinct !DILexicalBlock(scope: !2602, file: !74, line: 55, column: 5)
!2608 = !DILocation(line: 56, column: 14, scope: !2606)
!2609 = !DILocalVariable(name: "zeta", scope: !2591, file: !74, line: 51, type: !77)
!2610 = !DILocalVariable(name: "j", scope: !2591, file: !74, line: 50, type: !55)
!2611 = !DILocation(line: 57, column: 7, scope: !2612)
!2612 = distinct !DILexicalBlock(scope: !2606, file: !74, line: 57, column: 7)
!2613 = !DILocation(line: 58, column: 47, scope: !2614)
!2614 = distinct !DILexicalBlock(scope: !2615, file: !74, line: 57, column: 44)
!2615 = distinct !DILexicalBlock(scope: !2612, file: !74, line: 57, column: 7)
!2616 = !DILocation(line: 58, column: 45, scope: !2614)
!2617 = !DILocation(line: 0, scope: !946, inlinedAt: !2618)
!2618 = distinct !DILocation(line: 58, column: 13, scope: !2614)
!2619 = !DILocation(line: 18, column: 7, scope: !946, inlinedAt: !2618)
!2620 = !DILocation(line: 19, column: 12, scope: !946, inlinedAt: !2618)
!2621 = !DILocation(line: 19, column: 22, scope: !946, inlinedAt: !2618)
!2622 = !DILocation(line: 19, column: 10, scope: !946, inlinedAt: !2618)
!2623 = !DILocation(line: 19, column: 26, scope: !946, inlinedAt: !2618)
!2624 = !DILocation(line: 19, column: 7, scope: !946, inlinedAt: !2618)
!2625 = !DILocalVariable(name: "t", scope: !2591, file: !74, line: 51, type: !77)
!2626 = !DILocation(line: 59, column: 22, scope: !2614)
!2627 = !DILocation(line: 59, column: 27, scope: !2614)
!2628 = !DILocation(line: 59, column: 20, scope: !2614)
!2629 = !DILocation(line: 60, column: 16, scope: !2614)
!2630 = !DILocation(line: 60, column: 21, scope: !2614)
!2631 = !DILocation(line: 60, column: 14, scope: !2614)
!2632 = !DILocation(line: 57, column: 39, scope: !2615)
!2633 = !DILocation(line: 57, column: 24, scope: !2615)
!2634 = distinct !{!2634, !2611, !2635, !152}
!2635 = !DILocation(line: 61, column: 7, scope: !2612)
!2636 = !DILocation(line: 55, column: 41, scope: !2607)
!2637 = !DILocation(line: 55, column: 26, scope: !2607)
!2638 = distinct !{!2638, !2601, !2639, !152}
!2639 = !DILocation(line: 62, column: 5, scope: !2602)
!2640 = !DILocation(line: 54, column: 31, scope: !2604)
!2641 = !DILocation(line: 54, column: 22, scope: !2604)
!2642 = distinct !{!2642, !2598, !2643, !152}
!2643 = !DILocation(line: 63, column: 3, scope: !2599)
!2644 = !DILocation(line: 64, column: 1, scope: !2591)
!2645 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_invntt_tomont", scope: !74, file: !74, line: 77, type: !2592, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !68, retainedNodes: !64)
!2646 = !DILocalVariable(name: "a", arg: 1, scope: !2645, file: !74, line: 77, type: !1424)
!2647 = !DILocation(line: 0, scope: !2645)
!2648 = !DILocalVariable(name: "f", scope: !2645, file: !74, line: 80, type: !76)
!2649 = !DILocalVariable(name: "k", scope: !2645, file: !74, line: 78, type: !55)
!2650 = !DILocalVariable(name: "len", scope: !2645, file: !74, line: 78, type: !55)
!2651 = !DILocation(line: 83, column: 3, scope: !2652)
!2652 = distinct !DILexicalBlock(scope: !2645, file: !74, line: 83, column: 3)
!2653 = !DILocalVariable(name: "start", scope: !2645, file: !74, line: 78, type: !55)
!2654 = !DILocation(line: 84, column: 5, scope: !2655)
!2655 = distinct !DILexicalBlock(scope: !2656, file: !74, line: 84, column: 5)
!2656 = distinct !DILexicalBlock(scope: !2657, file: !74, line: 83, column: 36)
!2657 = distinct !DILexicalBlock(scope: !2652, file: !74, line: 83, column: 3)
!2658 = !DILocation(line: 85, column: 21, scope: !2659)
!2659 = distinct !DILexicalBlock(scope: !2660, file: !74, line: 84, column: 48)
!2660 = distinct !DILexicalBlock(scope: !2655, file: !74, line: 84, column: 5)
!2661 = !DILocation(line: 85, column: 15, scope: !2659)
!2662 = !DILocation(line: 85, column: 14, scope: !2659)
!2663 = !DILocalVariable(name: "zeta", scope: !2645, file: !74, line: 79, type: !77)
!2664 = !DILocalVariable(name: "j", scope: !2645, file: !74, line: 78, type: !55)
!2665 = !DILocation(line: 86, column: 7, scope: !2666)
!2666 = distinct !DILexicalBlock(scope: !2659, file: !74, line: 86, column: 7)
!2667 = !DILocation(line: 87, column: 13, scope: !2668)
!2668 = distinct !DILexicalBlock(scope: !2669, file: !74, line: 86, column: 44)
!2669 = distinct !DILexicalBlock(scope: !2666, file: !74, line: 86, column: 7)
!2670 = !DILocalVariable(name: "t", scope: !2645, file: !74, line: 79, type: !77)
!2671 = !DILocation(line: 88, column: 20, scope: !2668)
!2672 = !DILocation(line: 88, column: 18, scope: !2668)
!2673 = !DILocation(line: 88, column: 14, scope: !2668)
!2674 = !DILocation(line: 89, column: 24, scope: !2668)
!2675 = !DILocation(line: 90, column: 56, scope: !2668)
!2676 = !DILocation(line: 90, column: 54, scope: !2668)
!2677 = !DILocation(line: 0, scope: !946, inlinedAt: !2678)
!2678 = distinct !DILocation(line: 90, column: 22, scope: !2668)
!2679 = !DILocation(line: 18, column: 7, scope: !946, inlinedAt: !2678)
!2680 = !DILocation(line: 19, column: 12, scope: !946, inlinedAt: !2678)
!2681 = !DILocation(line: 19, column: 22, scope: !946, inlinedAt: !2678)
!2682 = !DILocation(line: 19, column: 10, scope: !946, inlinedAt: !2678)
!2683 = !DILocation(line: 19, column: 26, scope: !946, inlinedAt: !2678)
!2684 = !DILocation(line: 19, column: 7, scope: !946, inlinedAt: !2678)
!2685 = !DILocation(line: 90, column: 20, scope: !2668)
!2686 = !DILocation(line: 86, column: 39, scope: !2669)
!2687 = !DILocation(line: 86, column: 24, scope: !2669)
!2688 = distinct !{!2688, !2665, !2689, !152}
!2689 = !DILocation(line: 91, column: 7, scope: !2666)
!2690 = !DILocation(line: 84, column: 41, scope: !2660)
!2691 = !DILocation(line: 84, column: 26, scope: !2660)
!2692 = distinct !{!2692, !2654, !2693, !152}
!2693 = !DILocation(line: 92, column: 5, scope: !2655)
!2694 = !DILocation(line: 83, column: 29, scope: !2657)
!2695 = !DILocation(line: 83, column: 20, scope: !2657)
!2696 = distinct !{!2696, !2651, !2697, !152}
!2697 = !DILocation(line: 93, column: 3, scope: !2652)
!2698 = !DILocation(line: 96, column: 43, scope: !2699)
!2699 = distinct !DILexicalBlock(scope: !2700, file: !74, line: 95, column: 26)
!2700 = distinct !DILexicalBlock(scope: !2701, file: !74, line: 95, column: 3)
!2701 = distinct !DILexicalBlock(scope: !2645, file: !74, line: 95, column: 3)
!2702 = !DILocation(line: 96, column: 41, scope: !2699)
!2703 = !DILocation(line: 0, scope: !946, inlinedAt: !2704)
!2704 = distinct !DILocation(line: 96, column: 12, scope: !2699)
!2705 = !DILocation(line: 18, column: 7, scope: !946, inlinedAt: !2704)
!2706 = !DILocation(line: 19, column: 12, scope: !946, inlinedAt: !2704)
!2707 = !DILocation(line: 19, column: 22, scope: !946, inlinedAt: !2704)
!2708 = !DILocation(line: 19, column: 10, scope: !946, inlinedAt: !2704)
!2709 = !DILocation(line: 19, column: 26, scope: !946, inlinedAt: !2704)
!2710 = !DILocation(line: 19, column: 7, scope: !946, inlinedAt: !2704)
!2711 = !DILocation(line: 96, column: 10, scope: !2699)
!2712 = !DILocation(line: 95, column: 21, scope: !2700)
!2713 = !DILocation(line: 95, column: 16, scope: !2700)
!2714 = !DILocation(line: 95, column: 3, scope: !2701)
!2715 = distinct !{!2715, !2714, !2716, !152}
!2716 = !DILocation(line: 97, column: 3, scope: !2701)
!2717 = !DILocation(line: 98, column: 1, scope: !2645)
!2718 = !DILocation(line: 0, scope: !946)
!2719 = !DILocation(line: 18, column: 7, scope: !946)
!2720 = !DILocation(line: 19, column: 12, scope: !946)
!2721 = !DILocation(line: 19, column: 22, scope: !946)
!2722 = !DILocation(line: 19, column: 10, scope: !946)
!2723 = !DILocation(line: 19, column: 26, scope: !946)
!2724 = !DILocation(line: 19, column: 7, scope: !946)
!2725 = !DILocation(line: 20, column: 3, scope: !946)
!2726 = !DILocation(line: 0, scope: !1054)
!2727 = !DILocation(line: 36, column: 10, scope: !1054)
!2728 = !DILocation(line: 36, column: 23, scope: !1054)
!2729 = !DILocation(line: 37, column: 12, scope: !1054)
!2730 = !DILocation(line: 37, column: 9, scope: !1054)
!2731 = !DILocation(line: 38, column: 3, scope: !1054)
!2732 = !DILocation(line: 0, scope: !1235)
!2733 = !DILocation(line: 51, column: 18, scope: !1235)
!2734 = !DILocation(line: 51, column: 5, scope: !1235)
!2735 = !DILocation(line: 52, column: 3, scope: !1235)
!2736 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_freeze", scope: !947, file: !947, line: 65, type: !1055, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !64)
!2737 = !DILocalVariable(name: "a", arg: 1, scope: !2736, file: !947, line: 65, type: !77)
!2738 = !DILocation(line: 0, scope: !2736)
!2739 = !DILocation(line: 0, scope: !1054, inlinedAt: !2740)
!2740 = distinct !DILocation(line: 66, column: 7, scope: !2736)
!2741 = !DILocation(line: 36, column: 10, scope: !1054, inlinedAt: !2740)
!2742 = !DILocation(line: 36, column: 23, scope: !1054, inlinedAt: !2740)
!2743 = !DILocation(line: 37, column: 12, scope: !1054, inlinedAt: !2740)
!2744 = !DILocation(line: 37, column: 9, scope: !1054, inlinedAt: !2740)
!2745 = !DILocation(line: 0, scope: !1235, inlinedAt: !2746)
!2746 = distinct !DILocation(line: 67, column: 7, scope: !2736)
!2747 = !DILocation(line: 51, column: 18, scope: !1235, inlinedAt: !2746)
!2748 = !DILocation(line: 51, column: 5, scope: !1235, inlinedAt: !2746)
!2749 = !DILocation(line: 68, column: 3, scope: !2736)
!2750 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_init", scope: !89, file: !89, line: 497, type: !393, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2751 = !DILocalVariable(name: "state", arg: 1, scope: !2750, file: !89, line: 497, type: !395)
!2752 = !DILocation(line: 0, scope: !2750)
!2753 = !DILocation(line: 498, column: 3, scope: !2750)
!2754 = !DILocation(line: 499, column: 3, scope: !2750)
!2755 = !DILocation(line: 499, column: 29, scope: !2750)
!2756 = !DILocation(line: 500, column: 1, scope: !2750)
!2757 = !DILocation(line: 0, scope: !399)
!2758 = !DILocation(line: 343, column: 10, scope: !407)
!2759 = !DILocation(line: 343, column: 5, scope: !407)
!2760 = !DILocation(line: 344, column: 1, scope: !399)
!2761 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_absorb", scope: !89, file: !89, line: 512, type: !414, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2762 = !DILocalVariable(name: "state", arg: 1, scope: !2761, file: !89, line: 512, type: !395)
!2763 = !DILocation(line: 0, scope: !2761)
!2764 = !DILocalVariable(name: "in", arg: 2, scope: !2761, file: !89, line: 512, type: !314)
!2765 = !DILocalVariable(name: "inlen", arg: 3, scope: !2761, file: !89, line: 512, type: !53)
!2766 = !DILocation(line: 514, column: 43, scope: !2761)
!2767 = !DILocation(line: 514, column: 29, scope: !2761)
!2768 = !DILocation(line: 514, column: 7, scope: !2761)
!2769 = !DILocalVariable(name: "pos", scope: !2761, file: !89, line: 513, type: !55)
!2770 = !DILocation(line: 516, column: 31, scope: !2761)
!2771 = !DILocation(line: 516, column: 29, scope: !2761)
!2772 = !DILocation(line: 517, column: 1, scope: !2761)
!2773 = distinct !DISubprogram(name: "keccak_absorb", scope: !89, file: !89, line: 359, type: !2774, scopeLine: 361, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2774 = !DISubroutineType(types: !2775)
!2775 = !{!55, !402, !55, !55, !314, !53}
!2776 = !DILocalVariable(name: "s", arg: 1, scope: !2773, file: !89, line: 359, type: !402)
!2777 = !DILocation(line: 0, scope: !2773)
!2778 = !DILocalVariable(name: "pos", arg: 2, scope: !2773, file: !89, line: 359, type: !55)
!2779 = !DILocalVariable(name: "r", arg: 3, scope: !2773, file: !89, line: 360, type: !55)
!2780 = !DILocalVariable(name: "in", arg: 4, scope: !2773, file: !89, line: 360, type: !314)
!2781 = !DILocalVariable(name: "inlen", arg: 5, scope: !2773, file: !89, line: 361, type: !53)
!2782 = !DILocation(line: 364, column: 14, scope: !2773)
!2783 = !DILocation(line: 364, column: 22, scope: !2773)
!2784 = !DILocation(line: 364, column: 3, scope: !2773)
!2785 = !DILocalVariable(name: "i", scope: !2773, file: !89, line: 362, type: !55)
!2786 = !DILocation(line: 365, column: 21, scope: !2787)
!2787 = distinct !DILexicalBlock(scope: !2788, file: !89, line: 365, column: 5)
!2788 = distinct !DILexicalBlock(scope: !2789, file: !89, line: 365, column: 5)
!2789 = distinct !DILexicalBlock(scope: !2773, file: !89, line: 364, column: 28)
!2790 = !DILocation(line: 365, column: 5, scope: !2788)
!2791 = !DILocation(line: 372, column: 19, scope: !2792)
!2792 = distinct !DILexicalBlock(scope: !2793, file: !89, line: 372, column: 3)
!2793 = distinct !DILexicalBlock(scope: !2773, file: !89, line: 372, column: 3)
!2794 = !DILocation(line: 372, column: 3, scope: !2793)
!2795 = !DILocation(line: 366, column: 32, scope: !2787)
!2796 = !DILocation(line: 366, column: 29, scope: !2787)
!2797 = !DILocation(line: 366, column: 19, scope: !2787)
!2798 = !DILocation(line: 366, column: 40, scope: !2787)
!2799 = !DILocation(line: 366, column: 35, scope: !2787)
!2800 = !DILocation(line: 366, column: 11, scope: !2787)
!2801 = !DILocation(line: 366, column: 7, scope: !2787)
!2802 = !DILocation(line: 366, column: 16, scope: !2787)
!2803 = !DILocation(line: 365, column: 27, scope: !2787)
!2804 = distinct !{!2804, !2790, !2805, !152}
!2805 = !DILocation(line: 366, column: 48, scope: !2788)
!2806 = !DILocation(line: 367, column: 16, scope: !2789)
!2807 = !DILocation(line: 367, column: 11, scope: !2789)
!2808 = !DILocation(line: 368, column: 5, scope: !2789)
!2809 = distinct !{!2809, !2784, !2810, !152}
!2810 = !DILocation(line: 370, column: 3, scope: !2773)
!2811 = !DILocation(line: 373, column: 30, scope: !2792)
!2812 = !DILocation(line: 373, column: 27, scope: !2792)
!2813 = !DILocation(line: 373, column: 17, scope: !2792)
!2814 = !DILocation(line: 373, column: 38, scope: !2792)
!2815 = !DILocation(line: 373, column: 33, scope: !2792)
!2816 = !DILocation(line: 373, column: 9, scope: !2792)
!2817 = !DILocation(line: 373, column: 5, scope: !2792)
!2818 = !DILocation(line: 373, column: 14, scope: !2792)
!2819 = !DILocation(line: 372, column: 35, scope: !2792)
!2820 = distinct !{!2820, !2794, !2821, !152}
!2821 = !DILocation(line: 373, column: 46, scope: !2793)
!2822 = !DILocation(line: 372, scope: !2793)
!2823 = !DILocation(line: 375, column: 3, scope: !2773)
!2824 = distinct !DISubprogram(name: "KeccakF1600_StatePermute", scope: !89, file: !89, line: 70, type: !400, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!2825 = !DILocalVariable(name: "state", arg: 1, scope: !2824, file: !89, line: 70, type: !402)
!2826 = !DILocation(line: 0, scope: !2824)
!2827 = !DILocation(line: 87, column: 9, scope: !2824)
!2828 = !DILocalVariable(name: "Aba", scope: !2824, file: !89, line: 73, type: !85)
!2829 = !DILocation(line: 88, column: 9, scope: !2824)
!2830 = !DILocalVariable(name: "Abe", scope: !2824, file: !89, line: 73, type: !85)
!2831 = !DILocation(line: 89, column: 9, scope: !2824)
!2832 = !DILocalVariable(name: "Abi", scope: !2824, file: !89, line: 73, type: !85)
!2833 = !DILocation(line: 90, column: 9, scope: !2824)
!2834 = !DILocalVariable(name: "Abo", scope: !2824, file: !89, line: 73, type: !85)
!2835 = !DILocation(line: 91, column: 9, scope: !2824)
!2836 = !DILocalVariable(name: "Abu", scope: !2824, file: !89, line: 73, type: !85)
!2837 = !DILocation(line: 92, column: 9, scope: !2824)
!2838 = !DILocalVariable(name: "Aga", scope: !2824, file: !89, line: 74, type: !85)
!2839 = !DILocation(line: 93, column: 9, scope: !2824)
!2840 = !DILocalVariable(name: "Age", scope: !2824, file: !89, line: 74, type: !85)
!2841 = !DILocation(line: 94, column: 9, scope: !2824)
!2842 = !DILocalVariable(name: "Agi", scope: !2824, file: !89, line: 74, type: !85)
!2843 = !DILocation(line: 95, column: 9, scope: !2824)
!2844 = !DILocalVariable(name: "Ago", scope: !2824, file: !89, line: 74, type: !85)
!2845 = !DILocation(line: 96, column: 9, scope: !2824)
!2846 = !DILocalVariable(name: "Agu", scope: !2824, file: !89, line: 74, type: !85)
!2847 = !DILocation(line: 97, column: 9, scope: !2824)
!2848 = !DILocalVariable(name: "Aka", scope: !2824, file: !89, line: 75, type: !85)
!2849 = !DILocation(line: 98, column: 9, scope: !2824)
!2850 = !DILocalVariable(name: "Ake", scope: !2824, file: !89, line: 75, type: !85)
!2851 = !DILocation(line: 99, column: 9, scope: !2824)
!2852 = !DILocalVariable(name: "Aki", scope: !2824, file: !89, line: 75, type: !85)
!2853 = !DILocation(line: 100, column: 9, scope: !2824)
!2854 = !DILocalVariable(name: "Ako", scope: !2824, file: !89, line: 75, type: !85)
!2855 = !DILocation(line: 101, column: 9, scope: !2824)
!2856 = !DILocalVariable(name: "Aku", scope: !2824, file: !89, line: 75, type: !85)
!2857 = !DILocation(line: 102, column: 9, scope: !2824)
!2858 = !DILocalVariable(name: "Ama", scope: !2824, file: !89, line: 76, type: !85)
!2859 = !DILocation(line: 103, column: 9, scope: !2824)
!2860 = !DILocalVariable(name: "Ame", scope: !2824, file: !89, line: 76, type: !85)
!2861 = !DILocation(line: 104, column: 9, scope: !2824)
!2862 = !DILocalVariable(name: "Ami", scope: !2824, file: !89, line: 76, type: !85)
!2863 = !DILocation(line: 105, column: 9, scope: !2824)
!2864 = !DILocalVariable(name: "Amo", scope: !2824, file: !89, line: 76, type: !85)
!2865 = !DILocation(line: 106, column: 9, scope: !2824)
!2866 = !DILocalVariable(name: "Amu", scope: !2824, file: !89, line: 76, type: !85)
!2867 = !DILocation(line: 107, column: 9, scope: !2824)
!2868 = !DILocalVariable(name: "Asa", scope: !2824, file: !89, line: 77, type: !85)
!2869 = !DILocation(line: 108, column: 9, scope: !2824)
!2870 = !DILocalVariable(name: "Ase", scope: !2824, file: !89, line: 77, type: !85)
!2871 = !DILocation(line: 109, column: 9, scope: !2824)
!2872 = !DILocalVariable(name: "Asi", scope: !2824, file: !89, line: 77, type: !85)
!2873 = !DILocation(line: 110, column: 9, scope: !2824)
!2874 = !DILocalVariable(name: "Aso", scope: !2824, file: !89, line: 77, type: !85)
!2875 = !DILocation(line: 111, column: 9, scope: !2824)
!2876 = !DILocalVariable(name: "Asu", scope: !2824, file: !89, line: 77, type: !85)
!2877 = !DILocalVariable(name: "round", scope: !2824, file: !89, line: 71, type: !65)
!2878 = !DILocation(line: 113, column: 3, scope: !2879)
!2879 = distinct !DILexicalBlock(scope: !2824, file: !89, line: 113, column: 3)
!2880 = !DILocation(line: 115, column: 15, scope: !2881)
!2881 = distinct !DILexicalBlock(scope: !2882, file: !89, line: 113, column: 48)
!2882 = distinct !DILexicalBlock(scope: !2879, file: !89, line: 113, column: 3)
!2883 = !DILocation(line: 115, column: 21, scope: !2881)
!2884 = !DILocation(line: 115, column: 27, scope: !2881)
!2885 = !DILocation(line: 115, column: 33, scope: !2881)
!2886 = !DILocalVariable(name: "BCa", scope: !2824, file: !89, line: 78, type: !85)
!2887 = !DILocation(line: 116, column: 15, scope: !2881)
!2888 = !DILocation(line: 116, column: 21, scope: !2881)
!2889 = !DILocation(line: 116, column: 27, scope: !2881)
!2890 = !DILocation(line: 116, column: 33, scope: !2881)
!2891 = !DILocalVariable(name: "BCe", scope: !2824, file: !89, line: 78, type: !85)
!2892 = !DILocation(line: 117, column: 15, scope: !2881)
!2893 = !DILocation(line: 117, column: 21, scope: !2881)
!2894 = !DILocation(line: 117, column: 27, scope: !2881)
!2895 = !DILocation(line: 117, column: 33, scope: !2881)
!2896 = !DILocalVariable(name: "BCi", scope: !2824, file: !89, line: 78, type: !85)
!2897 = !DILocation(line: 118, column: 15, scope: !2881)
!2898 = !DILocation(line: 118, column: 21, scope: !2881)
!2899 = !DILocation(line: 118, column: 27, scope: !2881)
!2900 = !DILocation(line: 118, column: 33, scope: !2881)
!2901 = !DILocalVariable(name: "BCo", scope: !2824, file: !89, line: 78, type: !85)
!2902 = !DILocation(line: 119, column: 15, scope: !2881)
!2903 = !DILocation(line: 119, column: 21, scope: !2881)
!2904 = !DILocation(line: 119, column: 27, scope: !2881)
!2905 = !DILocation(line: 119, column: 33, scope: !2881)
!2906 = !DILocalVariable(name: "BCu", scope: !2824, file: !89, line: 78, type: !85)
!2907 = !DILocation(line: 122, column: 16, scope: !2881)
!2908 = !DILocation(line: 122, column: 14, scope: !2881)
!2909 = !DILocalVariable(name: "Da", scope: !2824, file: !89, line: 79, type: !85)
!2910 = !DILocation(line: 123, column: 16, scope: !2881)
!2911 = !DILocation(line: 123, column: 14, scope: !2881)
!2912 = !DILocalVariable(name: "De", scope: !2824, file: !89, line: 79, type: !85)
!2913 = !DILocation(line: 124, column: 16, scope: !2881)
!2914 = !DILocation(line: 124, column: 14, scope: !2881)
!2915 = !DILocalVariable(name: "Di", scope: !2824, file: !89, line: 79, type: !85)
!2916 = !DILocation(line: 125, column: 16, scope: !2881)
!2917 = !DILocation(line: 125, column: 14, scope: !2881)
!2918 = !DILocalVariable(name: "Do", scope: !2824, file: !89, line: 79, type: !85)
!2919 = !DILocation(line: 126, column: 16, scope: !2881)
!2920 = !DILocation(line: 126, column: 14, scope: !2881)
!2921 = !DILocalVariable(name: "Du", scope: !2824, file: !89, line: 79, type: !85)
!2922 = !DILocation(line: 128, column: 9, scope: !2881)
!2923 = !DILocation(line: 130, column: 9, scope: !2881)
!2924 = !DILocation(line: 131, column: 11, scope: !2881)
!2925 = !DILocation(line: 132, column: 9, scope: !2881)
!2926 = !DILocation(line: 133, column: 11, scope: !2881)
!2927 = !DILocation(line: 134, column: 9, scope: !2881)
!2928 = !DILocation(line: 135, column: 11, scope: !2881)
!2929 = !DILocation(line: 136, column: 9, scope: !2881)
!2930 = !DILocation(line: 137, column: 11, scope: !2881)
!2931 = !DILocation(line: 138, column: 19, scope: !2881)
!2932 = !DILocation(line: 138, column: 25, scope: !2881)
!2933 = !DILocalVariable(name: "Eba", scope: !2824, file: !89, line: 80, type: !85)
!2934 = !DILocation(line: 139, column: 22, scope: !2881)
!2935 = !DILocation(line: 139, column: 9, scope: !2881)
!2936 = !DILocation(line: 140, column: 19, scope: !2881)
!2937 = !DILocation(line: 140, column: 25, scope: !2881)
!2938 = !DILocation(line: 140, column: 15, scope: !2881)
!2939 = !DILocalVariable(name: "Ebe", scope: !2824, file: !89, line: 80, type: !85)
!2940 = !DILocation(line: 141, column: 19, scope: !2881)
!2941 = !DILocation(line: 141, column: 25, scope: !2881)
!2942 = !DILocation(line: 141, column: 15, scope: !2881)
!2943 = !DILocalVariable(name: "Ebi", scope: !2824, file: !89, line: 80, type: !85)
!2944 = !DILocation(line: 142, column: 19, scope: !2881)
!2945 = !DILocation(line: 142, column: 25, scope: !2881)
!2946 = !DILocation(line: 142, column: 15, scope: !2881)
!2947 = !DILocalVariable(name: "Ebo", scope: !2824, file: !89, line: 80, type: !85)
!2948 = !DILocation(line: 143, column: 19, scope: !2881)
!2949 = !DILocation(line: 143, column: 25, scope: !2881)
!2950 = !DILocation(line: 143, column: 15, scope: !2881)
!2951 = !DILocalVariable(name: "Ebu", scope: !2824, file: !89, line: 80, type: !85)
!2952 = !DILocation(line: 145, column: 9, scope: !2881)
!2953 = !DILocation(line: 146, column: 11, scope: !2881)
!2954 = !DILocation(line: 147, column: 9, scope: !2881)
!2955 = !DILocation(line: 148, column: 11, scope: !2881)
!2956 = !DILocation(line: 149, column: 9, scope: !2881)
!2957 = !DILocation(line: 150, column: 11, scope: !2881)
!2958 = !DILocation(line: 151, column: 9, scope: !2881)
!2959 = !DILocation(line: 152, column: 11, scope: !2881)
!2960 = !DILocation(line: 153, column: 9, scope: !2881)
!2961 = !DILocation(line: 154, column: 11, scope: !2881)
!2962 = !DILocation(line: 155, column: 19, scope: !2881)
!2963 = !DILocation(line: 155, column: 25, scope: !2881)
!2964 = !DILocation(line: 155, column: 15, scope: !2881)
!2965 = !DILocalVariable(name: "Ega", scope: !2824, file: !89, line: 81, type: !85)
!2966 = !DILocation(line: 156, column: 19, scope: !2881)
!2967 = !DILocation(line: 156, column: 25, scope: !2881)
!2968 = !DILocation(line: 156, column: 15, scope: !2881)
!2969 = !DILocalVariable(name: "Ege", scope: !2824, file: !89, line: 81, type: !85)
!2970 = !DILocation(line: 157, column: 19, scope: !2881)
!2971 = !DILocation(line: 157, column: 25, scope: !2881)
!2972 = !DILocation(line: 157, column: 15, scope: !2881)
!2973 = !DILocalVariable(name: "Egi", scope: !2824, file: !89, line: 81, type: !85)
!2974 = !DILocation(line: 158, column: 19, scope: !2881)
!2975 = !DILocation(line: 158, column: 25, scope: !2881)
!2976 = !DILocation(line: 158, column: 15, scope: !2881)
!2977 = !DILocalVariable(name: "Ego", scope: !2824, file: !89, line: 81, type: !85)
!2978 = !DILocation(line: 159, column: 19, scope: !2881)
!2979 = !DILocation(line: 159, column: 25, scope: !2881)
!2980 = !DILocation(line: 159, column: 15, scope: !2881)
!2981 = !DILocalVariable(name: "Egu", scope: !2824, file: !89, line: 81, type: !85)
!2982 = !DILocation(line: 161, column: 9, scope: !2881)
!2983 = !DILocation(line: 162, column: 11, scope: !2881)
!2984 = !DILocation(line: 163, column: 9, scope: !2881)
!2985 = !DILocation(line: 164, column: 11, scope: !2881)
!2986 = !DILocation(line: 165, column: 9, scope: !2881)
!2987 = !DILocation(line: 166, column: 11, scope: !2881)
!2988 = !DILocation(line: 167, column: 9, scope: !2881)
!2989 = !DILocation(line: 168, column: 11, scope: !2881)
!2990 = !DILocation(line: 169, column: 9, scope: !2881)
!2991 = !DILocation(line: 170, column: 11, scope: !2881)
!2992 = !DILocation(line: 171, column: 19, scope: !2881)
!2993 = !DILocation(line: 171, column: 25, scope: !2881)
!2994 = !DILocation(line: 171, column: 15, scope: !2881)
!2995 = !DILocalVariable(name: "Eka", scope: !2824, file: !89, line: 82, type: !85)
!2996 = !DILocation(line: 172, column: 19, scope: !2881)
!2997 = !DILocation(line: 172, column: 25, scope: !2881)
!2998 = !DILocation(line: 172, column: 15, scope: !2881)
!2999 = !DILocalVariable(name: "Eke", scope: !2824, file: !89, line: 82, type: !85)
!3000 = !DILocation(line: 173, column: 19, scope: !2881)
!3001 = !DILocation(line: 173, column: 25, scope: !2881)
!3002 = !DILocation(line: 173, column: 15, scope: !2881)
!3003 = !DILocalVariable(name: "Eki", scope: !2824, file: !89, line: 82, type: !85)
!3004 = !DILocation(line: 174, column: 19, scope: !2881)
!3005 = !DILocation(line: 174, column: 25, scope: !2881)
!3006 = !DILocation(line: 174, column: 15, scope: !2881)
!3007 = !DILocalVariable(name: "Eko", scope: !2824, file: !89, line: 82, type: !85)
!3008 = !DILocation(line: 175, column: 19, scope: !2881)
!3009 = !DILocation(line: 175, column: 25, scope: !2881)
!3010 = !DILocation(line: 175, column: 15, scope: !2881)
!3011 = !DILocalVariable(name: "Eku", scope: !2824, file: !89, line: 82, type: !85)
!3012 = !DILocation(line: 177, column: 9, scope: !2881)
!3013 = !DILocation(line: 178, column: 11, scope: !2881)
!3014 = !DILocation(line: 179, column: 9, scope: !2881)
!3015 = !DILocation(line: 180, column: 11, scope: !2881)
!3016 = !DILocation(line: 181, column: 9, scope: !2881)
!3017 = !DILocation(line: 182, column: 11, scope: !2881)
!3018 = !DILocation(line: 183, column: 9, scope: !2881)
!3019 = !DILocation(line: 184, column: 11, scope: !2881)
!3020 = !DILocation(line: 185, column: 9, scope: !2881)
!3021 = !DILocation(line: 186, column: 11, scope: !2881)
!3022 = !DILocation(line: 187, column: 19, scope: !2881)
!3023 = !DILocation(line: 187, column: 25, scope: !2881)
!3024 = !DILocation(line: 187, column: 15, scope: !2881)
!3025 = !DILocalVariable(name: "Ema", scope: !2824, file: !89, line: 83, type: !85)
!3026 = !DILocation(line: 188, column: 19, scope: !2881)
!3027 = !DILocation(line: 188, column: 25, scope: !2881)
!3028 = !DILocation(line: 188, column: 15, scope: !2881)
!3029 = !DILocalVariable(name: "Eme", scope: !2824, file: !89, line: 83, type: !85)
!3030 = !DILocation(line: 189, column: 19, scope: !2881)
!3031 = !DILocation(line: 189, column: 25, scope: !2881)
!3032 = !DILocation(line: 189, column: 15, scope: !2881)
!3033 = !DILocalVariable(name: "Emi", scope: !2824, file: !89, line: 83, type: !85)
!3034 = !DILocation(line: 190, column: 19, scope: !2881)
!3035 = !DILocation(line: 190, column: 25, scope: !2881)
!3036 = !DILocation(line: 190, column: 15, scope: !2881)
!3037 = !DILocalVariable(name: "Emo", scope: !2824, file: !89, line: 83, type: !85)
!3038 = !DILocation(line: 191, column: 19, scope: !2881)
!3039 = !DILocation(line: 191, column: 25, scope: !2881)
!3040 = !DILocation(line: 191, column: 15, scope: !2881)
!3041 = !DILocalVariable(name: "Emu", scope: !2824, file: !89, line: 83, type: !85)
!3042 = !DILocation(line: 193, column: 9, scope: !2881)
!3043 = !DILocation(line: 194, column: 11, scope: !2881)
!3044 = !DILocation(line: 195, column: 9, scope: !2881)
!3045 = !DILocation(line: 196, column: 11, scope: !2881)
!3046 = !DILocation(line: 197, column: 9, scope: !2881)
!3047 = !DILocation(line: 198, column: 11, scope: !2881)
!3048 = !DILocation(line: 199, column: 9, scope: !2881)
!3049 = !DILocation(line: 200, column: 11, scope: !2881)
!3050 = !DILocation(line: 201, column: 9, scope: !2881)
!3051 = !DILocation(line: 202, column: 11, scope: !2881)
!3052 = !DILocation(line: 203, column: 19, scope: !2881)
!3053 = !DILocation(line: 203, column: 25, scope: !2881)
!3054 = !DILocation(line: 203, column: 15, scope: !2881)
!3055 = !DILocalVariable(name: "Esa", scope: !2824, file: !89, line: 84, type: !85)
!3056 = !DILocation(line: 204, column: 19, scope: !2881)
!3057 = !DILocation(line: 204, column: 25, scope: !2881)
!3058 = !DILocation(line: 204, column: 15, scope: !2881)
!3059 = !DILocalVariable(name: "Ese", scope: !2824, file: !89, line: 84, type: !85)
!3060 = !DILocation(line: 205, column: 19, scope: !2881)
!3061 = !DILocation(line: 205, column: 25, scope: !2881)
!3062 = !DILocation(line: 205, column: 15, scope: !2881)
!3063 = !DILocalVariable(name: "Esi", scope: !2824, file: !89, line: 84, type: !85)
!3064 = !DILocation(line: 206, column: 19, scope: !2881)
!3065 = !DILocation(line: 206, column: 25, scope: !2881)
!3066 = !DILocation(line: 206, column: 15, scope: !2881)
!3067 = !DILocalVariable(name: "Eso", scope: !2824, file: !89, line: 84, type: !85)
!3068 = !DILocation(line: 207, column: 19, scope: !2881)
!3069 = !DILocation(line: 207, column: 25, scope: !2881)
!3070 = !DILocation(line: 207, column: 15, scope: !2881)
!3071 = !DILocalVariable(name: "Esu", scope: !2824, file: !89, line: 84, type: !85)
!3072 = !DILocation(line: 210, column: 15, scope: !2881)
!3073 = !DILocation(line: 210, column: 21, scope: !2881)
!3074 = !DILocation(line: 210, column: 27, scope: !2881)
!3075 = !DILocation(line: 210, column: 33, scope: !2881)
!3076 = !DILocation(line: 211, column: 15, scope: !2881)
!3077 = !DILocation(line: 211, column: 21, scope: !2881)
!3078 = !DILocation(line: 211, column: 27, scope: !2881)
!3079 = !DILocation(line: 211, column: 33, scope: !2881)
!3080 = !DILocation(line: 212, column: 15, scope: !2881)
!3081 = !DILocation(line: 212, column: 21, scope: !2881)
!3082 = !DILocation(line: 212, column: 27, scope: !2881)
!3083 = !DILocation(line: 212, column: 33, scope: !2881)
!3084 = !DILocation(line: 213, column: 15, scope: !2881)
!3085 = !DILocation(line: 213, column: 21, scope: !2881)
!3086 = !DILocation(line: 213, column: 27, scope: !2881)
!3087 = !DILocation(line: 213, column: 33, scope: !2881)
!3088 = !DILocation(line: 214, column: 15, scope: !2881)
!3089 = !DILocation(line: 214, column: 21, scope: !2881)
!3090 = !DILocation(line: 214, column: 27, scope: !2881)
!3091 = !DILocation(line: 214, column: 33, scope: !2881)
!3092 = !DILocation(line: 217, column: 16, scope: !2881)
!3093 = !DILocation(line: 217, column: 14, scope: !2881)
!3094 = !DILocation(line: 218, column: 16, scope: !2881)
!3095 = !DILocation(line: 218, column: 14, scope: !2881)
!3096 = !DILocation(line: 219, column: 16, scope: !2881)
!3097 = !DILocation(line: 219, column: 14, scope: !2881)
!3098 = !DILocation(line: 220, column: 16, scope: !2881)
!3099 = !DILocation(line: 220, column: 14, scope: !2881)
!3100 = !DILocation(line: 221, column: 16, scope: !2881)
!3101 = !DILocation(line: 221, column: 14, scope: !2881)
!3102 = !DILocation(line: 223, column: 9, scope: !2881)
!3103 = !DILocation(line: 225, column: 9, scope: !2881)
!3104 = !DILocation(line: 226, column: 11, scope: !2881)
!3105 = !DILocation(line: 227, column: 9, scope: !2881)
!3106 = !DILocation(line: 228, column: 11, scope: !2881)
!3107 = !DILocation(line: 229, column: 9, scope: !2881)
!3108 = !DILocation(line: 230, column: 11, scope: !2881)
!3109 = !DILocation(line: 231, column: 9, scope: !2881)
!3110 = !DILocation(line: 232, column: 11, scope: !2881)
!3111 = !DILocation(line: 233, column: 19, scope: !2881)
!3112 = !DILocation(line: 233, column: 25, scope: !2881)
!3113 = !DILocation(line: 234, column: 51, scope: !2881)
!3114 = !DILocation(line: 234, column: 22, scope: !2881)
!3115 = !DILocation(line: 234, column: 9, scope: !2881)
!3116 = !DILocation(line: 235, column: 19, scope: !2881)
!3117 = !DILocation(line: 235, column: 25, scope: !2881)
!3118 = !DILocation(line: 235, column: 15, scope: !2881)
!3119 = !DILocation(line: 236, column: 19, scope: !2881)
!3120 = !DILocation(line: 236, column: 25, scope: !2881)
!3121 = !DILocation(line: 236, column: 15, scope: !2881)
!3122 = !DILocation(line: 237, column: 19, scope: !2881)
!3123 = !DILocation(line: 237, column: 25, scope: !2881)
!3124 = !DILocation(line: 237, column: 15, scope: !2881)
!3125 = !DILocation(line: 238, column: 19, scope: !2881)
!3126 = !DILocation(line: 238, column: 25, scope: !2881)
!3127 = !DILocation(line: 238, column: 15, scope: !2881)
!3128 = !DILocation(line: 240, column: 9, scope: !2881)
!3129 = !DILocation(line: 241, column: 11, scope: !2881)
!3130 = !DILocation(line: 242, column: 9, scope: !2881)
!3131 = !DILocation(line: 243, column: 11, scope: !2881)
!3132 = !DILocation(line: 244, column: 9, scope: !2881)
!3133 = !DILocation(line: 245, column: 11, scope: !2881)
!3134 = !DILocation(line: 246, column: 9, scope: !2881)
!3135 = !DILocation(line: 247, column: 11, scope: !2881)
!3136 = !DILocation(line: 248, column: 9, scope: !2881)
!3137 = !DILocation(line: 249, column: 11, scope: !2881)
!3138 = !DILocation(line: 250, column: 19, scope: !2881)
!3139 = !DILocation(line: 250, column: 25, scope: !2881)
!3140 = !DILocation(line: 250, column: 15, scope: !2881)
!3141 = !DILocation(line: 251, column: 19, scope: !2881)
!3142 = !DILocation(line: 251, column: 25, scope: !2881)
!3143 = !DILocation(line: 251, column: 15, scope: !2881)
!3144 = !DILocation(line: 252, column: 19, scope: !2881)
!3145 = !DILocation(line: 252, column: 25, scope: !2881)
!3146 = !DILocation(line: 252, column: 15, scope: !2881)
!3147 = !DILocation(line: 253, column: 19, scope: !2881)
!3148 = !DILocation(line: 253, column: 25, scope: !2881)
!3149 = !DILocation(line: 253, column: 15, scope: !2881)
!3150 = !DILocation(line: 254, column: 19, scope: !2881)
!3151 = !DILocation(line: 254, column: 25, scope: !2881)
!3152 = !DILocation(line: 254, column: 15, scope: !2881)
!3153 = !DILocation(line: 256, column: 9, scope: !2881)
!3154 = !DILocation(line: 257, column: 11, scope: !2881)
!3155 = !DILocation(line: 258, column: 9, scope: !2881)
!3156 = !DILocation(line: 259, column: 11, scope: !2881)
!3157 = !DILocation(line: 260, column: 9, scope: !2881)
!3158 = !DILocation(line: 261, column: 11, scope: !2881)
!3159 = !DILocation(line: 262, column: 9, scope: !2881)
!3160 = !DILocation(line: 263, column: 11, scope: !2881)
!3161 = !DILocation(line: 264, column: 9, scope: !2881)
!3162 = !DILocation(line: 265, column: 11, scope: !2881)
!3163 = !DILocation(line: 266, column: 19, scope: !2881)
!3164 = !DILocation(line: 266, column: 25, scope: !2881)
!3165 = !DILocation(line: 266, column: 15, scope: !2881)
!3166 = !DILocation(line: 267, column: 19, scope: !2881)
!3167 = !DILocation(line: 267, column: 25, scope: !2881)
!3168 = !DILocation(line: 267, column: 15, scope: !2881)
!3169 = !DILocation(line: 268, column: 19, scope: !2881)
!3170 = !DILocation(line: 268, column: 25, scope: !2881)
!3171 = !DILocation(line: 268, column: 15, scope: !2881)
!3172 = !DILocation(line: 269, column: 19, scope: !2881)
!3173 = !DILocation(line: 269, column: 25, scope: !2881)
!3174 = !DILocation(line: 269, column: 15, scope: !2881)
!3175 = !DILocation(line: 270, column: 19, scope: !2881)
!3176 = !DILocation(line: 270, column: 25, scope: !2881)
!3177 = !DILocation(line: 270, column: 15, scope: !2881)
!3178 = !DILocation(line: 272, column: 9, scope: !2881)
!3179 = !DILocation(line: 273, column: 11, scope: !2881)
!3180 = !DILocation(line: 274, column: 9, scope: !2881)
!3181 = !DILocation(line: 275, column: 11, scope: !2881)
!3182 = !DILocation(line: 276, column: 9, scope: !2881)
!3183 = !DILocation(line: 277, column: 11, scope: !2881)
!3184 = !DILocation(line: 278, column: 9, scope: !2881)
!3185 = !DILocation(line: 279, column: 11, scope: !2881)
!3186 = !DILocation(line: 280, column: 9, scope: !2881)
!3187 = !DILocation(line: 281, column: 11, scope: !2881)
!3188 = !DILocation(line: 282, column: 19, scope: !2881)
!3189 = !DILocation(line: 282, column: 25, scope: !2881)
!3190 = !DILocation(line: 282, column: 15, scope: !2881)
!3191 = !DILocation(line: 283, column: 19, scope: !2881)
!3192 = !DILocation(line: 283, column: 25, scope: !2881)
!3193 = !DILocation(line: 283, column: 15, scope: !2881)
!3194 = !DILocation(line: 284, column: 19, scope: !2881)
!3195 = !DILocation(line: 284, column: 25, scope: !2881)
!3196 = !DILocation(line: 284, column: 15, scope: !2881)
!3197 = !DILocation(line: 285, column: 19, scope: !2881)
!3198 = !DILocation(line: 285, column: 25, scope: !2881)
!3199 = !DILocation(line: 285, column: 15, scope: !2881)
!3200 = !DILocation(line: 286, column: 19, scope: !2881)
!3201 = !DILocation(line: 286, column: 25, scope: !2881)
!3202 = !DILocation(line: 286, column: 15, scope: !2881)
!3203 = !DILocation(line: 288, column: 9, scope: !2881)
!3204 = !DILocation(line: 289, column: 11, scope: !2881)
!3205 = !DILocation(line: 290, column: 9, scope: !2881)
!3206 = !DILocation(line: 291, column: 11, scope: !2881)
!3207 = !DILocation(line: 292, column: 9, scope: !2881)
!3208 = !DILocation(line: 293, column: 11, scope: !2881)
!3209 = !DILocation(line: 294, column: 9, scope: !2881)
!3210 = !DILocation(line: 295, column: 11, scope: !2881)
!3211 = !DILocation(line: 296, column: 9, scope: !2881)
!3212 = !DILocation(line: 297, column: 11, scope: !2881)
!3213 = !DILocation(line: 298, column: 19, scope: !2881)
!3214 = !DILocation(line: 298, column: 25, scope: !2881)
!3215 = !DILocation(line: 298, column: 15, scope: !2881)
!3216 = !DILocation(line: 299, column: 19, scope: !2881)
!3217 = !DILocation(line: 299, column: 25, scope: !2881)
!3218 = !DILocation(line: 299, column: 15, scope: !2881)
!3219 = !DILocation(line: 300, column: 19, scope: !2881)
!3220 = !DILocation(line: 300, column: 25, scope: !2881)
!3221 = !DILocation(line: 300, column: 15, scope: !2881)
!3222 = !DILocation(line: 301, column: 19, scope: !2881)
!3223 = !DILocation(line: 301, column: 25, scope: !2881)
!3224 = !DILocation(line: 301, column: 15, scope: !2881)
!3225 = !DILocation(line: 302, column: 19, scope: !2881)
!3226 = !DILocation(line: 302, column: 25, scope: !2881)
!3227 = !DILocation(line: 302, column: 15, scope: !2881)
!3228 = !DILocation(line: 113, column: 42, scope: !2882)
!3229 = !DILocation(line: 113, column: 25, scope: !2882)
!3230 = distinct !{!3230, !2878, !3231, !152}
!3231 = !DILocation(line: 303, column: 3, scope: !2879)
!3232 = !DILocation(line: 306, column: 12, scope: !2824)
!3233 = !DILocation(line: 307, column: 12, scope: !2824)
!3234 = !DILocation(line: 308, column: 12, scope: !2824)
!3235 = !DILocation(line: 309, column: 12, scope: !2824)
!3236 = !DILocation(line: 310, column: 12, scope: !2824)
!3237 = !DILocation(line: 311, column: 12, scope: !2824)
!3238 = !DILocation(line: 312, column: 12, scope: !2824)
!3239 = !DILocation(line: 313, column: 12, scope: !2824)
!3240 = !DILocation(line: 314, column: 12, scope: !2824)
!3241 = !DILocation(line: 315, column: 12, scope: !2824)
!3242 = !DILocation(line: 316, column: 13, scope: !2824)
!3243 = !DILocation(line: 317, column: 13, scope: !2824)
!3244 = !DILocation(line: 318, column: 13, scope: !2824)
!3245 = !DILocation(line: 319, column: 13, scope: !2824)
!3246 = !DILocation(line: 320, column: 13, scope: !2824)
!3247 = !DILocation(line: 321, column: 13, scope: !2824)
!3248 = !DILocation(line: 322, column: 13, scope: !2824)
!3249 = !DILocation(line: 323, column: 13, scope: !2824)
!3250 = !DILocation(line: 324, column: 13, scope: !2824)
!3251 = !DILocation(line: 325, column: 13, scope: !2824)
!3252 = !DILocation(line: 326, column: 13, scope: !2824)
!3253 = !DILocation(line: 327, column: 13, scope: !2824)
!3254 = !DILocation(line: 328, column: 13, scope: !2824)
!3255 = !DILocation(line: 329, column: 13, scope: !2824)
!3256 = !DILocation(line: 330, column: 13, scope: !2824)
!3257 = !DILocation(line: 331, column: 1, scope: !2824)
!3258 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_finalize", scope: !89, file: !89, line: 526, type: !393, scopeLine: 526, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3259 = !DILocalVariable(name: "state", arg: 1, scope: !3258, file: !89, line: 526, type: !395)
!3260 = !DILocation(line: 0, scope: !3258)
!3261 = !DILocation(line: 527, column: 41, scope: !3258)
!3262 = !DILocation(line: 527, column: 27, scope: !3258)
!3263 = !DILocation(line: 0, scope: !439, inlinedAt: !3264)
!3264 = distinct !DILocation(line: 527, column: 3, scope: !3258)
!3265 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !3264)
!3266 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !3264)
!3267 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !3264)
!3268 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !3264)
!3269 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !3264)
!3270 = !DILocation(line: 391, column: 3, scope: !439, inlinedAt: !3264)
!3271 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !3264)
!3272 = !DILocation(line: 529, column: 29, scope: !3258)
!3273 = !DILocation(line: 530, column: 1, scope: !3258)
!3274 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_squeeze", scope: !89, file: !89, line: 543, type: !456, scopeLine: 543, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3275 = !DILocalVariable(name: "out", arg: 1, scope: !3274, file: !89, line: 543, type: !47)
!3276 = !DILocation(line: 0, scope: !3274)
!3277 = !DILocalVariable(name: "outlen", arg: 2, scope: !3274, file: !89, line: 543, type: !53)
!3278 = !DILocalVariable(name: "state", arg: 3, scope: !3274, file: !89, line: 543, type: !395)
!3279 = !DILocation(line: 546, column: 36, scope: !3274)
!3280 = !DILocation(line: 546, column: 22, scope: !3274)
!3281 = !DILocation(line: 545, column: 7, scope: !3274)
!3282 = !DILocalVariable(name: "pos", scope: !3274, file: !89, line: 544, type: !55)
!3283 = !DILocation(line: 547, column: 31, scope: !3274)
!3284 = !DILocation(line: 547, column: 29, scope: !3274)
!3285 = !DILocation(line: 548, column: 1, scope: !3274)
!3286 = distinct !DISubprogram(name: "keccak_squeeze", scope: !89, file: !89, line: 410, type: !3287, scopeLine: 411, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3287 = !DISubroutineType(types: !3288)
!3288 = !{!55, !47, !53, !402, !55, !55}
!3289 = !DILocalVariable(name: "out", arg: 1, scope: !3286, file: !89, line: 410, type: !47)
!3290 = !DILocation(line: 0, scope: !3286)
!3291 = !DILocalVariable(name: "outlen", arg: 2, scope: !3286, file: !89, line: 410, type: !53)
!3292 = !DILocalVariable(name: "s", arg: 3, scope: !3286, file: !89, line: 410, type: !402)
!3293 = !DILocalVariable(name: "pos", arg: 4, scope: !3286, file: !89, line: 411, type: !55)
!3294 = !DILocalVariable(name: "r", arg: 5, scope: !3286, file: !89, line: 411, type: !55)
!3295 = !DILocation(line: 414, column: 3, scope: !3286)
!3296 = !DILocation(line: 415, column: 13, scope: !3297)
!3297 = distinct !DILexicalBlock(scope: !3298, file: !89, line: 415, column: 9)
!3298 = distinct !DILexicalBlock(scope: !3286, file: !89, line: 414, column: 18)
!3299 = !DILocation(line: 416, column: 7, scope: !3300)
!3300 = distinct !DILexicalBlock(scope: !3297, file: !89, line: 415, column: 19)
!3301 = !DILocation(line: 418, column: 5, scope: !3300)
!3302 = !DILocalVariable(name: "i", scope: !3286, file: !89, line: 412, type: !55)
!3303 = !DILocation(line: 419, column: 10, scope: !3304)
!3304 = distinct !DILexicalBlock(scope: !3298, file: !89, line: 419, column: 5)
!3305 = !DILocation(line: 419, column: 25, scope: !3306)
!3306 = distinct !DILexicalBlock(scope: !3304, file: !89, line: 419, column: 5)
!3307 = !DILocation(line: 420, column: 20, scope: !3306)
!3308 = !DILocation(line: 420, column: 16, scope: !3306)
!3309 = !DILocation(line: 420, column: 30, scope: !3306)
!3310 = !DILocation(line: 420, column: 25, scope: !3306)
!3311 = !DILocation(line: 420, column: 11, scope: !3306)
!3312 = !DILocation(line: 420, column: 14, scope: !3306)
!3313 = !DILocation(line: 419, column: 47, scope: !3306)
!3314 = distinct !{!3314, !3315, !3316, !152}
!3315 = !DILocation(line: 419, column: 5, scope: !3304)
!3316 = !DILocation(line: 420, column: 38, scope: !3304)
!3317 = !DILocation(line: 419, scope: !3304)
!3318 = !DILocation(line: 421, column: 12, scope: !3298)
!3319 = distinct !{!3319, !3295, !3320, !152}
!3320 = !DILocation(line: 423, column: 3, scope: !3286)
!3321 = !DILocation(line: 425, column: 3, scope: !3286)
!3322 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128_absorb_once", scope: !89, file: !89, line: 561, type: !414, scopeLine: 562, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3323 = !DILocalVariable(name: "state", arg: 1, scope: !3322, file: !89, line: 561, type: !395)
!3324 = !DILocation(line: 0, scope: !3322)
!3325 = !DILocalVariable(name: "in", arg: 2, scope: !3322, file: !89, line: 561, type: !314)
!3326 = !DILocalVariable(name: "inlen", arg: 3, scope: !3322, file: !89, line: 562, type: !53)
!3327 = !DILocation(line: 563, column: 3, scope: !3322)
!3328 = !DILocation(line: 564, column: 3, scope: !3322)
!3329 = !DILocation(line: 564, column: 29, scope: !3322)
!3330 = !DILocation(line: 565, column: 1, scope: !3322)
!3331 = distinct !DISubprogram(name: "keccak_absorb_once", scope: !89, file: !89, line: 441, type: !3332, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3332 = !DISubroutineType(types: !3333)
!3333 = !{null, !402, !55, !314, !53, !48}
!3334 = !DILocalVariable(name: "s", arg: 1, scope: !3331, file: !89, line: 441, type: !402)
!3335 = !DILocation(line: 0, scope: !3331)
!3336 = !DILocalVariable(name: "r", arg: 2, scope: !3331, file: !89, line: 441, type: !55)
!3337 = !DILocalVariable(name: "in", arg: 3, scope: !3331, file: !89, line: 442, type: !314)
!3338 = !DILocalVariable(name: "inlen", arg: 4, scope: !3331, file: !89, line: 442, type: !53)
!3339 = !DILocalVariable(name: "p", arg: 5, scope: !3331, file: !89, line: 442, type: !48)
!3340 = !DILocalVariable(name: "i", scope: !3331, file: !89, line: 443, type: !55)
!3341 = !DILocation(line: 446, column: 10, scope: !3342)
!3342 = distinct !DILexicalBlock(scope: !3343, file: !89, line: 445, column: 3)
!3343 = distinct !DILexicalBlock(scope: !3331, file: !89, line: 445, column: 3)
!3344 = !DILocation(line: 446, column: 5, scope: !3342)
!3345 = !DILocation(line: 448, column: 16, scope: !3331)
!3346 = !DILocation(line: 448, column: 3, scope: !3331)
!3347 = !DILocation(line: 449, column: 5, scope: !3348)
!3348 = distinct !DILexicalBlock(scope: !3349, file: !89, line: 449, column: 5)
!3349 = distinct !DILexicalBlock(scope: !3331, file: !89, line: 448, column: 22)
!3350 = !DILocation(line: 456, column: 17, scope: !3351)
!3351 = distinct !DILexicalBlock(scope: !3352, file: !89, line: 456, column: 3)
!3352 = distinct !DILexicalBlock(scope: !3331, file: !89, line: 456, column: 3)
!3353 = !DILocation(line: 456, column: 3, scope: !3352)
!3354 = !DILocation(line: 450, column: 29, scope: !3355)
!3355 = distinct !DILexicalBlock(scope: !3348, file: !89, line: 449, column: 5)
!3356 = !DILocation(line: 450, column: 25, scope: !3355)
!3357 = !DILocalVariable(name: "x", arg: 1, scope: !3358, file: !89, line: 22, type: !314)
!3358 = distinct !DISubprogram(name: "load64", scope: !89, file: !89, line: 22, type: !3359, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3359 = !DISubroutineType(types: !3360)
!3360 = !{!85, !314}
!3361 = !DILocation(line: 0, scope: !3358, inlinedAt: !3362)
!3362 = distinct !DILocation(line: 450, column: 15, scope: !3355)
!3363 = !DILocalVariable(name: "r", scope: !3358, file: !89, line: 24, type: !85)
!3364 = !DILocalVariable(name: "i", scope: !3358, file: !89, line: 23, type: !55)
!3365 = !DILocation(line: 27, column: 20, scope: !3366, inlinedAt: !3362)
!3366 = distinct !DILexicalBlock(scope: !3367, file: !89, line: 26, column: 3)
!3367 = distinct !DILexicalBlock(scope: !3358, file: !89, line: 26, column: 3)
!3368 = !DILocation(line: 27, column: 10, scope: !3366, inlinedAt: !3362)
!3369 = !DILocation(line: 27, column: 25, scope: !3366, inlinedAt: !3362)
!3370 = !DILocation(line: 27, column: 7, scope: !3366, inlinedAt: !3362)
!3371 = !DILocation(line: 450, column: 7, scope: !3355)
!3372 = !DILocation(line: 450, column: 12, scope: !3355)
!3373 = !DILocation(line: 449, column: 29, scope: !3355)
!3374 = !DILocation(line: 449, column: 19, scope: !3355)
!3375 = distinct !{!3375, !3347, !3376, !152}
!3376 = !DILocation(line: 450, column: 32, scope: !3348)
!3377 = !DILocation(line: 451, column: 8, scope: !3349)
!3378 = !DILocation(line: 452, column: 11, scope: !3349)
!3379 = !DILocation(line: 453, column: 5, scope: !3349)
!3380 = distinct !{!3380, !3346, !3381, !152}
!3381 = !DILocation(line: 454, column: 3, scope: !3331)
!3382 = !DILocation(line: 457, column: 27, scope: !3351)
!3383 = !DILocation(line: 457, column: 17, scope: !3351)
!3384 = !DILocation(line: 457, column: 38, scope: !3351)
!3385 = !DILocation(line: 457, column: 33, scope: !3351)
!3386 = !DILocation(line: 457, column: 9, scope: !3351)
!3387 = !DILocation(line: 457, column: 5, scope: !3351)
!3388 = !DILocation(line: 457, column: 14, scope: !3351)
!3389 = !DILocation(line: 456, column: 27, scope: !3351)
!3390 = distinct !{!3390, !3353, !3391, !152}
!3391 = !DILocation(line: 457, column: 46, scope: !3352)
!3392 = !DILocation(line: 459, column: 15, scope: !3331)
!3393 = !DILocation(line: 459, column: 32, scope: !3331)
!3394 = !DILocation(line: 459, column: 27, scope: !3331)
!3395 = !DILocation(line: 459, column: 7, scope: !3331)
!3396 = !DILocation(line: 459, column: 3, scope: !3331)
!3397 = !DILocation(line: 459, column: 12, scope: !3331)
!3398 = !DILocation(line: 460, column: 8, scope: !3331)
!3399 = !DILocation(line: 460, column: 13, scope: !3331)
!3400 = !DILocation(line: 460, column: 3, scope: !3331)
!3401 = !DILocation(line: 460, column: 18, scope: !3331)
!3402 = !DILocation(line: 461, column: 1, scope: !3331)
!3403 = !DILocation(line: 0, scope: !1779)
!3404 = !DILocation(line: 581, column: 3, scope: !1779)
!3405 = !DILocation(line: 582, column: 1, scope: !1779)
!3406 = distinct !DISubprogram(name: "keccak_squeezeblocks", scope: !89, file: !89, line: 477, type: !3407, scopeLine: 478, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3407 = !DISubroutineType(types: !3408)
!3408 = !{null, !47, !53, !402, !55}
!3409 = !DILocalVariable(name: "out", arg: 1, scope: !3406, file: !89, line: 477, type: !47)
!3410 = !DILocation(line: 0, scope: !3406)
!3411 = !DILocalVariable(name: "nblocks", arg: 2, scope: !3406, file: !89, line: 477, type: !53)
!3412 = !DILocalVariable(name: "s", arg: 3, scope: !3406, file: !89, line: 477, type: !402)
!3413 = !DILocalVariable(name: "r", arg: 4, scope: !3406, file: !89, line: 478, type: !55)
!3414 = !DILocation(line: 481, column: 3, scope: !3406)
!3415 = !DILocation(line: 482, column: 5, scope: !3416)
!3416 = distinct !DILexicalBlock(scope: !3406, file: !89, line: 481, column: 19)
!3417 = !DILocalVariable(name: "i", scope: !3406, file: !89, line: 479, type: !55)
!3418 = !DILocation(line: 483, column: 5, scope: !3419)
!3419 = distinct !DILexicalBlock(scope: !3416, file: !89, line: 483, column: 5)
!3420 = !DILocation(line: 484, column: 23, scope: !3421)
!3421 = distinct !DILexicalBlock(scope: !3419, file: !89, line: 483, column: 5)
!3422 = !DILocation(line: 484, column: 19, scope: !3421)
!3423 = !DILocation(line: 484, column: 28, scope: !3421)
!3424 = !DILocation(line: 484, column: 7, scope: !3421)
!3425 = !DILocation(line: 483, column: 29, scope: !3421)
!3426 = !DILocation(line: 483, column: 19, scope: !3421)
!3427 = distinct !{!3427, !3418, !3428, !152}
!3428 = !DILocation(line: 484, column: 32, scope: !3419)
!3429 = !DILocation(line: 485, column: 9, scope: !3416)
!3430 = !DILocation(line: 486, column: 13, scope: !3416)
!3431 = distinct !{!3431, !3414, !3432, !152}
!3432 = !DILocation(line: 487, column: 3, scope: !3406)
!3433 = !DILocation(line: 488, column: 1, scope: !3406)
!3434 = distinct !DISubprogram(name: "store64", scope: !89, file: !89, line: 41, type: !3435, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3435 = !DISubroutineType(types: !3436)
!3436 = !{null, !47, !85}
!3437 = !DILocalVariable(name: "x", arg: 1, scope: !3434, file: !89, line: 41, type: !47)
!3438 = !DILocation(line: 0, scope: !3434)
!3439 = !DILocalVariable(name: "u", arg: 2, scope: !3434, file: !89, line: 41, type: !85)
!3440 = !DILocalVariable(name: "i", scope: !3434, file: !89, line: 42, type: !55)
!3441 = !DILocation(line: 45, column: 12, scope: !3442)
!3442 = distinct !DILexicalBlock(scope: !3443, file: !89, line: 44, column: 3)
!3443 = distinct !DILexicalBlock(scope: !3434, file: !89, line: 44, column: 3)
!3444 = !DILocation(line: 45, column: 10, scope: !3442)
!3445 = !DILocation(line: 45, column: 14, scope: !3442)
!3446 = !DILocation(line: 45, column: 5, scope: !3442)
!3447 = !DILocation(line: 46, column: 1, scope: !3434)
!3448 = !DILocation(line: 0, scope: !392)
!3449 = !DILocation(line: 592, column: 3, scope: !392)
!3450 = !DILocation(line: 593, column: 3, scope: !392)
!3451 = !DILocation(line: 593, column: 29, scope: !392)
!3452 = !DILocation(line: 594, column: 1, scope: !392)
!3453 = !DILocation(line: 0, scope: !413)
!3454 = !DILocation(line: 608, column: 43, scope: !413)
!3455 = !DILocation(line: 608, column: 29, scope: !413)
!3456 = !DILocation(line: 608, column: 7, scope: !413)
!3457 = !DILocation(line: 610, column: 31, scope: !413)
!3458 = !DILocation(line: 610, column: 29, scope: !413)
!3459 = !DILocation(line: 611, column: 1, scope: !413)
!3460 = !DILocation(line: 0, scope: !435)
!3461 = !DILocation(line: 621, column: 41, scope: !435)
!3462 = !DILocation(line: 621, column: 27, scope: !435)
!3463 = !DILocation(line: 0, scope: !439, inlinedAt: !3464)
!3464 = distinct !DILocation(line: 621, column: 3, scope: !435)
!3465 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !3464)
!3466 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !3464)
!3467 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !3464)
!3468 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !3464)
!3469 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !3464)
!3470 = !DILocation(line: 391, column: 3, scope: !439, inlinedAt: !3464)
!3471 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !3464)
!3472 = !DILocation(line: 623, column: 29, scope: !435)
!3473 = !DILocation(line: 624, column: 1, scope: !435)
!3474 = !DILocation(line: 0, scope: !455)
!3475 = !DILocation(line: 640, column: 36, scope: !455)
!3476 = !DILocation(line: 640, column: 22, scope: !455)
!3477 = !DILocation(line: 639, column: 7, scope: !455)
!3478 = !DILocation(line: 641, column: 31, scope: !455)
!3479 = !DILocation(line: 641, column: 29, scope: !455)
!3480 = !DILocation(line: 642, column: 1, scope: !455)
!3481 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256_absorb_once", scope: !89, file: !89, line: 655, type: !414, scopeLine: 656, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3482 = !DILocalVariable(name: "state", arg: 1, scope: !3481, file: !89, line: 655, type: !395)
!3483 = !DILocation(line: 0, scope: !3481)
!3484 = !DILocalVariable(name: "in", arg: 2, scope: !3481, file: !89, line: 655, type: !314)
!3485 = !DILocalVariable(name: "inlen", arg: 3, scope: !3481, file: !89, line: 656, type: !53)
!3486 = !DILocation(line: 657, column: 3, scope: !3481)
!3487 = !DILocation(line: 658, column: 3, scope: !3481)
!3488 = !DILocation(line: 658, column: 29, scope: !3481)
!3489 = !DILocation(line: 659, column: 1, scope: !3481)
!3490 = !DILocation(line: 0, scope: !1864)
!3491 = !DILocation(line: 675, column: 3, scope: !1864)
!3492 = !DILocation(line: 676, column: 1, scope: !1864)
!3493 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake128", scope: !89, file: !89, line: 688, type: !3494, scopeLine: 688, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3494 = !DISubroutineType(types: !3495)
!3495 = !{null, !47, !53, !314, !53}
!3496 = !DILocalVariable(name: "out", arg: 1, scope: !3493, file: !89, line: 688, type: !47)
!3497 = !DILocation(line: 0, scope: !3493)
!3498 = !DILocalVariable(name: "outlen", arg: 2, scope: !3493, file: !89, line: 688, type: !53)
!3499 = !DILocalVariable(name: "in", arg: 3, scope: !3493, file: !89, line: 688, type: !314)
!3500 = !DILocalVariable(name: "inlen", arg: 4, scope: !3493, file: !89, line: 688, type: !53)
!3501 = !DILocalVariable(name: "state", scope: !3493, file: !89, line: 690, type: !375)
!3502 = !DILocation(line: 690, column: 16, scope: !3493)
!3503 = !DILocation(line: 0, scope: !3322, inlinedAt: !3504)
!3504 = distinct !DILocation(line: 692, column: 3, scope: !3493)
!3505 = !DILocation(line: 563, column: 3, scope: !3322, inlinedAt: !3504)
!3506 = !DILocation(line: 564, column: 3, scope: !3322, inlinedAt: !3504)
!3507 = !DILocation(line: 564, column: 29, scope: !3322, inlinedAt: !3504)
!3508 = !DILocation(line: 693, column: 20, scope: !3493)
!3509 = !DILocalVariable(name: "nblocks", scope: !3493, file: !89, line: 689, type: !53)
!3510 = !DILocation(line: 0, scope: !1779, inlinedAt: !3511)
!3511 = distinct !DILocation(line: 694, column: 3, scope: !3493)
!3512 = !DILocation(line: 581, column: 3, scope: !1779, inlinedAt: !3511)
!3513 = !DILocation(line: 695, column: 21, scope: !3493)
!3514 = !DILocation(line: 695, column: 10, scope: !3493)
!3515 = !DILocation(line: 696, column: 7, scope: !3493)
!3516 = !DILocation(line: 0, scope: !3274, inlinedAt: !3517)
!3517 = distinct !DILocation(line: 697, column: 3, scope: !3493)
!3518 = !DILocation(line: 546, column: 36, scope: !3274, inlinedAt: !3517)
!3519 = !DILocation(line: 546, column: 22, scope: !3274, inlinedAt: !3517)
!3520 = !DILocation(line: 545, column: 7, scope: !3274, inlinedAt: !3517)
!3521 = !DILocation(line: 698, column: 1, scope: !3493)
!3522 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_shake256", scope: !89, file: !89, line: 710, type: !3494, scopeLine: 710, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3523 = !DILocalVariable(name: "out", arg: 1, scope: !3522, file: !89, line: 710, type: !47)
!3524 = !DILocation(line: 0, scope: !3522)
!3525 = !DILocalVariable(name: "outlen", arg: 2, scope: !3522, file: !89, line: 710, type: !53)
!3526 = !DILocalVariable(name: "in", arg: 3, scope: !3522, file: !89, line: 710, type: !314)
!3527 = !DILocalVariable(name: "inlen", arg: 4, scope: !3522, file: !89, line: 710, type: !53)
!3528 = !DILocalVariable(name: "state", scope: !3522, file: !89, line: 712, type: !375)
!3529 = !DILocation(line: 712, column: 16, scope: !3522)
!3530 = !DILocation(line: 0, scope: !3481, inlinedAt: !3531)
!3531 = distinct !DILocation(line: 714, column: 3, scope: !3522)
!3532 = !DILocation(line: 657, column: 3, scope: !3481, inlinedAt: !3531)
!3533 = !DILocation(line: 658, column: 3, scope: !3481, inlinedAt: !3531)
!3534 = !DILocation(line: 658, column: 29, scope: !3481, inlinedAt: !3531)
!3535 = !DILocation(line: 715, column: 20, scope: !3522)
!3536 = !DILocalVariable(name: "nblocks", scope: !3522, file: !89, line: 711, type: !53)
!3537 = !DILocation(line: 0, scope: !1864, inlinedAt: !3538)
!3538 = distinct !DILocation(line: 716, column: 3, scope: !3522)
!3539 = !DILocation(line: 675, column: 3, scope: !1864, inlinedAt: !3538)
!3540 = !DILocation(line: 717, column: 21, scope: !3522)
!3541 = !DILocation(line: 717, column: 10, scope: !3522)
!3542 = !DILocation(line: 718, column: 7, scope: !3522)
!3543 = !DILocation(line: 0, scope: !455, inlinedAt: !3544)
!3544 = distinct !DILocation(line: 719, column: 3, scope: !3522)
!3545 = !DILocation(line: 640, column: 36, scope: !455, inlinedAt: !3544)
!3546 = !DILocation(line: 640, column: 22, scope: !455, inlinedAt: !3544)
!3547 = !DILocation(line: 639, column: 7, scope: !455, inlinedAt: !3544)
!3548 = !DILocation(line: 720, column: 1, scope: !3522)
!3549 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_sha3_256", scope: !89, file: !89, line: 731, type: !3550, scopeLine: 731, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3550 = !DISubroutineType(types: !3551)
!3551 = !{null, !47, !314, !53}
!3552 = !DILocalVariable(name: "h", arg: 1, scope: !3549, file: !89, line: 731, type: !47)
!3553 = !DILocation(line: 0, scope: !3549)
!3554 = !DILocalVariable(name: "in", arg: 2, scope: !3549, file: !89, line: 731, type: !314)
!3555 = !DILocalVariable(name: "inlen", arg: 3, scope: !3549, file: !89, line: 731, type: !53)
!3556 = !DILocalVariable(name: "s", scope: !3549, file: !89, line: 733, type: !3557)
!3557 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 1600, elements: !3558)
!3558 = !{!3559}
!3559 = !DISubrange(count: 25)
!3560 = !DILocation(line: 733, column: 12, scope: !3549)
!3561 = !DILocation(line: 735, column: 3, scope: !3549)
!3562 = !DILocation(line: 736, column: 3, scope: !3549)
!3563 = !DILocalVariable(name: "i", scope: !3549, file: !89, line: 732, type: !55)
!3564 = !DILocation(line: 738, column: 24, scope: !3565)
!3565 = distinct !DILexicalBlock(scope: !3566, file: !89, line: 737, column: 3)
!3566 = distinct !DILexicalBlock(scope: !3549, file: !89, line: 737, column: 3)
!3567 = !DILocation(line: 738, column: 5, scope: !3565)
!3568 = !DILocation(line: 738, column: 15, scope: !3565)
!3569 = !DILocation(line: 739, column: 1, scope: !3549)
!3570 = distinct !DISubprogram(name: "pqcrystals_dilithium_fips202_ref_sha3_512", scope: !89, file: !89, line: 750, type: !3550, scopeLine: 750, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !64)
!3571 = !DILocalVariable(name: "h", arg: 1, scope: !3570, file: !89, line: 750, type: !47)
!3572 = !DILocation(line: 0, scope: !3570)
!3573 = !DILocalVariable(name: "in", arg: 2, scope: !3570, file: !89, line: 750, type: !314)
!3574 = !DILocalVariable(name: "inlen", arg: 3, scope: !3570, file: !89, line: 750, type: !53)
!3575 = !DILocalVariable(name: "s", scope: !3570, file: !89, line: 752, type: !3557)
!3576 = !DILocation(line: 752, column: 12, scope: !3570)
!3577 = !DILocation(line: 754, column: 3, scope: !3570)
!3578 = !DILocation(line: 755, column: 3, scope: !3570)
!3579 = !DILocalVariable(name: "i", scope: !3570, file: !89, line: 751, type: !55)
!3580 = !DILocation(line: 757, column: 24, scope: !3581)
!3581 = distinct !DILexicalBlock(scope: !3582, file: !89, line: 756, column: 3)
!3582 = distinct !DILexicalBlock(scope: !3570, file: !89, line: 756, column: 3)
!3583 = !DILocation(line: 757, column: 5, scope: !3581)
!3584 = !DILocation(line: 757, column: 15, scope: !3581)
!3585 = !DILocation(line: 758, column: 1, scope: !3570)
!3586 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_dilithium_shake128_stream_init", scope: !3587, file: !3587, line: 6, type: !3588, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !107, retainedNodes: !64)
!3587 = !DIFile(filename: "../../../ref/symmetric-shake.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!3588 = !DISubroutineType(types: !3589)
!3589 = !{null, !395, !314, !351}
!3590 = !DILocalVariable(name: "state", arg: 1, scope: !3586, file: !3587, line: 6, type: !395)
!3591 = !DILocation(line: 0, scope: !3586)
!3592 = !DILocalVariable(name: "seed", arg: 2, scope: !3586, file: !3587, line: 6, type: !314)
!3593 = !DILocalVariable(name: "nonce", arg: 3, scope: !3586, file: !3587, line: 6, type: !351)
!3594 = !DILocalVariable(name: "t", scope: !3586, file: !3587, line: 8, type: !3595)
!3595 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 16, elements: !3596)
!3596 = !{!3597}
!3597 = !DISubrange(count: 2)
!3598 = !DILocation(line: 8, column: 11, scope: !3586)
!3599 = !DILocation(line: 9, column: 10, scope: !3586)
!3600 = !DILocation(line: 9, column: 8, scope: !3586)
!3601 = !DILocation(line: 10, column: 16, scope: !3586)
!3602 = !DILocation(line: 10, column: 10, scope: !3586)
!3603 = !DILocation(line: 10, column: 3, scope: !3586)
!3604 = !DILocation(line: 10, column: 8, scope: !3586)
!3605 = !DILocation(line: 0, scope: !2750, inlinedAt: !3606)
!3606 = distinct !DILocation(line: 12, column: 3, scope: !3586)
!3607 = !DILocation(line: 498, column: 3, scope: !2750, inlinedAt: !3606)
!3608 = !DILocation(line: 499, column: 3, scope: !2750, inlinedAt: !3606)
!3609 = !DILocation(line: 499, column: 29, scope: !2750, inlinedAt: !3606)
!3610 = !DILocation(line: 0, scope: !2761, inlinedAt: !3611)
!3611 = distinct !DILocation(line: 13, column: 3, scope: !3586)
!3612 = !DILocation(line: 514, column: 7, scope: !2761, inlinedAt: !3611)
!3613 = !DILocation(line: 516, column: 31, scope: !2761, inlinedAt: !3611)
!3614 = !DILocation(line: 516, column: 29, scope: !2761, inlinedAt: !3611)
!3615 = !DILocation(line: 0, scope: !2761, inlinedAt: !3616)
!3616 = distinct !DILocation(line: 14, column: 3, scope: !3586)
!3617 = !DILocation(line: 514, column: 7, scope: !2761, inlinedAt: !3616)
!3618 = !DILocation(line: 516, column: 31, scope: !2761, inlinedAt: !3616)
!3619 = !DILocation(line: 516, column: 29, scope: !2761, inlinedAt: !3616)
!3620 = !DILocation(line: 0, scope: !3258, inlinedAt: !3621)
!3621 = distinct !DILocation(line: 15, column: 3, scope: !3586)
!3622 = !DILocation(line: 0, scope: !439, inlinedAt: !3623)
!3623 = distinct !DILocation(line: 527, column: 3, scope: !3258, inlinedAt: !3621)
!3624 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !3623)
!3625 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !3623)
!3626 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !3623)
!3627 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !3623)
!3628 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !3623)
!3629 = !DILocation(line: 391, column: 3, scope: !439, inlinedAt: !3623)
!3630 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !3623)
!3631 = !DILocation(line: 529, column: 29, scope: !3258, inlinedAt: !3621)
!3632 = !DILocation(line: 16, column: 1, scope: !3586)
!3633 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_dilithium_shake256_stream_init", scope: !3587, file: !3587, line: 18, type: !3588, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !107, retainedNodes: !64)
!3634 = !DILocalVariable(name: "state", arg: 1, scope: !3633, file: !3587, line: 18, type: !395)
!3635 = !DILocation(line: 0, scope: !3633)
!3636 = !DILocalVariable(name: "seed", arg: 2, scope: !3633, file: !3587, line: 18, type: !314)
!3637 = !DILocalVariable(name: "nonce", arg: 3, scope: !3633, file: !3587, line: 18, type: !351)
!3638 = !DILocalVariable(name: "t", scope: !3633, file: !3587, line: 20, type: !3595)
!3639 = !DILocation(line: 20, column: 11, scope: !3633)
!3640 = !DILocation(line: 21, column: 10, scope: !3633)
!3641 = !DILocation(line: 21, column: 8, scope: !3633)
!3642 = !DILocation(line: 22, column: 16, scope: !3633)
!3643 = !DILocation(line: 22, column: 10, scope: !3633)
!3644 = !DILocation(line: 22, column: 3, scope: !3633)
!3645 = !DILocation(line: 22, column: 8, scope: !3633)
!3646 = !DILocation(line: 0, scope: !392, inlinedAt: !3647)
!3647 = distinct !DILocation(line: 24, column: 3, scope: !3633)
!3648 = !DILocation(line: 592, column: 3, scope: !392, inlinedAt: !3647)
!3649 = !DILocation(line: 593, column: 3, scope: !392, inlinedAt: !3647)
!3650 = !DILocation(line: 593, column: 29, scope: !392, inlinedAt: !3647)
!3651 = !DILocation(line: 0, scope: !413, inlinedAt: !3652)
!3652 = distinct !DILocation(line: 25, column: 3, scope: !3633)
!3653 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !3652)
!3654 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !3652)
!3655 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !3652)
!3656 = !DILocation(line: 0, scope: !413, inlinedAt: !3657)
!3657 = distinct !DILocation(line: 26, column: 3, scope: !3633)
!3658 = !DILocation(line: 608, column: 7, scope: !413, inlinedAt: !3657)
!3659 = !DILocation(line: 610, column: 31, scope: !413, inlinedAt: !3657)
!3660 = !DILocation(line: 610, column: 29, scope: !413, inlinedAt: !3657)
!3661 = !DILocation(line: 0, scope: !435, inlinedAt: !3662)
!3662 = distinct !DILocation(line: 27, column: 3, scope: !3633)
!3663 = !DILocation(line: 0, scope: !439, inlinedAt: !3664)
!3664 = distinct !DILocation(line: 621, column: 3, scope: !435, inlinedAt: !3662)
!3665 = !DILocation(line: 390, column: 34, scope: !439, inlinedAt: !3664)
!3666 = !DILocation(line: 390, column: 29, scope: !439, inlinedAt: !3664)
!3667 = !DILocation(line: 390, column: 9, scope: !439, inlinedAt: !3664)
!3668 = !DILocation(line: 390, column: 3, scope: !439, inlinedAt: !3664)
!3669 = !DILocation(line: 390, column: 14, scope: !439, inlinedAt: !3664)
!3670 = !DILocation(line: 391, column: 3, scope: !439, inlinedAt: !3664)
!3671 = !DILocation(line: 391, column: 16, scope: !439, inlinedAt: !3664)
!3672 = !DILocation(line: 623, column: 29, scope: !435, inlinedAt: !3662)
!3673 = !DILocation(line: 28, column: 1, scope: !3633)
!3674 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_pack_pk", scope: !3675, file: !3675, line: 15, type: !3676, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3675 = !DIFile(filename: "../../../ref/packing.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!3676 = !DISubroutineType(types: !3677)
!3677 = !{null, !47, !314, !1249}
!3678 = !DILocalVariable(name: "pk", arg: 1, scope: !3674, file: !3675, line: 15, type: !47)
!3679 = !DILocation(line: 0, scope: !3674)
!3680 = !DILocalVariable(name: "rho", arg: 2, scope: !3674, file: !3675, line: 15, type: !314)
!3681 = !DILocalVariable(name: "t1", arg: 3, scope: !3674, file: !3675, line: 16, type: !1249)
!3682 = !DILocalVariable(name: "i", scope: !3674, file: !3675, line: 17, type: !55)
!3683 = !DILocation(line: 20, column: 13, scope: !3684)
!3684 = distinct !DILexicalBlock(scope: !3685, file: !3675, line: 19, column: 3)
!3685 = distinct !DILexicalBlock(scope: !3674, file: !3675, line: 19, column: 3)
!3686 = !DILocation(line: 20, column: 11, scope: !3684)
!3687 = !DILocation(line: 20, column: 5, scope: !3684)
!3688 = !DILocation(line: 21, column: 6, scope: !3674)
!3689 = !DILocation(line: 24, column: 5, scope: !3690)
!3690 = distinct !DILexicalBlock(scope: !3691, file: !3675, line: 23, column: 3)
!3691 = distinct !DILexicalBlock(scope: !3674, file: !3675, line: 23, column: 3)
!3692 = !DILocation(line: 24, column: 20, scope: !3690)
!3693 = !DILocation(line: 24, column: 47, scope: !3690)
!3694 = !DILocation(line: 25, column: 1, scope: !3674)
!3695 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_unpack_pk", scope: !3675, file: !3675, line: 36, type: !3696, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3696 = !DISubroutineType(types: !3697)
!3697 = !{null, !47, !904, !314}
!3698 = !DILocalVariable(name: "rho", arg: 1, scope: !3695, file: !3675, line: 36, type: !47)
!3699 = !DILocation(line: 0, scope: !3695)
!3700 = !DILocalVariable(name: "t1", arg: 2, scope: !3695, file: !3675, line: 36, type: !904)
!3701 = !DILocalVariable(name: "pk", arg: 3, scope: !3695, file: !3675, line: 37, type: !314)
!3702 = !DILocalVariable(name: "i", scope: !3695, file: !3675, line: 38, type: !55)
!3703 = !DILocation(line: 41, column: 14, scope: !3704)
!3704 = distinct !DILexicalBlock(scope: !3705, file: !3675, line: 40, column: 3)
!3705 = distinct !DILexicalBlock(scope: !3695, file: !3675, line: 40, column: 3)
!3706 = !DILocation(line: 41, column: 12, scope: !3704)
!3707 = !DILocation(line: 41, column: 5, scope: !3704)
!3708 = !DILocation(line: 42, column: 6, scope: !3695)
!3709 = !DILocation(line: 45, column: 5, scope: !3710)
!3710 = distinct !DILexicalBlock(scope: !3711, file: !3675, line: 44, column: 3)
!3711 = distinct !DILexicalBlock(scope: !3695, file: !3675, line: 44, column: 3)
!3712 = !DILocation(line: 45, column: 20, scope: !3710)
!3713 = !DILocation(line: 45, column: 33, scope: !3710)
!3714 = !DILocation(line: 46, column: 1, scope: !3695)
!3715 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_pack_sk", scope: !3675, file: !3675, line: 61, type: !3716, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3716 = !DISubroutineType(types: !3717)
!3717 = !{null, !47, !314, !314, !314, !1249, !905, !1249}
!3718 = !DILocalVariable(name: "sk", arg: 1, scope: !3715, file: !3675, line: 61, type: !47)
!3719 = !DILocation(line: 0, scope: !3715)
!3720 = !DILocalVariable(name: "rho", arg: 2, scope: !3715, file: !3675, line: 61, type: !314)
!3721 = !DILocalVariable(name: "tr", arg: 3, scope: !3715, file: !3675, line: 62, type: !314)
!3722 = !DILocalVariable(name: "key", arg: 4, scope: !3715, file: !3675, line: 62, type: !314)
!3723 = !DILocalVariable(name: "t0", arg: 5, scope: !3715, file: !3675, line: 63, type: !1249)
!3724 = !DILocalVariable(name: "s1", arg: 6, scope: !3715, file: !3675, line: 63, type: !905)
!3725 = !DILocalVariable(name: "s2", arg: 7, scope: !3715, file: !3675, line: 63, type: !1249)
!3726 = !DILocalVariable(name: "i", scope: !3715, file: !3675, line: 64, type: !55)
!3727 = !DILocation(line: 67, column: 13, scope: !3728)
!3728 = distinct !DILexicalBlock(scope: !3729, file: !3675, line: 66, column: 3)
!3729 = distinct !DILexicalBlock(scope: !3715, file: !3675, line: 66, column: 3)
!3730 = !DILocation(line: 67, column: 11, scope: !3728)
!3731 = !DILocation(line: 67, column: 5, scope: !3728)
!3732 = !DILocation(line: 68, column: 6, scope: !3715)
!3733 = !DILocation(line: 71, column: 13, scope: !3734)
!3734 = distinct !DILexicalBlock(scope: !3735, file: !3675, line: 70, column: 3)
!3735 = distinct !DILexicalBlock(scope: !3715, file: !3675, line: 70, column: 3)
!3736 = !DILocation(line: 71, column: 11, scope: !3734)
!3737 = !DILocation(line: 71, column: 5, scope: !3734)
!3738 = !DILocation(line: 72, column: 6, scope: !3715)
!3739 = !DILocation(line: 74, column: 3, scope: !3740)
!3740 = distinct !DILexicalBlock(scope: !3715, file: !3675, line: 74, column: 3)
!3741 = !DILocation(line: 75, column: 13, scope: !3742)
!3742 = distinct !DILexicalBlock(scope: !3740, file: !3675, line: 74, column: 3)
!3743 = !DILocation(line: 75, column: 11, scope: !3742)
!3744 = !DILocation(line: 75, column: 5, scope: !3742)
!3745 = !DILocation(line: 76, column: 6, scope: !3715)
!3746 = !DILocation(line: 74, column: 28, scope: !3742)
!3747 = !DILocation(line: 74, column: 17, scope: !3742)
!3748 = distinct !{!3748, !3739, !3749, !152, !623}
!3749 = !DILocation(line: 75, column: 17, scope: !3740)
!3750 = !DILocation(line: 79, column: 5, scope: !3751)
!3751 = distinct !DILexicalBlock(scope: !3752, file: !3675, line: 78, column: 3)
!3752 = distinct !DILexicalBlock(scope: !3715, file: !3675, line: 78, column: 3)
!3753 = !DILocation(line: 79, column: 21, scope: !3751)
!3754 = !DILocation(line: 79, column: 49, scope: !3751)
!3755 = !DILocation(line: 80, column: 6, scope: !3715)
!3756 = !DILocation(line: 83, column: 5, scope: !3757)
!3757 = distinct !DILexicalBlock(scope: !3758, file: !3675, line: 82, column: 3)
!3758 = distinct !DILexicalBlock(scope: !3715, file: !3675, line: 82, column: 3)
!3759 = !DILocation(line: 83, column: 21, scope: !3757)
!3760 = !DILocation(line: 83, column: 49, scope: !3757)
!3761 = !DILocation(line: 84, column: 6, scope: !3715)
!3762 = !DILocation(line: 87, column: 5, scope: !3763)
!3763 = distinct !DILexicalBlock(scope: !3764, file: !3675, line: 86, column: 3)
!3764 = distinct !DILexicalBlock(scope: !3715, file: !3675, line: 86, column: 3)
!3765 = !DILocation(line: 87, column: 20, scope: !3763)
!3766 = !DILocation(line: 87, column: 47, scope: !3763)
!3767 = !DILocation(line: 88, column: 1, scope: !3715)
!3768 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_unpack_sk", scope: !3675, file: !3675, line: 103, type: !3769, scopeLine: 105, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3769 = !DISubroutineType(types: !3770)
!3770 = !{null, !47, !47, !47, !904, !882, !904, !314}
!3771 = !DILocalVariable(name: "rho", arg: 1, scope: !3768, file: !3675, line: 103, type: !47)
!3772 = !DILocation(line: 0, scope: !3768)
!3773 = !DILocalVariable(name: "tr", arg: 2, scope: !3768, file: !3675, line: 103, type: !47)
!3774 = !DILocalVariable(name: "key", arg: 3, scope: !3768, file: !3675, line: 104, type: !47)
!3775 = !DILocalVariable(name: "t0", arg: 4, scope: !3768, file: !3675, line: 104, type: !904)
!3776 = !DILocalVariable(name: "s1", arg: 5, scope: !3768, file: !3675, line: 104, type: !882)
!3777 = !DILocalVariable(name: "s2", arg: 6, scope: !3768, file: !3675, line: 104, type: !904)
!3778 = !DILocalVariable(name: "sk", arg: 7, scope: !3768, file: !3675, line: 105, type: !314)
!3779 = !DILocalVariable(name: "i", scope: !3768, file: !3675, line: 106, type: !55)
!3780 = !DILocation(line: 109, column: 14, scope: !3781)
!3781 = distinct !DILexicalBlock(scope: !3782, file: !3675, line: 108, column: 3)
!3782 = distinct !DILexicalBlock(scope: !3768, file: !3675, line: 108, column: 3)
!3783 = !DILocation(line: 109, column: 12, scope: !3781)
!3784 = !DILocation(line: 109, column: 5, scope: !3781)
!3785 = !DILocation(line: 110, column: 6, scope: !3768)
!3786 = !DILocation(line: 113, column: 14, scope: !3787)
!3787 = distinct !DILexicalBlock(scope: !3788, file: !3675, line: 112, column: 3)
!3788 = distinct !DILexicalBlock(scope: !3768, file: !3675, line: 112, column: 3)
!3789 = !DILocation(line: 113, column: 12, scope: !3787)
!3790 = !DILocation(line: 113, column: 5, scope: !3787)
!3791 = !DILocation(line: 114, column: 6, scope: !3768)
!3792 = !DILocation(line: 116, column: 3, scope: !3793)
!3793 = distinct !DILexicalBlock(scope: !3768, file: !3675, line: 116, column: 3)
!3794 = !DILocation(line: 117, column: 13, scope: !3795)
!3795 = distinct !DILexicalBlock(scope: !3793, file: !3675, line: 116, column: 3)
!3796 = !DILocation(line: 117, column: 11, scope: !3795)
!3797 = !DILocation(line: 117, column: 5, scope: !3795)
!3798 = !DILocation(line: 118, column: 6, scope: !3768)
!3799 = !DILocation(line: 116, column: 28, scope: !3795)
!3800 = !DILocation(line: 116, column: 17, scope: !3795)
!3801 = distinct !{!3801, !3792, !3802, !152, !623}
!3802 = !DILocation(line: 117, column: 17, scope: !3793)
!3803 = !DILocation(line: 121, column: 5, scope: !3804)
!3804 = distinct !DILexicalBlock(scope: !3805, file: !3675, line: 120, column: 3)
!3805 = distinct !DILexicalBlock(scope: !3768, file: !3675, line: 120, column: 3)
!3806 = !DILocation(line: 121, column: 21, scope: !3804)
!3807 = !DILocation(line: 121, column: 34, scope: !3804)
!3808 = !DILocation(line: 122, column: 6, scope: !3768)
!3809 = !DILocation(line: 125, column: 5, scope: !3810)
!3810 = distinct !DILexicalBlock(scope: !3811, file: !3675, line: 124, column: 3)
!3811 = distinct !DILexicalBlock(scope: !3768, file: !3675, line: 124, column: 3)
!3812 = !DILocation(line: 125, column: 21, scope: !3810)
!3813 = !DILocation(line: 125, column: 34, scope: !3810)
!3814 = !DILocation(line: 126, column: 6, scope: !3768)
!3815 = !DILocation(line: 129, column: 5, scope: !3816)
!3816 = distinct !DILexicalBlock(scope: !3817, file: !3675, line: 128, column: 3)
!3817 = distinct !DILexicalBlock(scope: !3768, file: !3675, line: 128, column: 3)
!3818 = !DILocation(line: 129, column: 20, scope: !3816)
!3819 = !DILocation(line: 129, column: 33, scope: !3816)
!3820 = !DILocation(line: 130, column: 1, scope: !3768)
!3821 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_pack_sig", scope: !3675, file: !3675, line: 142, type: !3822, scopeLine: 143, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3822 = !DISubroutineType(types: !3823)
!3823 = !{null, !47, !314, !905, !1249}
!3824 = !DILocalVariable(name: "sig", arg: 1, scope: !3821, file: !3675, line: 142, type: !47)
!3825 = !DILocation(line: 0, scope: !3821)
!3826 = !DILocalVariable(name: "c", arg: 2, scope: !3821, file: !3675, line: 142, type: !314)
!3827 = !DILocalVariable(name: "z", arg: 3, scope: !3821, file: !3675, line: 143, type: !905)
!3828 = !DILocalVariable(name: "h", arg: 4, scope: !3821, file: !3675, line: 143, type: !1249)
!3829 = !DILocalVariable(name: "i", scope: !3821, file: !3675, line: 144, type: !55)
!3830 = !DILocation(line: 146, column: 3, scope: !3831)
!3831 = distinct !DILexicalBlock(scope: !3821, file: !3675, line: 146, column: 3)
!3832 = !DILocation(line: 147, column: 14, scope: !3833)
!3833 = distinct !DILexicalBlock(scope: !3831, file: !3675, line: 146, column: 3)
!3834 = !DILocation(line: 147, column: 12, scope: !3833)
!3835 = !DILocation(line: 147, column: 5, scope: !3833)
!3836 = !DILocation(line: 148, column: 7, scope: !3821)
!3837 = !DILocation(line: 146, column: 32, scope: !3833)
!3838 = !DILocation(line: 146, column: 17, scope: !3833)
!3839 = distinct !{!3839, !3830, !3840, !152, !623}
!3840 = !DILocation(line: 147, column: 17, scope: !3831)
!3841 = !DILocation(line: 151, column: 5, scope: !3842)
!3842 = distinct !DILexicalBlock(scope: !3843, file: !3675, line: 150, column: 3)
!3843 = distinct !DILexicalBlock(scope: !3821, file: !3675, line: 150, column: 3)
!3844 = !DILocation(line: 151, column: 20, scope: !3842)
!3845 = !DILocation(line: 151, column: 46, scope: !3842)
!3846 = !DILocation(line: 152, column: 7, scope: !3821)
!3847 = !DILocation(line: 156, column: 12, scope: !3848)
!3848 = distinct !DILexicalBlock(scope: !3849, file: !3675, line: 155, column: 3)
!3849 = distinct !DILexicalBlock(scope: !3821, file: !3675, line: 155, column: 3)
!3850 = !DILocation(line: 156, column: 5, scope: !3848)
!3851 = !DILocation(line: 159, column: 3, scope: !3852)
!3852 = distinct !DILexicalBlock(scope: !3821, file: !3675, line: 159, column: 3)
!3853 = !DILocalVariable(name: "k", scope: !3821, file: !3675, line: 144, type: !55)
!3854 = !DILocalVariable(name: "j", scope: !3821, file: !3675, line: 144, type: !55)
!3855 = !DILocation(line: 160, column: 5, scope: !3856)
!3856 = distinct !DILexicalBlock(scope: !3857, file: !3675, line: 160, column: 5)
!3857 = distinct !DILexicalBlock(scope: !3858, file: !3675, line: 159, column: 27)
!3858 = distinct !DILexicalBlock(scope: !3852, file: !3675, line: 159, column: 3)
!3859 = !DILocation(line: 161, column: 11, scope: !3860)
!3860 = distinct !DILexicalBlock(scope: !3861, file: !3675, line: 161, column: 11)
!3861 = distinct !DILexicalBlock(scope: !3856, file: !3675, line: 160, column: 5)
!3862 = !DILocation(line: 161, column: 22, scope: !3860)
!3863 = !DILocation(line: 162, column: 20, scope: !3860)
!3864 = !DILocation(line: 162, column: 14, scope: !3860)
!3865 = !DILocation(line: 162, column: 9, scope: !3860)
!3866 = !DILocation(line: 162, column: 18, scope: !3860)
!3867 = !DILocation(line: 160, column: 24, scope: !3861)
!3868 = !DILocation(line: 160, column: 19, scope: !3861)
!3869 = distinct !{!3869, !3855, !3870, !152}
!3870 = !DILocation(line: 162, column: 20, scope: !3856)
!3871 = !DILocation(line: 164, column: 22, scope: !3857)
!3872 = !DILocation(line: 164, column: 20, scope: !3857)
!3873 = !DILocation(line: 164, column: 5, scope: !3857)
!3874 = !DILocation(line: 166, column: 1, scope: !3821)
!3875 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_unpack_sig", scope: !3675, file: !3675, line: 181, type: !3876, scopeLine: 182, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !64)
!3876 = !DISubroutineType(types: !3877)
!3877 = !{!65, !47, !882, !904, !314}
!3878 = !DILocalVariable(name: "c", arg: 1, scope: !3875, file: !3675, line: 181, type: !47)
!3879 = !DILocation(line: 0, scope: !3875)
!3880 = !DILocalVariable(name: "z", arg: 2, scope: !3875, file: !3675, line: 181, type: !882)
!3881 = !DILocalVariable(name: "h", arg: 3, scope: !3875, file: !3675, line: 181, type: !904)
!3882 = !DILocalVariable(name: "sig", arg: 4, scope: !3875, file: !3675, line: 182, type: !314)
!3883 = !DILocalVariable(name: "i", scope: !3875, file: !3675, line: 183, type: !55)
!3884 = !DILocation(line: 185, column: 3, scope: !3885)
!3885 = distinct !DILexicalBlock(scope: !3875, file: !3675, line: 185, column: 3)
!3886 = !DILocation(line: 186, column: 12, scope: !3887)
!3887 = distinct !DILexicalBlock(scope: !3885, file: !3675, line: 185, column: 3)
!3888 = !DILocation(line: 186, column: 10, scope: !3887)
!3889 = !DILocation(line: 186, column: 5, scope: !3887)
!3890 = !DILocation(line: 187, column: 7, scope: !3875)
!3891 = !DILocation(line: 185, column: 32, scope: !3887)
!3892 = !DILocation(line: 185, column: 17, scope: !3887)
!3893 = distinct !{!3893, !3884, !3894, !152, !623}
!3894 = !DILocation(line: 186, column: 17, scope: !3885)
!3895 = !DILocation(line: 190, column: 5, scope: !3896)
!3896 = distinct !DILexicalBlock(scope: !3897, file: !3675, line: 189, column: 3)
!3897 = distinct !DILexicalBlock(scope: !3875, file: !3675, line: 189, column: 3)
!3898 = !DILocation(line: 190, column: 19, scope: !3896)
!3899 = !DILocation(line: 190, column: 32, scope: !3896)
!3900 = !DILocation(line: 191, column: 7, scope: !3875)
!3901 = !DILocalVariable(name: "k", scope: !3875, file: !3675, line: 183, type: !55)
!3902 = !DILocation(line: 195, column: 8, scope: !3903)
!3903 = distinct !DILexicalBlock(scope: !3875, file: !3675, line: 195, column: 3)
!3904 = !DILocation(line: 195, column: 3, scope: !3903)
!3905 = !DILocalVariable(name: "j", scope: !3875, file: !3675, line: 183, type: !55)
!3906 = !DILocation(line: 196, column: 5, scope: !3907)
!3907 = distinct !DILexicalBlock(scope: !3908, file: !3675, line: 196, column: 5)
!3908 = distinct !DILexicalBlock(scope: !3909, file: !3675, line: 195, column: 27)
!3909 = distinct !DILexicalBlock(scope: !3903, file: !3675, line: 195, column: 3)
!3910 = !DILocation(line: 213, column: 17, scope: !3911)
!3911 = distinct !DILexicalBlock(scope: !3912, file: !3675, line: 213, column: 3)
!3912 = distinct !DILexicalBlock(scope: !3875, file: !3675, line: 213, column: 3)
!3913 = !DILocation(line: 213, column: 3, scope: !3912)
!3914 = !DILocation(line: 197, column: 7, scope: !3915)
!3915 = distinct !DILexicalBlock(scope: !3907, file: !3675, line: 196, column: 5)
!3916 = !DILocation(line: 197, column: 18, scope: !3915)
!3917 = !DILocation(line: 196, column: 24, scope: !3915)
!3918 = !DILocation(line: 196, column: 19, scope: !3915)
!3919 = distinct !{!3919, !3906, !3920, !152}
!3920 = !DILocation(line: 197, column: 20, scope: !3907)
!3921 = !DILocation(line: 199, column: 9, scope: !3922)
!3922 = distinct !DILexicalBlock(scope: !3908, file: !3675, line: 199, column: 9)
!3923 = !DILocation(line: 199, column: 24, scope: !3922)
!3924 = !DILocation(line: 199, column: 28, scope: !3922)
!3925 = !DILocation(line: 202, column: 19, scope: !3926)
!3926 = distinct !DILexicalBlock(scope: !3927, file: !3675, line: 202, column: 5)
!3927 = distinct !DILexicalBlock(scope: !3908, file: !3675, line: 202, column: 5)
!3928 = !DILocation(line: 202, column: 5, scope: !3927)
!3929 = !DILocation(line: 206, column: 15, scope: !3930)
!3930 = distinct !DILexicalBlock(scope: !3926, file: !3675, line: 202, column: 42)
!3931 = !DILocation(line: 206, column: 7, scope: !3930)
!3932 = !DILocation(line: 206, column: 23, scope: !3930)
!3933 = !DILocation(line: 202, column: 37, scope: !3926)
!3934 = !DILocation(line: 202, column: 21, scope: !3926)
!3935 = !DILocation(line: 204, column: 13, scope: !3936)
!3936 = distinct !DILexicalBlock(scope: !3930, file: !3675, line: 204, column: 11)
!3937 = !DILocation(line: 0, scope: !3930)
!3938 = !DILocation(line: 204, column: 17, scope: !3936)
!3939 = !DILocation(line: 204, column: 30, scope: !3936)
!3940 = !DILocation(line: 204, column: 27, scope: !3936)
!3941 = distinct !{!3941, !3928, !3942, !152, !3943}
!3942 = !DILocation(line: 207, column: 5, scope: !3927)
!3943 = !{!"llvm.loop.peeled.count", i32 1}
!3944 = !DILocation(line: 195, column: 22, scope: !3909)
!3945 = !DILocation(line: 195, column: 17, scope: !3909)
!3946 = distinct !{!3946, !3904, !3947, !152}
!3947 = !DILocation(line: 210, column: 3, scope: !3903)
!3948 = !DILocation(line: 213, column: 26, scope: !3911)
!3949 = distinct !{!3949, !3913, !3950, !152}
!3950 = !DILocation(line: 215, column: 14, scope: !3912)
!3951 = !DILocation(line: 214, column: 9, scope: !3952)
!3952 = distinct !DILexicalBlock(scope: !3911, file: !3675, line: 214, column: 9)
!3953 = !DILocation(line: 218, column: 1, scope: !3875)
!3954 = !DILocation(line: 0, scope: !1420)
!3955 = !DILocation(line: 20, column: 26, scope: !1420)
!3956 = !DILocation(line: 20, column: 31, scope: !1420)
!3957 = !DILocation(line: 21, column: 17, scope: !1420)
!3958 = !DILocation(line: 21, column: 11, scope: !1420)
!3959 = !DILocation(line: 21, column: 7, scope: !1420)
!3960 = !DILocation(line: 22, column: 3, scope: !1420)
!3961 = !DILocation(line: 0, scope: !1690)
!3962 = !DILocation(line: 42, column: 12, scope: !1690)
!3963 = !DILocation(line: 42, column: 19, scope: !1690)
!3964 = !DILocation(line: 44, column: 12, scope: !1690)
!3965 = !DILocation(line: 44, column: 18, scope: !1690)
!3966 = !DILocation(line: 44, column: 31, scope: !1690)
!3967 = !DILocation(line: 45, column: 6, scope: !1690)
!3968 = !DILocation(line: 51, column: 18, scope: !1690)
!3969 = !DILocation(line: 51, column: 12, scope: !1690)
!3970 = !DILocation(line: 52, column: 27, scope: !1690)
!3971 = !DILocation(line: 52, column: 34, scope: !1690)
!3972 = !DILocation(line: 52, column: 7, scope: !1690)
!3973 = !DILocation(line: 53, column: 3, scope: !1690)
!3974 = !DILocation(line: 0, scope: !1480)
!3975 = !DILocation(line: 68, column: 18, scope: !1487)
!3976 = !DILocation(line: 72, column: 1, scope: !1480)
!3977 = distinct !DISubprogram(name: "pqcrystals_dilithium5_ref_use_hint", scope: !1421, file: !1421, line: 84, type: !3978, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !109, retainedNodes: !64)
!3978 = !DISubroutineType(types: !3979)
!3979 = !{!77, !77, !55}
!3980 = !DILocalVariable(name: "a", arg: 1, scope: !3977, file: !1421, line: 84, type: !77)
!3981 = !DILocation(line: 0, scope: !3977)
!3982 = !DILocalVariable(name: "hint", arg: 2, scope: !3977, file: !1421, line: 84, type: !55)
!3983 = !DILocation(line: 0, scope: !1690, inlinedAt: !3984)
!3984 = distinct !DILocation(line: 87, column: 8, scope: !3977)
!3985 = !DILocation(line: 42, column: 12, scope: !1690, inlinedAt: !3984)
!3986 = !DILocation(line: 42, column: 19, scope: !1690, inlinedAt: !3984)
!3987 = !DILocation(line: 44, column: 12, scope: !1690, inlinedAt: !3984)
!3988 = !DILocation(line: 44, column: 18, scope: !1690, inlinedAt: !3984)
!3989 = !DILocation(line: 44, column: 31, scope: !1690, inlinedAt: !3984)
!3990 = !DILocation(line: 45, column: 6, scope: !1690, inlinedAt: !3984)
!3991 = !DILocalVariable(name: "a0", scope: !3977, file: !1421, line: 85, type: !77)
!3992 = !DILocalVariable(name: "a1", scope: !3977, file: !1421, line: 85, type: !77)
!3993 = !DILocation(line: 88, column: 11, scope: !3994)
!3994 = distinct !DILexicalBlock(scope: !3977, file: !1421, line: 88, column: 6)
!3995 = !DILocation(line: 51, column: 18, scope: !1690, inlinedAt: !3984)
!3996 = !DILocation(line: 51, column: 12, scope: !1690, inlinedAt: !3984)
!3997 = !DILocation(line: 52, column: 27, scope: !1690, inlinedAt: !3984)
!3998 = !DILocation(line: 52, column: 34, scope: !1690, inlinedAt: !3984)
!3999 = !DILocation(line: 52, column: 7, scope: !1690, inlinedAt: !3984)
!4000 = !DILocation(line: 92, column: 9, scope: !4001)
!4001 = distinct !DILexicalBlock(scope: !3977, file: !1421, line: 92, column: 6)
!4002 = !DILocation(line: 93, column: 16, scope: !4001)
!4003 = !DILocation(line: 93, column: 21, scope: !4001)
!4004 = !DILocation(line: 93, column: 5, scope: !4001)
!4005 = !DILocation(line: 95, column: 16, scope: !4001)
!4006 = !DILocation(line: 95, column: 21, scope: !4001)
!4007 = !DILocation(line: 95, column: 5, scope: !4001)
!4008 = !DILocation(line: 102, column: 1, scope: !3977)
!4009 = distinct !DISubprogram(name: "dilithium_memset", scope: !4010, file: !4010, line: 3, type: !4011, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !110, retainedNodes: !64)
!4010 = !DIFile(filename: "../mem.c", directory: "/home/siddhesh/Desktop/Dilithium-LLVM/llvm/llvm-gen/build")
!4011 = !DISubroutineType(types: !4012)
!4012 = !{null, !4013, !48, !103}
!4013 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!4014 = !DILocalVariable(name: "dst", arg: 1, scope: !4009, file: !4010, line: 3, type: !4013)
!4015 = !DILocation(line: 0, scope: !4009)
!4016 = !DILocalVariable(name: "val", arg: 2, scope: !4009, file: !4010, line: 3, type: !48)
!4017 = !DILocalVariable(name: "len", arg: 3, scope: !4009, file: !4010, line: 3, type: !103)
!4018 = !DILocalVariable(name: "d", scope: !4009, file: !4010, line: 5, type: !47)
!4019 = !DILocalVariable(name: "i", scope: !4020, file: !4010, line: 7, type: !103)
!4020 = distinct !DILexicalBlock(scope: !4009, file: !4010, line: 7, column: 5)
!4021 = !DILocation(line: 0, scope: !4020)
!4022 = !DILocation(line: 7, column: 28, scope: !4023)
!4023 = distinct !DILexicalBlock(scope: !4020, file: !4010, line: 7, column: 5)
!4024 = !DILocation(line: 7, column: 5, scope: !4020)
!4025 = !DILocation(line: 7, column: 36, scope: !4023)
!4026 = !DILocation(line: 8, column: 9, scope: !4023)
!4027 = !DILocation(line: 8, column: 14, scope: !4023)
!4028 = distinct !{!4028, !4024, !4029, !152, !623, !624}
!4029 = !DILocation(line: 8, column: 16, scope: !4020)
!4030 = distinct !{!4030, !4024, !4029, !152, !624, !623}
!4031 = !DILocation(line: 9, column: 1, scope: !4009)
!4032 = distinct !DISubprogram(name: "dilithium_memcpy", scope: !4010, file: !4010, line: 11, type: !4033, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !110, retainedNodes: !64)
!4033 = !DISubroutineType(types: !4034)
!4034 = !{null, !4013, !4035, !103}
!4035 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4036, size: 32)
!4036 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!4037 = !DILocalVariable(name: "dst", arg: 1, scope: !4032, file: !4010, line: 11, type: !4013)
!4038 = !DILocation(line: 0, scope: !4032)
!4039 = !DILocalVariable(name: "src", arg: 2, scope: !4032, file: !4010, line: 11, type: !4035)
!4040 = !DILocalVariable(name: "len", arg: 3, scope: !4032, file: !4010, line: 11, type: !103)
!4041 = !DILocalVariable(name: "d", scope: !4032, file: !4010, line: 13, type: !47)
!4042 = !DILocalVariable(name: "s", scope: !4032, file: !4010, line: 14, type: !314)
!4043 = !DILocalVariable(name: "i", scope: !4044, file: !4010, line: 16, type: !103)
!4044 = distinct !DILexicalBlock(scope: !4032, file: !4010, line: 16, column: 5)
!4045 = !DILocation(line: 0, scope: !4044)
!4046 = !DILocation(line: 16, column: 28, scope: !4047)
!4047 = distinct !DILexicalBlock(scope: !4044, file: !4010, line: 16, column: 5)
!4048 = !DILocation(line: 16, column: 5, scope: !4044)
!4049 = !DILocation(line: 16, column: 36, scope: !4047)
!4050 = !DILocation(line: 17, column: 16, scope: !4047)
!4051 = !DILocation(line: 17, column: 9, scope: !4047)
!4052 = !DILocation(line: 17, column: 14, scope: !4047)
!4053 = distinct !{!4053, !4048, !4054, !152, !623, !624}
!4054 = !DILocation(line: 17, column: 19, scope: !4044)
!4055 = distinct !{!4055, !4048, !4054, !152, !623}
!4056 = !DILocation(line: 18, column: 1, scope: !4032)

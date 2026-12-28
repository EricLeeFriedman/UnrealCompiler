target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?number@@3HA" = dso_local global i32 9, align 4

@"?numbers@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 4

@"?pointer@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?numbers@@3PAHA", i64 12) }>, align 8

@"?pointers@@3PAPEAHA" = dso_local global <{ ptr, ptr }> <{ ptr getelementptr (i8, ptr @"?numbers@@3PAHA", i64 4), ptr @"?number@@3HA" }>, align 8

@"?objects@@3PAUD@@A" = dso_local global [72 x i8] c"\01\00\00\00\02\00\00\00\03\00\04\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00\0A\00\00\00\0B\00\00\00\0C\00\00\00\0D\00\0E\00\0F\00\00\00\10\00\00\00\11\00\00\00\12\00\00\00\13\00\00\00\14\00\00\00", align 4

@"?constants@@3QBUD@@B" = internal constant [72 x i8] c"\15\00\00\00\16\00\00\00\17\00\18\00\19\00\00\00\1A\00\00\00\1B\00\00\00\1C\00\00\00\1D\00\00\00\1E\00\00\00\1F\00\00\00 \00\00\00!\00\22\00#\00\00\00$\00\00\00%\00\00\00&\00\00\00'\00\00\00(\00\00\00", align 4

@"?alone@@3UB@@B" = internal constant [8 x i8] c")\00\00\00*\00\00\00", align 4

@"?table@@3QBHB" = internal constant [3 x i32] [i32 61, i32 62, i32 63], align 4

@"?a@n0@@3AEAHEA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?numbers@@3PAHA", i64 8), align 8

@"?b@n0@@3AEAUD@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?objects@@3PAUD@@A", i64 36), align 8

@"?c@n0@@3AEAHEA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?objects@@3PAUD@@A", i64 68), align 8

@"?a@n1@@3AEBHEB" = dso_local constant ptr @"?known@@3HB", align 8

@"?b@n1@@3AEBHEB" = dso_local constant ptr @"?number@@3HA", align 8

@"?c@n1@@3AEAPEAHEA" = dso_local constant ptr @"?pointer@@3PEAHEA", align 8

@"?d@n1@@3AEBUB@@EB" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?constants@@3QBUD@@B", i64 56), align 8

@"?e@n1@@3AEBUB@@EB" = dso_local constant ptr @"?alone@@3UB@@B", align 8

@"?a@n2@@3UHolder@1@B" = internal constant <{ ptr, ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?objects@@3PAUD@@A", i64 40), ptr getelementptr inbounds (i8, ptr @"?objects@@3PAUD@@A", i64 36), [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

@"?b@n2@@3UHolder@1@B" = internal constant <{ ptr, ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?constants@@3QBUD@@B", i64 40), ptr getelementptr inbounds (i8, ptr @"?constants@@3QBUD@@B", i64 36), [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

@"?c@n2@@3UHolder@1@B" = internal constant <{ ptr, ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?alone@@3UB@@B", i64 4), ptr @"?alone@@3UB@@B", [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

@"?d@n2@@3AEBHEB" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?objects@@3PAUD@@A", i64 60), align 8

@"?calls@n3@@3HA" = dso_local global i32 0, align 4

@"?all@n4@@3PAUM@1@A" = dso_local global [56 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\0B\00\00\00\0C\00\00\00\0D\00\00\00\0E\00\00\00\0F\00\00\00\10\00\00\00\11\00\00\00", align 4

@"?a@n4@@3AEAHEA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?all@n4@@3PAUM@1@A", i64 32), align 8

@"?b@n4@@3AEAHEA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?all@n4@@3PAUM@1@A", i64 40), align 8

@"?c@n4@@3AEAUM@1@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?all@n4@@3PAUM@1@A", i64 28), align 8

@"?e@n4@@3AEBHEB" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?all@n4@@3PAUM@1@A", i64 40), align 8

@"?f@n4@@3AEBHEB" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?all@n4@@3PAUM@1@A", i64 48), align 8

@"?g@n4@@3AEBHEB" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?all@n4@@3PAUM@1@A", i64 24), align 8

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 28
  %t2 = getelementptr inbounds i8, ptr @"?all@n4@@3PAUM@1@A", i64 %t1
  %t3 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t2, i32 1)
  %t4 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t3, i32 1)
  %t5 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t4, i32 1)
  %t6 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t5, i32 1)
  %t7 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t6, i32 1)
  %t8 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t7, i32 1)
  %t9 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t8, i32 1)
  %t10 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t9, i32 1)
  %t11 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t10, i32 1)
  %t12 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t11, i32 1)
  %t13 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t12, i32 1)
  %t14 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t13, i32 1)
  %t15 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t14, i32 1)
  %t16 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t15, i32 1)
  %t17 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t16, i32 1)
  %t18 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t17, i32 1)
  %t19 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t18, i32 1)
  %t20 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t19, i32 1)
  %t21 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t20, i32 1)
  %t22 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t21, i32 1)
  %t23 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t22, i32 1)
  %t24 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t23, i32 1)
  %t25 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t24, i32 1)
  %t26 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t25, i32 1)
  %t27 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t26, i32 1)
  %t28 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t27, i32 1)
  %t29 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t28, i32 1)
  %t30 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t29, i32 1)
  %t31 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t30, i32 1)
  %t32 = call ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %t31, i32 1)
  %t33 = load i32, ptr %t32, align 4
  store i32 %t33, ptr @"?h@n4@@3HA", align 4
  ret void
}

@"?h@n4@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v45, ptr align 8 @.const.1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 @.const.2, i64 8, i1 false)
  %t0 = load ptr, ptr @"?a@n0@@3AEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?b@n0@@3AEAUD@@EA", align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = add nsw i32 %t1, %t5
  %t7 = load ptr, ptr @"?c@n0@@3AEAHEA", align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v45, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 5
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr %v46, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 20
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 7
  %t20 = add nsw i32 %t14, %t19
  %t21 = load ptr, ptr @"static.47.0", align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 11
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v92 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v92, ptr align 8 @.const.4, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v93, ptr align 8 @.const.5, i64 8, i1 false)
  %t0 = load ptr, ptr @"?a@n1@@3AEBHEB", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?b@n1@@3AEBHEB", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr @"?c@n1@@3AEAPEAHEA", align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = add nsw i32 %t5, %t9
  %t11 = load ptr, ptr @"?d@n1@@3AEBUB@@EB", align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 5
  %t15 = add nsw i32 %t10, %t14
  %t16 = load ptr, ptr @"?e@n1@@3AEBUB@@EB", align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t15, %t18
  %t20 = load i32, ptr getelementptr inbounds (i8, ptr @"?table@@3QBHB", i64 4), align 4
  %t21 = mul nsw i32 %t20, 11
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr getelementptr inbounds (i8, ptr @"?constants@@3QBUD@@B", i64 52), align 4
  %t24 = mul nsw i32 %t23, 13
  %t25 = add nsw i32 %t22, %t24
  %t26 = load ptr, ptr %v92, align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 17
  %t29 = add nsw i32 %t25, %t28
  %t30 = load ptr, ptr %v93, align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 8
  %t32 = sext i32 2 to i64
  %t33 = mul i64 %t32, 2
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i16, ptr %t34, align 2
  %t36 = sext i16 %t35 to i32
  %t37 = add nsw i32 %t29, %t36
  ret i32 %t37
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v109 = alloca [24 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v109, ptr align 8 @.const.6, i64 24, i1 false)
  %t0 = load ptr, ptr @"?a@n2@@3UHolder@1@B", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"?a@n2@@3UHolder@1@B", i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr @"?b@n2@@3UHolder@1@B", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t5, %t8
  %t10 = getelementptr inbounds i8, ptr @"?b@n2@@3UHolder@1@B", i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr @"?c@n2@@3UHolder@1@B", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 5
  %t17 = add nsw i32 %t13, %t16
  %t18 = load ptr, ptr @"?d@n2@@3AEBHEB", align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 7
  %t21 = add nsw i32 %t17, %t20
  %t22 = load ptr, ptr %v109, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 11
  %t25 = add nsw i32 %t21, %t24
  %t26 = load ptr, ptr @"static.110.1", align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 13
  %t29 = add nsw i32 %t25, %t28
  %t30 = getelementptr inbounds i8, ptr @"static.110.1", i64 8
  %t31 = load ptr, ptr %t30, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t29, %t32
  ret i32 %t33
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?a@n3@@3QEBDEB", align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load ptr, ptr @"?a@n3@@3QEBDEB", align 8
  %t5 = load ptr, ptr @"?a@n3@@3QEBDEB", align 8
  %t6 = icmp eq ptr %t4, %t5
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = sext i8 %t3 to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = icmp ne ptr getelementptr inbounds (i8, ptr @"?numbers@@3PAHA", i64 8), null
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = load i32, ptr getelementptr inbounds (i8, ptr @"?numbers@@3PAHA", i64 8), align 4
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ %t12, %L1 ], [ 100, %L2 ]
  %t14 = mul nsw i32 %t13, 3
  %t15 = add nsw i32 %t10, %t14
  %t16 = load ptr, ptr @"?c@n3@@3QEBHEB", align 8
  %t17 = icmp eq ptr %t16, null
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 5
  %t20 = add nsw i32 %t15, %t19
  %t21 = load i32, ptr @"?numbers@@3PAHA", align 4
  %t22 = mul nsw i32 %t21, 7
  %t23 = add nsw i32 %t20, %t22
  %t24 = load ptr, ptr @"?text@?$Of@D@n3@@2QEBDEB", align 8
  %t25 = sext i32 0 to i64
  %t26 = getelementptr inbounds i8, ptr %t24, i64 %t25
  %t27 = load i8, ptr %t26, align 1
  %t28 = sext i8 %t27 to i32
  %t29 = add nsw i32 %t23, %t28
  %t30 = load ptr, ptr @"?text@?$Of@H@n3@@2QEBDEB", align 8
  %t31 = sext i32 0 to i64
  %t32 = getelementptr inbounds i8, ptr %t30, i64 %t31
  %t33 = load i8, ptr %t32, align 1
  %t34 = sext i8 %t33 to i32
  %t35 = add nsw i32 %t29, %t34
  ret i32 %t35
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?a@n4@@3AEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?b@n4@@3AEAHEA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr @"?c@n4@@3AEAUM@1@EA", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t5, %t8
  %t10 = load i32, ptr getelementptr inbounds (i8, ptr @"?all@n4@@3PAUM@1@A", i64 16), align 4
  %t11 = mul nsw i32 %t10, 5
  %t12 = add nsw i32 %t9, %t11
  %t13 = load ptr, ptr @"?e@n4@@3AEBHEB", align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 7
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr @"?f@n4@@3AEBHEB", align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 11
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr @"?g@n4@@3AEBHEB", align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 13
  %t24 = add nsw i32 %t20, %t23
  %t25 = load i32, ptr @"?h@n4@@3HA", align 4
  %t26 = mul nsw i32 %t25, 17
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 %t1
  store i32 30, ptr %t2, align 4
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 36
  %t5 = getelementptr inbounds i8, ptr @"?objects@@3PAUD@@A", i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 28
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store i32 50, ptr %t9, align 4
  %t10 = call i32 @"?run@n0@@YAHXZ"()
  %t11 = call i32 @"?run@n1@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 3
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?run@n2@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 5
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?run@n3@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?run@n4@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 11
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"?add@M@n4@@QEAAAEAU12@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v147 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v147, align 4
  %t0 = load i32, ptr %v147, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"?add@M@n4@@QEAAAEAU12@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"two\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"two\00", align 1

@.str.6 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@.str.7 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@"?known@@3HB" = internal constant [4 x i8] c"M\00\00\00", align 4

@.const.1 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?numbers@@3PAHA", i64 12) }>, align 8

@.const.2 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?objects@@3PAUD@@A", i64 36) }>, align 8

@"static.47.0" = internal constant ptr getelementptr inbounds (i8, ptr @"?objects@@3PAUD@@A", i64 68), align 8

@.const.4 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?constants@@3QBUD@@B", i64 68) }>, align 8

@.const.5 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?objects@@3PAUD@@A", i64 36) }>, align 8

@.const.6 = private unnamed_addr constant <{ ptr, ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?objects@@3PAUD@@A", i64 60), ptr getelementptr inbounds (i8, ptr @"?objects@@3PAUD@@A", i64 56), [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

@"static.110.1" = internal constant <{ ptr, ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?constants@@3QBUD@@B", i64 24), ptr getelementptr inbounds (i8, ptr @"?constants@@3QBUD@@B", i64 20), [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

@"?a@n3@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.1 }>, align 8

@"?c@n3@@3QEBHEB" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

$"?text@?$Of@D@n3@@2QEBDEB" = comdat any

@"?text@?$Of@D@n3@@2QEBDEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.5 }>, comdat, align 8

$"?text@?$Of@H@n3@@2QEBDEB" = comdat any

@"?text@?$Of@H@n3@@2QEBDEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.7 }>, comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?t0@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [72 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %v90 = alloca [292 x i8], align 4
  store i32 1, ptr %m3, align 4
  %t0 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m3, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t2 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m1, ptr %m4)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 36
  store i32 3, ptr %m6, align 4
  store ptr %m6, ptr %m5, align 8
  %t4 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 1, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t5 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t3, ptr %m7)
  store ptr %m1, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m0, i64 16, i1 false)
  %t7 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@H@ll@@@std@@@Z"(ptr %v90, ptr %m8)
  %t8 = getelementptr inbounds i8, ptr %v90, i64 288
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 36
  %t13 = getelementptr inbounds i8, ptr %v90, i64 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i64 32
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t10, %t16
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 36
  %t20 = getelementptr inbounds i8, ptr %v90, i64 %t19
  %t21 = getelementptr inbounds i8, ptr %t20, i64 32
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t17, %t22
  ret i32 %t23
}

define dso_local i32 @"?t1@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [72 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [12 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %v92 = alloca [292 x i8], align 4
  store i32 1, ptr %m3, align 4
  %t0 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m3, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t2 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m1, ptr %m4)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 36
  store i32 3, ptr %m6, align 4
  %t4 = getelementptr inbounds i8, ptr %m6, i64 4
  store i32 4, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %m6, i64 8
  store i32 5, ptr %t5, align 4
  store ptr %m6, ptr %m5, align 8
  %t6 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 3, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t7 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t3, ptr %m7)
  store ptr %m1, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m0, i64 16, i1 false)
  %t9 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@H@ll@@@std@@@Z"(ptr %v92, ptr %m8)
  %t10 = getelementptr inbounds i8, ptr %v92, i64 288
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 36
  %t15 = getelementptr inbounds i8, ptr %v92, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 32
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t12, %t18
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 36
  %t22 = getelementptr inbounds i8, ptr %v92, i64 %t21
  %t23 = sext i32 2 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t19, %t26
  ret i32 %t27
}

define dso_local i32 @"?t2@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v94 = alloca [68 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@V?$initializer_list@UP@ll@@@std@@@Z"(ptr %v94, ptr %m2)
  %t5 = getelementptr inbounds i8, ptr %v94, i64 64
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %v94, i64 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t7, %t13
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %v94, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}

define dso_local i32 @"?t3@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v96 = alloca [100 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 4, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 5, ptr %t4, align 4
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$Vec@UQ@ll@@@ll@@QEAA@V?$initializer_list@UQ@ll@@@std@@@Z"(ptr %v96, ptr %m2)
  %t7 = getelementptr inbounds i8, ptr %v96, i64 96
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 12
  %t12 = getelementptr inbounds i8, ptr %v96, i64 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t9, %t16
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 12
  %t20 = getelementptr inbounds i8, ptr %v96, i64 %t19
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t17, %t22
  ret i32 %t23
}

define dso_local i32 @"?t4@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [80 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %v98 = alloca [324 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 40, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %m3, align 4
  %t1 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 3, ptr %t1, align 4
  store ptr %m3, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t3 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t0, ptr %m4)
  %t4 = getelementptr inbounds i8, ptr %m1, i64 40
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 40, i1 false)
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 4, ptr %m6, align 4
  store ptr %m6, ptr %m5, align 8
  %t6 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 1, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t7 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t5, ptr %m7)
  store ptr %m1, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m0, i64 16, i1 false)
  %t9 = call ptr @"??0?$Vec@USV@ll@@@ll@@QEAA@V?$initializer_list@USV@ll@@@std@@@Z"(ptr %v98, ptr %m8)
  %t10 = getelementptr inbounds i8, ptr %v98, i64 320
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 40
  %t15 = getelementptr inbounds i8, ptr %v98, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = getelementptr inbounds i8, ptr %t16, i64 32
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = add nsw i32 %t12, %t19
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 40
  %t23 = getelementptr inbounds i8, ptr %v98, i64 %t22
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = getelementptr inbounds i8, ptr %t24, i64 32
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t20, %t26
  ret i32 %t27
}

define dso_local i32 @"?t5@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v100 = alloca [36 x i8], align 4
  %t0 = call ptr @"??0Str@ll@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.0)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = call ptr @"??0Str@ll@@QEAA@PEBD@Z"(ptr %t1, ptr @.str.1)
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0?$Vec@UStr@ll@@@ll@@QEAA@V?$initializer_list@UStr@ll@@@std@@@Z"(ptr %v100, ptr %m2)
  %t5 = getelementptr inbounds i8, ptr %v100, i64 32
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 1000
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v100, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define dso_local i32 @"?t6@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v102 = alloca [36 x i8], align 4
  %t0 = call ptr @"??0Str@ll@@QEAA@PEBDH@Z"(ptr %m1, ptr @.str.2, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = call ptr @"??0Str@ll@@QEAA@PEBDH@Z"(ptr %t1, ptr @.str.3, i32 2)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  %t4 = call ptr @"??0Str@ll@@QEAA@PEBD@Z"(ptr %t3, ptr @.str.4)
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$Vec@UStr@ll@@@ll@@QEAA@V?$initializer_list@UStr@ll@@@std@@@Z"(ptr %v102, ptr %m2)
  %t7 = getelementptr inbounds i8, ptr %v102, i64 32
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v102, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?t7@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %v104 = alloca [68 x i8], align 4
  %t0 = call ptr @"??0Str@ll@@QEAA@PEBD@Z"(ptr %m2, ptr @.str.5)
  store i32 1, ptr %m3, align 4
  %t1 = call ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@AEBUStr@1@AEBH@Z"(ptr %m1, ptr %m2, ptr %m3)
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  %t3 = call ptr @"??0Str@ll@@QEAA@PEBD@Z"(ptr %m4, ptr @.str.6)
  store i32 2, ptr %m5, align 4
  %t4 = call ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@AEBUStr@1@AEBH@Z"(ptr %t2, ptr %m4, ptr %m5)
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$Vec@U?$Pair@UStr@ll@@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Pair@UStr@ll@@H@ll@@@std@@@Z"(ptr %v104, ptr %m6)
  %t7 = getelementptr inbounds i8, ptr %v104, i64 64
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %v104, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %v104, i64 %t16
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t14, %t19
  ret i32 %t20
}

define dso_local i32 @"?t8@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [80 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [36 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [36 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [16 x i8], align 8
  %v106 = alloca [324 x i8], align 4
  store i32 1, ptr %m2, align 4
  store i32 1, ptr %m5, align 4
  %t0 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m5, ptr %m4, align 8
  %t1 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m4, i64 16, i1 false)
  %t2 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m3, ptr %m6)
  %t3 = call ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@AEBHAEBU?$Vec@H@1@@Z"(ptr %m1, ptr %m2, ptr %m3)
  %t4 = getelementptr inbounds i8, ptr %m1, i64 40
  store i32 2, ptr %m7, align 4
  store i32 3, ptr %m10, align 4
  store ptr %m10, ptr %m9, align 8
  %t5 = getelementptr inbounds i8, ptr %m9, i64 8
  store i64 1, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t6 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m8, ptr %m11)
  %t7 = call ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@AEBHAEBU?$Vec@H@1@@Z"(ptr %t4, ptr %m7, ptr %m8)
  store ptr %m1, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m0, i64 16, i1 false)
  %t9 = call ptr @"??0?$Vec@U?$Pair@HU?$Vec@H@ll@@@ll@@@ll@@QEAA@V?$initializer_list@U?$Pair@HU?$Vec@H@ll@@@ll@@@std@@@Z"(ptr %v106, ptr %m12)
  %t10 = getelementptr inbounds i8, ptr %v106, i64 320
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 40
  %t15 = getelementptr inbounds i8, ptr %v106, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = getelementptr inbounds i8, ptr %t16, i64 32
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = add nsw i32 %t12, %t19
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 40
  %t23 = getelementptr inbounds i8, ptr %v106, i64 %t22
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t20, %t28
  ret i32 %t29
}

define dso_local i32 @"?t9@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [584 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [72 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [36 x i8], align 4
  %m13 = alloca [16 x i8], align 8
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [16 x i8], align 8
  %m16 = alloca [16 x i8], align 8
  %m17 = alloca [16 x i8], align 8
  %v108 = alloca [2340 x i8], align 4
  store i32 1, ptr %m5, align 4
  %t0 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m5, ptr %m4, align 8
  %t1 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m4, i64 16, i1 false)
  %t2 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m3, ptr %m6)
  %t3 = getelementptr inbounds i8, ptr %m3, i64 36
  store i32 3, ptr %m8, align 4
  store ptr %m8, ptr %m7, align 8
  %t4 = getelementptr inbounds i8, ptr %m7, i64 8
  store i64 1, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m7, i64 16, i1 false)
  %t5 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t3, ptr %m9)
  store ptr %m3, ptr %m2, align 8
  %t6 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m2, i64 16, i1 false)
  %t7 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@H@ll@@@std@@@Z"(ptr %m1, ptr %m10)
  %t8 = getelementptr inbounds i8, ptr %m1, i64 292
  store i32 4, ptr %m14, align 4
  store ptr %m14, ptr %m13, align 8
  %t9 = getelementptr inbounds i8, ptr %m13, i64 8
  store i64 1, ptr %t9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m15, ptr align 8 %m13, i64 16, i1 false)
  %t10 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m12, ptr %m15)
  store ptr %m12, ptr %m11, align 8
  %t11 = getelementptr inbounds i8, ptr %m11, i64 8
  store i64 1, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m16, ptr align 8 %m11, i64 16, i1 false)
  %t12 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@H@ll@@@std@@@Z"(ptr %t8, ptr %m16)
  store ptr %m1, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m17, ptr align 8 %m0, i64 16, i1 false)
  %t14 = call ptr @"??0?$Vec@U?$Vec@U?$Vec@H@ll@@@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@U?$Vec@H@ll@@@ll@@@std@@@Z"(ptr %v108, ptr %m17)
  %t15 = getelementptr inbounds i8, ptr %v108, i64 2336
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 292
  %t20 = getelementptr inbounds i8, ptr %v108, i64 %t19
  %t21 = getelementptr inbounds i8, ptr %t20, i64 288
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t17, %t23
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 292
  %t27 = getelementptr inbounds i8, ptr %v108, i64 %t26
  %t28 = sext i32 0 to i64
  %t29 = mul i64 %t28, 36
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t24, %t34
  ret i32 %t35
}

define dso_local i32 @"?t10@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %v110 = alloca [2 x [36 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 72, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v110, ptr %m2)
  %t4 = getelementptr inbounds i8, ptr %v110, i64 36
  store i32 4, ptr %m4, align 4
  store ptr %m4, ptr %m3, align 8
  %t5 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 1, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t6 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t4, ptr %m5)
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 36
  %t9 = getelementptr inbounds i8, ptr %v110, i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 32
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 36
  %t15 = getelementptr inbounds i8, ptr %v110, i64 %t14
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t12, %t19
  ret i32 %t20
}

define dso_local i32 @"?t11@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [72 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %v112 = alloca [292 x i8], align 4
  %t0 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %m1)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 36
  store i32 1, ptr %m3, align 4
  store ptr %m3, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t3 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t1, ptr %m4)
  store ptr %m1, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@H@ll@@@std@@@Z"(ptr %v112, ptr %m5)
  %t6 = getelementptr inbounds i8, ptr %v112, i64 288
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 36
  %t11 = getelementptr inbounds i8, ptr %v112, i64 %t10
  %t12 = getelementptr inbounds i8, ptr %t11, i64 32
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t8, %t14
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 36
  %t18 = getelementptr inbounds i8, ptr %v112, i64 %t17
  %t19 = getelementptr inbounds i8, ptr %t18, i64 32
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

define dso_local i32 @"?t12@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [292 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [72 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %v114 = alloca [292 x i8], align 4
  %t0 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %v114)
  store i32 1, ptr %m4, align 4
  %t1 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t1, align 4
  store ptr %m4, ptr %m3, align 8
  %t2 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 2, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t3 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m2, ptr %m5)
  %t4 = getelementptr inbounds i8, ptr %m2, i64 36
  store i32 3, ptr %m7, align 4
  store ptr %m7, ptr %m6, align 8
  %t5 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 1, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t6 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t4, ptr %m8)
  store ptr %m2, ptr %m1, align 8
  %t7 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m1, i64 16, i1 false)
  %t8 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@H@ll@@@std@@@Z"(ptr %m0, ptr %m9)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v114, ptr align 4 %m0, i64 292, i1 false)
  %t9 = getelementptr inbounds i8, ptr %v114, i64 288
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 36
  %t14 = getelementptr inbounds i8, ptr %v114, i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 32
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t11, %t17
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 36
  %t21 = getelementptr inbounds i8, ptr %v114, i64 %t20
  %t22 = getelementptr inbounds i8, ptr %t21, i64 32
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t18, %t23
  ret i32 %t24
}

define internal i32 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v117 = alloca ptr, align 8
  store ptr %a0, ptr %v117, align 8
  %t0 = load ptr, ptr %v117, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 288
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %v117, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 36
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 32
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t3, %t10
  ret i32 %t11
}

define dso_local i32 @"?t13@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [292 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [72 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [12 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [292 x i8], align 4
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [36 x i8], align 4
  %m14 = alloca [16 x i8], align 8
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [16 x i8], align 8
  %m17 = alloca [16 x i8], align 8
  %v116 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v116, ptr align 1 %m0, i64 1, i1 false)
  store i32 1, ptr %m5, align 4
  %t0 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m5, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m5, ptr %m4, align 8
  %t2 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m4, i64 16, i1 false)
  %t3 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m3, ptr %m6)
  %t4 = getelementptr inbounds i8, ptr %m3, i64 36
  store i32 3, ptr %m8, align 4
  store ptr %m8, ptr %m7, align 8
  %t5 = getelementptr inbounds i8, ptr %m7, i64 8
  store i64 1, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m7, i64 16, i1 false)
  %t6 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t4, ptr %m9)
  store ptr %m3, ptr %m2, align 8
  %t7 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m2, i64 16, i1 false)
  %t8 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@H@ll@@@std@@@Z"(ptr %m1, ptr %m10)
  %t9 = call i32 @"lambda.0"(ptr %v116, ptr %m1)
  store i32 4, ptr %m15, align 4
  store ptr %m15, ptr %m14, align 8
  %t10 = getelementptr inbounds i8, ptr %m14, i64 8
  store i64 1, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m16, ptr align 8 %m14, i64 16, i1 false)
  %t11 = call ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m13, ptr %m16)
  store ptr %m13, ptr %m12, align 8
  %t12 = getelementptr inbounds i8, ptr %m12, i64 8
  store i64 1, ptr %t12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m17, ptr align 8 %m12, i64 16, i1 false)
  %t13 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@H@ll@@@std@@@Z"(ptr %m11, ptr %m17)
  %t14 = call i32 @"lambda.0"(ptr %v116, ptr %m11)
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

define dso_local i32 @"?t14@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v119 = alloca [16 x i8], align 8
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 16
  store i32 3, ptr %m2, align 4
  store ptr %m2, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i64 1, ptr %t3, align 8
  store ptr %m0, ptr %v119, align 8
  %t4 = getelementptr inbounds i8, ptr %v119, i64 8
  store i64 2, ptr %t4, align 8
  %t5 = call i64 @"?size@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBA_KXZ"(ptr %v119)
  %t6 = trunc i64 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %v119)
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 16
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t11)
  %t13 = trunc i64 %t12 to i32
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t7, %t14
  %t16 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %v119)
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 16
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t19)
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t15, %t24
  ret i32 %t25
}

define dso_local i32 @"?t15@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v121 = alloca [136 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  store i32 3, ptr %m3, align 4
  store ptr %m3, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i64 1, ptr %t3, align 8
  store ptr %m1, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0?$Vec@V?$initializer_list@H@std@@@ll@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %v121, ptr %m4)
  %t6 = getelementptr inbounds i8, ptr %v121, i64 128
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define dso_local i32 @"?t16@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v123 = alloca [200 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 24, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 4, ptr %m3, align 4
  store ptr %m3, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$Vec@US@ll@@@ll@@QEAA@V?$initializer_list@US@ll@@@std@@@Z"(ptr %v123, ptr %m4)
  %t7 = getelementptr inbounds i8, ptr %v123, i64 192
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 24
  %t12 = getelementptr inbounds i8, ptr %v123, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?t17@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [136 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %v125 = alloca [548 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 1, ptr %m3, align 4
  %t0 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  store ptr %m3, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t4 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@V?$initializer_list@UP@ll@@@std@@@Z"(ptr %m1, ptr %m4)
  %t5 = getelementptr inbounds i8, ptr %m1, i64 68
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 8, i1 false)
  store i32 5, ptr %m6, align 4
  %t6 = getelementptr inbounds i8, ptr %m6, i64 4
  store i32 6, ptr %t6, align 4
  store ptr %m6, ptr %m5, align 8
  %t7 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 1, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t8 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@V?$initializer_list@UP@ll@@@std@@@Z"(ptr %t5, ptr %m7)
  store ptr %m1, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m0, i64 16, i1 false)
  %t10 = call ptr @"??0?$Vec@U?$Vec@UP@ll@@@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@UP@ll@@@ll@@@std@@@Z"(ptr %v125, ptr %m8)
  %t11 = getelementptr inbounds i8, ptr %v125, i64 544
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 68
  %t16 = getelementptr inbounds i8, ptr %v125, i64 %t15
  %t17 = getelementptr inbounds i8, ptr %t16, i64 64
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = add nsw i32 %t13, %t19
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 68
  %t23 = getelementptr inbounds i8, ptr %v125, i64 %t22
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t20, %t28
  ret i32 %t29
}

define dso_local i32 @"?t18@tests@ll@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [76 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [68 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %v127 = alloca [612 x i8], align 4
  store i32 1, ptr %m3, align 4
  store i32 2, ptr %m4, align 4
  %t0 = call ptr @"??0?$Pair@HH@ll@@QEAA@AEBH0@Z"(ptr %m2, ptr %m3, ptr %m4)
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 8, i1 false)
  store i32 3, ptr %m7, align 4
  %t1 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m7, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 5, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 6, ptr %t3, align 4
  store ptr %m7, ptr %m6, align 8
  %t4 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 2, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t5 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@V?$initializer_list@UP@ll@@@std@@@Z"(ptr %m5, ptr %m8)
  %t6 = call ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@AEBU?$Pair@HH@1@AEBU?$Vec@UP@ll@@@1@@Z"(ptr %m1, ptr %m2, ptr %m5)
  store ptr %m1, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m0, i64 16, i1 false)
  %t8 = call ptr @"??0?$Vec@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@ll@@QEAA@V?$initializer_list@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@std@@@Z"(ptr %v127, ptr %m9)
  %t9 = getelementptr inbounds i8, ptr %v127, i64 608
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 76
  %t14 = getelementptr inbounds i8, ptr %v127, i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 64
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t11, %t18
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 76
  %t22 = getelementptr inbounds i8, ptr %v127, i64 %t21
  %t23 = getelementptr inbounds i8, ptr %t22, i64 8
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t19, %t28
  ret i32 %t29
}

define dso_local i32 @"?h@lm@@YAHV?$initializer_list@US@lm@@@std@@@Z"(ptr %a0) {
L0:
  %v176 = alloca ptr, align 8
  store ptr %a0, ptr %v176, align 8
  %t0 = load ptr, ptr %v176, align 8
  %t1 = call ptr @"?begin@?$initializer_list@US@lm@@@std@@QEBAPEBUS@lm@@XZ"(ptr %t0)
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 24
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t5)
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  ret i32 %t10
}

define dso_local i32 @"?h2@lm@@YAHV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %a0) {
L0:
  %v178 = alloca ptr, align 8
  store ptr %a0, ptr %v178, align 8
  %t0 = load ptr, ptr %v178, align 8
  %t1 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t0)
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 16
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t4)
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  ret i32 %t9
}

define dso_local i32 @"?t0@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v182 = alloca [4 x i8], align 4
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  store i32 3, ptr %m3, align 4
  store ptr %m3, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i64 1, ptr %t3, align 8
  store ptr %m1, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0?$V1@V?$initializer_list@H@std@@@lm@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %v182, ptr %m4)
  %t6 = load i32, ptr %v182, align 4
  ret i32 %t6
}

define dso_local i32 @"?t1@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v184 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 24, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 4, ptr %m3, align 4
  store ptr %m3, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$V1@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %v184, ptr %m4)
  %t7 = load i32, ptr %v184, align 4
  ret i32 %t7
}

define dso_local i32 @"?t2@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v186 = alloca [4 x i8], align 4
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  store i32 3, ptr %m3, align 4
  store ptr %m3, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i64 1, ptr %t3, align 8
  store ptr %m1, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0?$V2@V?$initializer_list@H@std@@@lm@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %v186, ptr %m4)
  %t6 = load i32, ptr %v186, align 4
  ret i32 %t6
}

define dso_local i32 @"?t3@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v188 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 24, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 4, ptr %m3, align 4
  store ptr %m3, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$V2@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %v188, ptr %m4)
  %t7 = load i32, ptr %v188, align 4
  ret i32 %t7
}

define dso_local i32 @"?t4@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v190 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 24, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 4, ptr %m3, align 4
  store ptr %m3, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$V3@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %v190, ptr %m4)
  %t7 = load i32, ptr %v190, align 4
  ret i32 %t7
}

define dso_local i32 @"?t5@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v192 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 24, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 4, ptr %m3, align 4
  store ptr %m3, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$V4@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %v192, ptr %m4)
  %t7 = load i32, ptr %v192, align 4
  ret i32 %t7
}

define dso_local i32 @"?t6@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v194 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 24, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 4, ptr %m3, align 4
  store ptr %m3, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0H@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %v194, ptr %m4)
  %t7 = load i32, ptr %v194, align 4
  ret i32 %t7
}

define dso_local i32 @"?t7@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 24, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 4, ptr %m3, align 4
  store ptr %m3, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  %t6 = call i32 @"?h@lm@@YAHV?$initializer_list@US@lm@@@std@@@Z"(ptr %m0)
  ret i32 %t6
}

define dso_local i32 @"?t8@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  store i32 3, ptr %m3, align 4
  store ptr %m3, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i64 1, ptr %t3, align 8
  store ptr %m1, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t4, align 8
  %t5 = call i32 @"?h2@lm@@YAHV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %m0)
  ret i32 %t5
}

define dso_local i32 @"?t9@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %v198 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0?$V1@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %v198, ptr %m3)
  %t4 = load i32, ptr %v198, align 4
  ret i32 %t4
}

define dso_local i32 @"?t10@tests@lm@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %v200 = alloca [4 x i8], align 4
  store i32 1, ptr %m3, align 4
  %t0 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m3, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t2 = call ptr @"??0?$V1@H@lm@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m1, ptr %m4)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 3, ptr %m6, align 4
  store ptr %m6, ptr %m5, align 8
  %t4 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 1, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t5 = call ptr @"??0?$V1@H@lm@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t3, ptr %m7)
  store ptr %m1, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m0, i64 16, i1 false)
  %t7 = call ptr @"??0?$V1@U?$V1@H@lm@@@lm@@QEAA@V?$initializer_list@U?$V1@H@lm@@@std@@@Z"(ptr %v200, ptr %m8)
  %t8 = load i32, ptr %v200, align 4
  ret i32 %t8
}

define dso_local i32 @"?sum@lp@@YAHAEBUDeep@1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v277 = alloca ptr, align 8
  %v279 = alloca i32, align 4
  %v280 = alloca ptr, align 8
  %v281 = alloca i32, align 4
  store ptr %a0, ptr %v277, align 8
  %t0 = load ptr, ptr %v277, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v279, align 4
  %t2 = load ptr, ptr %v277, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t3)
  store ptr %t4, ptr %m0, align 8
  %t5 = call ptr @"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t3)
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  store ptr %t9, ptr %v280, align 8
  %t10 = load ptr, ptr %v280, align 8
  %t11 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t10)
  store ptr %t11, ptr %m2, align 8
  %t12 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t10)
  store ptr %t12, ptr %m3, align 8
  br label %L5
L5:
  %t13 = load ptr, ptr %m2, align 8
  %t14 = load ptr, ptr %m3, align 8
  %t15 = icmp ne ptr %t13, %t14
  br i1 %t15, label %L6, label %L8
L6:
  %t16 = load ptr, ptr %m2, align 8
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %v281, align 4
  %t18 = load i32, ptr %v279, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = load i32, ptr %v281, align 4
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v279, align 4
  br label %L7
L7:
  %t22 = load ptr, ptr %m2, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store ptr %t23, ptr %m2, align 8
  br label %L5
L8:
  br label %L3
L3:
  %t24 = load ptr, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 16
  store ptr %t25, ptr %m0, align 8
  br label %L1
L4:
  %t26 = load i32, ptr %v279, align 4
  ret i32 %t26
}

define dso_local i32 @"?sumv@lp@@YAHV?$initializer_list@UDeep@lp@@@std@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v282 = alloca ptr, align 8
  %v284 = alloca i32, align 4
  %v285 = alloca ptr, align 8
  store ptr %a0, ptr %v282, align 8
  store i32 0, ptr %v284, align 4
  %t0 = load ptr, ptr %v282, align 8
  %t1 = call ptr @"?begin@?$initializer_list@UDeep@lp@@@std@@QEBAPEBUDeep@lp@@XZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@UDeep@lp@@@std@@QEBAPEBUDeep@lp@@XZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v285, align 8
  %t7 = load i32, ptr %v284, align 4
  %t8 = mul nsw i32 %t7, 7
  %t9 = load ptr, ptr %v285, align 8
  %t10 = call i32 @"?sum@lp@@YAHAEBUDeep@1@@Z"(ptr %t9)
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v284, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 24
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v284, align 4
  ret i32 %t14
}

define dso_local void @"?ret@lp@@YA?AU?$Lst@UDeep@lp@@@1@XZ"(ptr sret([8 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [32 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m3, align 4
  %t1 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 3, ptr %t1, align 4
  store ptr %m3, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 16
  store i32 4, ptr %m4, align 4
  store ptr %m4, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m2, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 2, ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t6, i8 0, i64 24, i1 false)
  store i32 5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store ptr null, ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store i64 0, ptr %t8, align 8
  store ptr %m1, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m0, i64 16, i1 false)
  %t10 = call ptr @"??0?$Lst@UDeep@lp@@@lp@@QEAA@V?$initializer_list@UDeep@lp@@@std@@@Z"(ptr %ret, ptr %m5)
  ret void
}

define dso_local i32 @"?t0@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 2, ptr %m2, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 3, ptr %t1, align 4
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 16
  store i32 4, ptr %m3, align 4
  store ptr %m3, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m1, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 2, ptr %t5, align 8
  %t6 = call i32 @"?sum@lp@@YAHAEBUDeep@1@@Z"(ptr %m0)
  ret i32 %t6
}

define dso_local i32 @"?t1@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [32 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m3, align 4
  %t1 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 3, ptr %t1, align 4
  store ptr %m3, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 16
  store i32 4, ptr %m4, align 4
  store ptr %m4, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m2, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 2, ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t6, i8 0, i64 24, i1 false)
  store i32 5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store i32 6, ptr %m6, align 4
  store ptr %m6, ptr %m5, align 8
  %t8 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 1, ptr %t8, align 8
  store ptr %m5, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t7, i64 8
  store i64 1, ptr %t9, align 8
  store ptr %m1, ptr %m0, align 8
  %t10 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t10, align 8
  %t11 = call i32 @"?sumv@lp@@YAHV?$initializer_list@UDeep@lp@@@std@@@Z"(ptr %m0)
  ret i32 %t11
}

define dso_local i32 @"?t2@tests@lp@@YAHXZ"() {
L0:
  %v305 = alloca [16 x i8], align 4
  %t0 = call ptr @"??0Hold@lp@@QEAA@XZ"(ptr %v305)
  %t1 = load i32, ptr %v305, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v305, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?t3@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?ret@lp@@YA?AU?$Lst@UDeep@lp@@@1@XZ"(ptr sret([8 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?t5@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [32 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  store i32 1, ptr %m3, align 4
  %t0 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m3, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 16
  store i32 3, ptr %m4, align 4
  %t3 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 4, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %m4, i64 8
  store i32 5, ptr %t4, align 4
  store ptr %m4, ptr %t2, align 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 8
  store i64 3, ptr %t5, align 8
  store ptr %m2, ptr %m1, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m1, i64 16, i1 false)
  %t7 = call ptr @"??0Over2@lp@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %m0, ptr %m5)
  %t8 = load i32, ptr %m0, align 4
  %t9 = mul nsw i32 %t8, 10
  store i32 1, ptr %m8, align 4
  %t10 = getelementptr inbounds i8, ptr %m8, i64 4
  store i32 2, ptr %t10, align 4
  store ptr %m8, ptr %m7, align 8
  %t11 = getelementptr inbounds i8, ptr %m7, i64 8
  store i64 2, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m7, i64 16, i1 false)
  %t12 = call ptr @"??0Over2@lp@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m6, ptr %m9)
  %t13 = load i32, ptr %m6, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?t6@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [32 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %v309 = alloca ptr, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m3, align 4
  %t2 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 3, ptr %t2, align 4
  store ptr %m3, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 16
  store i32 4, ptr %m4, align 4
  store ptr %m4, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i64 1, ptr %t5, align 8
  store ptr %m2, ptr %t1, align 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 2, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t7, i8 0, i64 24, i1 false)
  store i32 5, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store ptr null, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i64 0, ptr %t9, align 8
  store ptr %m1, ptr %m0, align 8
  %t10 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m0, i64 16, i1 false)
  %t11 = call ptr @"??0?$Lst@UDeep@lp@@@lp@@QEAA@V?$initializer_list@UDeep@lp@@@std@@@Z"(ptr %t0, ptr %m5)
  store ptr %t0, ptr %v309, align 8
  %t12 = load ptr, ptr %v309, align 8
  %t13 = load i32, ptr %t12, align 4
  ret i32 %t13
}

define dso_local i32 @"?t7@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [48 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %v311 = alloca [2 x [8 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v311, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0?$Lst@US@lp@@@lp@@QEAA@V?$initializer_list@US@lp@@@std@@@Z"(ptr %v311, ptr %m3)
  %t4 = getelementptr inbounds i8, ptr %v311, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %m5, i8 0, i64 24, i1 false)
  store i32 1, ptr %m5, align 4
  %t5 = getelementptr inbounds i8, ptr %m5, i64 8
  store i32 2, ptr %m6, align 4
  store ptr %m6, ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  store i64 1, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %m5, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t7, i8 0, i64 24, i1 false)
  store i32 3, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 4, ptr %m7, align 4
  store ptr %m7, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i64 1, ptr %t9, align 8
  store ptr %m5, ptr %m4, align 8
  %t10 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 2, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m4, i64 16, i1 false)
  %t11 = call ptr @"??0?$Lst@US@lp@@@lp@@QEAA@V?$initializer_list@US@lp@@@std@@@Z"(ptr %t4, ptr %m8)
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %v311, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr %v311, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t16, %t20
  ret i32 %t21
}

define dso_local i32 @"?t8@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [24 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [48 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %v313 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 24, i1 false)
  store i32 1, ptr %m3, align 4
  %t0 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 2, ptr %m4, align 4
  store ptr %m4, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  store ptr %m3, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m2, i64 16, i1 false)
  %t3 = call ptr @"??0?$Lst@US@lp@@@lp@@QEAA@V?$initializer_list@US@lp@@@std@@@Z"(ptr %m1, ptr %m5)
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %m7, i8 0, i64 24, i1 false)
  store i32 1, ptr %m7, align 4
  %t5 = getelementptr inbounds i8, ptr %m7, i64 8
  store i32 2, ptr %m8, align 4
  store ptr %m8, ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  store i64 1, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %m7, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t7, i8 0, i64 24, i1 false)
  store i32 3, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 4, ptr %m9, align 4
  store ptr %m9, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i64 1, ptr %t9, align 8
  store ptr %m7, ptr %m6, align 8
  %t10 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 2, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m6, i64 16, i1 false)
  %t11 = call ptr @"??0?$Lst@US@lp@@@lp@@QEAA@V?$initializer_list@US@lp@@@std@@@Z"(ptr %t4, ptr %m10)
  store ptr %m1, ptr %m0, align 8
  %t12 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m0, i64 16, i1 false)
  %t13 = call ptr @"??0?$Lst@U?$Lst@US@lp@@@lp@@@lp@@QEAA@V?$initializer_list@U?$Lst@US@lp@@@lp@@@std@@@Z"(ptr %v313, ptr %m11)
  %t14 = load i32, ptr %v313, align 4
  ret i32 %t14
}

define dso_local i32 @"?t9@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %t0 = load atomic i32, ptr @"static.315.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.315.0.guard")
  %t4 = load atomic i32, ptr @"static.315.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v315 = getelementptr inbounds i8, ptr @"static.315.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store i64 1, ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t8, i8 0, i64 24, i1 false)
  store i32 3, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 4, ptr %m3, align 4
  store ptr %m3, ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i64 1, ptr %t10, align 8
  store ptr %m1, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t12 = call ptr @"??0?$Lst@US@lp@@@lp@@QEAA@V?$initializer_list@US@lp@@@std@@@Z"(ptr %v315, ptr %m4)
  call void @_Init_thread_footer(ptr @"static.315.0.guard")
  br label %L3
L3:
  %t13 = load i32, ptr @"static.315.0", align 4
  ret i32 %t13
}

define internal i32 @"lambda.1"(ptr %closure, i64 %a0, i64 %a1) {
L0:
  %v318 = alloca [8 x i8], align 4
  %v319 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v318, align 4
  store i64 %a1, ptr %v319, align 4
  %t0 = load i32, ptr %v318, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v319, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?t10@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [48 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [48 x i8], align 8
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [16 x i8], align 8
  %v317 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v317, ptr align 1 %m0, i64 1, i1 false)
  store i32 1, ptr %m4, align 4
  store ptr %m4, ptr %m3, align 8
  %t0 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 1, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m3, i64 16
  store i32 2, ptr %m5, align 4
  store ptr %m5, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 1, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m3, i64 32
  store i32 3, ptr %m6, align 4
  store ptr %m6, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m3, ptr %m2, align 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 3, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m2, i64 16, i1 false)
  %t6 = call ptr @"??0?$Lst@V?$initializer_list@H@std@@@lp@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %m1, ptr %m7)
  %t7 = load i64, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m10, i8 0, i64 24, i1 false)
  store i32 1, ptr %m10, align 4
  %t8 = getelementptr inbounds i8, ptr %m10, i64 8
  store i32 2, ptr %m11, align 4
  store ptr %m11, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i64 1, ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %m10, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t10, i8 0, i64 24, i1 false)
  store i32 3, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  store i32 4, ptr %m12, align 4
  store ptr %m12, ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  store i64 1, ptr %t12, align 8
  store ptr %m10, ptr %m9, align 8
  %t13 = getelementptr inbounds i8, ptr %m9, i64 8
  store i64 2, ptr %t13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m13, ptr align 8 %m9, i64 16, i1 false)
  %t14 = call ptr @"??0?$Lst@US@lp@@@lp@@QEAA@V?$initializer_list@US@lp@@@std@@@Z"(ptr %m8, ptr %m13)
  %t15 = load i64, ptr %m8, align 4
  %t16 = call i32 @"lambda.1"(ptr %v317, i64 %t15, i64 %t7)
  ret i32 %t16
}

define dso_local i32 @"?t11@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [32 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %v321 = alloca [8 x i8], align 4
  %v322 = alloca [16 x i8], align 8
  %v323 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 24, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 4, ptr %m3, align 4
  store ptr %m3, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 1, ptr %t4, align 8
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$Lst@US@lp@@@lp@@QEAA@V?$initializer_list@US@lp@@@std@@@Z"(ptr %v321, ptr %m4)
  store i32 1, ptr %m5, align 4
  %t7 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t7, align 4
  store ptr %m5, ptr %v322, align 8
  %t8 = getelementptr inbounds i8, ptr %v322, i64 8
  store i64 2, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %v322, i64 16, i1 false)
  %t9 = getelementptr inbounds i8, ptr %m7, i64 16
  store i32 3, ptr %m8, align 4
  store ptr %m8, ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i64 1, ptr %t10, align 8
  store ptr %m7, ptr %m6, align 8
  %t11 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 2, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m6, i64 16, i1 false)
  %t12 = call ptr @"??0?$Lst@V?$initializer_list@H@std@@@lp@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %v323, ptr %m9)
  %t13 = load i32, ptr %v321, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = load i32, ptr %v323, align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define dso_local i32 @"?t12@tests@lp@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %v325 = alloca [72 x i8], align 8
  %v326 = alloca [200 x i8], align 8
  %t0 = call ptr @"??0?$Vec@PEAU?$Pair@HU?$Lst@US@lp@@@lp@@@lp@@@lp@@QEAA@XZ"(ptr %v325)
  %t1 = call ptr @"??0Str@lp@@QEAA@PEBD@Z"(ptr %m2, ptr @.str.7)
  store i32 1, ptr %m4, align 4
  %t2 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t2, align 4
  store ptr %m4, ptr %m3, align 8
  %t3 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 2, ptr %t3, align 8
  %t4 = call ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@AEBUStr@1@AEBV?$initializer_list@H@std@@@Z"(ptr %m1, ptr %m2, ptr %m3)
  %t5 = getelementptr inbounds i8, ptr %m1, i64 24
  %t6 = call ptr @"??0Str@lp@@QEAA@PEBDH@Z"(ptr %m5, ptr @.str.8, i32 1)
  store i32 3, ptr %m7, align 4
  store ptr %m7, ptr %m6, align 8
  %t7 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 1, ptr %t7, align 8
  %t8 = call ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@AEBUStr@1@AEBV?$initializer_list@H@std@@@Z"(ptr %t5, ptr %m5, ptr %m6)
  store ptr %m1, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m0, i64 16, i1 false)
  %t10 = call ptr @"??0?$Vec@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@lp@@QEAA@V?$initializer_list@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@std@@@Z"(ptr %v326, ptr %m8)
  %t11 = getelementptr inbounds i8, ptr %v325, i64 64
  %t12 = load i32, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v326, i64 192
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t12, %t15
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 24
  %t19 = getelementptr inbounds i8, ptr %v326, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t16, %t20
  ret i32 %t21
}

define dso_local i32 @"?fm@lq@@YAHUM1@1@@Z"(i32 %a0) {
L0:
  %v440 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v440, align 4
  %t0 = load i32, ptr %v440, align 4
  ret i32 %t0
}

define dso_local i32 @"?t0@tests@lq@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [4 x i8], align 4
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0M1@lq@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  %t4 = mul nsw i32 %t3, 1000
  store double 0x3FF8000000000000, ptr %m6, align 8
  %t5 = getelementptr inbounds i8, ptr %m6, i64 8
  store double 0x4004000000000000, ptr %t5, align 8
  store ptr %m6, ptr %m5, align 8
  %t6 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 2, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t7 = call ptr @"??0M1@lq@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m4, ptr %m7)
  %t8 = load i32, ptr %m4, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t4, %t9
  store ptr @.str.9, ptr %m10, align 8
  %t11 = getelementptr inbounds i8, ptr %m10, i64 8
  store ptr @.str.10, ptr %t11, align 8
  store ptr %m10, ptr %m9, align 8
  %t12 = getelementptr inbounds i8, ptr %m9, i64 8
  store i64 2, ptr %t12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t13 = call ptr @"??0M1@lq@@QEAA@V?$initializer_list@PEBD@std@@@Z"(ptr %m8, ptr %m11)
  %t14 = load i32, ptr %m8, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t10, %t15
  %t17 = call ptr @"??0M1@lq@@QEAA@HH@Z"(ptr %m12, i32 1, i32 2)
  %t18 = load i32, ptr %m12, align 4
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define dso_local i32 @"?t1@tests@lq@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %v445 = alloca [4 x i8], align 4
  %v446 = alloca [4 x i8], align 4
  store ptr @.str.11, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr @.str.12, ptr %t0, align 8
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0M2@lq@@QEAA@V?$initializer_list@PEBD@std@@@Z"(ptr %v445, ptr %m2)
  store ptr @.str.13, ptr %m4, align 8
  store ptr %m4, ptr %m3, align 8
  %t3 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 1, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t4 = call ptr @"??0M2@lq@@QEAA@V?$initializer_list@PEBD@std@@@Z"(ptr %v446, ptr %m5)
  %t5 = load i32, ptr %v445, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i32, ptr %v446, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?t2@tests@lq@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %v448 = alloca [4 x i8], align 4
  %v449 = alloca [4 x i8], align 4
  %v450 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Str@lq@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.14)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = call ptr @"??0Str@lq@@QEAA@PEBD@Z"(ptr %t1, ptr @.str.15)
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0M3@lq@@QEAA@V?$initializer_list@UStr@lq@@@std@@@Z"(ptr %v448, ptr %m2)
  store i32 1, ptr %m4, align 4
  %t5 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %m4, i64 8
  store i32 3, ptr %t6, align 4
  store ptr %m4, ptr %m3, align 8
  %t7 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 3, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t8 = call ptr @"??0M3@lq@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v449, ptr %m5)
  %t9 = call ptr @"??0M3@lq@@QEAA@AEBU01@@Z"(ptr %v450, ptr %v449)
  %t10 = load i32, ptr %v448, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = load i32, ptr %v449, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v450, align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define dso_local i32 @"?t3@tests@lq@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %v452 = alloca [4 x i8], align 4
  %v453 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0M4@lq@@QEAA@V?$initializer_list@UP@lq@@@std@@H@Z"(ptr %v452, ptr %m2, i32 3)
  store i32 1, ptr %m4, align 4
  %t5 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t5, align 4
  store ptr %m4, ptr %m3, align 8
  %t6 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 2, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t7 = call ptr @"??0M4@lq@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v453, ptr %m5)
  %t8 = load i32, ptr %v452, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v453, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define dso_local i32 @"?t4@tests@lq@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v455 = alloca [4 x i8], align 4
  store i64 1, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t0, align 8
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = call ptr @"??0M5@lq@@QEAA@AEBV?$initializer_list@_J@std@@@Z"(ptr %v455, ptr %m0)
  %t3 = load i32, ptr %v455, align 4
  ret i32 %t3
}

define dso_local i32 @"?t5@tests@lq@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0M1@lq@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"?fm@lq@@YAHUM1@1@@Z"(i32 %t3)
  %t5 = mul nsw i32 %t4, 100
  store double 0x3FF8000000000000, ptr %m6, align 8
  store ptr %m6, ptr %m5, align 8
  %t6 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 1, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t7 = call ptr @"??0M1@lq@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m4, ptr %m7)
  %t8 = load i32, ptr %m4, align 4
  %t9 = call i32 @"?fm@lq@@YAHUM1@1@@Z"(i32 %t8)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t5, %t10
  store ptr @.str.16, ptr %m10, align 8
  store ptr %m10, ptr %m9, align 8
  %t12 = getelementptr inbounds i8, ptr %m9, i64 8
  store i64 1, ptr %t12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t13 = call ptr @"??0M1@lq@@QEAA@V?$initializer_list@PEBD@std@@@Z"(ptr %m8, ptr %m11)
  %t14 = load i32, ptr %m8, align 4
  %t15 = call i32 @"?fm@lq@@YAHUM1@1@@Z"(i32 %t14)
  %t16 = add nsw i32 %t11, %t15
  ret i32 %t16
}

define dso_local i32 @"?t6@tests@lq@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %v458 = alloca [4 x i8], align 4
  %v459 = alloca [4 x i8], align 4
  %v460 = alloca ptr, align 8
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0M6@lq@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v458, ptr %m2)
  store i32 1, ptr %m4, align 4
  store ptr %m4, ptr %m3, align 8
  %t3 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 1, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t4 = call ptr @"??0M6@lq@@QEAA@V?$initializer_list@J@std@@@Z"(ptr %v459, ptr %m5)
  %t5 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 1, ptr %m7, align 4
  %t6 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 2, ptr %t6, align 4
  store ptr %m7, ptr %m6, align 8
  %t7 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 2, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t8 = call ptr @"??0M6@lq@@QEAA@V?$initializer_list@J@std@@@Z"(ptr %t5, ptr %m8)
  store ptr %t5, ptr %v460, align 8
  %t9 = load i32, ptr %v458, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = load i32, ptr %v459, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr %v460, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define dso_local i32 @"?t7@tests@lq@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %v462 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v462, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0M1@lq@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v462, ptr %m2)
  %t3 = getelementptr inbounds i8, ptr %v462, i64 4
  store double 0x3FF8000000000000, ptr %m4, align 8
  store ptr %m4, ptr %m3, align 8
  %t4 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 1, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t5 = call ptr @"??0M1@lq@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t3, ptr %m5)
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v462, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v462, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@tests@ll@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 221
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t1@tests@ll@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 225
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t2@tests@ll@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 223
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t3@tests@ll@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 234
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t4@tests@ll@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 221
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t5@tests@ll@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 2097
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"?t6@tests@ll@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 3101
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"?t7@tests@ll@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 2100
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"?t8@tests@ll@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 223
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"?t9@tests@ll@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 224
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"?t10@tests@ll@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 34
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"?t11@tests@ll@@YAHXZ"()
  %t23 = icmp ne i32 %t22, 201
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = call i32 @"?t12@tests@ll@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 221
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t26 = call i32 @"?t13@tests@ll@@YAHXZ"()
  %t27 = icmp ne i32 %t26, 340
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 14
L28:
  %t28 = call i32 @"?t14@tests@ll@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 223
  br i1 %t29, label %L29, label %L30
L29:
  ret i32 15
L30:
  %t30 = call i32 @"?t15@tests@ll@@YAHXZ"()
  %t31 = icmp ne i32 %t30, 2
  br i1 %t31, label %L31, label %L32
L31:
  ret i32 16
L32:
  %t32 = call i32 @"?t16@tests@ll@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 23
  br i1 %t33, label %L33, label %L34
L33:
  ret i32 17
L34:
  %t34 = call i32 @"?t17@tests@ll@@YAHXZ"()
  %t35 = icmp ne i32 %t34, 226
  br i1 %t35, label %L35, label %L36
L35:
  ret i32 18
L36:
  %t36 = call i32 @"?t18@tests@ll@@YAHXZ"()
  %t37 = icmp ne i32 %t36, 126
  br i1 %t37, label %L37, label %L38
L37:
  ret i32 19
L38:
  %t38 = call i32 @"?t0@tests@lm@@YAHXZ"()
  %t39 = icmp ne i32 %t38, 2
  br i1 %t39, label %L39, label %L40
L39:
  ret i32 20
L40:
  %t40 = call i32 @"?t1@tests@lm@@YAHXZ"()
  %t41 = icmp ne i32 %t40, 2
  br i1 %t41, label %L41, label %L42
L41:
  ret i32 21
L42:
  %t42 = call i32 @"?t2@tests@lm@@YAHXZ"()
  %t43 = icmp ne i32 %t42, 2
  br i1 %t43, label %L43, label %L44
L43:
  ret i32 22
L44:
  %t44 = call i32 @"?t3@tests@lm@@YAHXZ"()
  %t45 = icmp ne i32 %t44, 2
  br i1 %t45, label %L45, label %L46
L45:
  ret i32 23
L46:
  %t46 = call i32 @"?t4@tests@lm@@YAHXZ"()
  %t47 = icmp ne i32 %t46, 2
  br i1 %t47, label %L47, label %L48
L47:
  ret i32 24
L48:
  %t48 = call i32 @"?t5@tests@lm@@YAHXZ"()
  %t49 = icmp ne i32 %t48, 2
  br i1 %t49, label %L49, label %L50
L49:
  ret i32 25
L50:
  %t50 = call i32 @"?t6@tests@lm@@YAHXZ"()
  %t51 = icmp ne i32 %t50, 2
  br i1 %t51, label %L51, label %L52
L51:
  ret i32 26
L52:
  %t52 = call i32 @"?t7@tests@lm@@YAHXZ"()
  %t53 = icmp ne i32 %t52, 4
  br i1 %t53, label %L53, label %L54
L53:
  ret i32 27
L54:
  %t54 = call i32 @"?t8@tests@lm@@YAHXZ"()
  %t55 = icmp ne i32 %t54, 3
  br i1 %t55, label %L55, label %L56
L55:
  ret i32 28
L56:
  %t56 = call i32 @"?t9@tests@lm@@YAHXZ"()
  %t57 = icmp ne i32 %t56, 1
  br i1 %t57, label %L57, label %L58
L57:
  ret i32 29
L58:
  %t58 = call i32 @"?t10@tests@lm@@YAHXZ"()
  %t59 = icmp ne i32 %t58, 2
  br i1 %t59, label %L59, label %L60
L59:
  ret i32 30
L60:
  %t60 = call i32 @"?t0@tests@lp@@YAHXZ"()
  %t61 = icmp ne i32 %t60, 1234
  br i1 %t61, label %L61, label %L62
L61:
  ret i32 31
L62:
  %t62 = call i32 @"?t1@tests@lp@@YAHXZ"()
  %t63 = icmp ne i32 %t62, 8694
  br i1 %t63, label %L63, label %L64
L63:
  ret i32 32
L64:
  %t64 = call i32 @"?t2@tests@lp@@YAHXZ"()
  %t65 = icmp ne i32 %t64, 23
  br i1 %t65, label %L65, label %L66
L65:
  ret i32 33
L66:
  %t66 = call i32 @"?t3@tests@lp@@YAHXZ"()
  %t67 = icmp ne i32 %t66, 2
  br i1 %t67, label %L67, label %L68
L67:
  ret i32 34
L68:
  %t68 = call i32 @"?t5@tests@lp@@YAHXZ"()
  %t69 = icmp ne i32 %t68, 12
  br i1 %t69, label %L69, label %L70
L69:
  ret i32 35
L70:
  %t70 = call i32 @"?t6@tests@lp@@YAHXZ"()
  %t71 = icmp ne i32 %t70, 2
  br i1 %t71, label %L71, label %L72
L71:
  ret i32 36
L72:
  %t72 = call i32 @"?t7@tests@lp@@YAHXZ"()
  %t73 = icmp ne i32 %t72, 12
  br i1 %t73, label %L73, label %L74
L73:
  ret i32 37
L74:
  %t74 = call i32 @"?t8@tests@lp@@YAHXZ"()
  %t75 = icmp ne i32 %t74, 2
  br i1 %t75, label %L75, label %L76
L75:
  ret i32 38
L76:
  %t76 = call i32 @"?t9@tests@lp@@YAHXZ"()
  %t77 = icmp ne i32 %t76, 2
  br i1 %t77, label %L77, label %L78
L77:
  ret i32 39
L78:
  %t78 = call i32 @"?t10@tests@lp@@YAHXZ"()
  %t79 = icmp ne i32 %t78, 23
  br i1 %t79, label %L79, label %L80
L79:
  ret i32 40
L80:
  %t80 = call i32 @"?t11@tests@lp@@YAHXZ"()
  %t81 = icmp ne i32 %t80, 22
  br i1 %t81, label %L81, label %L82
L81:
  ret i32 41
L82:
  %t82 = call i32 @"?t12@tests@lp@@YAHXZ"()
  %t83 = icmp ne i32 %t82, 119
  br i1 %t83, label %L83, label %L84
L83:
  ret i32 42
L84:
  %t84 = call i32 @"?t0@tests@lq@@YAHXZ"()
  %t85 = icmp ne i32 %t84, 1234
  br i1 %t85, label %L85, label %L86
L85:
  ret i32 43
L86:
  %t86 = call i32 @"?t1@tests@lq@@YAHXZ"()
  %t87 = icmp ne i32 %t86, 22
  br i1 %t87, label %L87, label %L88
L87:
  ret i32 44
L88:
  %t88 = call i32 @"?t2@tests@lq@@YAHXZ"()
  %t89 = icmp ne i32 %t88, 1212
  br i1 %t89, label %L89, label %L90
L89:
  ret i32 45
L90:
  %t90 = call i32 @"?t3@tests@lq@@YAHXZ"()
  %t91 = icmp ne i32 %t90, 13
  br i1 %t91, label %L91, label %L92
L91:
  ret i32 46
L92:
  %t92 = call i32 @"?t4@tests@lq@@YAHXZ"()
  %t93 = icmp ne i32 %t92, 1
  br i1 %t93, label %L93, label %L94
L93:
  ret i32 47
L94:
  %t94 = call i32 @"?t5@tests@lq@@YAHXZ"()
  %t95 = icmp ne i32 %t94, 123
  br i1 %t95, label %L95, label %L96
L95:
  ret i32 48
L96:
  %t96 = call i32 @"?t6@tests@lq@@YAHXZ"()
  %t97 = icmp ne i32 %t96, 122
  br i1 %t97, label %L97, label %L98
L97:
  ret i32 49
L98:
  %t98 = call i32 @"?t7@tests@lq@@YAHXZ"()
  %t99 = icmp ne i32 %t98, 12
  br i1 %t99, label %L99, label %L100
L99:
  ret i32 50
L100:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v42, align 8
  %t4 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  store ptr %t4, ptr %m0, align 8
  %t5 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  store ptr %t9, ptr %v51, align 8
  %t10 = load ptr, ptr %v51, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 32
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %t14, align 4
  %t17 = sext i32 %t15 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t12, i64 %t18
  store i32 %t11, ptr %t19, align 4
  br label %L3
L3:
  %t20 = load ptr, ptr %m0, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  store ptr %t21, ptr %m0, align 8
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$Vec@H@ll@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@H@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 36
  %t4 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 72
  %t6 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 108
  %t8 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 144
  %t10 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t1, i64 180
  %t12 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 216
  %t14 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t1, i64 252
  %t16 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t1, i64 288
  store i32 0, ptr %t17, align 4
  %t18 = load ptr, ptr %v42, align 8
  %t19 = call ptr @"?begin@?$initializer_list@U?$Vec@H@ll@@@std@@QEBAPEBU?$Vec@H@ll@@XZ"(ptr %t18)
  store ptr %t19, ptr %m0, align 8
  %t20 = call ptr @"?end@?$initializer_list@U?$Vec@H@ll@@@std@@QEBAPEBU?$Vec@H@ll@@XZ"(ptr %t18)
  store ptr %t20, ptr %m1, align 8
  br label %L1
L1:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load ptr, ptr %m1, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L2, label %L4
L2:
  %t24 = load ptr, ptr %m0, align 8
  store ptr %t24, ptr %v51, align 8
  %t25 = load ptr, ptr %v51, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 288
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %t28, align 4
  %t31 = sext i32 %t29 to i64
  %t32 = mul i64 %t31, 36
  %t33 = getelementptr inbounds i8, ptr %t26, i64 %t32
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t33, ptr align 4 %t25, i64 36, i1 false)
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 36
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  %t36 = load ptr, ptr %this.addr, align 8
  ret ptr %t36
}

$"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@H@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@V?$initializer_list@UP@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v42, align 8
  %t4 = call ptr @"?begin@?$initializer_list@UP@ll@@@std@@QEBAPEBUP@ll@@XZ"(ptr %t3)
  store ptr %t4, ptr %m0, align 8
  %t5 = call ptr @"?end@?$initializer_list@UP@ll@@@std@@QEBAPEBUP@ll@@XZ"(ptr %t3)
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  store ptr %t9, ptr %v51, align 8
  %t10 = load ptr, ptr %v51, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 64
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  %t16 = sext i32 %t14 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %t11, i64 %t17
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t18, ptr align 4 %t10, i64 8, i1 false)
  br label %L3
L3:
  %t19 = load ptr, ptr %m0, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store ptr %t20, ptr %m0, align 8
  br label %L1
L4:
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0?$Vec@UP@ll@@@ll@@QEAA@V?$initializer_list@UP@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@UQ@ll@@@ll@@QEAA@V?$initializer_list@UQ@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 96
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v42, align 8
  %t4 = call ptr @"?begin@?$initializer_list@UQ@ll@@@std@@QEBAPEBUQ@ll@@XZ"(ptr %t3)
  store ptr %t4, ptr %m0, align 8
  %t5 = call ptr @"?end@?$initializer_list@UQ@ll@@@std@@QEBAPEBUQ@ll@@XZ"(ptr %t3)
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  store ptr %t9, ptr %v51, align 8
  %t10 = load ptr, ptr %v51, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 96
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  %t16 = sext i32 %t14 to i64
  %t17 = mul i64 %t16, 12
  %t18 = getelementptr inbounds i8, ptr %t11, i64 %t17
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t18, ptr align 4 %t10, i64 12, i1 false)
  br label %L3
L3:
  %t19 = load ptr, ptr %m0, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 12
  store ptr %t20, ptr %m0, align 8
  br label %L1
L4:
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0?$Vec@UQ@ll@@@ll@@QEAA@V?$initializer_list@UQ@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@USV@ll@@@ll@@QEAA@V?$initializer_list@USV@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 40
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 80
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %t1, i64 120
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 160
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t14)
  %t16 = getelementptr inbounds i8, ptr %t1, i64 200
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t17)
  %t19 = getelementptr inbounds i8, ptr %t1, i64 240
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  %t21 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t20)
  %t22 = getelementptr inbounds i8, ptr %t1, i64 280
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t23)
  %t25 = getelementptr inbounds i8, ptr %t1, i64 320
  store i32 0, ptr %t25, align 4
  %t26 = load ptr, ptr %v42, align 8
  %t27 = call ptr @"?begin@?$initializer_list@USV@ll@@@std@@QEBAPEBUSV@ll@@XZ"(ptr %t26)
  store ptr %t27, ptr %m0, align 8
  %t28 = call ptr @"?end@?$initializer_list@USV@ll@@@std@@QEBAPEBUSV@ll@@XZ"(ptr %t26)
  store ptr %t28, ptr %m1, align 8
  br label %L1
L1:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load ptr, ptr %m1, align 8
  %t31 = icmp ne ptr %t29, %t30
  br i1 %t31, label %L2, label %L4
L2:
  %t32 = load ptr, ptr %m0, align 8
  store ptr %t32, ptr %v51, align 8
  %t33 = load ptr, ptr %v51, align 8
  %t34 = load ptr, ptr %this.addr, align 8
  %t35 = load ptr, ptr %this.addr, align 8
  %t36 = getelementptr inbounds i8, ptr %t35, i64 320
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t37, 1
  store i32 %t38, ptr %t36, align 4
  %t39 = sext i32 %t37 to i64
  %t40 = mul i64 %t39, 40
  %t41 = getelementptr inbounds i8, ptr %t34, i64 %t40
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t41, ptr align 4 %t33, i64 40, i1 false)
  br label %L3
L3:
  %t42 = load ptr, ptr %m0, align 8
  %t43 = getelementptr inbounds i8, ptr %t42, i64 40
  store ptr %t43, ptr %m0, align 8
  br label %L1
L4:
  %t44 = load ptr, ptr %this.addr, align 8
  ret ptr %t44
}

$"??0?$Vec@USV@ll@@@ll@@QEAA@V?$initializer_list@USV@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@ll@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v72, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Str@ll@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@UStr@ll@@@ll@@QEAA@V?$initializer_list@UStr@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Str@ll@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0Str@ll@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = call ptr @"??0Str@ll@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 12
  %t8 = call ptr @"??0Str@ll@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 16
  %t10 = call ptr @"??0Str@ll@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t1, i64 20
  %t12 = call ptr @"??0Str@ll@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 24
  %t14 = call ptr @"??0Str@ll@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t1, i64 28
  %t16 = call ptr @"??0Str@ll@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t17, align 4
  %t18 = load ptr, ptr %v42, align 8
  %t19 = call ptr @"?begin@?$initializer_list@UStr@ll@@@std@@QEBAPEBUStr@ll@@XZ"(ptr %t18)
  store ptr %t19, ptr %m0, align 8
  %t20 = call ptr @"?end@?$initializer_list@UStr@ll@@@std@@QEBAPEBUStr@ll@@XZ"(ptr %t18)
  store ptr %t20, ptr %m1, align 8
  br label %L1
L1:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load ptr, ptr %m1, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L2, label %L4
L2:
  %t24 = load ptr, ptr %m0, align 8
  store ptr %t24, ptr %v51, align 8
  %t25 = load ptr, ptr %v51, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 32
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %t28, align 4
  %t31 = sext i32 %t29 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %t26, i64 %t32
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t33, ptr align 4 %t25, i64 4, i1 false)
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 4
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  %t36 = load ptr, ptr %this.addr, align 8
  ret ptr %t36
}

$"??0?$Vec@UStr@ll@@@ll@@QEAA@V?$initializer_list@UStr@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@ll@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v74, align 8
  store i32 %a1, ptr %v75, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v74, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = load i32, ptr %v75, align 4
  %t7 = sext i8 %t5 to i32
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %t1, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Str@ll@@QEAA@PEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@AEBUStr@1@AEBH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v85, align 8
  store ptr %a1, ptr %v86, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v85, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v86, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Pair@UStr@ll@@H@ll@@QEAA@AEBUStr@1@AEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@U?$Pair@UStr@ll@@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Pair@UStr@ll@@H@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = call ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 24
  %t8 = call ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 32
  %t10 = call ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t1, i64 40
  %t12 = call ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 48
  %t14 = call ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t1, i64 56
  %t16 = call ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t1, i64 64
  store i32 0, ptr %t17, align 4
  %t18 = load ptr, ptr %v42, align 8
  %t19 = call ptr @"?begin@?$initializer_list@U?$Pair@UStr@ll@@H@ll@@@std@@QEBAPEBU?$Pair@UStr@ll@@H@ll@@XZ"(ptr %t18)
  store ptr %t19, ptr %m0, align 8
  %t20 = call ptr @"?end@?$initializer_list@U?$Pair@UStr@ll@@H@ll@@@std@@QEBAPEBU?$Pair@UStr@ll@@H@ll@@XZ"(ptr %t18)
  store ptr %t20, ptr %m1, align 8
  br label %L1
L1:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load ptr, ptr %m1, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L2, label %L4
L2:
  %t24 = load ptr, ptr %m0, align 8
  store ptr %t24, ptr %v51, align 8
  %t25 = load ptr, ptr %v51, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 64
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %t28, align 4
  %t31 = sext i32 %t29 to i64
  %t32 = mul i64 %t31, 8
  %t33 = getelementptr inbounds i8, ptr %t26, i64 %t32
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t33, ptr align 4 %t25, i64 8, i1 false)
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 8
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  %t36 = load ptr, ptr %this.addr, align 8
  ret ptr %t36
}

$"??0?$Vec@U?$Pair@UStr@ll@@H@ll@@@ll@@QEAA@V?$initializer_list@U?$Pair@UStr@ll@@H@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@AEBHAEBU?$Vec@H@1@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v85, align 8
  store ptr %a1, ptr %v86, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v85, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v86, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t4, ptr align 4 %t5, i64 36, i1 false)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@AEBHAEBU?$Vec@H@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@U?$Pair@HU?$Vec@H@ll@@@ll@@@ll@@QEAA@V?$initializer_list@U?$Pair@HU?$Vec@H@ll@@@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 40
  %t4 = call ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 80
  %t6 = call ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 120
  %t8 = call ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 160
  %t10 = call ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t1, i64 200
  %t12 = call ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 240
  %t14 = call ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t1, i64 280
  %t16 = call ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t1, i64 320
  store i32 0, ptr %t17, align 4
  %t18 = load ptr, ptr %v42, align 8
  %t19 = call ptr @"?begin@?$initializer_list@U?$Pair@HU?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Pair@HU?$Vec@H@ll@@@ll@@XZ"(ptr %t18)
  store ptr %t19, ptr %m0, align 8
  %t20 = call ptr @"?end@?$initializer_list@U?$Pair@HU?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Pair@HU?$Vec@H@ll@@@ll@@XZ"(ptr %t18)
  store ptr %t20, ptr %m1, align 8
  br label %L1
L1:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load ptr, ptr %m1, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L2, label %L4
L2:
  %t24 = load ptr, ptr %m0, align 8
  store ptr %t24, ptr %v51, align 8
  %t25 = load ptr, ptr %v51, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 320
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %t28, align 4
  %t31 = sext i32 %t29 to i64
  %t32 = mul i64 %t31, 40
  %t33 = getelementptr inbounds i8, ptr %t26, i64 %t32
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t33, ptr align 4 %t25, i64 40, i1 false)
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 40
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  %t36 = load ptr, ptr %this.addr, align 8
  ret ptr %t36
}

$"??0?$Vec@U?$Pair@HU?$Vec@H@ll@@@ll@@@ll@@QEAA@V?$initializer_list@U?$Pair@HU?$Vec@H@ll@@@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@U?$Vec@U?$Vec@H@ll@@@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@U?$Vec@H@ll@@@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 292
  %t4 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 584
  %t6 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 876
  %t8 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 1168
  %t10 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t1, i64 1460
  %t12 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 1752
  %t14 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t1, i64 2044
  %t16 = call ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t1, i64 2336
  store i32 0, ptr %t17, align 4
  %t18 = load ptr, ptr %v42, align 8
  %t19 = call ptr @"?begin@?$initializer_list@U?$Vec@U?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Vec@U?$Vec@H@ll@@@ll@@XZ"(ptr %t18)
  store ptr %t19, ptr %m0, align 8
  %t20 = call ptr @"?end@?$initializer_list@U?$Vec@U?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Vec@U?$Vec@H@ll@@@ll@@XZ"(ptr %t18)
  store ptr %t20, ptr %m1, align 8
  br label %L1
L1:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load ptr, ptr %m1, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L2, label %L4
L2:
  %t24 = load ptr, ptr %m0, align 8
  store ptr %t24, ptr %v51, align 8
  %t25 = load ptr, ptr %v51, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 2336
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %t28, align 4
  %t31 = sext i32 %t29 to i64
  %t32 = mul i64 %t31, 292
  %t33 = getelementptr inbounds i8, ptr %t26, i64 %t32
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t33, ptr align 4 %t25, i64 292, i1 false)
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 292
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  %t36 = load ptr, ptr %this.addr, align 8
  ret ptr %t36
}

$"??0?$Vec@U?$Vec@U?$Vec@H@ll@@@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@U?$Vec@H@ll@@@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Vec@H@ll@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 36
  %t4 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 72
  %t6 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 108
  %t8 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 144
  %t10 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t1, i64 180
  %t12 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 216
  %t14 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t1, i64 252
  %t16 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t1, i64 288
  store i32 0, ptr %t17, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  ret ptr %t18
}

$"??0?$Vec@U?$Vec@H@ll@@@ll@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@V?$initializer_list@H@std@@@ll@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 32
  %t6 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 48
  %t8 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 64
  %t10 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t1, i64 80
  %t12 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 96
  %t14 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t1, i64 112
  %t16 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t1, i64 128
  store i32 0, ptr %t17, align 4
  %t18 = load ptr, ptr %v42, align 8
  %t19 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t18)
  store ptr %t19, ptr %m0, align 8
  %t20 = call ptr @"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t18)
  store ptr %t20, ptr %m1, align 8
  br label %L1
L1:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load ptr, ptr %m1, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L2, label %L4
L2:
  %t24 = load ptr, ptr %m0, align 8
  store ptr %t24, ptr %v51, align 8
  %t25 = load ptr, ptr %v51, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 128
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %t28, align 4
  %t31 = sext i32 %t29 to i64
  %t32 = mul i64 %t31, 16
  %t33 = getelementptr inbounds i8, ptr %t26, i64 %t32
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t33, ptr align 8 %t25, i64 16, i1 false)
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 16
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  %t36 = load ptr, ptr %this.addr, align 8
  ret ptr %t36
}

$"??0?$Vec@V?$initializer_list@H@std@@@ll@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@US@ll@@@ll@@QEAA@V?$initializer_list@US@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 24
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 48
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %t1, i64 72
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 96
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t14)
  %t16 = getelementptr inbounds i8, ptr %t1, i64 120
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t17)
  %t19 = getelementptr inbounds i8, ptr %t1, i64 144
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t20)
  %t22 = getelementptr inbounds i8, ptr %t1, i64 168
  %t23 = getelementptr inbounds i8, ptr %t22, i64 8
  %t24 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t23)
  %t25 = getelementptr inbounds i8, ptr %t1, i64 192
  store i32 0, ptr %t25, align 4
  %t26 = load ptr, ptr %v42, align 8
  %t27 = call ptr @"?begin@?$initializer_list@US@ll@@@std@@QEBAPEBUS@ll@@XZ"(ptr %t26)
  store ptr %t27, ptr %m0, align 8
  %t28 = call ptr @"?end@?$initializer_list@US@ll@@@std@@QEBAPEBUS@ll@@XZ"(ptr %t26)
  store ptr %t28, ptr %m1, align 8
  br label %L1
L1:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load ptr, ptr %m1, align 8
  %t31 = icmp ne ptr %t29, %t30
  br i1 %t31, label %L2, label %L4
L2:
  %t32 = load ptr, ptr %m0, align 8
  store ptr %t32, ptr %v51, align 8
  %t33 = load ptr, ptr %v51, align 8
  %t34 = load ptr, ptr %this.addr, align 8
  %t35 = load ptr, ptr %this.addr, align 8
  %t36 = getelementptr inbounds i8, ptr %t35, i64 192
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t37, 1
  store i32 %t38, ptr %t36, align 4
  %t39 = sext i32 %t37 to i64
  %t40 = mul i64 %t39, 24
  %t41 = getelementptr inbounds i8, ptr %t34, i64 %t40
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t41, ptr align 8 %t33, i64 24, i1 false)
  br label %L3
L3:
  %t42 = load ptr, ptr %m0, align 8
  %t43 = getelementptr inbounds i8, ptr %t42, i64 24
  store ptr %t43, ptr %m0, align 8
  br label %L1
L4:
  %t44 = load ptr, ptr %this.addr, align 8
  ret ptr %t44
}

$"??0?$Vec@US@ll@@@ll@@QEAA@V?$initializer_list@US@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@U?$Vec@UP@ll@@@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@UP@ll@@@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 68
  %t4 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 136
  %t6 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 204
  %t8 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 272
  %t10 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t1, i64 340
  %t12 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 408
  %t14 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t1, i64 476
  %t16 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t1, i64 544
  store i32 0, ptr %t17, align 4
  %t18 = load ptr, ptr %v42, align 8
  %t19 = call ptr @"?begin@?$initializer_list@U?$Vec@UP@ll@@@ll@@@std@@QEBAPEBU?$Vec@UP@ll@@@ll@@XZ"(ptr %t18)
  store ptr %t19, ptr %m0, align 8
  %t20 = call ptr @"?end@?$initializer_list@U?$Vec@UP@ll@@@ll@@@std@@QEBAPEBU?$Vec@UP@ll@@@ll@@XZ"(ptr %t18)
  store ptr %t20, ptr %m1, align 8
  br label %L1
L1:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load ptr, ptr %m1, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L2, label %L4
L2:
  %t24 = load ptr, ptr %m0, align 8
  store ptr %t24, ptr %v51, align 8
  %t25 = load ptr, ptr %v51, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 544
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %t28, align 4
  %t31 = sext i32 %t29 to i64
  %t32 = mul i64 %t31, 68
  %t33 = getelementptr inbounds i8, ptr %t26, i64 %t32
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t33, ptr align 4 %t25, i64 68, i1 false)
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 68
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  %t36 = load ptr, ptr %this.addr, align 8
  ret ptr %t36
}

$"??0?$Vec@U?$Vec@UP@ll@@@ll@@@ll@@QEAA@V?$initializer_list@U?$Vec@UP@ll@@@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@HH@ll@@QEAA@AEBH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v85, align 8
  store ptr %a1, ptr %v86, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v85, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v86, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Pair@HH@ll@@QEAA@AEBH0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@AEBU?$Pair@HH@1@AEBU?$Vec@UP@ll@@@1@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v85, align 8
  store ptr %a1, ptr %v86, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v85, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v86, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t4, i64 68, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@AEBU?$Pair@HH@1@AEBU?$Vec@UP@ll@@@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@ll@@QEAA@V?$initializer_list@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 76
  %t4 = call ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 152
  %t6 = call ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 228
  %t8 = call ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 304
  %t10 = call ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t1, i64 380
  %t12 = call ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 456
  %t14 = call ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t1, i64 532
  %t16 = call ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t1, i64 608
  store i32 0, ptr %t17, align 4
  %t18 = load ptr, ptr %v42, align 8
  %t19 = call ptr @"?begin@?$initializer_list@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@std@@QEBAPEBU?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@XZ"(ptr %t18)
  store ptr %t19, ptr %m0, align 8
  %t20 = call ptr @"?end@?$initializer_list@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@std@@QEBAPEBU?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@XZ"(ptr %t18)
  store ptr %t20, ptr %m1, align 8
  br label %L1
L1:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load ptr, ptr %m1, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L2, label %L4
L2:
  %t24 = load ptr, ptr %m0, align 8
  store ptr %t24, ptr %v51, align 8
  %t25 = load ptr, ptr %v51, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 608
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %t28, align 4
  %t31 = sext i32 %t29 to i64
  %t32 = mul i64 %t31, 76
  %t33 = getelementptr inbounds i8, ptr %t26, i64 %t32
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t33, ptr align 4 %t25, i64 76, i1 false)
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 76
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  %t36 = load ptr, ptr %this.addr, align 8
  ret ptr %t36
}

$"??0?$Vec@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@ll@@QEAA@V?$initializer_list@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@US@lm@@@std@@QEBAPEBUS@lm@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@US@lm@@@std@@QEBAPEBUS@lm@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$V1@V?$initializer_list@H@std@@@lm@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v138, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v138, align 8
  %t3 = call i64 @"?size@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V1@V?$initializer_list@H@std@@@lm@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V1@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v138, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v138, align 8
  %t3 = call i64 @"?size@?$initializer_list@US@lm@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V1@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V2@V?$initializer_list@H@std@@@lm@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v148 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v148, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v148, align 8
  %t3 = call i64 @"?size@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V2@V?$initializer_list@H@std@@@lm@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V2@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v148 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v148, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v148, align 8
  %t3 = call i64 @"?size@?$initializer_list@US@lm@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V2@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V3@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v157 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v157, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v157, align 8
  %t3 = call i64 @"?size@?$initializer_list@US@lm@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V3@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V4@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v169 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v169, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v169, align 8
  %t3 = call i64 @"?size@?$initializer_list@US@lm@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V4@US@lm@@@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0H@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v174 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v174, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v174, align 8
  %t3 = call i64 @"?size@?$initializer_list@US@lm@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0H@lm@@QEAA@V?$initializer_list@US@lm@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V1@H@lm@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v138, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v138, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V1@H@lm@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V1@U?$V1@H@lm@@@lm@@QEAA@V?$initializer_list@U?$V1@H@lm@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v138, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v138, align 8
  %t3 = call i64 @"?size@?$initializer_list@U?$V1@H@lm@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V1@U?$V1@H@lm@@@lm@@QEAA@V?$initializer_list@U?$V1@H@lm@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 16
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UDeep@lp@@@std@@QEBAPEBUDeep@lp@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UDeep@lp@@@std@@QEBAPEBUDeep@lp@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UDeep@lp@@@std@@QEBAPEBUDeep@lp@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 24
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@UDeep@lp@@@std@@QEBAPEBUDeep@lp@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Lst@UDeep@lp@@@lp@@QEAA@V?$initializer_list@UDeep@lp@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v266 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v266, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v266, align 8
  %t3 = call i64 @"?size@?$initializer_list@UDeep@lp@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Lst@UDeep@lp@@@lp@@QEAA@V?$initializer_list@UDeep@lp@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Hold@lp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [48 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %m2, align 4
  store ptr %m2, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i64 1, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 24, i1 false)
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 4, ptr %m3, align 4
  %t6 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 5, ptr %t6, align 4
  store ptr %m3, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  store i64 2, ptr %t7, align 8
  store ptr %m1, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t9 = call ptr @"??0?$Lst@US@lp@@@lp@@QEAA@V?$initializer_list@US@lp@@@std@@@Z"(ptr %t1, ptr %m4)
  %t10 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %m7, align 4
  store ptr %m7, ptr %m6, align 8
  %t11 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 1, ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %m6, i64 16
  store i32 2, ptr %m8, align 4
  %t13 = getelementptr inbounds i8, ptr %m8, i64 4
  store i32 3, ptr %t13, align 4
  store ptr %m8, ptr %t12, align 8
  %t14 = getelementptr inbounds i8, ptr %t12, i64 8
  store i64 2, ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %m6, i64 32
  store ptr null, ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store i64 0, ptr %t16, align 8
  store ptr %m6, ptr %m5, align 8
  %t17 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 3, ptr %t17, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m5, i64 16, i1 false)
  %t18 = call ptr @"??0?$Lst@V?$initializer_list@H@std@@@lp@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %t10, ptr %m9)
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??0Hold@lp@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Over2@lp@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v296 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v296, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Over2@lp@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Over2@lp@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v298 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v298, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Over2@lp@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Lst@US@lp@@@lp@@QEAA@V?$initializer_list@US@lp@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v266 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v266, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v266, align 8
  %t3 = call i64 @"?size@?$initializer_list@US@lp@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Lst@US@lp@@@lp@@QEAA@V?$initializer_list@US@lp@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Lst@U?$Lst@US@lp@@@lp@@@lp@@QEAA@V?$initializer_list@U?$Lst@US@lp@@@lp@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v266 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v266, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v266, align 8
  %t3 = call i64 @"?size@?$initializer_list@U?$Lst@US@lp@@@lp@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Lst@U?$Lst@US@lp@@@lp@@@lp@@QEAA@V?$initializer_list@U?$Lst@US@lp@@@lp@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Lst@V?$initializer_list@H@std@@@lp@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v266 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v266, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v266, align 8
  %t3 = call i64 @"?size@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Lst@V?$initializer_list@H@std@@@lp@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@PEAU?$Pair@HU?$Lst@US@lp@@@lp@@@lp@@@lp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Vec@PEAU?$Pair@HU?$Lst@US@lp@@@lp@@@lp@@@lp@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@lp@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v244 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v244, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v244, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Str@lp@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@AEBUStr@1@AEBV?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v257 = alloca ptr, align 8
  %v258 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v257, align 8
  store ptr %a1, ptr %v258, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v257, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v258, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %t4, i64 16, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@AEBUStr@1@AEBV?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@lp@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v246 = alloca ptr, align 8
  %v247 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v246, align 8
  store i32 %a1, ptr %v247, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v246, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = load i32, ptr %v247, align 4
  %t7 = sext i8 %t5 to i32
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %t1, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Str@lp@@QEAA@PEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@lp@@QEAA@V?$initializer_list@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v214 = alloca ptr, align 8
  %v223 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v214, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 24
  %t4 = call ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 48
  %t6 = call ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 72
  %t8 = call ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 96
  %t10 = call ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t1, i64 120
  %t12 = call ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 144
  %t14 = call ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t1, i64 168
  %t16 = call ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t1, i64 192
  store i32 0, ptr %t17, align 4
  %t18 = load ptr, ptr %v214, align 8
  %t19 = call ptr @"?begin@?$initializer_list@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@std@@QEBAPEBU?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@XZ"(ptr %t18)
  store ptr %t19, ptr %m0, align 8
  %t20 = call ptr @"?end@?$initializer_list@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@std@@QEBAPEBU?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@XZ"(ptr %t18)
  store ptr %t20, ptr %m1, align 8
  br label %L1
L1:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load ptr, ptr %m1, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L2, label %L4
L2:
  %t24 = load ptr, ptr %m0, align 8
  store ptr %t24, ptr %v223, align 8
  %t25 = load ptr, ptr %v223, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 192
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %t28, align 4
  %t31 = sext i32 %t29 to i64
  %t32 = mul i64 %t31, 24
  %t33 = getelementptr inbounds i8, ptr %t26, i64 %t32
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t33, ptr align 8 %t25, i64 24, i1 false)
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 24
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  %t36 = load ptr, ptr %this.addr, align 8
  ret ptr %t36
}

$"??0?$Vec@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@lp@@QEAA@V?$initializer_list@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M1@lq@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v389 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v389, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M1@lq@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M1@lq@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v391 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v391, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M1@lq@@QEAA@V?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M1@lq@@QEAA@V?$initializer_list@PEBD@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v393 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v393, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M1@lq@@QEAA@V?$initializer_list@PEBD@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M1@lq@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v395 = alloca i32, align 4
  %v396 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v395, align 4
  store i32 %a1, ptr %v396, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M1@lq@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M2@lq@@QEAA@V?$initializer_list@PEBD@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v403 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v403, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M2@lq@@QEAA@V?$initializer_list@PEBD@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@lq@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v370 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v370, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v370, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Str@lq@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M3@lq@@QEAA@V?$initializer_list@UStr@lq@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v408 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v408, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M3@lq@@QEAA@V?$initializer_list@UStr@lq@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M3@lq@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v410 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v410, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M3@lq@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M3@lq@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v412 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v412, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v412, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M3@lq@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M4@lq@@QEAA@V?$initializer_list@UP@lq@@@std@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v417 = alloca ptr, align 8
  %v418 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v417, align 8
  store i32 %a1, ptr %v418, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M4@lq@@QEAA@V?$initializer_list@UP@lq@@@std@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M4@lq@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v424 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v424, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M4@lq@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M5@lq@@QEAA@AEBV?$initializer_list@_J@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v429 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v429, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M5@lq@@QEAA@AEBV?$initializer_list@_J@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M6@lq@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v436 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v436, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M6@lq@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M6@lq@@QEAA@V?$initializer_list@J@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v438 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v438, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M6@lq@@QEAA@V?$initializer_list@J@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Vec@H@ll@@@std@@QEBAPEBU?$Vec@H@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Vec@H@ll@@@std@@QEBAPEBU?$Vec@H@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Vec@H@ll@@@std@@QEBAPEBU?$Vec@H@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 36
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@U?$Vec@H@ll@@@std@@QEBAPEBU?$Vec@H@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UP@ll@@@std@@QEBAPEBUP@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UP@ll@@@std@@QEBAPEBUP@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UP@ll@@@std@@QEBAPEBUP@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@UP@ll@@@std@@QEBAPEBUP@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UQ@ll@@@std@@QEBAPEBUQ@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UQ@ll@@@std@@QEBAPEBUQ@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UQ@ll@@@std@@QEBAPEBUQ@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 12
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@UQ@ll@@@std@@QEBAPEBUQ@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@USV@ll@@@std@@QEBAPEBUSV@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@USV@ll@@@std@@QEBAPEBUSV@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@USV@ll@@@std@@QEBAPEBUSV@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 40
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@USV@ll@@@std@@QEBAPEBUSV@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@ll@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Str@ll@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UStr@ll@@@std@@QEBAPEBUStr@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UStr@ll@@@std@@QEBAPEBUStr@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UStr@ll@@@std@@QEBAPEBUStr@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@UStr@ll@@@std@@QEBAPEBUStr@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@UStr@ll@@H@ll@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Str@ll@@QEAA@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Pair@UStr@ll@@H@ll@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Pair@UStr@ll@@H@ll@@@std@@QEBAPEBU?$Pair@UStr@ll@@H@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Pair@UStr@ll@@H@ll@@@std@@QEBAPEBU?$Pair@UStr@ll@@H@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Pair@UStr@ll@@H@ll@@@std@@QEBAPEBU?$Pair@UStr@ll@@H@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@U?$Pair@UStr@ll@@H@ll@@@std@@QEBAPEBU?$Pair@UStr@ll@@H@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0?$Vec@H@ll@@QEAA@XZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Pair@HU?$Vec@H@ll@@@ll@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Pair@HU?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Pair@HU?$Vec@H@ll@@@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Pair@HU?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Pair@HU?$Vec@H@ll@@@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Pair@HU?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Pair@HU?$Vec@H@ll@@@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 40
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@U?$Pair@HU?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Pair@HU?$Vec@H@ll@@@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Vec@U?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Vec@U?$Vec@H@ll@@@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Vec@U?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Vec@U?$Vec@H@ll@@@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Vec@U?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Vec@U?$Vec@H@ll@@@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 292
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@U?$Vec@U?$Vec@H@ll@@@ll@@@std@@QEBAPEBU?$Vec@U?$Vec@H@ll@@@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$initializer_list@H@std@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@US@ll@@@std@@QEBAPEBUS@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@US@ll@@@std@@QEBAPEBUS@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@US@ll@@@std@@QEBAPEBUS@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 24
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@US@ll@@@std@@QEBAPEBUS@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Vec@UP@ll@@@ll@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Vec@UP@ll@@@ll@@@std@@QEBAPEBU?$Vec@UP@ll@@@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Vec@UP@ll@@@ll@@@std@@QEBAPEBU?$Vec@UP@ll@@@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Vec@UP@ll@@@ll@@@std@@QEBAPEBU?$Vec@UP@ll@@@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 68
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@U?$Vec@UP@ll@@@ll@@@std@@QEBAPEBU?$Vec@UP@ll@@@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Pair@HH@ll@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??0?$Vec@UP@ll@@@ll@@QEAA@XZ"(ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@std@@QEBAPEBU?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@std@@QEBAPEBU?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@std@@QEBAPEBU?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 76
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@U?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@@std@@QEBAPEBU?$Pair@U?$Pair@HH@ll@@U?$Vec@UP@ll@@@2@@ll@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@US@lm@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@US@lm@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@U?$V1@H@lm@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@U?$V1@H@lm@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UDeep@lp@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UDeep@lp@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@US@lp@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@US@lp@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@U?$Lst@US@lp@@@lp@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@U?$Lst@US@lp@@@lp@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Str@lp@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??0?$initializer_list@H@std@@QEAA@XZ"(ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@std@@QEBAPEBU?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@std@@QEBAPEBU?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@std@@QEBAPEBU?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 24
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@U?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@@std@@QEBAPEBU?$Pair@UStr@lp@@V?$initializer_list@H@std@@@lp@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@HH@ll@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Pair@HH@ll@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@lp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Str@lp@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.5 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.6 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.8 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.9 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.10 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.11 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.12 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.13 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.14 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.15 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.16 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@"static.315.0" = internal global [8 x i8] zeroinitializer, align 4

@"static.315.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


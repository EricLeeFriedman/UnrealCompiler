target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAH$$QEAY110H@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  ret i32 1
}

define dso_local i32 @"?g@@YAH$$QEAY111H@Z"(ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  ret i32 2
}

define dso_local i32 @"?h@@YAH$$QEAY1A@0H@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  ret i32 3
}

define dso_local i32 @"?h@@YAH$$QEAY1A@1H@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 4
}

define dso_local i32 @"?only@@YAH$$QEAY111H@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = load ptr, ptr %v19, align 8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t8, %t17
  %t19 = load ptr, ptr %v19, align 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t18, %t27
  %t29 = load ptr, ptr %v19, align 8
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 8
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = sext i32 1 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t28, %t36
  ret i32 %t37
}

define dso_local i32 @"?only@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 9
}

define dso_local i32 @"?wide@@YAH$$QEAY111_J@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 5
}

define dso_local i32 @"?wide@@YAH$$QEAY111H@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 6, %t7
  ret i32 %t8
}

define dso_local i32 @"?k@@YAHAEAY111$$CBH@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 1
}

define dso_local i32 @"?k@@YAHAEAY111$$CB_J@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 2
}

define dso_local i32 @"?k@@YAHAEAY111$$CBN@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 3
}

define dso_local i32 @"?m@@YAH$$QEAY111H@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret i32 1
}

define dso_local i32 @"?m@@YAHAEAY111$$CBH@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 2
}

define dso_local i32 @"?q@@YAHAEAY01$$CBUP@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret i32 1
}

define dso_local i32 @"?q@@YAHAEAY110$$CBH@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  ret i32 2
}

define dso_local i32 @"?w@@YAHV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  ret i32 7
}

define dso_local i32 @"?w@@YAHAEAY111$$CBH@Z"(ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  ret i32 8
}

define dso_local i32 @"?by_const@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [32 x i8], align 8
  %m3 = alloca [16 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [32 x i8], align 8
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?k@@YAHAEAY111$$CBH@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store i64 1, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 16, i1 false)
  store i64 3, ptr %t4, align 8
  %t5 = call i32 @"?k@@YAHAEAY111$$CB_J@Z"(ptr %m1)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 16, i1 false)
  store double 0x3FF0000000000000, ptr %m2, align 8
  %t8 = getelementptr inbounds i8, ptr %m2, i64 8
  store double 0x4000000000000000, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %m2, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t9, i8 0, i64 16, i1 false)
  store double 0x4008000000000000, ptr %t9, align 8
  %t10 = call i32 @"?k@@YAHAEAY111$$CBN@Z"(ptr %m2)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t7, %t11
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 1, ptr %m3, align 4
  %t13 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t14, i8 0, i64 8, i1 false)
  store i32 3, ptr %t14, align 4
  %t15 = call i32 @"?m@@YAH$$QEAY111H@Z"(ptr %m3)
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t12, %t16
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 1, ptr %m4, align 4
  %t18 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t18, i8 0, i64 4, i1 false)
  store i32 2, ptr %t18, align 4
  %t19 = call i32 @"?q@@YAHAEAY110$$CBH@Z"(ptr %m4)
  %t20 = mul nsw i32 %t19, 10000
  %t21 = add nsw i32 %t17, %t20
  store i32 1, ptr %m7, align 4
  %t22 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 2, ptr %t22, align 4
  store ptr %m7, ptr %m6, align 8
  %t23 = getelementptr inbounds i8, ptr %m6, i64 8
  %t24 = getelementptr inbounds i8, ptr %m7, i64 8
  store ptr %t24, ptr %t23, align 8
  %t25 = getelementptr inbounds i8, ptr %m6, i64 16
  store i32 3, ptr %m8, align 4
  store ptr %m8, ptr %t25, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  %t27 = getelementptr inbounds i8, ptr %m8, i64 4
  store ptr %t27, ptr %t26, align 8
  store ptr %m6, ptr %m5, align 8
  %t28 = getelementptr inbounds i8, ptr %m5, i64 8
  %t29 = getelementptr inbounds i8, ptr %m6, i64 32
  store ptr %t29, ptr %t28, align 8
  %t30 = call i32 @"?w@@YAHV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %m5)
  %t31 = mul nsw i32 %t30, 100000
  %t32 = add nsw i32 %t21, %t31
  ret i32 %t32
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [16 x i8], align 4
  %m4 = alloca [16 x i8], align 4
  %m5 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?g@@YAH$$QEAY111H@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 4, ptr %t5, align 4
  %t6 = call i32 @"?g@@YAH$$QEAY111H@Z"(ptr %m1)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t2, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t9 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 8, i1 false)
  store i32 3, ptr %t10, align 4
  %t11 = call i32 @"?h@@YAH$$QEAY1A@1H@Z"(ptr %m2)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t8, %t12
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 1, ptr %m3, align 4
  %t14 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t15, i8 0, i64 8, i1 false)
  store i32 3, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  store i32 4, ptr %t16, align 4
  %t17 = call i32 @"?h@@YAH$$QEAY1A@1H@Z"(ptr %m3)
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t13, %t18
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 1, ptr %m4, align 4
  %t20 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t20, align 4
  %t21 = getelementptr inbounds i8, ptr %m4, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t21, i8 0, i64 8, i1 false)
  store i32 3, ptr %t21, align 4
  %t22 = call i32 @"?only@@YAH$$QEAY111H@Z"(ptr %m4)
  %t23 = mul nsw i32 %t22, 7
  %t24 = add nsw i32 %t19, %t23
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  store i32 1, ptr %m5, align 4
  %t25 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t25, align 4
  %t26 = getelementptr inbounds i8, ptr %m5, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t26, i8 0, i64 8, i1 false)
  store i32 3, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  store i32 4, ptr %t27, align 4
  %t28 = call i32 @"?wide@@YAH$$QEAY111H@Z"(ptr %m5)
  %t29 = mul nsw i32 %t28, 13
  %t30 = add nsw i32 %t24, %t29
  %t31 = call i32 @"?by_const@@YAHXZ"()
  %t32 = mul nsw i32 %t31, 17
  %t33 = add nsw i32 %t30, %t32
  ret i32 %t33
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


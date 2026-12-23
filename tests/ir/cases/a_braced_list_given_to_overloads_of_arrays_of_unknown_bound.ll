target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAH$$QEAY0A@H@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  ret i32 1
}

define dso_local i32 @"?f@@YAH$$QEAY0A@N@Z"(ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  ret i32 2
}

define dso_local i32 @"?f@@YAH$$QEAY01H@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  ret i32 3
}

define dso_local i32 @"?g@@YAHHAEAY00$$CBH@Z"(i32 %a0, ptr %a1) {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca ptr, align 8
  store i32 %a0, ptr %v17, align 4
  store ptr %a1, ptr %v18, align 8
  ret i32 10
}

define dso_local i32 @"?g@@YAHHAEAY01$$CBH@Z"(i32 %a0, ptr %a1) {
L0:
  %v20 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  store i32 %a0, ptr %v20, align 4
  store ptr %a1, ptr %v21, align 8
  ret i32 20
}

define dso_local i32 @"?h@@YAHHAEAY0A@$$CBH@Z"(i32 %a0, ptr %a1) {
L0:
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  store i32 %a0, ptr %v23, align 4
  store ptr %a1, ptr %v24, align 8
  ret i32 100
}

define dso_local i32 @"?h@@YAHNAEAY0A@$$CBH@Z"(double %a0, ptr %a1) {
L0:
  %v26 = alloca double, align 8
  %v27 = alloca ptr, align 8
  store double %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  ret i32 200
}

define dso_local i32 @"?k@@YAHAEAY01$$CBH@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 1
}

define dso_local i32 @"?k@@YAH$$QEAY0A@$$CBH@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 2
}

define dso_local i32 @"?m@@YAHAEAY01$$CBN@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret i32 1
}

define dso_local i32 @"?m@@YAH$$QEAY0A@$$CBH@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?f@@YAH$$QEAY0A@H@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  store double 0x3FF0000000000000, ptr %m1, align 8
  %t1 = call i32 @"?f@@YAH$$QEAY0A@N@Z"(ptr %m1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 16, i1 false)
  store double 0x3FF0000000000000, ptr %m2, align 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 8
  store double 0x4000000000000000, ptr %t4, align 8
  %t5 = call i32 @"?f@@YAH$$QEAY0A@N@Z"(ptr %m2)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 1, ptr %m3, align 4
  %t8 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t8, align 4
  %t9 = call i32 @"?f@@YAH$$QEAY01H@Z"(ptr %m3)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t7, %t10
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 1, ptr %m4, align 4
  %t12 = call i32 @"?g@@YAHHAEAY00$$CBH@Z"(i32 1, ptr %m4)
  %t13 = add nsw i32 %t11, %t12
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 1, ptr %m5, align 4
  %t14 = call i32 @"?h@@YAHHAEAY0A@$$CBH@Z"(i32 1, ptr %m5)
  %t15 = add nsw i32 %t13, %t14
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 8, i1 false)
  store i32 1, ptr %m6, align 4
  %t16 = getelementptr inbounds i8, ptr %m6, i64 4
  store i32 2, ptr %t16, align 4
  %t17 = call i32 @"?k@@YAHAEAY01$$CBH@Z"(ptr %m6)
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t15, %t18
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 8, i1 false)
  store i32 1, ptr %m7, align 4
  %t20 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 2, ptr %t20, align 4
  %t21 = call i32 @"?m@@YAH$$QEAY0A@$$CBH@Z"(ptr %m7)
  %t22 = mul nsw i32 %t21, 100000
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


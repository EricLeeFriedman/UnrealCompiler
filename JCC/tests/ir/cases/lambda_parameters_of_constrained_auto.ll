target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v24 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  store i32 %a1, ptr %v27, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %v23 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v32 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m3, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 4, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 1, ptr %m4, align 4
  %t0 = load i32, ptr %m4, align 4
  %t1 = call i32 @"lambda.4"(ptr %v23, i32 %t0)
  %t2 = mul nsw i32 %t1, 1000
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 2, ptr %m5, align 4
  %t3 = load i32, ptr %m5, align 4
  %t4 = call i32 @"lambda.5"(ptr %v25, i32 %t3, i32 3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"lambda.6"(ptr %v28, ptr %v32)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 4, i1 false)
  store i32 5, ptr %m6, align 4
  %t10 = load i32, ptr %m6, align 4
  %t11 = call i32 @"lambda.7"(ptr %v30, i32 %t10)
  %t12 = add nsw i32 %t9, %t11
  %t13 = sitofp i32 1 to double
  %t14 = fcmp ogt double 0x401E000000000000, %t13
  br i1 %t14, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 4, i1 false)
  store i32 0, ptr %m7, align 4
  br label %L3
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 4, i1 false)
  store i32 0, ptr %m7, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %m7, align 4
  %t16 = call i32 @"lambda.4"(ptr %v23, i32 %t15)
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, float %a0) {
L0:
  %v43 = alloca float, align 4
  store float %a0, ptr %v43, align 4
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  %v45 = alloca i32, align 4
  %v46 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v40, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v42, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v44, i32 0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"lambda.0"(ptr %v44, i32 2)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v45, align 4
  %t4 = load i32, ptr %v45, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = call i32 @"lambda.0"(ptr %v46, i32 3)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"lambda.0"(ptr %v46, i32 0)
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v45, align 4
  %t11 = load i32, ptr %v45, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = call i32 @"lambda.0"(ptr %v47, i32 4)
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


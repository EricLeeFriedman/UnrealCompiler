target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v12 = alloca [1 x i8], align 1
  %v14 = alloca [1 x i8], align 1
  %v15 = alloca [1 x i8], align 1
  %v16 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v12, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v14, i32 2)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.0"(ptr %v15, i32 3)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.0"(ptr %v16, i32 4)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"lambda.0"(ptr %m2, i32 5)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


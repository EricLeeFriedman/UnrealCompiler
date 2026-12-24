target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAH_J@Z"(i64 %a0) {
L0:
  %v14 = alloca i64, align 8
  store i64 %a0, ptr %v14, align 8
  ret i32 1
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  ret i32 2
}

define dso_local i32 @"?f@@YAH_K@Z"(i64 %a0) {
L0:
  %v18 = alloca i64, align 8
  store i64 %a0, ptr %v18, align 8
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca i64, align 8
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca i32, align 4
  store i64 18446744073709551615, ptr %v21, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 4, i1 false)
  store i32 4, ptr %v22, align 4
  %t0 = call i32 @"?f@@YAH_J@Z"(i64 18446744073709551615)
  %t1 = mul nsw i32 %t0, 100000
  %t2 = load i64, ptr %v21, align 8
  %t3 = sext i32 0 to i64
  %t4 = icmp slt i64 %t2, %t3
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t1, %t6
  %t8 = call i32 @"?f@@YAH_J@Z"(i64 18446744073709551615)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?f@@YAHH@Z"(i32 5)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v23, align 4
  %t14 = load i32, ptr %v23, align 4
  %t15 = icmp slt i32 4294967295, 0
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t14, %t17
  %t19 = load i32, ptr %v22, align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHU?$_Complex@H@__clang@@@Z"(i64 %a0) {
L0:
  %v11 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v11, align 4
  ret i32 1
}

define dso_local i32 @"?f@@YAHN@Z"(double %a0) {
L0:
  %v13 = alloca double, align 8
  store double %a0, ptr %v13, align 8
  ret i32 2
}

define dso_local i32 @"?g@@YAHU?$_Complex@H@__clang@@@Z"(i64 %a0) {
L0:
  %v15 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v15, align 4
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = sitofp i32 1 to double
  %t1 = call i32 @"?f@@YAHN@Z"(double %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = insertvalue { i32, i32 } poison, i32 1, 0
  %t4 = insertvalue { i32, i32 } %t3, i32 0, 1
  store { i32, i32 } %t4, ptr %m0, align 4
  %t5 = load i64, ptr %m0, align 4
  %t6 = call i32 @"?g@@YAHU?$_Complex@H@__clang@@@Z"(i64 %t5)
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}


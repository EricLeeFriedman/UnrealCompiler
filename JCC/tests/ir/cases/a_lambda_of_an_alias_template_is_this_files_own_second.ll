target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$test@HV<lambda_1_2>@@@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$test@JV<lambda_1_5>@@@@YAHJ@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

define internal i32 @"??$test@HV<lambda_1_2>@@@@YAHH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  %v20 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = call i32 @"lambda.0"(ptr %v20, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

define internal i32 @"??$test@JV<lambda_1_5>@@@@YAHJ@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  %v20 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = call i32 @"lambda.1"(ptr %v20, i32 %t0)
  ret i32 %t1
}


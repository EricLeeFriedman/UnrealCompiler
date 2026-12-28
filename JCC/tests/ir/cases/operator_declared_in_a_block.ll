target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??7@YAHUc_b@@@Z"(i8 %a0) {
L0:
  %v15 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v15, align 1
  ret i32 6
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v20, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??7@YAHUc_b@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_get@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.1"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??7@YAHUc_b@@@Z"(i8 %t0)
  %t2 = call i32 @"?c_get@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}


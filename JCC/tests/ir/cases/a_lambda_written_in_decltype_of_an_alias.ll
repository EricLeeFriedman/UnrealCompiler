target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = call i32 @"??$twice@H@@YAHH@Z"(i32 21)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.0"(ptr %m0)
  %t1 = call i32 @"lambda.0"(ptr %v19)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"lambda.1"(ptr %v20, i32 5)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$twice@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = load i32, ptr %v12, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$twice@H@@YAHH@Z" = comdat any


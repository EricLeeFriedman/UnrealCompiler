target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?plain@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?generic@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$in_template@D@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 3
}

define internal i32 @"?plain@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure, i8 %a0) {
L0:
  %v19 = alloca i8, align 1
  store i8 %a0, ptr %v19, align 1
  ret i32 1
}

define internal i32 @"?generic@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.2"(ptr %m0, i8 97)
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  ret i32 2
}

define linkonce_odr dso_local i32 @"??$in_template@D@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t0
}

$"??$in_template@D@@YAHXZ" = comdat any


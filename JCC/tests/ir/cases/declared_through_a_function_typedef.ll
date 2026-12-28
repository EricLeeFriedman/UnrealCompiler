target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

define dso_local ptr @"?make@Y@@SAPEAHXZ"() {
L0:
  ret ptr null
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [1 x i8], align 1
  %t0 = call i32 @"?twice@@YAHH@Z"(i32 2)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?call@Y@@SAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?call@Y@@SAHXZ"() comdat {
L0:
  %t0 = call ptr @"?make@Y@@SAPEAHXZ"()
  %t1 = icmp eq ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"?call@Y@@SAHXZ" = comdat any


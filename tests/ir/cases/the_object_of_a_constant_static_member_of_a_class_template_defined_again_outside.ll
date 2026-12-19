target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?get@@YAAEBIXZ"() {
L0:
  ret ptr @"?value@?$Size@_J@@2IB"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?get@@YAAEBIXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul i32 1, 100
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

$"?value@?$Size@_J@@2IB" = comdat any

@"?value@?$Size@_J@@2IB" = linkonce_odr dso_local constant [4 x i8] c"\08\00\00\00", comdat, align 4


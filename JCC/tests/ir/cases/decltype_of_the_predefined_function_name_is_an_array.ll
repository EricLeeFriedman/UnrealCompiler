target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?by_value@@YAHXZ"() {
L0:
  ret i32 9
}

define dso_local i32 @"?not_a_reference@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?by_value@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?not_a_reference@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}


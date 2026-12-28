target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?f5@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?f20@@YAHXZ"() {
L0:
  ret i32 20
}

define dso_local i32 @"?f33@@YAHXZ"() {
L0:
  ret i32 33
}

define dso_local i32 @"?f40@@YAHXZ"() {
L0:
  ret i32 40
}

define dso_local i32 @"?f49@@YAHXZ"() {
L0:
  ret i32 49
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f1@@YAHXZ"()
  %t1 = call i32 @"?f5@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f20@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?f33@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 100000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?f49@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}


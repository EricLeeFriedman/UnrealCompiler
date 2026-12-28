target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca i32, align 4
  store i32 0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v38, align 4
  %t2 = load i32, ptr %v38, align 4
  %t3 = or i32 %t2, 4
  store i32 %t3, ptr %v38, align 4
  %t4 = load i32, ptr %v38, align 4
  %t5 = or i32 %t4, 16
  store i32 %t5, ptr %v38, align 4
  %t6 = load i32, ptr %v38, align 4
  %t7 = or i32 %t6, 32
  store i32 %t7, ptr %v38, align 4
  %t8 = load i32, ptr %v38, align 4
  ret i32 %t8
}


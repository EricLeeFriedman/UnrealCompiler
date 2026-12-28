target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca double, align 8
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca i8, align 1
  store double 0x4016000000000000, ptr %v37, align 8
  %t0 = trunc i32 3 to i8
  store i8 %t0, ptr %v39, align 1
  %t1 = load double, ptr %v37, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t3, 1
  %t5 = load i8, ptr %v39, align 1
  %t6 = sext i8 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  ret i32 %t8
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local double @"logb"(double %a0) {
L0:
  %v11 = alloca double, align 8
  store double %a0, ptr %v11, align 8
  %t0 = load double, ptr %v11, align 8
  %t1 = sitofp i32 7 to double
  %t2 = fadd double %t0, %t1
  ret double %t2
}

define dso_local i32 @"run"() {
L0:
  %v16 = alloca double, align 8
  store double 0x3FF0000000000000, ptr %v16, align 8
  %t0 = load atomic volatile double, ptr %v16 acquire, align 8
  %t1 = call double @"logb"(double %t0)
  %t2 = fptosi double %t1 to i32
  %t3 = call i32 @"cbrt"(i32 5)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"cbrt"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}


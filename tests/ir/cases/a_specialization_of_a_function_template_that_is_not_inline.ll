target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??$Twice@H@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local float @"??$F@M@G@@SAMM@Z"(float %a0) {
L0:
  %v23 = alloca float, align 4
  store float %a0, ptr %v23, align 4
  %t0 = load float, ptr %v23, align 4
  %t1 = sitofp i32 3 to float
  %t2 = fmul float %t0, %t1
  ret float %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$Twice@H@@YAHH@Z"(i32 2)
  %t1 = call float @"??$F@M@G@@SAMM@Z"(float 0x3FF0000000000000)
  %t2 = fptosi float %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  %t4 = call double @"??$Twice@N@@YANN@Z"(double 0x3FF8000000000000)
  %t5 = fptosi double %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local double @"??$Twice@N@@YANN@Z"(double %a0) comdat {
L0:
  %v12 = alloca double, align 8
  store double %a0, ptr %v12, align 8
  %t0 = load double, ptr %v12, align 8
  %t1 = load double, ptr %v12, align 8
  %t2 = fadd double %t0, %t1
  ret double %t2
}

$"??$Twice@N@@YANN@Z" = comdat any


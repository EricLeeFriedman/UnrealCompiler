target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?IsNearlyZero@Math@@SA_NMM@Z"(float 0x3FC99999A0000000, float 0x3FE0000000000000)
  %t1 = call zeroext i1 @"?IsNearlyZero@Math@@SA_NMM@Z"(float 0x3FD3333340000000, float 0x3FE0000000000000)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 10, %t2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"?IsNearlyZero@Math@@SA_NNN@Z"(double 0x3FD999999999999A, double 0x3FE0000000000000)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 100, %t7
  %t9 = add nsw i32 %t5, %t8
  %t10 = fneg double 0x3FE3333333333333
  %t11 = call zeroext i1 @"?IsNearlyZero@Math@@SA_NNN@Z"(double %t10, double 0x3FE0000000000000)
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 1000, %t12
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define linkonce_odr dso_local zeroext i1 @"?IsNearlyZero@Math@@SA_NMM@Z"(float %a0, float %a1) comdat {
L0:
  %v33 = alloca float, align 4
  %v34 = alloca float, align 4
  store float %a0, ptr %v33, align 4
  store float %a1, ptr %v34, align 4
  %t0 = load float, ptr %v33, align 4
  %t1 = call float @"??$Abs@M@Generic@@SAMM@Z"(float %t0)
  %t2 = load float, ptr %v34, align 4
  %t3 = fcmp ole float %t1, %t2
  ret i1 %t3
}

$"?IsNearlyZero@Math@@SA_NMM@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsNearlyZero@Math@@SA_NNN@Z"(double %a0, double %a1) comdat {
L0:
  %v36 = alloca double, align 8
  %v37 = alloca double, align 8
  store double %a0, ptr %v36, align 8
  store double %a1, ptr %v37, align 8
  %t0 = load double, ptr %v36, align 8
  %t1 = call double @"??$Abs@N@Generic@@SANN@Z"(double %t0)
  %t2 = load double, ptr %v37, align 8
  %t3 = fcmp ole double %t1, %t2
  ret i1 %t3
}

$"?IsNearlyZero@Math@@SA_NNN@Z" = comdat any

define linkonce_odr dso_local float @"??$Abs@M@Generic@@SAMM@Z"(float %a0) comdat {
L0:
  %v17 = alloca float, align 4
  store float %a0, ptr %v17, align 4
  %t0 = load float, ptr %v17, align 4
  %t1 = sitofp i32 0 to float
  %t2 = fcmp olt float %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load float, ptr %v17, align 4
  %t4 = fneg float %t3
  %t5 = sitofp i32 2 to float
  %t6 = fmul float %t4, %t5
  br label %L3
L2:
  %t7 = load float, ptr %v17, align 4
  %t8 = sitofp i32 2 to float
  %t9 = fmul float %t7, %t8
  br label %L3
L3:
  %t10 = phi float [ %t6, %L1 ], [ %t9, %L2 ]
  ret float %t10
}

$"??$Abs@M@Generic@@SAMM@Z" = comdat any

define linkonce_odr dso_local double @"??$Abs@N@Generic@@SANN@Z"(double %a0) comdat {
L0:
  %v14 = alloca double, align 8
  store double %a0, ptr %v14, align 8
  %t0 = load double, ptr %v14, align 8
  %t1 = sitofp i32 0 to double
  %t2 = fcmp olt double %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load double, ptr %v14, align 8
  %t4 = fneg double %t3
  br label %L3
L2:
  %t5 = load double, ptr %v14, align 8
  br label %L3
L3:
  %t6 = phi double [ %t4, %L1 ], [ %t5, %L2 ]
  ret double %t6
}

$"??$Abs@N@Generic@@SANN@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call float @"??$Call@M$1?At@M@@SAMMM@Z@@YAMMM@Z"(float 0x4014000000000000, float 0x4000000000000000)
  %t1 = fptosi float %t0 to i32
  %t2 = call double @"??$Call@N$1?At@M@@SANNN@Z@@YANNN@Z"(double 0x4014000000000000, double 0x4000000000000000)
  %t3 = fptosi double %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local float @"??$Call@M$1?At@M@@SAMMM@Z@@YAMMM@Z"(float %a0, float %a1) comdat {
L0:
  %v33 = alloca float, align 4
  %v34 = alloca float, align 4
  store float %a0, ptr %v33, align 4
  store float %a1, ptr %v34, align 4
  %t0 = load float, ptr %v33, align 4
  %t1 = load float, ptr %v34, align 4
  %t2 = call float @"?At@M@@SAMMM@Z"(float %t0, float %t1)
  ret float %t2
}

$"??$Call@M$1?At@M@@SAMMM@Z@@YAMMM@Z" = comdat any

define linkonce_odr dso_local double @"??$Call@N$1?At@M@@SANNN@Z@@YANNN@Z"(double %a0, double %a1) comdat {
L0:
  %v33 = alloca double, align 8
  %v34 = alloca double, align 8
  store double %a0, ptr %v33, align 8
  store double %a1, ptr %v34, align 8
  %t0 = load double, ptr %v33, align 8
  %t1 = load double, ptr %v34, align 8
  %t2 = call double @"?At@M@@SANNN@Z"(double %t0, double %t1)
  ret double %t2
}

$"??$Call@N$1?At@M@@SANNN@Z@@YANNN@Z" = comdat any

define linkonce_odr dso_local float @"?At@M@@SAMMM@Z"(float %a0, float %a1) comdat {
L0:
  %v15 = alloca float, align 4
  %v16 = alloca float, align 4
  store float %a0, ptr %v15, align 4
  store float %a1, ptr %v16, align 4
  %t0 = load float, ptr %v15, align 4
  %t1 = load float, ptr %v16, align 4
  %t2 = fsub float %t0, %t1
  ret float %t2
}

$"?At@M@@SAMMM@Z" = comdat any

define linkonce_odr dso_local double @"?At@M@@SANNN@Z"(double %a0, double %a1) comdat {
L0:
  %v18 = alloca double, align 8
  %v19 = alloca double, align 8
  store double %a0, ptr %v18, align 8
  store double %a1, ptr %v19, align 8
  %t0 = load double, ptr %v18, align 8
  %t1 = load double, ptr %v19, align 8
  %t2 = fmul double %t0, %t1
  ret double %t2
}

$"?At@M@@SANNN@Z" = comdat any


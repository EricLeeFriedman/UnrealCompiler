target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sitofp i32 4 to float
  %t1 = call i32 @"?run@?$Product@M$0A@$0A@@@SAHM@Z"(float %t0)
  %t2 = sitofp i32 1 to double
  %t3 = call i32 @"?twice@?$Product@N$00$04@@SAHN@Z"(double %t2)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i32 @"?run@?$Product@H$0A@$01@@SAHH@Z"(i32 3)
  %t7 = mul nsw i32 %t6, 100000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?run@?$Product@M$0A@$0A@@@SAHM@Z"(float %a0) comdat {
L0:
  %v41 = alloca float, align 4
  store float %a0, ptr %v41, align 4
  %t0 = load float, ptr %v41, align 4
  %t1 = fptosi float %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 3
  ret i32 %t3
}

$"?run@?$Product@M$0A@$0A@@@SAHM@Z" = comdat any

define linkonce_odr dso_local i32 @"?twice@?$Product@N$00$04@@SAHN@Z"(double %a0) comdat {
L0:
  %v25 = alloca double, align 8
  store double %a0, ptr %v25, align 8
  %t0 = load double, ptr %v25, align 8
  %t1 = call i32 @"?run@?$Product@N$00$04@@SAHN@Z"(double %t0)
  %t2 = mul nsw i32 2, %t1
  ret i32 %t2
}

$"?twice@?$Product@N$00$04@@SAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?run@?$Product@H$0A@$01@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
}

$"?run@?$Product@H$0A@$01@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?run@?$Product@N$00$04@@SAHN@Z"(double %a0) comdat {
L0:
  %v37 = alloca double, align 8
  store double %a0, ptr %v37, align 8
  %t0 = load double, ptr %v37, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 100
  %t3 = load double, ptr %v37, align 8
  %t4 = call i32 @"?run@?$Product@N$0A@$04@@SAHN@Z"(double %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"?run@?$Product@N$00$04@@SAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?run@?$Product@N$0A@$04@@SAHN@Z"(double %a0) comdat {
L0:
  %v41 = alloca double, align 8
  store double %a0, ptr %v41, align 8
  %t0 = load double, ptr %v41, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 8
  ret i32 %t3
}

$"?run@?$Product@N$0A@$04@@SAHN@Z" = comdat any


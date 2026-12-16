target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local double @"?hyp@@YAOOO@Z"(double %a0, double %a1) {
L0:
  %v11 = alloca double, align 8
  %v12 = alloca double, align 8
  store double %a0, ptr %v11, align 8
  store double %a1, ptr %v12, align 8
  %t0 = load double, ptr %v11, align 8
  %t1 = sitofp i32 10 to double
  %t2 = fmul double %t0, %t1
  %t3 = load double, ptr %v12, align 8
  %t4 = fadd double %t2, %t3
  ret double %t4
}

define dso_local double @"?hyp@@YANNN@Z"(double %a0, double %a1) {
L0:
  %v14 = alloca double, align 8
  %v15 = alloca double, align 8
  store double %a0, ptr %v14, align 8
  store double %a1, ptr %v15, align 8
  %t0 = load double, ptr %v14, align 8
  %t1 = sitofp i32 100 to double
  %t2 = fmul double %t0, %t1
  %t3 = load double, ptr %v15, align 8
  %t4 = fadd double %t2, %t3
  ret double %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call double @"?hyp@@YAOOO@Z"(double 0x3FF0000000000000, double 0x4000000000000000)
  %t1 = call double @"?hyp@@YANNN@Z"(double 0x4008000000000000, double 0x4010000000000000)
  %t2 = fadd double %t0, %t1
  %t3 = call double @"?hyp@lib@@YANNNN@Z"(double 0x3FF0000000000000, double 0x4000000000000000, double 0x4008000000000000)
  %t4 = fadd double %t2, %t3
  %t5 = fptosi double %t4 to i32
  %t6 = srem i32 %t5, 251
  ret i32 %t6
}

define linkonce_odr dso_local double @"?hyp@lib@@YANNNN@Z"(double %a0, double %a1, double %a2) comdat {
L0:
  %v20 = alloca double, align 8
  %v21 = alloca double, align 8
  %v22 = alloca double, align 8
  store double %a0, ptr %v20, align 8
  store double %a1, ptr %v21, align 8
  store double %a2, ptr %v22, align 8
  %t0 = load double, ptr %v20, align 8
  %t1 = load double, ptr %v21, align 8
  %t2 = fadd double %t0, %t1
  %t3 = load double, ptr %v22, align 8
  %t4 = fadd double %t2, %t3
  ret double %t4
}

$"?hyp@lib@@YANNNN@Z" = comdat any


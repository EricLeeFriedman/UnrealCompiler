target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"base" = dso_local global half 0x3FF0000000000000, align 2

define dso_local double @"widen"(half %a0) noinline {
L0:
  %v12 = alloca half, align 2
  store half %a0, ptr %v12, align 2
  %t0 = load half, ptr %v12, align 2
  %t1 = fpext half %t0 to double
  ret double %t1
}

define dso_local i32 @"run"() {
L0:
  %v16 = alloca double, align 8
  %t0 = fptrunc double 0x0000000000000000 to half
  %t1 = call double @"widen"(half %t0)
  %t2 = fptrunc double 0x3FF0000000000000 to half
  %t3 = call double @"widen"(half %t2)
  %t4 = fadd double %t1, %t3
  %t5 = fneg double 0x3F70000000000000
  %t6 = fptrunc double %t5 to half
  %t7 = call double @"widen"(half %t6)
  %t8 = fadd double %t4, %t7
  %t9 = load half, ptr @"base", align 2
  %t10 = fptrunc double 0x3FF0000000000000 to half
  %t11 = fpext half %t9 to float
  %t12 = fpext half %t10 to float
  %t13 = fadd float %t11, %t12
  %t14 = fptrunc float %t13 to half
  %t15 = call double @"widen"(half %t14)
  %t16 = fadd double %t8, %t15
  store double %t16, ptr %v16, align 8
  %t17 = load double, ptr %v16, align 8
  %t18 = sitofp i32 1000 to double
  %t19 = fmul double %t17, %t18
  %t20 = fptosi double %t19 to i32
  ret i32 %t20
}


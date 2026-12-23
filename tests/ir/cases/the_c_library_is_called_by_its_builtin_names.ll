target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local double @"?mix@@YANNM@Z"(double %a0, float %a1) {
L0:
  %v11 = alloca double, align 8
  %v12 = alloca float, align 4
  %v14 = alloca double, align 8
  store double %a0, ptr %v11, align 8
  store float %a1, ptr %v12, align 4
  %t0 = load double, ptr %v11, align 8
  %t1 = call double @"exp2"(double %t0)
  %t2 = load double, ptr %v11, align 8
  %t3 = call double @"log2"(double %t2)
  %t4 = fadd double %t1, %t3
  %t5 = load double, ptr %v11, align 8
  %t6 = call double @"log10"(double %t5)
  %t7 = fadd double %t4, %t6
  %t8 = load double, ptr %v11, align 8
  %t9 = call double @"cbrt"(double %t8)
  %t10 = fadd double %t7, %t9
  %t11 = load double, ptr %v11, align 8
  %t12 = call double @"expm1"(double %t11)
  %t13 = fadd double %t10, %t12
  %t14 = load double, ptr %v11, align 8
  %t15 = call double @"log1p"(double %t14)
  %t16 = fadd double %t13, %t15
  store double %t16, ptr %v14, align 8
  %t17 = load double, ptr %v11, align 8
  %t18 = call double @"atan2"(double %t17, double 0x4000000000000000)
  %t19 = load double, ptr %v11, align 8
  %t20 = call double @"hypot"(double %t19, double 0x4010000000000000)
  %t21 = fadd double %t18, %t20
  %t22 = load double, ptr %v11, align 8
  %t23 = call double @"tanh"(double %t22)
  %t24 = fadd double %t21, %t23
  %t25 = load double, ptr %v11, align 8
  %t26 = call double @"erf"(double %t25)
  %t27 = fadd double %t24, %t26
  %t28 = load double, ptr %v11, align 8
  %t29 = call double @"remainder"(double %t28, double 0x4008000000000000)
  %t30 = fadd double %t27, %t29
  %t31 = load double, ptr %v14, align 8
  %t32 = fadd double %t31, %t30
  store double %t32, ptr %v14, align 8
  %t33 = load double, ptr %v11, align 8
  %t34 = call double @llvm.maxnum.f64(double %t33, double 0x4000000000000000)
  %t35 = load double, ptr %v11, align 8
  %t36 = call double @llvm.minnum.f64(double %t35, double 0x4000000000000000)
  %t37 = fadd double %t34, %t36
  %t38 = load double, ptr %v11, align 8
  %t39 = call double @llvm.rint.f64(double %t38)
  %t40 = fadd double %t37, %t39
  %t41 = load double, ptr %v11, align 8
  %t42 = call double @llvm.nearbyint.f64(double %t41)
  %t43 = fadd double %t40, %t42
  %t44 = load double, ptr %v11, align 8
  %t45 = load double, ptr %v11, align 8
  %t46 = load double, ptr %v11, align 8
  %t47 = call double @llvm.fma.f64(double %t44, double %t45, double %t46)
  %t48 = fadd double %t43, %t47
  %t49 = load double, ptr %v14, align 8
  %t50 = fadd double %t49, %t48
  store double %t50, ptr %v14, align 8
  %t51 = load double, ptr %v11, align 8
  %t52 = fneg double %t51
  %t53 = call double @llvm.fabs.f64(double %t52)
  %t54 = load double, ptr %v11, align 8
  %t55 = sitofp i32 5 to double
  %t56 = call double @llvm.maxnum.f64(double %t54, double %t55)
  %t57 = fadd double %t53, %t56
  %t58 = load double, ptr %v11, align 8
  %t59 = load double, ptr %v11, align 8
  %t60 = sitofp i32 1 to double
  %t61 = call double @llvm.fma.f64(double %t58, double %t59, double %t60)
  %t62 = fadd double %t57, %t61
  %t63 = load double, ptr %v14, align 8
  %t64 = fadd double %t63, %t62
  store double %t64, ptr %v14, align 8
  %t65 = load double, ptr %v14, align 8
  ret double %t65
}

define dso_local float @"?narrow@@YAMMN@Z"(float %a0, double %a1) {
L0:
  %v26 = alloca float, align 4
  %v27 = alloca double, align 8
  store float %a0, ptr %v26, align 4
  store double %a1, ptr %v27, align 8
  %t0 = load float, ptr %v26, align 4
  %t1 = call float @"exp2f"(float %t0)
  %t2 = load float, ptr %v26, align 4
  %t3 = sitofp i32 2 to float
  %t4 = call float @"powf"(float %t2, float %t3)
  %t5 = fadd float %t1, %t4
  %t6 = load float, ptr %v26, align 4
  %t7 = call float @"sqrtf"(float %t6)
  %t8 = fadd float %t5, %t7
  %t9 = load float, ptr %v26, align 4
  %t10 = call float @"logf"(float %t9)
  %t11 = fadd float %t8, %t10
  %t12 = load float, ptr %v26, align 4
  %t13 = sitofp i32 2 to float
  %t14 = call float @llvm.maxnum.f32(float %t12, float %t13)
  %t15 = fadd float %t11, %t14
  %t16 = load float, ptr %v26, align 4
  %t17 = load double, ptr %v27, align 8
  %t18 = fptrunc double %t17 to float
  %t19 = call float @llvm.minnum.f32(float %t16, float %t18)
  %t20 = fadd float %t15, %t19
  %t21 = load float, ptr %v26, align 4
  %t22 = call float @llvm.rint.f32(float %t21)
  %t23 = fadd float %t20, %t22
  %t24 = load float, ptr %v26, align 4
  %t25 = load float, ptr %v26, align 4
  %t26 = load float, ptr %v26, align 4
  %t27 = call float @llvm.fma.f32(float %t24, float %t25, float %t26)
  %t28 = fadd float %t23, %t27
  %t29 = load float, ptr %v26, align 4
  %t30 = call float @"atanf"(float %t29)
  %t31 = fadd float %t28, %t30
  %t32 = load float, ptr %v26, align 4
  %t33 = call float @"coshf"(float %t32)
  %t34 = fadd float %t31, %t33
  ret float %t34
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call double @"?mix@@YANNM@Z"(double 0x4000000000000000, float 0x3FF0000000000000)
  %t1 = sitofp i32 1000 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  %t4 = call float @"?narrow@@YAMMN@Z"(float 0x4008000000000000, double 0x4004000000000000)
  %t5 = sitofp i32 1000 to float
  %t6 = fmul float %t4, %t5
  %t7 = fptosi float %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

declare double @llvm.maxnum.f64(double, double)

declare double @llvm.minnum.f64(double, double)

declare double @llvm.rint.f64(double)

declare double @llvm.nearbyint.f64(double)

declare double @llvm.fma.f64(double, double, double)

declare double @llvm.fabs.f64(double)

declare float @llvm.maxnum.f32(float, float)

declare float @llvm.minnum.f32(float, float)

declare float @llvm.rint.f32(float)

declare float @llvm.fma.f32(float, float, float)

declare dso_local double @"exp2"(double)

declare dso_local double @"log2"(double)

declare dso_local double @"log10"(double)

declare dso_local double @"cbrt"(double)

declare dso_local double @"expm1"(double)

declare dso_local double @"log1p"(double)

declare dso_local double @"atan2"(double, double)

declare dso_local double @"hypot"(double, double)

declare dso_local double @"tanh"(double)

declare dso_local double @"erf"(double)

declare dso_local double @"remainder"(double, double)

declare dso_local float @"exp2f"(float)

declare dso_local float @"powf"(float, float)

declare dso_local float @"sqrtf"(float)

declare dso_local float @"logf"(float)

declare dso_local float @"atanf"(float)

declare dso_local float @"coshf"(float)


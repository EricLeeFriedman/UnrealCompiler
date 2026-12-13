target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?cls@@YAHN@Z"(double %a0) {
L0:
  %v11 = alloca double, align 8
  store double %a0, ptr %v11, align 8
  %t0 = load double, ptr %v11, align 8
  %t1 = fcmp oeq double %t0, 0.000000e+00
  %t2 = fcmp uno double %t0, %t0
  %t3 = call double @llvm.fabs.f64(double %t0)
  %t4 = fcmp oeq double %t3, 0x7FF0000000000000
  %t5 = fcmp uge double %t3, 0x0010000000000000
  %t6 = select i1 %t5, i32 4, i32 3
  %t7 = select i1 %t4, i32 1, i32 %t6
  %t8 = select i1 %t2, i32 0, i32 %t7
  %t9 = select i1 %t1, i32 2, i32 %t8
  ret i32 %t9
}

define dso_local i32 @"?clsf@@YAHM@Z"(float %a0) {
L0:
  %v13 = alloca float, align 4
  store float %a0, ptr %v13, align 4
  %t0 = load float, ptr %v13, align 4
  %t1 = fcmp oeq float %t0, 0.000000e+00
  %t2 = fcmp uno float %t0, %t0
  %t3 = call float @llvm.fabs.f32(float %t0)
  %t4 = fcmp oeq float %t3, 0x7FF0000000000000
  %t5 = fcmp uge float %t3, 0x3810000000000000
  %t6 = select i1 %t5, i32 4, i32 3
  %t7 = select i1 %t4, i32 1, i32 %t6
  %t8 = select i1 %t2, i32 0, i32 %t7
  %t9 = select i1 %t1, i32 2, i32 %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca double, align 8
  store double 0x0000000000000000, ptr %v16, align 8
  %t0 = call i32 @"?cls@@YAHN@Z"(double 0x0000000000000000)
  %t1 = call i32 @"?cls@@YAHN@Z"(double 0x3FF0000000000000)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?cls@@YAHN@Z"(double 0x000012688B70E62B)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load double, ptr %v16, align 8
  %t8 = fdiv double 0x3FF0000000000000, %t7
  %t9 = call i32 @"?cls@@YAHN@Z"(double %t8)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t6, %t10
  %t12 = load double, ptr %v16, align 8
  %t13 = load double, ptr %v16, align 8
  %t14 = fdiv double %t12, %t13
  %t15 = call i32 @"?cls@@YAHN@Z"(double %t14)
  %t16 = mul nsw i32 %t15, 3
  %t17 = add nsw i32 %t11, %t16
  %t18 = call i32 @"?clsf@@YAHM@Z"(float 0x37A16C2000000000)
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t17, %t19
  %t21 = fneg float 0x4000000000000000
  %t22 = call i32 @"?clsf@@YAHM@Z"(float %t21)
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

declare double @llvm.fabs.f64(double)

declare float @llvm.fabs.f32(float)


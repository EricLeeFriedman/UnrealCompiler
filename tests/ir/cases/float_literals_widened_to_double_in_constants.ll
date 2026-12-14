target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?D@@3NA" = dso_local global double 0x3FE99999A0000000, align 8

@"?F@@3MA" = dso_local global float 0x3FE99999A0000000, align 4

@"?G@@3NA" = dso_local global [8 x i8] c"\00\00\00@33\D3?", align 8

@"?H@@3NA" = internal global double 0x3FD3333340000000, align 8

@"?M@S@@2NA" = dso_local global double 0x3FE3333340000000, align 8

define dso_local double @"?read_k@@YANPEBN@Z"(ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load double, ptr %t0, align 8
  ret double %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca float, align 4
  %v25 = alloca float, align 4
  %v26 = alloca float, align 4
  %v27 = alloca float, align 4
  %v28 = alloca float, align 4
  %v29 = alloca float, align 4
  %v30 = alloca float, align 4
  store float 0x3FE99999A0000000, ptr %v24, align 4
  store float 0x3FB99999A0000000, ptr %v25, align 4
  store float 0x3FC99999A0000000, ptr %v26, align 4
  store float 0x3FD3333340000000, ptr %v27, align 4
  store float 0x3FE6666660000000, ptr %v28, align 4
  store float 0x3FE3333340000000, ptr %v29, align 4
  store float 0x3FECCCCCC0000000, ptr %v30, align 4
  %t0 = load double, ptr @"?D@@3NA", align 8
  %t1 = load atomic volatile float, ptr %v24 acquire, align 4
  %t2 = fpext float %t1 to double
  %t3 = fcmp oeq double %t0, %t2
  %t4 = load float, ptr @"?F@@3MA", align 4
  %t5 = load atomic volatile float, ptr %v24 acquire, align 4
  %t6 = fcmp oeq float %t4, %t5
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = zext i1 %t3 to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = load double, ptr @"?G@@3NA", align 8
  %t12 = load atomic volatile float, ptr %v25 acquire, align 4
  %t13 = load atomic volatile float, ptr %v26 acquire, align 4
  %t14 = fadd float %t12, %t13
  %t15 = fpext float %t14 to double
  %t16 = fcmp oeq double %t11, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 4
  %t19 = add nsw i32 %t10, %t18
  %t20 = load double, ptr @"?H@@3NA", align 8
  %t21 = load atomic volatile float, ptr %v27 acquire, align 4
  %t22 = fpext float %t21 to double
  %t23 = fcmp oeq double %t20, %t22
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 8
  %t26 = add nsw i32 %t19, %t25
  %t27 = load double, ptr @"static.23.0", align 8
  %t28 = load atomic volatile float, ptr %v28 acquire, align 4
  %t29 = fpext float %t28 to double
  %t30 = fcmp oeq double %t27, %t29
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 %t31, 16
  %t33 = add nsw i32 %t26, %t32
  %t34 = load double, ptr @"?M@S@@2NA", align 8
  %t35 = load atomic volatile float, ptr %v29 acquire, align 4
  %t36 = fpext float %t35 to double
  %t37 = fcmp oeq double %t34, %t36
  %t38 = zext i1 %t37 to i32
  %t39 = mul nsw i32 %t38, 32
  %t40 = add nsw i32 %t33, %t39
  %t41 = call double @"?read_k@@YANPEBN@Z"(ptr @.str.0)
  %t42 = load atomic volatile float, ptr %v30 acquire, align 4
  %t43 = fpext float %t42 to double
  %t44 = fcmp oeq double %t41, %t43
  %t45 = zext i1 %t44 to i32
  %t46 = mul nsw i32 %t45, 64
  %t47 = add nsw i32 %t40, %t46
  ret i32 %t47
}

@.str.0 = private unnamed_addr constant [8 x i8] c"\00\00\00\C0\CC\CC\EC?", align 8

@"static.23.0" = internal global double 0x3FE6666660000000, align 8


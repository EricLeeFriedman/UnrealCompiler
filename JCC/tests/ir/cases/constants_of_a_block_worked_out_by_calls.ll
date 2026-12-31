target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?numbers@@YAHH@Z"(i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i8, align 1
  %v40 = alloca i8, align 1
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  store i32 2, ptr %v32, align 4
  store i32 1, ptr %v33, align 4
  store i32 2, ptr %v34, align 4
  store i32 4294967295, ptr %v35, align 4
  store i32 1, ptr %v36, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"?which@@YAHH@Z"(i32 0)
  br label %L3
L2:
  %t3 = call i32 @"?which@@YAHH@Z"(i32 0)
  br label %L3
L3:
  %t4 = phi i32 [ %t2, %L1 ], [ %t3, %L2 ]
  store i32 %t4, ptr %v37, align 4
  store i32 1, ptr %v38, align 4
  store i8 1, ptr %v39, align 1
  %t5 = zext i1 false to i8
  store i8 %t5, ptr %v40, align 1
  store i32 11, ptr %v41, align 4
  %t6 = load i32, ptr %v30, align 4
  %t7 = call i32 @"?which@@YAHH@Z"(i32 0)
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v42, align 4
  %t9 = call i32 @"?which@@YAHH@Z"(i32 0)
  store i32 5, ptr %v30, align 4
  %t10 = add nsw i32 %t9, 0
  store i32 %t10, ptr %v43, align 4
  %t11 = call i32 @"?which@@YAHH@Z"(i32 0)
  %t12 = add nsw i32 1, %t11
  store i32 %t12, ptr %v44, align 4
  %t13 = call i32 @"?which@@YAHH@Z"(i32 0)
  %t14 = add nsw i32 1, %t13
  store i32 %t14, ptr %v45, align 4
  %t15 = load i32, ptr %v32, align 4
  %t16 = load i32, ptr %v33, align 4
  %t17 = mul nsw i32 10, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v34, align 4
  %t20 = mul nsw i32 100, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = load i32, ptr %v35, align 4
  %t23 = mul nsw i32 1000, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = load i32, ptr %v36, align 4
  %t26 = mul nsw i32 7, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = load i32, ptr %v37, align 4
  %t29 = mul nsw i32 11, %t28
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr %v38, align 4
  %t32 = mul nsw i32 13, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = load i8, ptr %v39, align 1
  %t35 = sext i8 %t34 to i32
  %t36 = mul nsw i32 17, %t35
  %t37 = add nsw i32 %t33, %t36
  %t38 = load i8, ptr %v40, align 1
  %t39 = trunc i8 %t38 to i1
  %t40 = zext i1 %t39 to i32
  %t41 = mul nsw i32 19, %t40
  %t42 = add nsw i32 %t37, %t41
  %t43 = load i32, ptr %v41, align 4
  %t44 = mul nsw i32 23, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = load i32, ptr %v42, align 4
  %t47 = mul nsw i32 29, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = load i32, ptr %v43, align 4
  %t50 = mul nsw i32 31, %t49
  %t51 = add nsw i32 %t48, %t50
  %t52 = load i32, ptr %v44, align 4
  %t53 = mul nsw i32 37, %t52
  %t54 = add nsw i32 %t51, %t53
  %t55 = load atomic volatile i32, ptr %v45 acquire, align 4
  %t56 = mul nsw i32 41, %t55
  %t57 = add nsw i32 %t54, %t56
  ret i32 %t57
}

define dso_local i32 @"?floats@@YAHXZ"() {
L0:
  %v47 = alloca float, align 4
  %v48 = alloca float, align 4
  %v49 = alloca double, align 8
  %v50 = alloca float, align 4
  %v51 = alloca float, align 4
  store float 0x3FF8000000000000, ptr %v47, align 4
  store float 0x4008000000000000, ptr %v48, align 4
  %t0 = fpext float 0x4004000000000000 to double
  store double %t0, ptr %v49, align 8
  %t1 = call float @"?part@@YAMXZ"()
  store float %t1, ptr %v50, align 4
  %t2 = call float @"?part@@YAMXZ"()
  store float %t2, ptr %v51, align 4
  %t3 = load float, ptr %v47, align 4
  %t4 = sitofp i32 2 to float
  %t5 = fmul float %t3, %t4
  %t6 = load float, ptr %v48, align 4
  %t7 = sitofp i32 10 to float
  %t8 = fmul float %t6, %t7
  %t9 = fadd float %t5, %t8
  %t10 = load double, ptr %v49, align 8
  %t11 = sitofp i32 100 to double
  %t12 = fmul double %t10, %t11
  %t13 = fpext float %t9 to double
  %t14 = fadd double %t13, %t12
  %t15 = load float, ptr %v50, align 4
  %t16 = sitofp i32 1000 to float
  %t17 = fmul float %t15, %t16
  %t18 = fpext float %t17 to double
  %t19 = fadd double %t14, %t18
  %t20 = load float, ptr %v51, align 4
  %t21 = sitofp i32 10000 to float
  %t22 = fmul float %t20, %t21
  %t23 = fpext float %t22 to double
  %t24 = fadd double %t19, %t23
  %t25 = load float, ptr @"static.52.0", align 4
  %t26 = sitofp i32 100000 to float
  %t27 = fmul float %t25, %t26
  %t28 = fpext float %t27 to double
  %t29 = fadd double %t24, %t28
  %t30 = fptosi double %t29 to i32
  ret i32 %t30
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?numbers@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?floats@@YAHXZ"()
  %t2 = mul nsw i32 3, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$made@H@@YAHH@Z"(i32 4)
  %t5 = mul nsw i32 5, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$made@N@@YAHN@Z"(double 0x4000000000000000)
  %t8 = mul nsw i32 7, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?which@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  br i1 false, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v11, align 4
  %t1 = add nsw i32 1, %t0
  br label %L3
L2:
  %t2 = load i32, ptr %v11, align 4
  %t3 = add nsw i32 2, %t2
  br label %L3
L3:
  %t4 = phi i32 [ %t1, %L1 ], [ %t3, %L2 ]
  ret i32 %t4
}

$"?which@@YAHH@Z" = comdat any

define linkonce_odr dso_local float @"?part@@YAMXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi float [ 0x3FF8000000000000, %L1 ], [ 0x4004000000000000, %L2 ]
  ret float %t0
}

$"?part@@YAMXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  store i32 101, ptr %v27, align 4
  store i32 2, ptr %v28, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = call i32 @"?which@@YAHH@Z"(i32 0)
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v29, align 4
  %t3 = load i32, ptr %v27, align 4
  %t4 = load i32, ptr %v28, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v29, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$made@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$made@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v24 = alloca double, align 8
  %v27 = alloca double, align 8
  %v28 = alloca double, align 8
  %v29 = alloca double, align 8
  store double %a0, ptr %v24, align 8
  store double 0x4059400000000000, ptr %v27, align 8
  %t0 = call i32 @"?which@@YAHH@Z"(i32 0)
  %t1 = sitofp i32 1 to double
  %t2 = sitofp i32 %t0 to double
  %t3 = fadd double %t2, %t1
  store double %t3, ptr %v28, align 8
  %t4 = load double, ptr %v24, align 8
  %t5 = call i32 @"?which@@YAHH@Z"(i32 0)
  %t6 = sitofp i32 %t5 to double
  %t7 = fadd double %t4, %t6
  store double %t7, ptr %v29, align 8
  %t8 = load double, ptr %v27, align 8
  %t9 = load double, ptr %v28, align 8
  %t10 = fadd double %t8, %t9
  %t11 = load double, ptr %v29, align 8
  %t12 = fadd double %t10, %t11
  %t13 = fptosi double %t12 to i32
  ret i32 %t13
}

$"??$made@N@@YAHN@Z" = comdat any

@"static.52.0" = internal constant float 0x3FF8000000000000, align 4


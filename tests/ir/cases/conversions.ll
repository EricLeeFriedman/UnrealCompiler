target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?widen@@YA_JFCG_N@Z"(i16 %a0, i8 %a1, i16 %a2, i1 zeroext %a3) {
L0:
  %v11 = alloca i16, align 2
  %v12 = alloca i8, align 1
  %v13 = alloca i16, align 2
  %v14 = alloca i8, align 1
  %v16 = alloca i64, align 8
  store i16 %a0, ptr %v11, align 2
  store i8 %a1, ptr %v12, align 1
  store i16 %a2, ptr %v13, align 2
  %t0 = zext i1 %a3 to i8
  store i8 %t0, ptr %v14, align 1
  %t1 = load i16, ptr %v11, align 2
  %t2 = sext i16 %t1 to i64
  store i64 %t2, ptr %v16, align 8
  %t3 = load i64, ptr %v16, align 8
  %t4 = load i8, ptr %v12, align 1
  %t5 = sext i8 %t4 to i64
  %t6 = mul nsw i64 %t3, %t5
  %t7 = load i16, ptr %v13, align 2
  %t8 = zext i16 %t7 to i64
  %t9 = sub nsw i64 %t6, %t8
  store i64 %t9, ptr %v16, align 8
  %t10 = load i8, ptr %v14, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = load i64, ptr %v16, align 8
  %t13 = zext i1 %t11 to i64
  %t14 = add nsw i64 %t12, %t13
  store i64 %t14, ptr %v16, align 8
  %t15 = load i64, ptr %v16, align 8
  ret i64 %t15
}

define dso_local i32 @"?narrow@@YAH_J@Z"(i64 %a0) {
L0:
  %v17 = alloca i64, align 8
  %v19 = alloca i8, align 1
  %v20 = alloca i8, align 1
  %v21 = alloca i16, align 2
  store i64 %a0, ptr %v17, align 8
  %t0 = load i64, ptr %v17, align 8
  %t1 = trunc i64 %t0 to i8
  store i8 %t1, ptr %v19, align 1
  %t2 = load i64, ptr %v17, align 8
  %t3 = trunc i64 %t2 to i8
  store i8 %t3, ptr %v20, align 1
  %t4 = load i64, ptr %v17, align 8
  %t5 = trunc i64 %t4 to i16
  store i16 %t5, ptr %v21, align 2
  %t6 = load i8, ptr %v19, align 1
  %t7 = load i8, ptr %v20, align 1
  %t8 = sext i8 %t6 to i32
  %t9 = zext i8 %t7 to i32
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i16, ptr %v21, align 2
  %t12 = sext i16 %t11 to i32
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define dso_local double @"?to_double@@YANHI_JM@Z"(i32 %a0, i32 %a1, i64 %a2, float %a3) {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i64, align 8
  %v25 = alloca float, align 4
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  store i64 %a2, ptr %v24, align 8
  store float %a3, ptr %v25, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = load i32, ptr %v23, align 4
  %t2 = add i32 %t0, %t1
  %t3 = load i64, ptr %v24, align 8
  %t4 = zext i32 %t2 to i64
  %t5 = add nsw i64 %t4, %t3
  %t6 = load float, ptr %v25, align 4
  %t7 = sitofp i64 %t5 to float
  %t8 = fadd float %t7, %t6
  %t9 = fpext float %t8 to double
  ret double %t9
}

define dso_local i32 @"?from_double@@YAHNM@Z"(double %a0, float %a1) {
L0:
  %v27 = alloca double, align 8
  %v28 = alloca float, align 4
  store double %a0, ptr %v27, align 8
  store float %a1, ptr %v28, align 4
  %t0 = load double, ptr %v27, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = load float, ptr %v28, align 4
  %t3 = fptosi float %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  %t5 = load double, ptr %v27, align 8
  %t6 = sub nsw i32 0, 2
  %t7 = sitofp i32 %t6 to double
  %t8 = fmul double %t5, %t7
  %t9 = fptoui double %t8 to i32
  %t10 = add nsw i32 %t4, %t9
  %t11 = load float, ptr %v28, align 4
  %t12 = sitofp i32 1000 to float
  %t13 = fmul float %t11, %t12
  %t14 = fptosi float %t13 to i64
  %t15 = trunc i64 %t14 to i32
  %t16 = add nsw i32 %t10, %t15
  ret i32 %t16
}

define dso_local zeroext i1 @"?truth@@YA_NHNPEAH@Z"(i32 %a0, double %a1, ptr %a2) {
L0:
  %v30 = alloca i32, align 4
  %v31 = alloca double, align 8
  %v32 = alloca ptr, align 8
  %v34 = alloca i8, align 1
  %v35 = alloca i8, align 1
  %v36 = alloca i8, align 1
  store i32 %a0, ptr %v30, align 4
  store double %a1, ptr %v31, align 8
  store ptr %a2, ptr %v32, align 8
  %t0 = load i32, ptr %v30, align 4
  %t1 = icmp ne i32 %t0, 0
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v34, align 1
  %t3 = load double, ptr %v31, align 8
  %t4 = fcmp une double %t3, 0.0
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %v35, align 1
  %t6 = load ptr, ptr %v32, align 8
  %t7 = icmp ne ptr %t6, null
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %v36, align 1
  %t9 = load i8, ptr %v34, align 1
  %t10 = trunc i8 %t9 to i1
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = load i8, ptr %v35, align 1
  %t12 = trunc i8 %t11 to i1
  br label %L2
L2:
  %t13 = phi i1 [ false, %L0 ], [ %t12, %L1 ]
  br i1 %t13, label %L3, label %L4
L3:
  %t14 = load i8, ptr %v36, align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = xor i1 %t15, true
  br label %L4
L4:
  %t17 = phi i1 [ false, %L2 ], [ %t16, %L3 ]
  ret i1 %t17
}

define dso_local i32 @"?mixed@@YAIHI@Z"(i32 %a0, i32 %a1) {
L0:
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v38, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = load i32, ptr %v38, align 4
  %t2 = add i32 %t0, %t1
  ret i32 %t2
}

define dso_local zeroext i1 @"?compare@@YA_NHI_JE@Z"(i32 %a0, i32 %a1, i64 %a2, i8 %a3) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i64, align 8
  %v43 = alloca i8, align 1
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  store i64 %a2, ptr %v42, align 8
  store i8 %a3, ptr %v43, align 1
  %t0 = load i32, ptr %v40, align 4
  %t1 = load i64, ptr %v42, align 8
  %t2 = sext i32 %t0 to i64
  %t3 = icmp slt i64 %t2, %t1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v41, align 4
  %t5 = load i8, ptr %v43, align 1
  %t6 = zext i8 %t5 to i32
  %t7 = icmp ugt i32 %t4, %t6
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load i32, ptr %v40, align 4
  %t10 = load i32, ptr %v41, align 4
  %t11 = icmp ugt i32 %t9, %t10
  br label %L4
L4:
  %t12 = phi i1 [ false, %L2 ], [ %t11, %L3 ]
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = load i64, ptr %v42, align 8
  %t14 = load i8, ptr %v43, align 1
  %t15 = zext i8 %t14 to i64
  %t16 = icmp sge i64 %t13, %t15
  br label %L6
L6:
  %t17 = phi i1 [ false, %L4 ], [ %t16, %L5 ]
  ret i1 %t17
}

define dso_local float @"?fl@@YAMMN@Z"(float %a0, double %a1) {
L0:
  %v45 = alloca float, align 4
  %v46 = alloca double, align 8
  %v48 = alloca float, align 4
  store float %a0, ptr %v45, align 4
  store double %a1, ptr %v46, align 8
  %t0 = load float, ptr %v45, align 4
  %t1 = load double, ptr %v46, align 8
  %t2 = fpext float %t0 to double
  %t3 = fmul double %t2, %t1
  %t4 = fptrunc double %t3 to float
  store float %t4, ptr %v48, align 4
  %t5 = load float, ptr %v48, align 4
  %t6 = sitofp i32 1 to float
  %t7 = fadd float %t5, %t6
  store float %t7, ptr %v48, align 4
  %t8 = load float, ptr %v48, align 4
  %t9 = sitofp i32 3 to float
  %t10 = fdiv float %t8, %t9
  ret float %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  %t0 = sub nsw i32 0, 300
  %t1 = trunc i32 %t0 to i16
  %t2 = sub nsw i32 0, 5
  %t3 = trunc i32 %t2 to i8
  %t4 = trunc i32 65000 to i16
  %t5 = call i64 @"?widen@@YA_JFCG_N@Z"(i16 %t1, i8 %t3, i16 %t4, i1 zeroext true)
  %t6 = trunc i64 %t5 to i32
  %t7 = call i32 @"?narrow@@YAH_J@Z"(i64 5124095575370701)
  %t8 = add nsw i32 %t6, %t7
  %t9 = sub nsw i32 0, 3
  %t10 = sext i32 5 to i64
  %t11 = call double @"?to_double@@YANHI_JM@Z"(i32 %t9, i32 4000000000, i64 %t10, float 0x4004000000000000)
  %t12 = sitofp i32 1000 to double
  %t13 = fdiv double %t11, %t12
  %t14 = fptosi double %t13 to i32
  %t15 = add nsw i32 %t8, %t14
  store i32 %t15, ptr %v50, align 4
  %t16 = fneg double 0x401F99999999999A
  %t17 = call i32 @"?from_double@@YAHNM@Z"(double %t16, float 0x400FEB8520000000)
  %t18 = call zeroext i1 @"?truth@@YA_NHNPEAH@Z"(i32 1, double 0x3FE0000000000000, ptr null)
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t17, %t19
  %t21 = sub nsw i32 0, 1
  %t22 = call i32 @"?mixed@@YAIHI@Z"(i32 %t21, i32 2)
  %t23 = add nsw i32 %t20, %t22
  %t24 = sub nsw i32 0, 1
  %t25 = sext i32 5 to i64
  %t26 = trunc i32 3 to i8
  %t27 = call zeroext i1 @"?compare@@YA_NHI_JE@Z"(i32 %t24, i32 7, i64 %t25, i8 %t26)
  %t28 = zext i1 %t27 to i32
  %t29 = add nsw i32 %t23, %t28
  %t30 = load i32, ptr %v50, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v50, align 4
  %t32 = load i32, ptr %v50, align 4
  %t33 = call float @"?fl@@YAMMN@Z"(float 0x3FF8000000000000, double 0x4002000000000000)
  %t34 = sitofp i32 1000 to float
  %t35 = fmul float %t33, %t34
  %t36 = fptosi float %t35 to i32
  %t37 = add nsw i32 %t32, %t36
  ret i32 %t37
}


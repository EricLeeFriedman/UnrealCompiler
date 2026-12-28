target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local double @"?poly@@YANN@Z"(double %a0) {
L0:
  %v11 = alloca double, align 8
  store double %a0, ptr %v11, align 8
  %t0 = load double, ptr %v11, align 8
  %t1 = fmul double 0x4008000000000000, %t0
  %t2 = load double, ptr %v11, align 8
  %t3 = fmul double %t1, %t2
  %t4 = load double, ptr %v11, align 8
  %t5 = fmul double 0x4004000000000000, %t4
  %t6 = fsub double %t3, %t5
  %t7 = fadd double %t6, 0x4059000000000000
  %t8 = fsub double %t7, 0x3FD0000000000000
  ret double %t8
}

define dso_local float @"?mixf@@YAMMH@Z"(float %a0, i32 %a1) {
L0:
  %v13 = alloca float, align 4
  %v14 = alloca i32, align 4
  %v16 = alloca float, align 4
  store float %a0, ptr %v13, align 4
  store i32 %a1, ptr %v14, align 4
  %t0 = load float, ptr %v13, align 4
  %t1 = load i32, ptr %v14, align 4
  %t2 = sitofp i32 %t1 to float
  %t3 = fdiv float %t0, %t2
  store float %t3, ptr %v16, align 4
  %t4 = load float, ptr %v16, align 4
  %t5 = fsub float %t4, 0x3FC0000000000000
  store float %t5, ptr %v16, align 4
  %t6 = load float, ptr %v16, align 4
  %t7 = fneg float %t6
  ret float %t7
}

define dso_local zeroext i1 @"?order@@YA_NNN@Z"(double %a0, double %a1) {
L0:
  %v17 = alloca double, align 8
  %v18 = alloca double, align 8
  store double %a0, ptr %v17, align 8
  store double %a1, ptr %v18, align 8
  %t0 = load double, ptr %v17, align 8
  %t1 = load double, ptr %v18, align 8
  %t2 = fcmp olt double %t0, %t1
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load double, ptr %v17, align 8
  %t4 = load double, ptr %v18, align 8
  %t5 = sitofp i32 2 to double
  %t6 = fmul double %t4, %t5
  %t7 = fcmp oge double %t3, %t6
  br label %L2
L2:
  %t8 = phi i1 [ true, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L4, label %L3
L3:
  %t9 = load double, ptr %v17, align 8
  %t10 = load double, ptr %v18, align 8
  %t11 = fcmp oeq double %t9, %t10
  br label %L4
L4:
  %t12 = phi i1 [ true, %L2 ], [ %t11, %L3 ]
  br i1 %t12, label %L6, label %L5
L5:
  %t13 = load double, ptr %v17, align 8
  %t14 = load double, ptr %v17, align 8
  %t15 = fcmp une double %t13, %t14
  br label %L6
L6:
  %t16 = phi i1 [ true, %L4 ], [ %t15, %L5 ]
  ret i1 %t16
}

define dso_local double @"?steps@@YANH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  %v22 = alloca double, align 8
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v22, align 8
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v23, align 4
  %t2 = load i32, ptr %v20, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load double, ptr %v22, align 8
  %t5 = fadd double %t4, 0x3FE0000000000000
  store double %t5, ptr %v22, align 8
  %t6 = load double, ptr %v22, align 8
  %t7 = fmul double %t6, 0x3FF4000000000000
  store double %t7, ptr %v22, align 8
  br label %L3
L3:
  %t8 = load i32, ptr %v23, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v23, align 4
  br label %L1
L4:
  %t10 = load double, ptr %v22, align 8
  %t11 = fadd double %t10, 1.0
  store double %t11, ptr %v22, align 8
  %t12 = load double, ptr %v22, align 8
  %t13 = fadd double %t12, -1.0
  store double %t13, ptr %v22, align 8
  %t14 = load double, ptr %v22, align 8
  ret double %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call double @"?poly@@YANN@Z"(double 0x4004000000000000)
  %t1 = sitofp i32 100 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  %t4 = call float @"?mixf@@YAMMH@Z"(float 0x401C000000000000, i32 2)
  %t5 = sitofp i32 1000 to float
  %t6 = fmul float %t4, %t5
  %t7 = fptosi float %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  %t9 = call zeroext i1 @"?order@@YA_NNN@Z"(double 0x3FF8000000000000, double 0x4004000000000000)
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  %t12 = call zeroext i1 @"?order@@YA_NNN@Z"(double 0x4010000000000000, double 0x4008000000000000)
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t11, %t13
  %t15 = call double @"?steps@@YANH@Z"(i32 6)
  %t16 = sitofp i32 1000 to double
  %t17 = fmul double %t15, %t16
  %t18 = fptosi double %t17 to i32
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}


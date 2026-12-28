target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal double @"lambda.8"(ptr %closure, double %a0) {
L0:
  %v24 = alloca double, align 8
  store double %a0, ptr %v24, align 8
  %t0 = load double, ptr %v24, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fdiv double %t0, %t1
  ret double %t2
}

define internal i64 @"lambda.9"(ptr %closure, i64 %a0) {
L0:
  %v24 = alloca i64, align 8
  store i64 %a0, ptr %v24, align 8
  %t0 = load i64, ptr %v24, align 8
  %t1 = sext i32 2 to i64
  %t2 = sdiv i64 %t0, %t1
  ret i64 %t2
}

define internal i32 @"lambda.10"(ptr %closure, ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.11"(ptr %closure, ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.12"(ptr %closure, ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define internal i32 @"lambda.13"(ptr %closure, i64 %a0) {
L0:
  %v34 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v34, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define internal double @"lambda.14"(ptr %closure, double %a0, i32 %a1) {
L0:
  %v38 = alloca double, align 8
  %v39 = alloca i32, align 4
  store double %a0, ptr %v38, align 8
  store i32 %a1, ptr %v39, align 4
  %t0 = load double, ptr %v38, align 8
  %t1 = load i32, ptr %v39, align 4
  %t2 = sitofp i32 %t1 to double
  %t3 = fadd double %t0, %t2
  %t4 = sext i32 100 to i64
  %t5 = mul i64 8, %t4
  %t6 = sext i32 1000 to i64
  %t7 = mul i64 4, %t6
  %t8 = add i64 %t5, %t7
  %t9 = trunc i64 %t8 to i32
  %t10 = sitofp i32 %t9 to double
  %t11 = fadd double %t3, %t10
  ret double %t11
}

define internal double @"lambda.15"(ptr %closure, float %a0, double %a1) {
L0:
  %v38 = alloca float, align 4
  %v39 = alloca double, align 8
  store float %a0, ptr %v38, align 4
  store double %a1, ptr %v39, align 8
  %t0 = load float, ptr %v38, align 4
  %t1 = load double, ptr %v39, align 8
  %t2 = fpext float %t0 to double
  %t3 = fadd double %t2, %t1
  %t4 = sext i32 100 to i64
  %t5 = mul i64 4, %t4
  %t6 = sext i32 1000 to i64
  %t7 = mul i64 8, %t6
  %t8 = add i64 %t5, %t7
  %t9 = trunc i64 %t8 to i32
  %t10 = sitofp i32 %t9 to double
  %t11 = fadd double %t3, %t10
  ret double %t11
}

define internal double @"lambda.16"(ptr %closure, i64 %a0, double %a1) {
L0:
  %v50 = alloca i64, align 8
  %v51 = alloca double, align 8
  store i64 %a0, ptr %v50, align 8
  store double %a1, ptr %v51, align 8
  %t0 = load i64, ptr %v50, align 8
  %t1 = sitofp i64 %t0 to double
  %t2 = fadd double 0x3FE0000000000000, %t1
  %t3 = load double, ptr %v51, align 8
  %t4 = fadd double %t2, %t3
  %t5 = trunc i64 8 to i32
  %t6 = trunc i64 8 to i32
  %t7 = add nsw i32 %t6, 0
  %t8 = add nsw i32 %t5, %t7
  %t9 = mul nsw i32 %t8, 100
  %t10 = sitofp i32 %t9 to double
  %t11 = fadd double %t4, %t10
  ret double %t11
}

define internal double @"lambda.17"(ptr %closure, double %a0, i32 %a1, i32 %a2) {
L0:
  %v50 = alloca double, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store double %a0, ptr %v50, align 8
  store i32 %a1, ptr %v51, align 4
  store i32 %a2, ptr %v52, align 4
  %t0 = load double, ptr %v50, align 8
  %t1 = fadd double 0x3FE0000000000000, %t0
  %t2 = load i32, ptr %v51, align 4
  %t3 = sitofp i32 %t2 to double
  %t4 = fadd double %t1, %t3
  %t5 = load i32, ptr %v52, align 4
  %t6 = sitofp i32 %t5 to double
  %t7 = fadd double %t4, %t6
  %t8 = trunc i64 8 to i32
  %t9 = trunc i64 4 to i32
  %t10 = trunc i64 4 to i32
  %t11 = add nsw i32 %t10, 0
  %t12 = add nsw i32 %t9, %t11
  %t13 = add nsw i32 %t8, %t12
  %t14 = mul nsw i32 %t13, 100
  %t15 = sitofp i32 %t14 to double
  %t16 = fadd double %t7, %t15
  ret double %t16
}

define internal i32 @"lambda.18"(ptr %closure, i64 %a0) {
L0:
  %v45 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v45, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

define internal double @"lambda.20"(ptr %closure, double %a0) {
L0:
  %v48 = alloca double, align 8
  store double %a0, ptr %v48, align 8
  %t0 = load double, ptr %v48, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fdiv double %t0, %t1
  ret double %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v26 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  %v46 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v22, ptr align 1 %m0, i64 1, i1 false)
  %t0 = sitofp i32 3 to double
  %t1 = call double @"lambda.8"(ptr %v22, double %t0)
  %t2 = sitofp i32 10 to double
  %t3 = fmul double %t1, %t2
  %t4 = fptosi double %t3 to i32
  %t5 = sext i32 3 to i64
  %t6 = call i64 @"lambda.9"(ptr %v22, i64 %t5)
  %t7 = sext i32 1 to i64
  %t8 = icmp eq i64 %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m1, i64 1, i1 false)
  %t11 = sext i32 2 to i64
  store i64 %t11, ptr %m2, align 8
  %t12 = call i32 @"lambda.10"(ptr %v26, ptr %m2)
  %t13 = mul nsw i32 %t12, 3
  %t14 = trunc i32 65 to i8
  store i8 %t14, ptr %m3, align 1
  %t15 = call i32 @"lambda.11"(ptr %v26, ptr %m3)
  %t16 = mul nsw i32 %t15, 5
  %t17 = add nsw i32 %t13, %t16
  %t18 = load i32, ptr %v25, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m4, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m5, i64 1, i1 false)
  %t20 = sext i32 2 to i64
  store i64 %t20, ptr %m6, align 8
  %t21 = call i32 @"lambda.12"(ptr %v29, ptr %m6)
  %t22 = mul nsw i32 %t21, 7
  call void @llvm.memset.p0.i64(ptr align 8 %m7, i8 0, i64 8, i1 false)
  %t23 = sext i32 1 to i64
  store i64 %t23, ptr %m7, align 8
  %t24 = load i64, ptr %m7, align 8
  %t25 = call i32 @"lambda.13"(ptr %v32, i64 %t24)
  %t26 = mul nsw i32 %t25, 11
  %t27 = add nsw i32 %t22, %t26
  %t28 = load i32, ptr %v25, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v35, ptr align 1 %m8, i64 1, i1 false)
  %t30 = sitofp i32 1 to double
  %t31 = call double @"lambda.14"(ptr %v35, double %t30, i32 2)
  %t32 = fptosi double %t31 to i32
  %t33 = sitofp i32 2 to double
  %t34 = sitofp i32 1 to float
  %t35 = call double @"lambda.15"(ptr %v35, float %t34, double %t33)
  %t36 = fptosi double %t35 to i32
  %t37 = mul nsw i32 %t36, 13
  %t38 = add nsw i32 %t32, %t37
  %t39 = load i32, ptr %v25, align 4
  %t40 = add nsw i32 %t39, %t38
  store i32 %t40, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v40, ptr align 1 %m9, i64 1, i1 false)
  %t41 = sitofp i32 2 to double
  %t42 = sext i32 1 to i64
  %t43 = call double @"lambda.16"(ptr %v40, i64 %t42, double %t41)
  %t44 = sitofp i32 10 to double
  %t45 = fmul double %t43, %t44
  %t46 = fptosi double %t45 to i32
  %t47 = sitofp i32 1 to double
  %t48 = call double @"lambda.17"(ptr %v40, double %t47, i32 2, i32 3)
  %t49 = sitofp i32 10 to double
  %t50 = fmul double %t48, %t49
  %t51 = fptosi double %t50 to i32
  %t52 = mul nsw i32 %t51, 17
  %t53 = add nsw i32 %t46, %t52
  %t54 = load i32, ptr %v25, align 4
  %t55 = add nsw i32 %t54, %t53
  store i32 %t55, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v43, ptr align 1 %m10, i64 1, i1 false)
  %t56 = call ptr @"??0Big@@QEAA@H@Z"(ptr %m11, i32 2)
  %t57 = load i64, ptr %m11, align 8
  %t58 = call i32 @"lambda.18"(ptr %v43, i64 %t57)
  %t59 = mul nsw i32 %t58, 19
  %t60 = call i32 @"lambda.19"(ptr %v43, i32 2)
  %t61 = mul nsw i32 %t60, 23
  %t62 = add nsw i32 %t59, %t61
  %t63 = load i32, ptr %v25, align 4
  %t64 = add nsw i32 %t63, %t62
  store i32 %t64, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v46, ptr align 1 %m12, i64 1, i1 false)
  %t65 = load i32, ptr %v25, align 4
  %t66 = sitofp i32 5 to double
  %t67 = call double @"lambda.20"(ptr %v46, double %t66)
  %t68 = sitofp i32 4 to double
  %t69 = fmul double %t67, %t68
  %t70 = fptosi double %t69 to i32
  %t71 = add nsw i32 %t65, %t70
  ret i32 %t71
}

define linkonce_odr dso_local ptr @"??0Big@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  %t3 = sext i32 %t2 to i64
  store i64 %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Big@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


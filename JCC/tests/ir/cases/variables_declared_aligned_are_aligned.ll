target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Pair@@3PA_JA" = dso_local global [2 x i64] zeroinitializer, align 16

@"?Aligned@@3PA_JA" = dso_local global [2 x i64] zeroinitializer, align 32

@"?Wide@@3US@@A" = dso_local global [8 x i8] zeroinitializer, align 64

@"?Table@@3QBMB" = internal constant [16 x i8] c"\00\00\80?\00\00\00@\00\00@@\00\00\80@", align 16

@"?M@C@@2PAMA" = dso_local global [16 x i8] c"\00\00\80?\00\00\00@\00\00@@\00\00\80@", align 32

define dso_local ptr @"?Local@@YAPEBMXZ"() {
L0:
  ret ptr @"static.24.0"
}

define dso_local i32 @"?Misaligned@@YAHPEBX_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i64, align 8
  store ptr %a0, ptr %v25, align 8
  store i64 %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = load i64, ptr %v26, align 8
  %t3 = sext i32 1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = and i64 %t1, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [3 x float], align 32
  %v30 = alloca i32, align 64
  %v31 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 12, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v29, align 4
  %t1 = getelementptr inbounds i8, ptr %v29, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v29, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  store i32 4, ptr %v30, align 4
  %t5 = sext i32 16 to i64
  %t6 = call i32 @"?Misaligned@@YAHPEBX_K@Z"(ptr @"?Pair@@3PA_JA", i64 %t5)
  %t7 = sext i32 32 to i64
  %t8 = call i32 @"?Misaligned@@YAHPEBX_K@Z"(ptr @"?Aligned@@3PA_JA", i64 %t7)
  %t9 = add nsw i32 %t6, %t8
  %t10 = sext i32 64 to i64
  %t11 = call i32 @"?Misaligned@@YAHPEBX_K@Z"(ptr @"?Wide@@3US@@A", i64 %t10)
  %t12 = add nsw i32 %t9, %t11
  %t13 = sext i32 16 to i64
  %t14 = call i32 @"?Misaligned@@YAHPEBX_K@Z"(ptr @"?Table@@3QBMB", i64 %t13)
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v31, align 4
  %t16 = load i32, ptr %v31, align 4
  %t17 = mul nsw i32 %t16, 31
  %t18 = sext i32 32 to i64
  %t19 = call i32 @"?Misaligned@@YAHPEBX_K@Z"(ptr @"?M@C@@2PAMA", i64 %t18)
  %t20 = add nsw i32 %t17, %t19
  %t21 = sext i32 16 to i64
  %t22 = call i32 @"?Misaligned@@YAHPEBX_K@Z"(ptr @"?N@C@@2PAMA", i64 %t21)
  %t23 = add nsw i32 %t20, %t22
  %t24 = sext i32 64 to i64
  %t25 = call ptr @"?Local@@YAPEBMXZ"()
  %t26 = call i32 @"?Misaligned@@YAHPEBX_K@Z"(ptr %t25, i64 %t24)
  %t27 = add nsw i32 %t23, %t26
  store i32 %t27, ptr %v31, align 4
  %t28 = load i32, ptr %v31, align 4
  %t29 = mul nsw i32 %t28, 31
  %t30 = sext i32 32 to i64
  %t31 = call i32 @"?Misaligned@@YAHPEBX_K@Z"(ptr %v29, i64 %t30)
  %t32 = add nsw i32 %t29, %t31
  %t33 = sext i32 64 to i64
  %t34 = call i32 @"?Misaligned@@YAHPEBX_K@Z"(ptr %v30, i64 %t33)
  %t35 = add nsw i32 %t32, %t34
  store i32 %t35, ptr %v31, align 4
  %t36 = load i32, ptr %v31, align 4
  %t37 = mul nsw i32 %t36, 31
  %t38 = sext i32 2 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr @"?Table@@3QBMB", i64 %t39
  %t41 = load float, ptr %t40, align 4
  %t42 = sext i32 3 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr @"?M@C@@2PAMA", i64 %t43
  %t45 = load float, ptr %t44, align 4
  %t46 = fadd float %t41, %t45
  %t47 = sext i32 1 to i64
  %t48 = mul i64 %t47, 4
  %t49 = getelementptr inbounds i8, ptr @"?N@C@@2PAMA", i64 %t48
  %t50 = load float, ptr %t49, align 4
  %t51 = fadd float %t46, %t50
  %t52 = call ptr @"?Local@@YAPEBMXZ"()
  %t53 = sext i32 0 to i64
  %t54 = mul i64 %t53, 4
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = load float, ptr %t55, align 4
  %t57 = fadd float %t51, %t56
  %t58 = sext i32 2 to i64
  %t59 = mul i64 %t58, 4
  %t60 = getelementptr inbounds i8, ptr %v29, i64 %t59
  %t61 = load float, ptr %t60, align 4
  %t62 = fadd float %t57, %t61
  %t63 = fptosi float %t62 to i32
  %t64 = add nsw i32 %t37, %t63
  %t65 = load i32, ptr %v30, align 4
  %t66 = add nsw i32 %t64, %t65
  ret i32 %t66
}

@"static.24.0" = internal global [16 x i8] c"\00\00\A0@\00\00\C0@\00\00\E0@\00\00\00A", align 64

$"?N@C@@2PAMA" = comdat any

@"?N@C@@2PAMA" = linkonce_odr dso_local global [12 x i8] c"\00\00\80?\00\00\00@\00\00@@", comdat, align 16

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


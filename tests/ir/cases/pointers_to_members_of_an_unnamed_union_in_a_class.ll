target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [2 x [8 x i8]], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca [12 x i8], align 4
  %v36 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 16, i1 false)
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr %v32, i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store float 0x4004000000000000, ptr %t3, align 4
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %v32, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 7, ptr %t7, align 4
  store i32 4, ptr %v33, align 4
  store i32 4, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 12, i1 false)
  %t8 = getelementptr inbounds i8, ptr %v35, i64 8
  store i32 9, ptr %t8, align 4
  store i32 8, ptr %v36, align 4
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %v32, i64 %t10
  %t12 = call ptr @"??$proj@UPO@@PEQ1@M@@YAAEBMAEBUPO@@PEQ0@M@Z"(ptr %t11, i32 4)
  %t13 = load float, ptr %t12, align 4
  %t14 = sitofp i32 2 to float
  %t15 = fmul float %t13, %t14
  %t16 = fptosi float %t15 to i32
  %t17 = mul nsw i32 %t16, 1000
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %v32, i64 %t19
  %t21 = load i32, ptr %v33, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load float, ptr %t23, align 4
  %t25 = fptosi float %t24 to i32
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t17, %t26
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 8
  %t30 = getelementptr inbounds i8, ptr %v32, i64 %t29
  %t31 = load i32, ptr %v34, align 4
  %t32 = sext i32 %t31 to i64
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 10
  %t36 = add nsw i32 %t27, %t35
  %t37 = load i32, ptr %v36, align 4
  %t38 = sext i32 %t37 to i64
  %t39 = getelementptr inbounds i8, ptr %v35, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t36, %t40
  %t42 = sub nsw i32 %t41, 9
  %t43 = call ptr @"??$proj@UDeep@@PEQ1@F@@YAAEBFAEBUDeep@@PEQ0@F@Z"(ptr %v35, i32 4)
  %t44 = load i16, ptr %t43, align 2
  %t45 = sext i16 %t44 to i32
  %t46 = add nsw i32 %t42, %t45
  ret i32 %t46
}

define linkonce_odr dso_local ptr @"??$proj@UPO@@PEQ1@M@@YAAEBMAEBUPO@@PEQ0@M@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %a0, ptr %v27, align 8
  store i32 %a1, ptr %v28, align 4
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %v28, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$proj@UPO@@PEQ1@M@@YAAEBMAEBUPO@@PEQ0@M@Z" = comdat any

define linkonce_odr dso_local ptr @"??$proj@UDeep@@PEQ1@F@@YAAEBFAEBUDeep@@PEQ0@F@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %a0, ptr %v27, align 8
  store i32 %a1, ptr %v28, align 4
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %v28, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$proj@UDeep@@PEQ1@F@@YAAEBFAEBUDeep@@PEQ0@F@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


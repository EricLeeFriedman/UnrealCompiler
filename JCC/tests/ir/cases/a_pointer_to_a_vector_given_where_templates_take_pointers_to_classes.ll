target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [8 x float], align 4
  %v43 = alloca [2 x <4 x float>], align 16
  %v44 = alloca ptr, align 8
  %v45 = alloca <4 x float>, align 16
  %v46 = alloca [16 x i8], align 4
  %v47 = alloca <4 x float>, align 16
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 32, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v42, align 4
  %t1 = getelementptr inbounds i8, ptr %v42, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v42, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v42, i64 12
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v42, i64 16
  %t8 = sitofp i32 5 to float
  store float %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v42, i64 20
  %t10 = sitofp i32 6 to float
  store float %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v42, i64 24
  %t12 = sitofp i32 7 to float
  store float %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v42, i64 28
  %t14 = sitofp i32 8 to float
  store float %t14, ptr %t13, align 4
  %t15 = call <4 x float> @"?Load@@YA?AT__m128@@PEBM@Z"(ptr %v42)
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 16
  %t18 = getelementptr inbounds i8, ptr %v43, i64 %t17
  store <4 x float> %t15, ptr %t18, align 1
  %t19 = sext i32 4 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %v42, i64 %t20
  %t22 = call <4 x float> @"?Load@@YA?AT__m128@@PEBM@Z"(ptr %t21)
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 16
  %t25 = getelementptr inbounds i8, ptr %v43, i64 %t24
  store <4 x float> %t22, ptr %t25, align 1
  store ptr %v43, ptr %v44, align 8
  %t26 = load ptr, ptr %v44, align 8
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 16
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = call <4 x float> @"?Load@@YA?AT__m128@@PEBT1@@Z"(ptr %t29)
  store <4 x float> %t30, ptr %v45, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 16, i1 false)
  %t31 = sitofp i32 9 to float
  store float %t31, ptr %v46, align 4
  %t32 = getelementptr inbounds i8, ptr %v46, i64 4
  %t33 = sitofp i32 10 to float
  store float %t33, ptr %t32, align 4
  %t34 = getelementptr inbounds i8, ptr %v46, i64 8
  %t35 = sitofp i32 11 to float
  store float %t35, ptr %t34, align 4
  %t36 = getelementptr inbounds i8, ptr %v46, i64 12
  %t37 = sitofp i32 12 to float
  store float %t37, ptr %t36, align 4
  %t38 = call <4 x float> @"??$Load@M@@YA?AT__m128@@PEBU?$Quat@M@@@Z"(ptr %v46)
  store <4 x float> %t38, ptr %v47, align 1
  %t39 = sext i32 0 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %v45, i64 %t40
  %t42 = load float, ptr %t41, align 4
  %t43 = sext i32 3 to i64
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr %v47, i64 %t44
  %t46 = load float, ptr %t45, align 4
  %t47 = fadd float %t42, %t46
  %t48 = fptosi float %t47 to i32
  ret i32 %t48
}

define linkonce_odr dso_local <4 x float> @"?Load@@YA?AT__m128@@PEBM@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v30 = alloca <4 x float>, align 16
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load float, ptr %t3, align 4
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v30, i64 %t6
  store float %t4, ptr %t7, align 4
  %t8 = load ptr, ptr %v28, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load float, ptr %t11, align 4
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v30, i64 %t14
  store float %t12, ptr %t15, align 4
  %t16 = load ptr, ptr %v28, align 8
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load float, ptr %t19, align 4
  %t21 = sext i32 2 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %v30, i64 %t22
  store float %t20, ptr %t23, align 4
  %t24 = load ptr, ptr %v28, align 8
  %t25 = sext i32 3 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load float, ptr %t27, align 4
  %t29 = sext i32 3 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %v30, i64 %t30
  store float %t28, ptr %t31, align 4
  %t32 = load <4 x float>, ptr %v30, align 1
  ret <4 x float> %t32
}

$"?Load@@YA?AT__m128@@PEBM@Z" = comdat any

define linkonce_odr dso_local <4 x float> @"?Load@@YA?AT__m128@@PEBT1@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load <4 x float>, ptr %t0, align 1
  ret <4 x float> %t1
}

$"?Load@@YA?AT__m128@@PEBT1@@Z" = comdat any

define linkonce_odr dso_local <4 x float> @"??$Load@M@@YA?AT__m128@@PEBU?$Quat@M@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call <4 x float> @"?Load@@YA?AT__m128@@PEBM@Z"(ptr %t0)
  ret <4 x float> %t1
}

$"??$Load@M@@YA?AT__m128@@PEBU?$Quat@M@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?load@@YA?AUF@@PEBM@Z"(ptr sret([16 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  %v27 = alloca [16 x i8], align 4
  store ptr %a0, ptr %v25, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v25, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load float, ptr %t3, align 4
  store float %t4, ptr %v27, align 4
  %t5 = getelementptr inbounds i8, ptr %v27, i64 4
  %t6 = load ptr, ptr %v25, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load float, ptr %t9, align 4
  store float %t10, ptr %t5, align 4
  %t11 = getelementptr inbounds i8, ptr %v27, i64 8
  %t12 = load ptr, ptr %v25, align 8
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load float, ptr %t15, align 4
  store float %t16, ptr %t11, align 4
  %t17 = getelementptr inbounds i8, ptr %v27, i64 12
  %t18 = load ptr, ptr %v25, align 8
  %t19 = sext i32 3 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load float, ptr %t21, align 4
  store float %t22, ptr %t17, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v27, i64 16, i1 false)
  ret void
}

define dso_local void @"?load@@YA?AUD@@PEBN@Z"(ptr sret([32 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  %v30 = alloca [32 x i8], align 8
  store ptr %a0, ptr %v28, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 32, i1 false)
  %t0 = load ptr, ptr %v28, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = sitofp i32 2 to double
  %t6 = fmul double %t4, %t5
  store double %t6, ptr %v30, align 8
  %t7 = getelementptr inbounds i8, ptr %v30, i64 8
  %t8 = load ptr, ptr %v28, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load double, ptr %t11, align 8
  %t13 = sitofp i32 2 to double
  %t14 = fmul double %t12, %t13
  store double %t14, ptr %t7, align 8
  %t15 = getelementptr inbounds i8, ptr %v30, i64 16
  %t16 = load ptr, ptr %v28, align 8
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load double, ptr %t19, align 8
  %t21 = sitofp i32 2 to double
  %t22 = fmul double %t20, %t21
  store double %t22, ptr %t15, align 8
  %t23 = getelementptr inbounds i8, ptr %v30, i64 24
  %t24 = load ptr, ptr %v28, align 8
  %t25 = sext i32 3 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load double, ptr %t27, align 8
  %t29 = sitofp i32 2 to double
  %t30 = fmul double %t28, %t29
  store double %t30, ptr %t23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v30, i64 32, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [128 x i8], align 16
  %v41 = alloca [4 x double], align 8
  %v42 = alloca [32 x i8], align 8
  %v43 = alloca [32 x i8], align 8
  %v44 = alloca [32 x i8], align 8
  %v45 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 16 %v40, i8 0, i64 128, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 32
  %t2 = getelementptr inbounds i8, ptr %v40, i64 %t1
  %t3 = sext i32 2 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = sitofp i32 3 to double
  store double %t6, ptr %t5, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v41, i8 0, i64 32, i1 false)
  %t7 = sitofp i32 1 to double
  store double %t7, ptr %v41, align 8
  %t8 = getelementptr inbounds i8, ptr %v41, i64 8
  %t9 = sitofp i32 2 to double
  store double %t9, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %v41, i64 16
  %t11 = sitofp i32 3 to double
  store double %t11, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %v41, i64 24
  %t13 = sitofp i32 4 to double
  store double %t13, ptr %t12, align 8
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 32
  %t16 = getelementptr inbounds i8, ptr %v40, i64 %t15
  call void @"?load@@YA?AUD@@PEBN@Z"(ptr sret([32 x i8]) align 8 %v42, ptr %t16)
  call void @"?load@@YA?AUD@@PEBN@Z"(ptr sret([32 x i8]) align 8 %v43, ptr %v41)
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 32, i1 false)
  %t17 = sitofp i32 9 to double
  store double %t17, ptr %v44, align 8
  %t18 = getelementptr inbounds i8, ptr %v44, i64 8
  %t19 = sitofp i32 0 to double
  store double %t19, ptr %t18, align 8
  %t20 = getelementptr inbounds i8, ptr %v44, i64 16
  %t21 = sitofp i32 0 to double
  store double %t21, ptr %t20, align 8
  %t22 = getelementptr inbounds i8, ptr %v44, i64 24
  %t23 = sitofp i32 0 to double
  store double %t23, ptr %t22, align 8
  call void @"??$load@N@@YA?AUD@@PEBU?$Q@N@@@Z"(ptr sret([32 x i8]) align 8 %v45, ptr %v44)
  %t24 = sext i32 2 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %v42, i64 %t25
  %t27 = load double, ptr %t26, align 8
  %t28 = sext i32 3 to i64
  %t29 = mul i64 %t28, 8
  %t30 = getelementptr inbounds i8, ptr %v43, i64 %t29
  %t31 = load double, ptr %t30, align 8
  %t32 = sitofp i32 10 to double
  %t33 = fmul double %t31, %t32
  %t34 = fadd double %t27, %t33
  %t35 = sext i32 0 to i64
  %t36 = mul i64 %t35, 8
  %t37 = getelementptr inbounds i8, ptr %v45, i64 %t36
  %t38 = load double, ptr %t37, align 8
  %t39 = sitofp i32 100 to double
  %t40 = fmul double %t38, %t39
  %t41 = fadd double %t34, %t40
  %t42 = fptosi double %t41 to i32
  ret i32 %t42
}

define linkonce_odr dso_local void @"??$load@N@@YA?AUD@@PEBU?$Q@N@@@Z"(ptr sret([32 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v35 = alloca [32 x i8], align 8
  store ptr %a0, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 32, i1 false)
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %v35, align 8
  %t2 = getelementptr inbounds i8, ptr %v35, i64 8
  %t3 = sitofp i32 0 to double
  store double %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %v35, i64 16
  %t5 = sitofp i32 0 to double
  store double %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %v35, i64 24
  %t7 = sitofp i32 0 to double
  store double %t7, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v35, i64 32, i1 false)
  ret void
}

$"??$load@N@@YA?AUD@@PEBU?$Q@N@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


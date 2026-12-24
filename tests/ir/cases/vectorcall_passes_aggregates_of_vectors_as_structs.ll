target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local x86_vectorcallcc { float, float, float, float } @"?turn@@YQ?AUHF@@HMU1@N0UHD@@@Z"(i32 %a0, float %a1, { float, float, float, float } inreg %a2, double %a3, ptr %a4, ptr %a5) {
L0:
  %m0 = alloca [16 x i8], align 4
  %v21 = alloca i32, align 4
  %v22 = alloca float, align 4
  %v23 = alloca [16 x i8], align 4
  %v24 = alloca double, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v28 = alloca [16 x i8], align 4
  store i32 %a0, ptr %v21, align 4
  store float %a1, ptr %v22, align 4
  store { float, float, float, float } %a2, ptr %v23, align 4
  store double %a3, ptr %v24, align 8
  store ptr %a4, ptr %v25, align 8
  store ptr %a5, ptr %v26, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v25, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load float, ptr %t1, align 4
  %t3 = load i32, ptr %v21, align 4
  %t4 = sitofp i32 %t3 to float
  %t5 = fadd float %t2, %t4
  store float %t5, ptr %v28, align 4
  %t6 = getelementptr inbounds i8, ptr %v28, i64 4
  %t7 = load float, ptr %v23, align 4
  %t8 = load float, ptr %v22, align 4
  %t9 = fadd float %t7, %t8
  store float %t9, ptr %t6, align 4
  %t10 = getelementptr inbounds i8, ptr %v28, i64 8
  %t11 = getelementptr inbounds i8, ptr %v23, i64 4
  %t12 = load float, ptr %t11, align 4
  %t13 = load double, ptr %v24, align 8
  %t14 = fptrunc double %t13 to float
  %t15 = fadd float %t12, %t14
  store float %t15, ptr %t10, align 4
  %t16 = getelementptr inbounds i8, ptr %v28, i64 12
  %t17 = getelementptr inbounds i8, ptr %v23, i64 8
  %t18 = load float, ptr %t17, align 4
  %t19 = load ptr, ptr %v26, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load double, ptr %t20, align 8
  %t22 = fptrunc double %t21 to float
  %t23 = fadd float %t18, %t22
  store float %t23, ptr %t16, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v28, i64 16, i1 false)
  %t24 = load { float, float, float, float }, ptr %m0, align 4
  ret { float, float, float, float } %t24
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 4
  %m5 = alloca [16 x i8], align 4
  %v30 = alloca [16 x i8], align 4
  %v31 = alloca [16 x i8], align 4
  %v32 = alloca [16 x i8], align 8
  %v33 = alloca [16 x i8], align 4
  %v40 = alloca ptr, align 8
  %v41 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v30, align 4
  %t1 = getelementptr inbounds i8, ptr %v30, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v30, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v30, i64 12
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 16, i1 false)
  %t7 = sitofp i32 5 to float
  store float %t7, ptr %v31, align 4
  %t8 = getelementptr inbounds i8, ptr %v31, i64 4
  %t9 = sitofp i32 6 to float
  store float %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v31, i64 8
  %t11 = sitofp i32 7 to float
  store float %t11, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %v31, i64 12
  %t13 = sitofp i32 8 to float
  store float %t13, ptr %t12, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 16, i1 false)
  %t14 = sitofp i32 9 to double
  store double %t14, ptr %v32, align 8
  %t15 = getelementptr inbounds i8, ptr %v32, i64 8
  %t16 = sitofp i32 10 to double
  store double %t16, ptr %t15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v32, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v31, i64 16, i1 false)
  %t17 = sitofp i32 3 to double
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v30, i64 16, i1 false)
  %t18 = load { float, float, float, float }, ptr %m2, align 4
  %t19 = sitofp i32 2 to float
  %t20 = call x86_vectorcallcc { float, float, float, float } @"?turn@@YQ?AUHF@@HMU1@N0UHD@@@Z"(i32 1, float %t19, { float, float, float, float } inreg %t18, double %t17, ptr %m1, ptr %m0)
  store { float, float, float, float } %t20, ptr %v33, align 4
  store ptr @"?turn@@YQ?AUHF@@HMU1@N0UHD@@@Z", ptr %v40, align 8
  %t21 = load ptr, ptr %v40, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v32, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v30, i64 16, i1 false)
  %t22 = sitofp i32 4 to double
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v33, i64 16, i1 false)
  %t23 = load { float, float, float, float }, ptr %m5, align 4
  %t24 = sitofp i32 3 to float
  %t25 = call x86_vectorcallcc { float, float, float, float } %t21(i32 2, float %t24, { float, float, float, float } inreg %t23, double %t22, ptr %m4, ptr %m3)
  store { float, float, float, float } %t25, ptr %v41, align 4
  %t26 = load float, ptr %v33, align 4
  %t27 = getelementptr inbounds i8, ptr %v33, i64 4
  %t28 = load float, ptr %t27, align 4
  %t29 = sitofp i32 10 to float
  %t30 = fmul float %t28, %t29
  %t31 = fadd float %t26, %t30
  %t32 = getelementptr inbounds i8, ptr %v33, i64 8
  %t33 = load float, ptr %t32, align 4
  %t34 = sitofp i32 100 to float
  %t35 = fmul float %t33, %t34
  %t36 = fadd float %t31, %t35
  %t37 = getelementptr inbounds i8, ptr %v33, i64 12
  %t38 = load float, ptr %t37, align 4
  %t39 = sitofp i32 1000 to float
  %t40 = fmul float %t38, %t39
  %t41 = fadd float %t36, %t40
  %t42 = load float, ptr %v41, align 4
  %t43 = sitofp i32 3 to float
  %t44 = fmul float %t42, %t43
  %t45 = fadd float %t41, %t44
  %t46 = getelementptr inbounds i8, ptr %v41, i64 12
  %t47 = load float, ptr %t46, align 4
  %t48 = sitofp i32 7 to float
  %t49 = fmul float %t47, %t48
  %t50 = fadd float %t45, %t49
  %t51 = fptosi float %t50 to i32
  ret i32 %t51
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


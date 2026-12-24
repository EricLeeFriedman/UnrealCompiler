target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local x86_vectorcallcc { <4 x float>, <4 x float> } @"?swap@@YQ?AUH2@@U1@@Z"({ <4 x float>, <4 x float> } inreg %a0) {
L0:
  %m0 = alloca [32 x i8], align 16
  %v21 = alloca [32 x i8], align 16
  %v23 = alloca [32 x i8], align 16
  store { <4 x float>, <4 x float> } %a0, ptr %v21, align 16
  call void @llvm.memset.p0.i64(ptr align 16 %v23, i8 0, i64 32, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v21, i64 16
  %t1 = load <4 x float>, ptr %t0, align 1
  store <4 x float> %t1, ptr %v23, align 1
  %t2 = getelementptr inbounds i8, ptr %v23, i64 16
  %t3 = load <4 x float>, ptr %v21, align 1
  store <4 x float> %t3, ptr %t2, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %m0, ptr align 16 %v23, i64 32, i1 false)
  %t4 = load { <4 x float>, <4 x float> }, ptr %m0, align 16
  ret { <4 x float>, <4 x float> } %t4
}

define dso_local x86_vectorcallcc { float, float, float } @"?bump@@YQ?AUF3@@U1@HN@Z"({ float, float, float } inreg %a0, i32 %a1, double %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v24 = alloca [12 x i8], align 4
  %v25 = alloca i32, align 4
  %v26 = alloca double, align 8
  store { float, float, float } %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  store double %a2, ptr %v26, align 8
  %t0 = load i32, ptr %v25, align 4
  %t1 = load float, ptr %v24, align 4
  %t2 = sitofp i32 %t0 to float
  %t3 = fadd float %t1, %t2
  store float %t3, ptr %v24, align 4
  %t4 = load double, ptr %v26, align 8
  %t5 = fptrunc double %t4 to float
  %t6 = getelementptr inbounds i8, ptr %v24, i64 4
  %t7 = load float, ptr %t6, align 4
  %t8 = fadd float %t7, %t5
  store float %t8, ptr %t6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v24, i64 12, i1 false)
  %t9 = load { float, float, float }, ptr %m0, align 4
  ret { float, float, float } %t9
}

define dso_local x86_vectorcallcc i32 @"?spill@@YQHT__m128@@0000UH2@@@Z"(<4 x float> %a0, <4 x float> %a1, <4 x float> %a2, <4 x float> %a3, <4 x float> %a4, ptr %a5) {
L0:
  %v28 = alloca <4 x float>, align 16
  %v29 = alloca <4 x float>, align 16
  %v30 = alloca <4 x float>, align 16
  %v31 = alloca <4 x float>, align 16
  %v32 = alloca <4 x float>, align 16
  %v33 = alloca ptr, align 8
  store <4 x float> %a0, ptr %v28, align 1
  store <4 x float> %a1, ptr %v29, align 1
  store <4 x float> %a2, ptr %v30, align 1
  store <4 x float> %a3, ptr %v31, align 1
  store <4 x float> %a4, ptr %v32, align 1
  store ptr %a5, ptr %v33, align 8
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v28, i64 %t1
  %t3 = load float, ptr %t2, align 4
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v32, i64 %t5
  %t7 = load float, ptr %t6, align 4
  %t8 = fadd float %t3, %t7
  %t9 = load ptr, ptr %v33, align 8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load float, ptr %t12, align 4
  %t14 = fadd float %t8, %t13
  %t15 = load ptr, ptr %v33, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 16
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load float, ptr %t19, align 4
  %t21 = sitofp i32 10 to float
  %t22 = fmul float %t20, %t21
  %t23 = fadd float %t14, %t22
  %t24 = fptosi float %t23 to i32
  ret i32 %t24
}

define dso_local x86_vectorcallcc void @"?both@S@@QEAQ?AUH2@@U2@@Z"(ptr %this, ptr sret([32 x i8]) align 16 %ret, { <4 x float>, <4 x float> } inreg %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca [32 x i8], align 16
  store ptr %this, ptr %this.addr, align 8
  store { <4 x float>, <4 x float> } %a0, ptr %v42, align 16
  %t0 = getelementptr inbounds i8, ptr %v42, i64 16
  %t1 = load <4 x float>, ptr %t0, align 1
  %t2 = load <4 x float>, ptr %v42, align 1
  %t3 = fadd <4 x float> %t2, %t1
  store <4 x float> %t3, ptr %v42, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %ret, ptr align 16 %v42, i64 32, i1 false)
  ret void
}

define dso_local x86_vectorcallcc i32 @"?c_sum@@YQHHUH2@@@Z"(i32 %a0, { <4 x float>, <4 x float> } inreg %a1) {
L0:
  %v44 = alloca i32, align 4
  %v45 = alloca [32 x i8], align 16
  store i32 %a0, ptr %v44, align 4
  store { <4 x float>, <4 x float> } %a1, ptr %v45, align 16
  %t0 = load i32, ptr %v44, align 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v45, i64 %t2
  %t4 = load float, ptr %t3, align 4
  %t5 = fptosi float %t4 to i32
  %t6 = add nsw i32 %t0, %t5
  ret i32 %t6
}

define dso_local i32 @"?call@@YAHP6Q?AUH2@@U1@@Z0@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [32 x i8], align 16
  %m1 = alloca [32 x i8], align 16
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v50, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load ptr, ptr %v50, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %m0, ptr align 16 %t1, i64 32, i1 false)
  %t2 = load { <4 x float>, <4 x float> }, ptr %m0, align 16
  %t3 = call x86_vectorcallcc { <4 x float>, <4 x float> } %t0({ <4 x float>, <4 x float> } inreg %t2)
  store { <4 x float>, <4 x float> } %t3, ptr %m1, align 16
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 %t5
  %t7 = load float, ptr %t6, align 4
  %t8 = fptosi float %t7 to i32
  ret i32 %t8
}

define dso_local i32 @"?two@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v93 = alloca i32, align 4
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  store i32 %a1, ptr %v94, align 4
  ret i32 0
}

define dso_local x86_vectorcallcc i32 @"?one@@YQHH@Z"(i32 %a0) {
L0:
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v96, align 4
  ret i32 0
}

define dso_local i32 @"?guided@@YAHXZ"() {
L0:
  %v99 = alloca [1 x i8], align 1
  %v100 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0P6AHHH@Z@?$holds@$$A6AHHH@Z@@QEAA@P6AHHH@Z@Z"(ptr %v99, ptr @"?two@@YAHHH@Z")
  %t1 = call ptr @"??$?0P6QHH@Z@?$holds@$$A6AHH@Z@@QEAA@P6QHH@Z@Z"(ptr %v100, ptr @"?one@@YQHH@Z")
  %t2 = mul nsw i32 2, 10
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [32 x i8], align 16
  %m2 = alloca [32 x i8], align 16
  %m3 = alloca [32 x i8], align 16
  %m4 = alloca [32 x i8], align 16
  %m5 = alloca [32 x i8], align 16
  %v102 = alloca <4 x float>, align 16
  %v103 = alloca <4 x float>, align 16
  %v104 = alloca [32 x i8], align 16
  %v105 = alloca [12 x i8], align 4
  %v106 = alloca [16 x i8], align 8
  %v107 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  %v110 = alloca [12 x i8], align 4
  store <4 x float> zeroinitializer, ptr %v102, align 1
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v102, align 4
  %t1 = sitofp i32 2 to float
  %t2 = getelementptr inbounds i8, ptr %v102, i64 4
  store float %t1, ptr %t2, align 4
  %t3 = sitofp i32 3 to float
  %t4 = getelementptr inbounds i8, ptr %v102, i64 8
  store float %t3, ptr %t4, align 4
  %t5 = sitofp i32 4 to float
  %t6 = getelementptr inbounds i8, ptr %v102, i64 12
  store float %t5, ptr %t6, align 4
  store <4 x float> zeroinitializer, ptr %v103, align 1
  %t7 = sitofp i32 5 to float
  store float %t7, ptr %v103, align 4
  %t8 = sitofp i32 6 to float
  %t9 = getelementptr inbounds i8, ptr %v103, i64 4
  store float %t8, ptr %t9, align 4
  %t10 = sitofp i32 7 to float
  %t11 = getelementptr inbounds i8, ptr %v103, i64 8
  store float %t10, ptr %t11, align 4
  %t12 = sitofp i32 8 to float
  %t13 = getelementptr inbounds i8, ptr %v103, i64 12
  store float %t12, ptr %t13, align 4
  call void @llvm.memset.p0.i64(ptr align 16 %v104, i8 0, i64 32, i1 false)
  %t14 = load <4 x float>, ptr %v102, align 1
  store <4 x float> %t14, ptr %v104, align 1
  %t15 = getelementptr inbounds i8, ptr %v104, i64 16
  %t16 = load <4 x float>, ptr %v103, align 1
  store <4 x float> %t16, ptr %t15, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v105, i8 0, i64 12, i1 false)
  %t17 = sitofp i32 1 to float
  store float %t17, ptr %v105, align 4
  %t18 = getelementptr inbounds i8, ptr %v105, i64 4
  %t19 = sitofp i32 2 to float
  store float %t19, ptr %t18, align 4
  %t20 = getelementptr inbounds i8, ptr %v105, i64 8
  %t21 = sitofp i32 3 to float
  store float %t21, ptr %t20, align 4
  store ptr @"??_7S@@6B@", ptr %v106, align 8
  %t22 = getelementptr inbounds i8, ptr %v106, i64 8
  store i32 100, ptr %t22, align 4
  store ptr %v106, ptr %v107, align 8
  store ptr @"?both@S@@QEAQ?AUH2@@U2@@Z", ptr %v109, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v105, i64 12, i1 false)
  %t23 = load { float, float, float }, ptr %m0, align 4
  %t24 = call x86_vectorcallcc { float, float, float } @"?bump@@YQ?AUF3@@U1@HN@Z"({ float, float, float } inreg %t23, i32 10, double 0x4034000000000000)
  store { float, float, float } %t24, ptr %v110, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %m1, ptr align 16 %v104, i64 32, i1 false)
  %t25 = call i32 @"?call@@YAHP6Q?AUH2@@U1@@Z0@Z"(ptr @"?swap@@YQ?AUH2@@U1@@Z", ptr %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %m2, ptr align 16 %v104, i64 32, i1 false)
  %t26 = load <4 x float>, ptr %v103, align 1
  %t27 = load <4 x float>, ptr %v102, align 1
  %t28 = load <4 x float>, ptr %v102, align 1
  %t29 = load <4 x float>, ptr %v102, align 1
  %t30 = load <4 x float>, ptr %v102, align 1
  %t31 = call x86_vectorcallcc i32 @"?spill@@YQHT__m128@@0000UH2@@@Z"(<4 x float> %t30, <4 x float> %t29, <4 x float> %t28, <4 x float> %t27, <4 x float> %t26, ptr %m2)
  %t32 = mul nsw i32 %t31, 10
  %t33 = add nsw i32 %t25, %t32
  %t34 = load float, ptr %v110, align 4
  %t35 = getelementptr inbounds i8, ptr %v110, i64 4
  %t36 = load float, ptr %t35, align 4
  %t37 = sitofp i32 3 to float
  %t38 = fmul float %t36, %t37
  %t39 = fadd float %t34, %t38
  %t40 = getelementptr inbounds i8, ptr %v110, i64 8
  %t41 = load float, ptr %t40, align 4
  %t42 = fadd float %t39, %t41
  %t43 = fptosi float %t42 to i32
  %t44 = mul nsw i32 %t43, 1000
  %t45 = add nsw i32 %t33, %t44
  %t46 = load ptr, ptr %v107, align 8
  %t47 = load <4 x float>, ptr %v103, align 1
  %t48 = load ptr, ptr %t46, align 8
  %t49 = getelementptr inbounds ptr, ptr %t48, i64 0
  %t50 = load ptr, ptr %t49, align 8
  %t51 = call x86_vectorcallcc float %t50(ptr %t46, <4 x float> %t47)
  %t52 = fptosi float %t51 to i32
  %t53 = mul nsw i32 %t52, 100000
  %t54 = add nsw i32 %t45, %t53
  %t55 = load ptr, ptr %v107, align 8
  %t56 = load ptr, ptr %v109, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %m3, ptr align 16 %v104, i64 32, i1 false)
  %t57 = load { <4 x float>, <4 x float> }, ptr %m3, align 16
  call x86_vectorcallcc void %t56(ptr %t55, ptr sret([32 x i8]) align 16 %m4, { <4 x float>, <4 x float> } inreg %t57)
  %t58 = sext i32 0 to i64
  %t59 = mul i64 %t58, 4
  %t60 = getelementptr inbounds i8, ptr %m4, i64 %t59
  %t61 = load float, ptr %t60, align 4
  %t62 = fptosi float %t61 to i32
  %t63 = mul nsw i32 %t62, 100000000
  %t64 = add nsw i32 %t54, %t63
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %m5, ptr align 16 %v104, i64 32, i1 false)
  %t65 = load { <4 x float>, <4 x float> }, ptr %m5, align 16
  %t66 = call x86_vectorcallcc i32 @"?c_sum@@YQHHUH2@@@Z"(i32 3, { <4 x float>, <4 x float> } inreg %t65)
  %t67 = add nsw i32 %t64, %t66
  %t68 = mul nsw i32 2, 7
  %t69 = add nsw i32 %t67, %t68
  %t70 = add nsw i32 %t69, 1
  %t71 = call i32 @"?guided@@YAHXZ"()
  %t72 = add nsw i32 %t70, %t71
  ret i32 %t72
}

define linkonce_odr dso_local ptr @"??$?0P6AHHH@Z@?$holds@$$A6AHHH@Z@@QEAA@P6AHHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0P6AHHH@Z@?$holds@$$A6AHHH@Z@@QEAA@P6AHHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0P6QHH@Z@?$holds@$$A6AHH@Z@@QEAA@P6QHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0P6QHH@Z@?$holds@$$A6AHH@Z@@QEAA@P6QHH@Z@Z" = comdat any

@"??_7S@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?first@S@@UEAQMT__m128@@@Z"], comdat, align 8

$"??_7S@@6B@" = comdat any

define linkonce_odr dso_local x86_vectorcallcc float @"?first@S@@UEAQMT__m128@@@Z"(ptr %this, <4 x float> %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca <4 x float>, align 16
  store ptr %this, ptr %this.addr, align 8
  store <4 x float> %a0, ptr %v40, align 1
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v40, i64 %t1
  %t3 = load float, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sitofp i32 %t6 to float
  %t8 = fadd float %t3, %t7
  ret float %t8
}

$"?first@S@@UEAQMT__m128@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


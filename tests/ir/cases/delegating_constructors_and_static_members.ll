target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?MaxSub@Time@@2MB" = dso_local constant float 0x3FE8000000000000, align 4

@"?Count@Time@@2HB" = dso_local constant i32 12, align 4

define dso_local ptr @"??0Image@@QEAA@H@Z"(ptr %this, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v32, align 4
  %t2 = call ptr @"??0Name@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = call ptr @"??0Image@@QEAA@AEBUName@@@Z"(ptr %t0, ptr %m0)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

define dso_local void @"?load_four@@YA?AUFourFloats@@PEBM@Z"(ptr sret([16 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v66 = alloca [16 x i8], align 4
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load float, ptr %t3, align 4
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v66, i64 %t6
  store float %t4, ptr %t7, align 4
  %t8 = load ptr, ptr %v64, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load float, ptr %t11, align 4
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v66, i64 %t14
  store float %t12, ptr %t15, align 4
  %t16 = load ptr, ptr %v64, align 8
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load float, ptr %t19, align 4
  %t21 = sext i32 2 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %v66, i64 %t22
  store float %t20, ptr %t23, align 4
  %t24 = load ptr, ptr %v64, align 8
  %t25 = sext i32 3 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load float, ptr %t27, align 4
  %t29 = sext i32 3 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %v66, i64 %t30
  store float %t28, ptr %t31, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v66, i64 16, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca [12 x i8], align 4
  %v69 = alloca [12 x i8], align 4
  %v70 = alloca [4 x float], align 4
  %v71 = alloca [16 x i8], align 4
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Image@@QEAA@H@Z"(ptr %v68, i32 5)
  %t1 = call ptr @"??0Image@@QEAA@HH@Z"(ptr %v69, i32 2, i32 4)
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 16, i1 false)
  %t2 = sitofp i32 1 to float
  store float %t2, ptr %v70, align 4
  %t3 = getelementptr inbounds i8, ptr %v70, i64 4
  %t4 = sitofp i32 2 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v70, i64 8
  %t6 = sitofp i32 3 to float
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v70, i64 12
  %t8 = sitofp i32 4 to float
  store float %t8, ptr %t7, align 4
  call void @"?load_four@@YA?AUFourFloats@@PEBM@Z"(ptr sret([16 x i8]) align 4 %v71, ptr %v70)
  %t9 = call ptr @"??0Source@@QEAA@HH@Z"(ptr %v72, i32 4, i32 5)
  %t10 = call ptr @"??0Minimal@@QEAA@AEBUSource@@@Z"(ptr %v73, ptr %v72)
  %t11 = load i32, ptr %v73, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = getelementptr inbounds i8, ptr %v73, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t12, %t15
  %t17 = load i32, ptr %v68, align 4
  %t18 = add nsw i32 %t16, %t17
  %t19 = getelementptr inbounds i8, ptr %v68, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = add nsw i32 %t18, %t21
  %t23 = getelementptr inbounds i8, ptr %v68, i64 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr %v69, align 4
  %t27 = mul nsw i32 %t26, 7
  %t28 = add nsw i32 %t25, %t27
  %t29 = getelementptr inbounds i8, ptr %v69, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t28, %t30
  %t32 = getelementptr inbounds i8, ptr %v69, i64 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  %t35 = call float @"?clamp@Time@@SAMM@Z"(float 0x4000000000000000)
  %t36 = sitofp i32 100 to float
  %t37 = fmul float %t35, %t36
  %t38 = fptosi float %t37 to i32
  %t39 = add nsw i32 %t34, %t38
  %t40 = call float @"?clamp@Time@@SAMM@Z"(float 0x3FD0000000000000)
  %t41 = sitofp i32 1000 to float
  %t42 = fmul float %t40, %t41
  %t43 = fptosi float %t42 to i32
  %t44 = add nsw i32 %t39, %t43
  %t45 = load i32, ptr @"?Count@Time@@2HB", align 4
  %t46 = add nsw i32 %t44, %t45
  %t47 = sitofp i32 10 to float
  %t48 = fmul float 0x3FE0000000000000, %t47
  %t49 = fptosi float %t48 to i32
  %t50 = add nsw i32 %t46, %t49
  %t51 = sext i32 0 to i64
  %t52 = mul i64 %t51, 4
  %t53 = getelementptr inbounds i8, ptr %v71, i64 %t52
  %t54 = load float, ptr %t53, align 4
  %t55 = sext i32 3 to i64
  %t56 = mul i64 %t55, 4
  %t57 = getelementptr inbounds i8, ptr %v71, i64 %t56
  %t58 = load float, ptr %t57, align 4
  %t59 = sitofp i32 2 to float
  %t60 = fmul float %t58, %t59
  %t61 = fadd float %t54, %t60
  %t62 = fptosi float %t61 to i32
  %t63 = add nsw i32 %t50, %t62
  ret i32 %t63
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v18, align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Name@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Image@@QEAA@AEBUName@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v27, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Image@@QEAA@AEBUName@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Image@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v29, align 4
  %t2 = load i32, ptr %v30, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = call ptr @"??0Image@@QEAA@H@Z"(ptr %t0, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 100
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Image@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Source@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  store i32 %a1, ptr %v46, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v45, align 4
  %t2 = load i32, ptr %v46, align 4
  %t3 = add nsw i32 %t1, %t2
  call void @"?make@Source@@SA?AU1@H@Z"(ptr sret([8 x i8]) align 4 %t0, i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Source@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Minimal@@QEAA@AEBUSource@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v53, align 8
  call void @"?get_id@Source@@QEBA?AUId@@XZ"(ptr %t2, ptr sret([4 x i8]) align 4 %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v53, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t3, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Minimal@@QEAA@AEBUSource@@@Z" = comdat any

define linkonce_odr dso_local float @"?clamp@Time@@SAMM@Z"(float %a0) comdat {
L0:
  %v60 = alloca float, align 4
  store float %a0, ptr %v60, align 4
  %t0 = load float, ptr %v60, align 4
  %t1 = load float, ptr @"?MaxSub@Time@@2MB", align 4
  %t2 = fcmp ogt float %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ @"?MaxSub@Time@@2MB", %L1 ], [ %v60, %L2 ]
  %t4 = load float, ptr %t3, align 4
  ret float %t4
}

$"?clamp@Time@@SAMM@Z" = comdat any

define linkonce_odr dso_local void @"?make@Source@@SA?AU1@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %v42 = alloca i32, align 4
  %v48 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = call ptr @"??0Source@@QEAA@XZ"(ptr %v48)
  %t1 = load i32, ptr %v42, align 4
  %t2 = mul i32 %t1, 3
  store i32 %t2, ptr %v48, align 4
  %t3 = load i32, ptr %v42, align 4
  %t4 = getelementptr inbounds i8, ptr %v48, i64 4
  store i32 %t3, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v48, i64 8, i1 false)
  ret void
}

$"?make@Source@@SA?AU1@H@Z" = comdat any

define linkonce_odr dso_local void @"?get_id@Source@@QEBA?AUId@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?get_id@Source@@QEBA?AUId@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Source@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Source@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


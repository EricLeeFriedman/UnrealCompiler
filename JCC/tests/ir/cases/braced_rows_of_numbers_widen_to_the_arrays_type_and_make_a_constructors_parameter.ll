target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?k@@YAHAEAY111$$CB_J@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 16
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i64, ptr %t6, align 8
  %t8 = load ptr, ptr %v11, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 16
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i64, ptr %t14, align 8
  %t16 = sext i32 2 to i64
  %t17 = mul nsw i64 %t15, %t16
  %t18 = add nsw i64 %t7, %t17
  %t19 = load ptr, ptr %v11, align 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 16
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i64, ptr %t25, align 8
  %t27 = sext i32 4 to i64
  %t28 = mul nsw i64 %t26, %t27
  %t29 = add nsw i64 %t18, %t28
  %t30 = trunc i64 %t29 to i32
  ret i32 %t30
}

define dso_local i32 @"?d@@YAHAEAY111$$CBN@Z"(ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 16
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load double, ptr %t6, align 8
  %t8 = sitofp i32 2 to double
  %t9 = fmul double %t7, %t8
  %t10 = load ptr, ptr %v13, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 16
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load double, ptr %t16, align 8
  %t18 = sitofp i32 4 to double
  %t19 = fmul double %t17, %t18
  %t20 = fadd double %t9, %t19
  %t21 = fptosi double %t20 to i32
  ret i32 %t21
}

define dso_local i32 @"?u@@YAHAEAY101$$CBI@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v15, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add i32 %t7, %t15
  ret i32 %t16
}

define dso_local i32 @"?take@@YAHUM4@@@Z"(i32 %a0) {
L0:
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [32 x i8], align 8
  %m3 = alloca [32 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [48 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 4
  %v30 = alloca i16, align 2
  %v31 = alloca i16, align 2
  %v32 = alloca float, align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %t0 = trunc i32 3 to i16
  store i16 %t0, ptr %v30, align 2
  %t1 = trunc i32 5 to i16
  store i16 %t1, ptr %v31, align 2
  store float 0x3FF8000000000000, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store float 0x3FF0000000000000, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store float 0x4000000000000000, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store float 0x4010000000000000, ptr %t3, align 4
  %t4 = call ptr @"??0M4@@QEAA@AEAY111$$CBM@Z"(ptr %v33, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store float 0x3FF0000000000000, ptr %m1, align 4
  %t5 = getelementptr inbounds i8, ptr %m1, i64 4
  store float 0x4000000000000000, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  store float 0x4008000000000000, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store float 0x4010000000000000, ptr %t7, align 4
  %t8 = call ptr @"??0M4@@QEAA@AEAY111$$CBM@Z"(ptr %v34, ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 16, i1 false)
  %t9 = load i16, ptr %v30, align 2
  %t10 = sext i16 %t9 to i64
  store i64 %t10, ptr %m2, align 8
  %t11 = getelementptr inbounds i8, ptr %m2, i64 8
  %t12 = load i16, ptr %v30, align 2
  %t13 = sext i16 %t12 to i64
  store i64 %t13, ptr %t11, align 8
  %t14 = getelementptr inbounds i8, ptr %m2, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t14, i8 0, i64 16, i1 false)
  %t15 = load i16, ptr %v30, align 2
  %t16 = sext i16 %t15 to i64
  store i64 %t16, ptr %t14, align 8
  %t17 = call i32 @"?k@@YAHAEAY111$$CB_J@Z"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 16, i1 false)
  %t18 = load float, ptr %v32, align 4
  %t19 = fpext float %t18 to double
  store double %t19, ptr %m3, align 8
  %t20 = getelementptr inbounds i8, ptr %m3, i64 8
  %t21 = load float, ptr %v32, align 4
  %t22 = fpext float %t21 to double
  store double %t22, ptr %t20, align 8
  %t23 = getelementptr inbounds i8, ptr %m3, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t23, i8 0, i64 16, i1 false)
  %t24 = load float, ptr %v32, align 4
  %t25 = fpext float %t24 to double
  store double %t25, ptr %t23, align 8
  %t26 = call i32 @"?d@@YAHAEAY111$$CBN@Z"(ptr %m3)
  %t27 = mul nsw i32 %t26, 100
  %t28 = add nsw i32 %t17, %t27
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  %t29 = load i16, ptr %v31, align 2
  %t30 = zext i16 %t29 to i32
  store i32 %t30, ptr %m4, align 4
  %t31 = getelementptr inbounds i8, ptr %m4, i64 4
  %t32 = load i16, ptr %v31, align 2
  %t33 = zext i16 %t32 to i32
  store i32 %t33, ptr %t31, align 4
  %t34 = call i32 @"?u@@YAHAEAY101$$CBI@Z"(ptr %m4)
  %t35 = mul nsw i32 %t34, 1000
  %t36 = add nsw i32 %t28, %t35
  call void @llvm.memset.p0.i64(ptr align 8 %m5, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m5, i8 0, i64 16, i1 false)
  %t37 = load i16, ptr %v30, align 2
  %t38 = sext i16 %t37 to i64
  store i64 %t38, ptr %m5, align 8
  %t39 = getelementptr inbounds i8, ptr %m5, i64 8
  %t40 = load i16, ptr %v30, align 2
  %t41 = sext i16 %t40 to i64
  store i64 %t41, ptr %t39, align 8
  %t42 = getelementptr inbounds i8, ptr %m5, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t42, i8 0, i64 16, i1 false)
  %t43 = load i16, ptr %v30, align 2
  %t44 = sext i16 %t43 to i64
  store i64 %t44, ptr %t42, align 8
  %t45 = getelementptr inbounds i8, ptr %t42, i64 8
  %t46 = load i16, ptr %v30, align 2
  %t47 = sext i16 %t46 to i64
  store i64 %t47, ptr %t45, align 8
  %t48 = getelementptr inbounds i8, ptr %m5, i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t48, i8 0, i64 16, i1 false)
  %t49 = load i16, ptr %v30, align 2
  %t50 = sext i16 %t49 to i64
  store i64 %t50, ptr %t48, align 8
  %t51 = getelementptr inbounds i8, ptr %t48, i64 8
  %t52 = load i16, ptr %v30, align 2
  %t53 = sext i16 %t52 to i64
  store i64 %t53, ptr %t51, align 8
  %t54 = call i32 @"??$g@$02$01@@YAHAEAY121$$CB_J@Z"(ptr %m5)
  %t55 = mul nsw i32 %t54, 10000
  %t56 = add nsw i32 %t36, %t55
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 8, i1 false)
  store float 0x3FF0000000000000, ptr %m7, align 4
  %t57 = getelementptr inbounds i8, ptr %m7, i64 4
  store float 0x4000000000000000, ptr %t57, align 4
  %t58 = getelementptr inbounds i8, ptr %m7, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t58, i8 0, i64 8, i1 false)
  store float 0x4014000000000000, ptr %t58, align 4
  %t59 = call ptr @"??0M4@@QEAA@AEAY111$$CBM@Z"(ptr %m6, ptr %m7)
  %t60 = load i32, ptr %m6, align 4
  %t61 = call i32 @"?take@@YAHUM4@@@Z"(i32 %t60)
  %t62 = mul nsw i32 %t61, 1000000
  %t63 = add nsw i32 %t56, %t62
  %t64 = load i32, ptr %v33, align 4
  %t65 = mul nsw i32 %t64, 10000000
  %t66 = add nsw i32 %t63, %t65
  %t67 = load i32, ptr %v34, align 4
  %t68 = mul nsw i32 %t67, 100000000
  %t69 = add nsw i32 %t66, %t68
  ret i32 %t69
}

define linkonce_odr dso_local ptr @"??0M4@@QEAA@AEAY111$$CBM@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load float, ptr %t8, align 4
  %t10 = fptosi float %t9 to i32
  store i32 %t10, ptr %t1, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0M4@@QEAA@AEAY111$$CBM@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$02$01@@YAHAEAY121$$CB_J@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 2
  %t2 = load ptr, ptr %v19, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 16
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i64, ptr %t8, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t1, %t10
  ret i32 %t11
}

$"??$g@$02$01@@YAHAEAY121$$CB_J@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


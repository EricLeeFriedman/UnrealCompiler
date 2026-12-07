target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local double @"?rows@@YANPEBN@Z"(ptr %a0) {
L0:
  %m0 = alloca [32 x i8], align 16
  %v30 = alloca ptr, align 8
  %v32 = alloca [4 x [32 x i8]], align 16
  %v33 = alloca i32, align 4
  store ptr %a0, ptr %v30, align 8
  %t0 = getelementptr inbounds i8, ptr %v32, i64 32
  %t1 = getelementptr inbounds i8, ptr %v32, i64 64
  %t2 = getelementptr inbounds i8, ptr %v32, i64 96
  store i32 0, ptr %v33, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v33, align 4
  %t4 = icmp slt i32 %t3, 4
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %v30, align 8
  %t6 = load i32, ptr %v33, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load double, ptr %t9, align 8
  %t11 = load ptr, ptr %v30, align 8
  %t12 = load i32, ptr %v33, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %t11, i64 %t14
  %t16 = load double, ptr %t15, align 8
  %t17 = sitofp i32 1 to double
  %t18 = fadd double %t16, %t17
  %t19 = load ptr, ptr %v30, align 8
  %t20 = load i32, ptr %v33, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr %t19, i64 %t22
  %t24 = load double, ptr %t23, align 8
  %t25 = sitofp i32 2 to double
  %t26 = fadd double %t24, %t25
  %t27 = load ptr, ptr %v30, align 8
  %t28 = load i32, ptr %v33, align 4
  %t29 = sext i32 %t28 to i64
  %t30 = mul i64 %t29, 8
  %t31 = getelementptr inbounds i8, ptr %t27, i64 %t30
  %t32 = load double, ptr %t31, align 8
  %t33 = sitofp i32 3 to double
  %t34 = fadd double %t32, %t33
  %t35 = call ptr @"??0Wide@@QEAA@NNNN@Z"(ptr %m0, double %t10, double %t18, double %t26, double %t34)
  %t36 = load i32, ptr %v33, align 4
  %t37 = sext i32 %t36 to i64
  %t38 = mul i64 %t37, 32
  %t39 = getelementptr inbounds i8, ptr %v32, i64 %t38
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %t39, ptr align 16 %m0, i64 32, i1 false)
  br label %L3
L3:
  %t40 = load i32, ptr %v33, align 4
  %t41 = add nsw i32 %t40, 1
  store i32 %t41, ptr %v33, align 4
  br label %L1
L4:
  %t42 = sext i32 0 to i64
  %t43 = mul i64 %t42, 32
  %t44 = getelementptr inbounds i8, ptr %v32, i64 %t43
  %t45 = sext i32 0 to i64
  %t46 = mul i64 %t45, 8
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = load double, ptr %t47, align 8
  %t49 = sext i32 1 to i64
  %t50 = mul i64 %t49, 32
  %t51 = getelementptr inbounds i8, ptr %v32, i64 %t50
  %t52 = sext i32 1 to i64
  %t53 = mul i64 %t52, 8
  %t54 = getelementptr inbounds i8, ptr %t51, i64 %t53
  %t55 = load double, ptr %t54, align 8
  %t56 = fadd double %t48, %t55
  %t57 = sext i32 2 to i64
  %t58 = mul i64 %t57, 32
  %t59 = getelementptr inbounds i8, ptr %v32, i64 %t58
  %t60 = getelementptr inbounds i8, ptr %t59, i64 16
  %t61 = sext i32 0 to i64
  %t62 = mul i64 %t61, 8
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = load double, ptr %t63, align 8
  %t65 = fadd double %t56, %t64
  %t66 = sext i32 3 to i64
  %t67 = mul i64 %t66, 32
  %t68 = getelementptr inbounds i8, ptr %v32, i64 %t67
  %t69 = getelementptr inbounds i8, ptr %t68, i64 16
  %t70 = sext i32 1 to i64
  %t71 = mul i64 %t70, 8
  %t72 = getelementptr inbounds i8, ptr %t69, i64 %t71
  %t73 = load double, ptr %t72, align 8
  %t74 = fadd double %t65, %t73
  ret double %t74
}

define dso_local i32 @"?counted@@YAHXZ"() {
L0:
  %v35 = alloca [3 x [4 x i8]], align 4
  %v36 = alloca [2 x [2 x [4 x i8]]], align 4
  %t0 = call ptr @"??0Counted@@QEAA@XZ"(ptr %v35)
  %t1 = getelementptr inbounds i8, ptr %v35, i64 4
  %t2 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %v35, i64 8
  %t4 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t3)
  %t5 = call ptr @"??0Counted@@QEAA@XZ"(ptr %v36)
  %t6 = getelementptr inbounds i8, ptr %v36, i64 4
  %t7 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %v36, i64 8
  %t9 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %v36, i64 12
  %t11 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t10)
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v35, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 2 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v35, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t15, %t20
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 8
  %t24 = getelementptr inbounds i8, ptr %v36, i64 %t23
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 100
  %t30 = add nsw i32 %t21, %t29
  ret i32 %t30
}

define dso_local i32 @"?with_default@@YAHXZ"() {
L0:
  %v38 = alloca [2 x [8 x i8]], align 4
  store i32 3, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %v38, i64 %t2
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %v38, i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 2, ptr %t8, align 4
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %v38, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %v38, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t12, %t17
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %v38, i64 %t20
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t18, %t23
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %v38, i64 %t26
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t24, %t29
  ret i32 %t30
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [4 x double], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 32, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v40, align 8
  %t1 = getelementptr inbounds i8, ptr %v40, i64 8
  %t2 = sitofp i32 10 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v40, i64 16
  %t4 = sitofp i32 100 to double
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %v40, i64 24
  %t6 = sitofp i32 1000 to double
  store double %t6, ptr %t5, align 8
  %t7 = call double @"?rows@@YANPEBN@Z"(ptr %v40)
  %t8 = fptosi double %t7 to i32
  %t9 = call i32 @"?counted@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"?with_default@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0Wide@@QEAA@NNNN@Z"(ptr %this, double %a0, double %a1, double %a2, double %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca double, align 8
  %v18 = alloca double, align 8
  %v19 = alloca double, align 8
  %v20 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v17, align 8
  store double %a1, ptr %v18, align 8
  store double %a2, ptr %v19, align 8
  store double %a3, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v17, align 8
  %t3 = insertelement <2 x double> zeroinitializer, double %t2, i32 0
  %t4 = load double, ptr %v18, align 8
  %t5 = insertelement <2 x double> %t3, double %t4, i32 1
  store <2 x double> %t5, ptr %t1, align 1
  %t6 = getelementptr inbounds i8, ptr %t1, i64 16
  %t7 = load double, ptr %v19, align 8
  %t8 = insertelement <2 x double> zeroinitializer, double %t7, i32 0
  %t9 = load double, ptr %v20, align 8
  %t10 = insertelement <2 x double> %t8, double %t9, i32 1
  store <2 x double> %t10, ptr %t6, align 1
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0Wide@@QEAA@NNNN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Counted@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


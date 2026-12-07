target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHAEBUPoint@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v35, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local void @"?move@@YAXPEAUPoint@@HH@Z"(ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store ptr %a0, ptr %v37, align 8
  store i32 %a1, ptr %v38, align 4
  store i32 %a2, ptr %v39, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = load ptr, ptr %v37, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %v39, align 4
  %t5 = load ptr, ptr %v37, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sub nsw i32 %t7, %t4
  store i32 %t8, ptr %t6, align 4
  ret void
}

define dso_local i32 @"?area@@YAHAEBUBox@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v41, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sub nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v41, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %v41, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = sub nsw i32 %t9, %t12
  %t14 = mul nsw i32 %t5, %t13
  ret i32 %t14
}

define dso_local void @"?grow@@YAXAEAUBox@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v43, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %v43, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 24
  %t11 = load double, ptr %t10, align 8
  %t12 = fmul double %t11, 0x3FF8000000000000
  store double %t12, ptr %t10, align 8
  %t13 = load ptr, ptr %v43, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 16
  %t15 = load i8, ptr %t14, align 1
  %t16 = load ptr, ptr %v43, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 32
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = sext i8 %t15 to i32
  store i32 %t21, ptr %t20, align 4
  ret void
}

define dso_local i32 @"?unions@@YAHXZ"() {
L0:
  %v46 = alloca [4 x i8], align 4
  store i32 16909060, ptr %v46, align 4
  %t0 = sext i32 1 to i64
  %t1 = getelementptr inbounds i8, ptr %v46, i64 %t0
  %t2 = trunc i32 9 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = load i32, ptr %v46, align 4
  %t4 = lshr i32 %t3, 8
  %t5 = sext i32 3 to i64
  %t6 = getelementptr inbounds i8, ptr %v46, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define dso_local i32 @"?bases@@YAHPEAUDerived@@@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  store i32 7, ptr %t0, align 4
  %t1 = sub nsw i32 0, 2
  %t2 = load ptr, ptr %v47, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = trunc i32 %t1 to i16
  store i16 %t4, ptr %t3, align 2
  %t5 = sext i32 33 to i64
  %t6 = shl i64 1, %t5
  %t7 = load ptr, ptr %v47, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store i64 %t6, ptr %t8, align 8
  %t9 = load ptr, ptr %v47, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 16
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store i32 5, ptr %t11, align 4
  %t12 = load ptr, ptr %v47, align 8
  store ptr %t12, ptr %v49, align 8
  %t13 = load ptr, ptr %v49, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = load ptr, ptr %v49, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i16, ptr %t16, align 2
  %t18 = sext i16 %t17 to i32
  %t19 = add nsw i32 %t14, %t18
  %t20 = load ptr, ptr %v47, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  %t22 = load i64, ptr %t21, align 8
  %t23 = sext i32 30 to i64
  %t24 = ashr i64 %t22, %t23
  %t25 = trunc i64 %t24 to i32
  %t26 = add nsw i32 %t19, %t25
  %t27 = load ptr, ptr %v47, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 16
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t26, %t30
  %t32 = trunc i64 24 to i32
  %t33 = add nsw i32 %t31, %t32
  ret i32 %t33
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca [8 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca [48 x i8], align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca [24 x i8], align 8
  %v58 = alloca [3 x [8 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 8, i1 false)
  store i32 3, ptr %v51, align 4
  %t0 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 4, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v52, ptr align 4 %v51, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v54, ptr align 4 %v52, i64 8, i1 false)
  store i32 10, ptr %v53, align 4
  call void @"?move@@YAXPEAUPoint@@HH@Z"(ptr %v52, i32 5, i32 1)
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 48, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v55, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v55, ptr align 4 %v51, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v55, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %v52, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v55, i64 16
  store i8 113, ptr %t3, align 1
  %t4 = getelementptr inbounds i8, ptr %v55, i64 24
  store double 0x4000000000000000, ptr %t4, align 8
  call void @"?grow@@YAXAEAUBox@@@Z"(ptr %v55)
  %t5 = getelementptr inbounds i8, ptr %v55, i64 8
  store ptr %t5, ptr %v56, align 8
  %t6 = getelementptr inbounds i8, ptr %v57, i64 16
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v58, i64 %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t9, ptr align 4 %v51, i64 8, i1 false)
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %v58, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %v58, i64 %t16
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store i32 %t14, ptr %t18, align 4
  %t19 = call i32 @"?sum@@YAHAEBUPoint@@@Z"(ptr %v51)
  %t20 = call i32 @"?sum@@YAHAEBUPoint@@@Z"(ptr %v52)
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?sum@@YAHAEBUPoint@@@Z"(ptr %v53)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"?sum@@YAHAEBUPoint@@@Z"(ptr %v54)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"?area@@YAHAEBUBox@@@Z"(ptr %v55)
  %t28 = add nsw i32 %t26, %t27
  %t29 = getelementptr inbounds i8, ptr %v55, i64 24
  %t30 = load double, ptr %t29, align 8
  %t31 = fptosi double %t30 to i32
  %t32 = add nsw i32 %t28, %t31
  %t33 = getelementptr inbounds i8, ptr %v55, i64 32
  %t34 = sext i32 2 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t32, %t37
  %t39 = load ptr, ptr %v56, align 8
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t38, %t40
  %t42 = call i32 @"?unions@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  %t44 = call i32 @"?bases@@YAHPEAUDerived@@@Z"(ptr %v57)
  %t45 = add nsw i32 %t43, %t44
  %t46 = sext i32 2 to i64
  %t47 = mul i64 %t46, 8
  %t48 = getelementptr inbounds i8, ptr %v58, i64 %t47
  %t49 = getelementptr inbounds i8, ptr %t48, i64 4
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t45, %t50
  %t52 = trunc i64 48 to i32
  %t53 = add nsw i32 %t51, %t52
  ret i32 %t53
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


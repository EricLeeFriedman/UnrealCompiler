target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [16 x i8], align 8
  %v53 = alloca [16 x i8], align 8
  %v54 = alloca [48 x i8], align 8
  %v55 = alloca [16 x i8], align 8
  %v56 = alloca [16 x i8], align 8
  %v57 = alloca [3 x [16 x i8]], align 8
  %v58 = alloca [2 x [16 x i8]], align 8
  %v59 = alloca [3 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v52, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v52, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v52, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v52, align 8
  %t1 = getelementptr inbounds i8, ptr %v52, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 16, i1 false)
  %t3 = sitofp i32 3 to double
  store double %t3, ptr %v53, align 8
  %t4 = getelementptr inbounds i8, ptr %v53, i64 8
  %t5 = sitofp i32 4 to double
  store double %t5, ptr %t4, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 48, i1 false)
  %t6 = sitofp i32 1 to double
  store double %t6, ptr %v54, align 8
  %t7 = getelementptr inbounds i8, ptr %v54, i64 8
  %t8 = sitofp i32 0 to double
  store double %t8, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %v54, i64 16
  %t10 = sitofp i32 0 to double
  store double %t10, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %v54, i64 24
  %t12 = sitofp i32 0 to double
  store double %t12, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %v54, i64 32
  %t14 = sitofp i32 5 to double
  store double %t14, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr %v54, i64 40
  %t16 = sitofp i32 0 to double
  store double %t16, ptr %t15, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 8, i1 false)
  %t17 = sitofp i32 6 to double
  store double %t17, ptr %v55, align 8
  %t18 = getelementptr inbounds i8, ptr %v55, i64 8
  %t19 = sitofp i32 7 to double
  store double %t19, ptr %t18, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 8, i1 false)
  %t20 = sitofp i32 8 to double
  store double %t20, ptr %v56, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 16, i1 false)
  store ptr null, ptr %v57, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 16, i1 false)
  store ptr null, ptr %v58, align 8
  %t21 = getelementptr inbounds i8, ptr %v58, i64 8
  %t22 = sext i32 2 to i64
  store i64 %t22, ptr %t21, align 8
  %t23 = getelementptr inbounds i8, ptr %v58, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t23, i8 0, i64 16, i1 false)
  store ptr null, ptr %t23, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 8
  %t25 = sext i32 3 to i64
  store i64 %t25, ptr %t24, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v59, i8 0, i64 3, i1 false)
  %t26 = icmp ne i32 0, 0
  %t27 = zext i1 %t26 to i8
  store i8 %t27, ptr %v59, align 1
  %t28 = getelementptr inbounds i8, ptr %v52, i64 8
  %t29 = load double, ptr %t28, align 8
  %t30 = load double, ptr %v53, align 8
  %t31 = sitofp i32 10 to double
  %t32 = fmul double %t30, %t31
  %t33 = fadd double %t29, %t32
  %t34 = getelementptr inbounds i8, ptr %v54, i64 32
  %t35 = load double, ptr %t34, align 8
  %t36 = sitofp i32 100 to double
  %t37 = fmul double %t35, %t36
  %t38 = fadd double %t33, %t37
  %t39 = sext i32 1 to i64
  %t40 = mul i64 %t39, 24
  %t41 = getelementptr inbounds i8, ptr %v54, i64 %t40
  %t42 = getelementptr inbounds i8, ptr %t41, i64 8
  %t43 = load double, ptr %t42, align 8
  %t44 = fadd double %t38, %t43
  %t45 = getelementptr inbounds i8, ptr %v55, i64 8
  %t46 = load double, ptr %t45, align 8
  %t47 = sitofp i32 1000 to double
  %t48 = fmul double %t46, %t47
  %t49 = fadd double %t44, %t48
  %t50 = load double, ptr %v55, align 8
  %t51 = fadd double %t49, %t50
  %t52 = load double, ptr %v56, align 8
  %t53 = sitofp i32 10000 to double
  %t54 = fmul double %t52, %t53
  %t55 = fadd double %t51, %t54
  %t56 = getelementptr inbounds i8, ptr %v56, i64 8
  %t57 = load double, ptr %t56, align 8
  %t58 = fadd double %t55, %t57
  %t59 = sext i32 1 to i64
  %t60 = mul i64 %t59, 16
  %t61 = getelementptr inbounds i8, ptr %v57, i64 %t60
  %t62 = getelementptr inbounds i8, ptr %t61, i64 8
  %t63 = load i64, ptr %t62, align 8
  %t64 = uitofp i64 %t63 to double
  %t65 = fadd double %t58, %t64
  %t66 = sext i32 1 to i64
  %t67 = mul i64 %t66, 16
  %t68 = getelementptr inbounds i8, ptr %v58, i64 %t67
  %t69 = getelementptr inbounds i8, ptr %t68, i64 8
  %t70 = load i64, ptr %t69, align 8
  %t71 = sext i32 100000 to i64
  %t72 = mul i64 %t70, %t71
  %t73 = uitofp i64 %t72 to double
  %t74 = fadd double %t65, %t73
  %t75 = sext i32 2 to i64
  %t76 = getelementptr inbounds i8, ptr %v59, i64 %t75
  %t77 = load i8, ptr %t76, align 1
  %t78 = trunc i8 %t77 to i1
  %t79 = uitofp i1 %t78 to double
  %t80 = fadd double %t74, %t79
  %t81 = fptosi double %t80 to i32
  ret i32 %t81
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [4 x [35 x i8]], align 1
  %v40 = alloca [44 x i8], align 2
  %v41 = alloca [36 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v39, i8 0, i64 140, i1 false)
  call void @"?fill@@YAXPEAUTight@@H@Z"(ptr %v39, i32 4)
  call void @llvm.memset.p0.i64(ptr align 2 %v40, i8 0, i64 44, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v40, i64 29
  %t1 = getelementptr inbounds i8, ptr %v40, i64 1
  store double 0x4004000000000000, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %v40, i64 9
  %t3 = sext i32 7 to i64
  store i64 %t3, ptr %t2, align 1
  %t4 = getelementptr inbounds i8, ptr %v40, i64 36
  %t5 = sext i32 9 to i64
  store i64 %t5, ptr %t4, align 2
  call void @llvm.memset.p0.i64(ptr align 1 %v41, i8 0, i64 36, i1 false)
  %t6 = getelementptr inbounds i8, ptr %v41, i64 1
  %t7 = getelementptr inbounds i8, ptr %t6, i64 29
  %t8 = getelementptr inbounds i8, ptr %v41, i64 1
  %t9 = getelementptr inbounds i8, ptr %t8, i64 1
  store double 0x4011000000000000, ptr %t9, align 1
  %t10 = getelementptr inbounds i8, ptr %v41, i64 1
  %t11 = getelementptr inbounds i8, ptr %t10, i64 29
  %t12 = getelementptr inbounds i8, ptr %t11, i64 2
  store i32 11, ptr %t12, align 1
  %t13 = call i64 @"?sum@@YA_JPEAUTight@@H@Z"(ptr %v39, i32 4)
  %t14 = getelementptr inbounds i8, ptr %v40, i64 9
  %t15 = load i64, ptr %t14, align 1
  %t16 = add nsw i64 %t13, %t15
  %t17 = getelementptr inbounds i8, ptr %v40, i64 36
  %t18 = load i64, ptr %t17, align 2
  %t19 = add nsw i64 %t16, %t18
  %t20 = getelementptr inbounds i8, ptr %v40, i64 1
  %t21 = load double, ptr %t20, align 1
  %t22 = sitofp i32 2 to double
  %t23 = fmul double %t21, %t22
  %t24 = fptosi double %t23 to i32
  %t25 = sext i32 %t24 to i64
  %t26 = add nsw i64 %t19, %t25
  %t27 = getelementptr inbounds i8, ptr %v41, i64 1
  %t28 = getelementptr inbounds i8, ptr %t27, i64 1
  %t29 = load double, ptr %t28, align 1
  %t30 = sitofp i32 4 to double
  %t31 = fmul double %t29, %t30
  %t32 = fptosi double %t31 to i32
  %t33 = sext i32 %t32 to i64
  %t34 = add nsw i64 %t26, %t33
  %t35 = getelementptr inbounds i8, ptr %v41, i64 1
  %t36 = getelementptr inbounds i8, ptr %t35, i64 29
  %t37 = getelementptr inbounds i8, ptr %t36, i64 2
  %t38 = load i32, ptr %t37, align 1
  %t39 = sext i32 %t38 to i64
  %t40 = add nsw i64 %t34, %t39
  %t41 = getelementptr inbounds i8, ptr @"static.42.0", i64 9
  %t42 = load i64, ptr %t41, align 1
  %t43 = add nsw i64 %t40, %t42
  %t44 = load i8, ptr @"static.42.0", align 1
  %t45 = sext i8 %t44 to i64
  %t46 = add nsw i64 %t43, %t45
  %t47 = trunc i64 %t46 to i32
  ret i32 %t47
}

define internal void @"?fill@@YAXPEAUTight@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  store i32 0, ptr %v31, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v31, align 4
  %t1 = load i32, ptr %v29, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v28, align 8
  %t4 = load i32, ptr %v31, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 35
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = trunc i32 1 to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = load i32, ptr %v31, align 4
  %t10 = sitofp i32 %t9 to double
  %t11 = fadd double 0x3FF8000000000000, %t10
  %t12 = load ptr, ptr %v28, align 8
  %t13 = load i32, ptr %v31, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 35
  %t16 = getelementptr inbounds i8, ptr %t12, i64 %t15
  %t17 = getelementptr inbounds i8, ptr %t16, i64 1
  store double %t11, ptr %t17, align 1
  %t18 = load i32, ptr %v31, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = load ptr, ptr %v28, align 8
  %t21 = load i32, ptr %v31, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = mul i64 %t22, 35
  %t24 = getelementptr inbounds i8, ptr %t20, i64 %t23
  %t25 = getelementptr inbounds i8, ptr %t24, i64 9
  %t26 = sext i32 %t19 to i64
  store i64 %t26, ptr %t25, align 1
  %t27 = load i32, ptr %v31, align 4
  %t28 = load ptr, ptr %v28, align 8
  %t29 = load i32, ptr %v31, align 4
  %t30 = sext i32 %t29 to i64
  %t31 = mul i64 %t30, 35
  %t32 = getelementptr inbounds i8, ptr %t28, i64 %t31
  %t33 = getelementptr inbounds i8, ptr %t32, i64 17
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  store i32 %t27, ptr %t36, align 1
  %t37 = load i32, ptr %v31, align 4
  %t38 = add nsw i32 %t37, 2
  %t39 = load ptr, ptr %v28, align 8
  %t40 = load i32, ptr %v31, align 4
  %t41 = sext i32 %t40 to i64
  %t42 = mul i64 %t41, 35
  %t43 = getelementptr inbounds i8, ptr %t39, i64 %t42
  %t44 = getelementptr inbounds i8, ptr %t43, i64 17
  %t45 = sext i32 2 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  store i32 %t38, ptr %t47, align 1
  %t48 = load i32, ptr %v31, align 4
  %t49 = trunc i32 %t48 to i16
  %t50 = load ptr, ptr %v28, align 8
  %t51 = load i32, ptr %v31, align 4
  %t52 = sext i32 %t51 to i64
  %t53 = mul i64 %t52, 35
  %t54 = getelementptr inbounds i8, ptr %t50, i64 %t53
  %t55 = getelementptr inbounds i8, ptr %t54, i64 29
  store i16 %t49, ptr %t55, align 1
  %t56 = load i32, ptr %v31, align 4
  %t57 = mul nsw i32 %t56, 3
  %t58 = load ptr, ptr %v28, align 8
  %t59 = load i32, ptr %v31, align 4
  %t60 = sext i32 %t59 to i64
  %t61 = mul i64 %t60, 35
  %t62 = getelementptr inbounds i8, ptr %t58, i64 %t61
  %t63 = getelementptr inbounds i8, ptr %t62, i64 29
  %t64 = getelementptr inbounds i8, ptr %t63, i64 2
  store i32 %t57, ptr %t64, align 1
  br label %L3
L3:
  %t65 = load i32, ptr %v31, align 4
  %t66 = add nsw i32 %t65, 1
  store i32 %t66, ptr %v31, align 4
  br label %L1
L4:
  ret void
}

define internal i64 @"?sum@@YA_JPEAUTight@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v35 = alloca i64, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v35, align 8
  store i32 0, ptr %v36, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v36, align 4
  %t2 = load i32, ptr %v33, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v32, align 8
  %t5 = load i32, ptr %v36, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 35
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 17
  store ptr %t9, ptr %v37, align 8
  %t10 = load ptr, ptr %v32, align 8
  %t11 = load i32, ptr %v36, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 35
  %t14 = getelementptr inbounds i8, ptr %t10, i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 1
  %t16 = load double, ptr %t15, align 1
  %t17 = fptosi double %t16 to i64
  %t18 = load ptr, ptr %v32, align 8
  %t19 = load i32, ptr %v36, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = mul i64 %t20, 35
  %t22 = getelementptr inbounds i8, ptr %t18, i64 %t21
  %t23 = getelementptr inbounds i8, ptr %t22, i64 9
  %t24 = load i64, ptr %t23, align 1
  %t25 = add nsw i64 %t17, %t24
  %t26 = load ptr, ptr %v37, align 8
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = sext i32 %t30 to i64
  %t32 = add nsw i64 %t25, %t31
  %t33 = load ptr, ptr %v32, align 8
  %t34 = load i32, ptr %v36, align 4
  %t35 = sext i32 %t34 to i64
  %t36 = mul i64 %t35, 35
  %t37 = getelementptr inbounds i8, ptr %t33, i64 %t36
  %t38 = getelementptr inbounds i8, ptr %t37, i64 17
  %t39 = sext i32 2 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = load i32, ptr %t41, align 1
  %t43 = sext i32 %t42 to i64
  %t44 = add nsw i64 %t32, %t43
  %t45 = load ptr, ptr %v32, align 8
  %t46 = load i32, ptr %v36, align 4
  %t47 = sext i32 %t46 to i64
  %t48 = mul i64 %t47, 35
  %t49 = getelementptr inbounds i8, ptr %t45, i64 %t48
  %t50 = getelementptr inbounds i8, ptr %t49, i64 29
  %t51 = load i16, ptr %t50, align 1
  %t52 = sext i16 %t51 to i64
  %t53 = add nsw i64 %t44, %t52
  %t54 = load ptr, ptr %v32, align 8
  %t55 = load i32, ptr %v36, align 4
  %t56 = sext i32 %t55 to i64
  %t57 = mul i64 %t56, 35
  %t58 = getelementptr inbounds i8, ptr %t54, i64 %t57
  %t59 = getelementptr inbounds i8, ptr %t58, i64 29
  %t60 = getelementptr inbounds i8, ptr %t59, i64 2
  %t61 = load i32, ptr %t60, align 1
  %t62 = sext i32 %t61 to i64
  %t63 = add nsw i64 %t53, %t62
  %t64 = load ptr, ptr %v32, align 8
  %t65 = load i32, ptr %v36, align 4
  %t66 = sext i32 %t65 to i64
  %t67 = mul i64 %t66, 35
  %t68 = getelementptr inbounds i8, ptr %t64, i64 %t67
  %t69 = getelementptr inbounds i8, ptr %t68, i64 17
  %t70 = sext i32 2 to i64
  %t71 = mul i64 %t70, 4
  %t72 = getelementptr inbounds i8, ptr %t69, i64 %t71
  %t73 = load i32, ptr %t72, align 1
  %t74 = sext i32 %t73 to i64
  %t75 = add nsw i64 %t63, %t74
  %t76 = load i64, ptr %v35, align 8
  %t77 = add nsw i64 %t76, %t75
  store i64 %t77, ptr %v35, align 8
  br label %L3
L3:
  %t78 = load i32, ptr %v36, align 4
  %t79 = add nsw i32 %t78, 1
  store i32 %t79, ptr %v36, align 4
  br label %L1
L4:
  %t80 = load i64, ptr %v35, align 8
  ret i64 %t80
}

@"static.42.0" = internal global [35 x i8] c"\02\00\00\00\00\00\00 @\05\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


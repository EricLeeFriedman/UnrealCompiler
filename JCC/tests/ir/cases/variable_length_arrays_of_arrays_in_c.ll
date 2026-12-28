target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"bx" = internal global i32 3, align 4

@"by" = internal global i32 4, align 4

@"bz" = internal global i32 5, align 4

define dso_local i32 @"run"() {
L0:
  %t0 = call i32 @"cube"(i32 7)
  %t1 = call i32 @"table"(i32 5, i32 6)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"fixed_outer"(i32 4)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"cube"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr @"bx", align 4
  %t1 = add nsw i32 %t0, 2
  %t2 = sext i32 %t1 to i64
  %t3 = load i32, ptr @"by", align 4
  %t4 = add nsw i32 %t3, 2
  %t5 = sext i32 %t4 to i64
  %t6 = load i32, ptr @"bz", align 4
  %t7 = add nsw i32 %t6, 2
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = mul i64 %t5, %t9
  %t11 = mul i64 %t2, %t10
  %t12 = call ptr @llvm.stacksave.p0()
  store ptr %t12, ptr %m0, align 8
  %v16 = alloca i8, i64 %t11, align 16
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t13 = load i32, ptr %v17, align 4
  %t14 = load i32, ptr @"bx", align 4
  %t15 = add nsw i32 %t14, 2
  %t16 = icmp slt i32 %t13, %t15
  br i1 %t16, label %L2, label %L4
L2:
  store i32 0, ptr %v18, align 4
  br label %L5
L5:
  %t17 = load i32, ptr %v18, align 4
  %t18 = load i32, ptr @"by", align 4
  %t19 = add nsw i32 %t18, 2
  %t20 = icmp slt i32 %t17, %t19
  br i1 %t20, label %L6, label %L8
L6:
  store i32 0, ptr %v19, align 4
  br label %L9
L9:
  %t21 = load i32, ptr %v19, align 4
  %t22 = load i32, ptr @"bz", align 4
  %t23 = add nsw i32 %t22, 2
  %t24 = icmp slt i32 %t21, %t23
  br i1 %t24, label %L10, label %L12
L10:
  %t25 = load i32, ptr %v17, align 4
  %t26 = mul nsw i32 %t25, 100
  %t27 = load i32, ptr %v18, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = add nsw i32 %t26, %t28
  %t30 = load i32, ptr %v19, align 4
  %t31 = add nsw i32 %t29, %t30
  %t32 = load i32, ptr %v14, align 4
  %t33 = add nsw i32 %t31, %t32
  %t34 = load i32, ptr %v17, align 4
  %t35 = mul i64 %t8, 4
  %t36 = mul i64 %t5, %t35
  %t37 = sext i32 %t34 to i64
  %t38 = mul i64 %t37, %t36
  %t39 = getelementptr inbounds i8, ptr %v16, i64 %t38
  %t40 = load i32, ptr %v18, align 4
  %t41 = mul i64 %t8, 4
  %t42 = sext i32 %t40 to i64
  %t43 = mul i64 %t42, %t41
  %t44 = getelementptr inbounds i8, ptr %t39, i64 %t43
  %t45 = load i32, ptr %v19, align 4
  %t46 = sext i32 %t45 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %t44, i64 %t47
  store i32 %t33, ptr %t48, align 4
  br label %L11
L11:
  %t49 = load i32, ptr %v19, align 4
  %t50 = add nsw i32 %t49, 1
  store i32 %t50, ptr %v19, align 4
  br label %L9
L12:
  br label %L7
L7:
  %t51 = load i32, ptr %v18, align 4
  %t52 = add nsw i32 %t51, 1
  store i32 %t52, ptr %v18, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t53 = load i32, ptr %v17, align 4
  %t54 = add nsw i32 %t53, 1
  store i32 %t54, ptr %v17, align 4
  br label %L1
L4:
  store i32 100, ptr @"bx", align 4
  %t55 = mul i64 %t8, 4
  %t56 = mul i64 %t5, %t55
  %t57 = sext i32 4 to i64
  %t58 = mul i64 %t57, %t56
  %t59 = getelementptr inbounds i8, ptr %v16, i64 %t58
  %t60 = mul i64 %t8, 4
  %t61 = sext i32 5 to i64
  %t62 = mul i64 %t61, %t60
  %t63 = getelementptr inbounds i8, ptr %t59, i64 %t62
  %t64 = sext i32 6 to i64
  %t65 = mul i64 %t64, 4
  %t66 = getelementptr inbounds i8, ptr %t63, i64 %t65
  %t67 = load i32, ptr %t66, align 4
  %t68 = mul i64 %t8, 4
  %t69 = mul i64 %t5, %t68
  %t70 = sext i32 1 to i64
  %t71 = mul i64 %t70, %t69
  %t72 = getelementptr inbounds i8, ptr %v16, i64 %t71
  %t73 = mul i64 %t8, 4
  %t74 = sext i32 2 to i64
  %t75 = mul i64 %t74, %t73
  %t76 = getelementptr inbounds i8, ptr %t72, i64 %t75
  %t77 = sext i32 3 to i64
  %t78 = mul i64 %t77, 4
  %t79 = getelementptr inbounds i8, ptr %t76, i64 %t78
  %t80 = load i32, ptr %t79, align 4
  %t81 = add nsw i32 %t67, %t80
  %t82 = mul i64 %t8, 4
  %t83 = mul i64 %t5, %t82
  %t84 = mul i64 %t2, %t83
  %t85 = trunc i64 %t84 to i32
  %t86 = add nsw i32 %t81, %t85
  %t87 = mul i64 %t8, 4
  %t88 = mul i64 %t5, %t87
  %t89 = trunc i64 %t88 to i32
  %t90 = add nsw i32 %t86, %t89
  %t91 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t91)
  ret i32 %t90
}

define internal i32 @"table"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = load i32, ptr %v21, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = mul i64 %t1, %t4
  %t6 = call ptr @llvm.stacksave.p0()
  store ptr %t6, ptr %m0, align 8
  %v23 = alloca i8, i64 %t5, align 16
  store i32 0, ptr %v24, align 4
  br label %L1
L1:
  %t7 = load i32, ptr %v24, align 4
  %t8 = load i32, ptr %v20, align 4
  %t9 = icmp slt i32 %t7, %t8
  br i1 %t9, label %L2, label %L4
L2:
  store i32 0, ptr %v25, align 4
  br label %L5
L5:
  %t10 = load i32, ptr %v25, align 4
  %t11 = load i32, ptr %v21, align 4
  %t12 = icmp slt i32 %t10, %t11
  br i1 %t12, label %L6, label %L8
L6:
  %t13 = load i32, ptr %v24, align 4
  %t14 = load i32, ptr %v21, align 4
  %t15 = mul nsw i32 %t13, %t14
  %t16 = load i32, ptr %v25, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = load i32, ptr %v24, align 4
  %t19 = mul i64 %t3, 4
  %t20 = sext i32 %t18 to i64
  %t21 = mul i64 %t20, %t19
  %t22 = getelementptr inbounds i8, ptr %v23, i64 %t21
  %t23 = load i32, ptr %v25, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t22, i64 %t25
  store i32 %t17, ptr %t26, align 4
  br label %L7
L7:
  %t27 = load i32, ptr %v25, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %v25, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t29 = load i32, ptr %v24, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %v24, align 4
  br label %L1
L4:
  %t31 = mul i64 %t3, 4
  %t32 = sext i32 0 to i64
  %t33 = mul i64 %t32, %t31
  %t34 = getelementptr inbounds i8, ptr %v23, i64 %t33
  %t35 = sext i32 0 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  store ptr %t37, ptr %v26, align 8
  %t38 = load i32, ptr %v20, align 4
  %t39 = sub nsw i32 %t38, 1
  %t40 = mul i64 %t3, 4
  %t41 = sext i32 %t39 to i64
  %t42 = mul i64 %t41, %t40
  %t43 = getelementptr inbounds i8, ptr %v23, i64 %t42
  %t44 = load i32, ptr %v21, align 4
  %t45 = sub nsw i32 %t44, 1
  %t46 = sext i32 %t45 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %t43, i64 %t47
  %t49 = load i32, ptr %t48, align 4
  %t50 = load ptr, ptr %v26, align 8
  %t51 = load i32, ptr %v21, align 4
  %t52 = add nsw i32 %t51, 1
  %t53 = sext i32 %t52 to i64
  %t54 = mul i64 %t53, 4
  %t55 = getelementptr inbounds i8, ptr %t50, i64 %t54
  %t56 = load i32, ptr %t55, align 4
  %t57 = add nsw i32 %t49, %t56
  %t58 = mul i64 %t3, 4
  %t59 = trunc i64 %t58 to i32
  %t60 = add nsw i32 %t57, %t59
  %t61 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t61)
  ret i32 %t60
}

define internal i32 @"fixed_outer"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = mul i64 3, %t2
  %t4 = call ptr @llvm.stacksave.p0()
  store ptr %t4, ptr %m0, align 8
  %v29 = alloca i8, i64 %t3, align 16
  %t5 = mul i64 %t1, 4
  %t6 = sext i32 2 to i64
  %t7 = mul i64 %t6, %t5
  %t8 = getelementptr inbounds i8, ptr %v29, i64 %t7
  %t9 = load i32, ptr %v27, align 4
  %t10 = sub nsw i32 %t9, 1
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  store i32 4, ptr %t13, align 4
  %t14 = mul i64 %t1, 4
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, %t14
  %t17 = getelementptr inbounds i8, ptr %v29, i64 %t16
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  store i32 9, ptr %t20, align 4
  %t21 = mul i64 %t1, 4
  %t22 = sext i32 2 to i64
  %t23 = mul i64 %t22, %t21
  %t24 = getelementptr inbounds i8, ptr %v29, i64 %t23
  %t25 = load i32, ptr %v27, align 4
  %t26 = sub nsw i32 %t25, 1
  %t27 = sext i32 %t26 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %t24, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul i64 %t1, 4
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, %t31
  %t34 = getelementptr inbounds i8, ptr %v29, i64 %t33
  %t35 = sext i32 0 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t30, %t38
  %t40 = mul i64 %t1, 4
  %t41 = mul i64 3, %t40
  %t42 = trunc i64 %t41 to i32
  %t43 = add nsw i32 %t39, %t42
  %t44 = mul i64 %t1, 4
  %t45 = trunc i64 %t44 to i32
  %t46 = add nsw i32 %t43, %t45
  %t47 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t47)
  ret i32 %t46
}

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)


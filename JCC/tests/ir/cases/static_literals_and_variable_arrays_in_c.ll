target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"kinds" = internal global [8 x i32] [i32 2, i32 2, i32 3, i32 1, i32 4, i32 5, i32 5, i32 6], align 16

@.compoundliteral.0 = internal global [20 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\04\00\00\00\05\00\00\00", align 4

@"element" = internal global <{ ptr }> <{ ptr getelementptr (i8, ptr @.compoundliteral.0, i64 12) }>, align 8

@.compoundliteral.1 = internal global [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\04\00\05\00\00\00", align 4

@"member" = internal global <{ ptr }> <{ ptr getelementptr (i8, ptr @.compoundliteral.1, i64 10) }>, align 8

@.compoundliteral.2 = internal global [16 x i8] c"\06\00\00\00\07\00\00\00\00\00\00\00\00\00\00\00", align 4

@"array" = internal global <{ ptr }> <{ ptr @.compoundliteral.2 }>, align 8

@.compoundliteral.3 = internal global [16 x i8] c"\08\00\00\00\09\00\00\00\01\00\02\00\03\00\00\00", align 4

@"elided" = internal global <{ ptr }> <{ ptr @.compoundliteral.3 }>, align 8

@"counted" = internal global [10 x i8] c"\01\00\00\00\00\00\00\00\06\00", align 2

@"size" = internal global i32 4, align 4

@"bits" = internal global [12 x i8] c"\00\00\00\00\07\00\00\00\00\00\00\00", align 4

define dso_local i32 @"run"() {
L0:
  %v45 = alloca [3 x i32], align 4
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 12, i1 false)
  store i32 0, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 9, ptr %t1, align 4
  store i32 0, ptr %v46, align 4
  store i32 0, ptr %v47, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v47, align 4
  %t3 = icmp slt i32 %t2, 8
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v46, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = load i32, ptr %v47, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr @"kinds", i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t5, %t10
  store i32 %t11, ptr %v46, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v47, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v47, align 4
  br label %L1
L4:
  %t14 = load ptr, ptr @"element", align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = load ptr, ptr @"element", align 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t18, %t24
  %t26 = load ptr, ptr @"member", align 8
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 2
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load i16, ptr %t29, align 2
  %t31 = sext i16 %t30 to i32
  %t32 = mul nsw i32 %t31, 100
  %t33 = add nsw i32 %t25, %t32
  %t34 = load ptr, ptr @"array", align 8
  %t35 = sext i32 1 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = mul nsw i32 %t38, 1000
  %t40 = add nsw i32 %t33, %t39
  %t41 = load ptr, ptr @"elided", align 8
  %t42 = getelementptr inbounds i8, ptr %t41, i64 8
  %t43 = sext i32 2 to i64
  %t44 = mul i64 %t43, 2
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = load i16, ptr %t45, align 2
  %t47 = sext i16 %t46 to i32
  %t48 = mul nsw i32 %t47, 10000
  %t49 = add nsw i32 %t40, %t48
  %t50 = load i32, ptr %v46, align 4
  %t51 = add nsw i32 %t50, %t49
  store i32 %t51, ptr %v46, align 4
  %t52 = sext i32 4 to i64
  %t53 = mul i64 %t52, 2
  %t54 = getelementptr inbounds i8, ptr @"counted", i64 %t53
  %t55 = load i16, ptr %t54, align 2
  %t56 = trunc i64 10 to i32
  %t57 = sext i16 %t55 to i32
  %t58 = add nsw i32 %t57, %t56
  %t59 = load i32, ptr @"size", align 4
  %t60 = add nsw i32 %t58, %t59
  %t61 = getelementptr inbounds i8, ptr @"bits", i64 4
  %t62 = load i32, ptr %t61, align 4
  %t63 = add nsw i32 %t60, %t62
  %t64 = load i8, ptr @"bits", align 1
  %t65 = trunc i8 %t64 to i3
  %t66 = sext i3 %t65 to i32
  %t67 = add nsw i32 %t63, %t66
  %t68 = sext i32 2 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr %v45, i64 %t69
  %t71 = load i32, ptr %t70, align 4
  %t72 = add nsw i32 %t67, %t71
  %t73 = trunc i64 12 to i32
  %t74 = add nsw i32 %t72, %t73
  %t75 = load i32, ptr %v46, align 4
  %t76 = add nsw i32 %t75, %t74
  store i32 %t76, ptr %v46, align 4
  %t77 = load i32, ptr %v46, align 4
  %t78 = call i32 @"sum"(i32 3, ptr %v45, ptr %v45, ptr %v45)
  %t79 = add nsw i32 %t77, %t78
  %t80 = call i32 @"apart"(i32 5)
  %t81 = mul nsw i32 %t80, 7
  %t82 = add nsw i32 %t79, %t81
  %t83 = call i32 @"atomic"()
  %t84 = add nsw i32 %t82, %t83
  ret i32 %t84
}

define internal i32 @"sum"(i32 %a0, ptr %a1, ptr %a2, ptr %a3) {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store i32 %a0, ptr %v32, align 4
  store ptr %a1, ptr %v33, align 8
  store ptr %a2, ptr %v34, align 8
  store ptr %a3, ptr %v35, align 8
  %t0 = load i32, ptr %v32, align 4
  %t1 = load ptr, ptr %v33, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t0, %t5
  %t7 = load ptr, ptr %v34, align 8
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t6, %t11
  %t13 = load ptr, ptr %v35, align 8
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define internal i32 @"apart"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca i32, align 4
  %v40 = alloca ptr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = mul i64 4, %t2
  %t4 = call ptr @llvm.stacksave.p0()
  store ptr %t4, ptr %m0, align 8
  %v39 = alloca i8, i64 %t3, align 16
  %t5 = mul i64 %t1, 4
  %t6 = sext i32 3 to i64
  %t7 = mul i64 %t6, %t5
  %t8 = getelementptr inbounds i8, ptr %v39, i64 %t7
  store ptr %t8, ptr %v40, align 8
  %t9 = mul i64 %t1, 4
  %t10 = sext i32 3 to i64
  %t11 = mul i64 %t10, %t9
  %t12 = getelementptr inbounds i8, ptr %v39, i64 %t11
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  store i32 2, ptr %t15, align 4
  %t16 = load ptr, ptr %v40, align 8
  %t17 = load i32, ptr %v37, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 4
  %t20 = ptrtoint ptr %t16 to i64
  %t21 = ptrtoint ptr %v39 to i64
  %t22 = sub i64 %t20, %t21
  %t23 = sdiv exact i64 %t22, %t19
  %t24 = trunc i64 %t23 to i32
  %t25 = mul nsw i32 %t24, 10
  %t26 = mul i64 %t1, 4
  %t27 = sext i32 4 to i64
  %t28 = mul i64 %t27, %t26
  %t29 = getelementptr inbounds i8, ptr %v39, i64 %t28
  %t30 = load ptr, ptr %v40, align 8
  %t31 = sub nsw i32 0, 1
  %t32 = load i32, ptr %v37, align 4
  %t33 = sext i32 %t32 to i64
  %t34 = mul i64 %t33, 4
  %t35 = sext i32 %t31 to i64
  %t36 = mul i64 %t35, %t34
  %t37 = getelementptr inbounds i8, ptr %t30, i64 %t36
  %t38 = mul i64 %t1, 4
  %t39 = ptrtoint ptr %t29 to i64
  %t40 = ptrtoint ptr %t37 to i64
  %t41 = sub i64 %t39, %t40
  %t42 = sdiv exact i64 %t41, %t38
  %t43 = trunc i64 %t42 to i32
  %t44 = add nsw i32 %t25, %t43
  %t45 = load ptr, ptr %v40, align 8
  %t46 = load i32, ptr %v37, align 4
  %t47 = sext i32 %t46 to i64
  %t48 = mul i64 %t47, 4
  %t49 = sext i32 0 to i64
  %t50 = mul i64 %t49, %t48
  %t51 = getelementptr inbounds i8, ptr %t45, i64 %t50
  %t52 = sext i32 0 to i64
  %t53 = mul i64 %t52, 4
  %t54 = getelementptr inbounds i8, ptr %t51, i64 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = add nsw i32 %t44, %t55
  %t57 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t57)
  ret i32 %t56
}

define internal i32 @"atomic"() {
L0:
  %v43 = alloca i32, align 4
  %t0 = load atomic i8, ptr @"static.42.0" seq_cst, align 1
  br label %L1
L1:
  %t1 = phi i8 [ %t0, %L0 ], [ %t2, %L1 ]
  %t3 = trunc i8 %t1 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = or i32 %t4, 1
  %t6 = icmp ne i32 %t5, 0
  %t7 = zext i1 %t6 to i8
  %t8 = cmpxchg ptr @"static.42.0", i8 %t1, i8 %t7 seq_cst seq_cst, align 1
  %t2 = extractvalue { i8, i1 } %t8, 0
  %t9 = extractvalue { i8, i1 } %t8, 1
  br i1 %t9, label %L2, label %L1
L2:
  %t10 = load atomic i8, ptr @"static.42.0" seq_cst, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  store i32 %t12, ptr %v43, align 4
  %t13 = load atomic i8, ptr @"static.42.0" seq_cst, align 1
  br label %L3
L3:
  %t14 = phi i8 [ %t13, %L2 ], [ %t15, %L3 ]
  %t16 = trunc i8 %t14 to i1
  %t17 = zext i1 %t16 to i32
  %t18 = xor i32 %t17, 1
  %t19 = icmp ne i32 %t18, 0
  %t20 = zext i1 %t19 to i8
  %t21 = cmpxchg ptr @"static.42.0", i8 %t14, i8 %t20 seq_cst seq_cst, align 1
  %t15 = extractvalue { i8, i1 } %t21, 0
  %t22 = extractvalue { i8, i1 } %t21, 1
  br i1 %t22, label %L4, label %L3
L4:
  %t23 = load i32, ptr %v43, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = load atomic i8, ptr @"static.42.0" seq_cst, align 1
  %t26 = trunc i8 %t25 to i1
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t24, %t27
  ret i32 %t28
}

@"static.42.0" = internal global i8 0, align 1

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


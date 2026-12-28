target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v13 = alloca <4 x i32>, align 16
  %v14 = alloca <4 x i32>, align 16
  %v15 = alloca <4 x i32>, align 16
  %v16 = alloca <4 x i32>, align 16
  %v17 = alloca <4 x i32>, align 16
  %v18 = alloca <4 x i32>, align 16
  %v19 = alloca <4 x i32>, align 16
  store <4 x i32> zeroinitializer, ptr %v13, align 1
  store i32 0, ptr %v13, align 4
  %t0 = getelementptr inbounds i8, ptr %v13, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v13, i64 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v13, i64 12
  store i32 2, ptr %t2, align 4
  store <4 x i32> zeroinitializer, ptr %v14, align 1
  store i32 5, ptr %v14, align 4
  %t3 = getelementptr inbounds i8, ptr %v14, i64 4
  store i32 6, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v14, i64 8
  store i32 7, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v14, i64 12
  store i32 8, ptr %t5, align 4
  store <4 x i32> zeroinitializer, ptr %v15, align 1
  %t6 = load <4 x i32>, ptr %v13, align 1
  %t7 = icmp eq <4 x i32> %t6, zeroinitializer
  %t8 = sext <4 x i1> %t7 to <4 x i32>
  store <4 x i32> %t8, ptr %v16, align 1
  %t9 = load <4 x i32>, ptr %v14, align 1
  %t10 = insertelement <4 x i32> poison, i32 7, i64 0
  %t11 = shufflevector <4 x i32> %t10, <4 x i32> poison, <4 x i32> zeroinitializer
  %t12 = icmp slt <4 x i32> %t9, %t11
  %t13 = sext <4 x i1> %t12 to <4 x i32>
  store <4 x i32> %t13, ptr %v17, align 1
  %t14 = load <4 x i32>, ptr %v17, align 1
  %t15 = load <4 x i32>, ptr %v14, align 1
  %t16 = load <4 x i32>, ptr %v15, align 1
  %t17 = insertelement <4 x i32> poison, i32 1, i64 0
  %t18 = shufflevector <4 x i32> %t17, <4 x i32> poison, <4 x i32> zeroinitializer
  %t19 = add <4 x i32> %t16, %t18
  %t20 = icmp ne <4 x i32> %t14, zeroinitializer
  %t21 = select <4 x i1> %t20, <4 x i32> %t15, <4 x i32> %t19
  store <4 x i32> %t21, ptr %v18, align 1
  %t22 = load <4 x i32>, ptr %v13, align 1
  %t23 = icmp eq <4 x i32> %t22, zeroinitializer
  %t24 = sext <4 x i1> %t23 to <4 x i32>
  %t25 = load <4 x i32>, ptr %v14, align 1
  %t26 = insertelement <4 x i32> poison, i32 7, i64 0
  %t27 = shufflevector <4 x i32> %t26, <4 x i32> poison, <4 x i32> zeroinitializer
  %t28 = icmp sgt <4 x i32> %t25, %t27
  %t29 = sext <4 x i1> %t28 to <4 x i32>
  %t30 = icmp ne <4 x i32> %t24, zeroinitializer
  %t31 = icmp ne <4 x i32> %t29, zeroinitializer
  %t32 = or <4 x i1> %t30, %t31
  %t33 = sext <4 x i1> %t32 to <4 x i32>
  store <4 x i32> %t33, ptr %v19, align 1
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %v16, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = sub nsw i32 0, 1
  %t39 = icmp eq i32 %t37, %t38
  br i1 %t39, label %L1, label %L2
L1:
  %t40 = sext i32 1 to i64
  %t41 = mul i64 %t40, 4
  %t42 = getelementptr inbounds i8, ptr %v16, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  %t44 = icmp eq i32 %t43, 0
  br label %L2
L2:
  %t45 = phi i1 [ false, %L0 ], [ %t44, %L1 ]
  %t46 = sext i32 1 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %v17, i64 %t47
  %t49 = load i32, ptr %t48, align 4
  %t50 = sub nsw i32 0, 1
  %t51 = icmp eq i32 %t49, %t50
  br i1 %t51, label %L3, label %L4
L3:
  %t52 = sext i32 2 to i64
  %t53 = mul i64 %t52, 4
  %t54 = getelementptr inbounds i8, ptr %v17, i64 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = icmp eq i32 %t55, 0
  br label %L4
L4:
  %t57 = phi i1 [ false, %L2 ], [ %t56, %L3 ]
  %t58 = zext i1 %t45 to i32
  %t59 = zext i1 %t57 to i32
  %t60 = add nsw i32 %t58, %t59
  %t61 = sext i32 0 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr %v18, i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = add nsw i32 %t60, %t64
  %t66 = sext i32 3 to i64
  %t67 = mul i64 %t66, 4
  %t68 = getelementptr inbounds i8, ptr %v19, i64 %t67
  %t69 = load i32, ptr %t68, align 4
  %t70 = sub nsw i32 0, 1
  %t71 = icmp eq i32 %t69, %t70
  %t72 = zext i1 %t71 to i32
  %t73 = add nsw i32 %t65, %t72
  %t74 = sub nsw i32 %t73, 1
  %t75 = add nsw i32 %t74, 0
  %t76 = sext i32 2 to i64
  %t77 = mul i64 %t76, 4
  %t78 = getelementptr inbounds i8, ptr %v18, i64 %t77
  %t79 = load i32, ptr %t78, align 4
  %t80 = sub nsw i32 %t75, %t79
  %t81 = sext i32 1 to i64
  %t82 = mul i64 %t81, 4
  %t83 = getelementptr inbounds i8, ptr %v18, i64 %t82
  %t84 = load i32, ptr %t83, align 4
  %t85 = add nsw i32 %t80, %t84
  %t86 = sub nsw i32 %t85, 5
  %t87 = add nsw i32 %t86, 1
  %t88 = sext i32 1 to i64
  %t89 = mul i64 %t88, 4
  %t90 = getelementptr inbounds i8, ptr %v19, i64 %t89
  %t91 = load i32, ptr %t90, align 4
  %t92 = icmp eq i32 %t91, 0
  %t93 = zext i1 %t92 to i32
  %t94 = add nsw i32 %t87, %t93
  %t95 = add nsw i32 %t94, 0
  %t96 = sext i32 3 to i64
  %t97 = mul i64 %t96, 4
  %t98 = getelementptr inbounds i8, ptr %v18, i64 %t97
  %t99 = load i32, ptr %t98, align 4
  %t100 = sub nsw i32 %t99, 1
  %t101 = sub nsw i32 %t95, %t100
  ret i32 %t101
}


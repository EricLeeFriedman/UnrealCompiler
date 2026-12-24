target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca <16 x i8>, align 16
  %v17 = alloca <8 x i16>, align 16
  %v18 = alloca <4 x i32>, align 16
  %v19 = alloca <2 x i64>, align 16
  %v20 = alloca i8, align 1
  store <16 x i8> zeroinitializer, ptr %v16, align 1
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v16, align 1
  %t1 = trunc i32 2 to i8
  %t2 = getelementptr inbounds i8, ptr %v16, i64 1
  store i8 %t1, ptr %t2, align 1
  %t3 = trunc i32 3 to i8
  %t4 = getelementptr inbounds i8, ptr %v16, i64 2
  store i8 %t3, ptr %t4, align 1
  %t5 = trunc i32 4 to i8
  %t6 = getelementptr inbounds i8, ptr %v16, i64 3
  store i8 %t5, ptr %t6, align 1
  %t7 = trunc i32 5 to i8
  %t8 = getelementptr inbounds i8, ptr %v16, i64 4
  store i8 %t7, ptr %t8, align 1
  %t9 = trunc i32 6 to i8
  %t10 = getelementptr inbounds i8, ptr %v16, i64 5
  store i8 %t9, ptr %t10, align 1
  %t11 = trunc i32 7 to i8
  %t12 = getelementptr inbounds i8, ptr %v16, i64 6
  store i8 %t11, ptr %t12, align 1
  %t13 = trunc i32 8 to i8
  %t14 = getelementptr inbounds i8, ptr %v16, i64 7
  store i8 %t13, ptr %t14, align 1
  %t15 = trunc i32 9 to i8
  %t16 = getelementptr inbounds i8, ptr %v16, i64 8
  store i8 %t15, ptr %t16, align 1
  %t17 = trunc i32 10 to i8
  %t18 = getelementptr inbounds i8, ptr %v16, i64 9
  store i8 %t17, ptr %t18, align 1
  %t19 = trunc i32 11 to i8
  %t20 = getelementptr inbounds i8, ptr %v16, i64 10
  store i8 %t19, ptr %t20, align 1
  %t21 = trunc i32 12 to i8
  %t22 = getelementptr inbounds i8, ptr %v16, i64 11
  store i8 %t21, ptr %t22, align 1
  %t23 = trunc i32 13 to i8
  %t24 = getelementptr inbounds i8, ptr %v16, i64 12
  store i8 %t23, ptr %t24, align 1
  %t25 = trunc i32 14 to i8
  %t26 = getelementptr inbounds i8, ptr %v16, i64 13
  store i8 %t25, ptr %t26, align 1
  %t27 = trunc i32 15 to i8
  %t28 = getelementptr inbounds i8, ptr %v16, i64 14
  store i8 %t27, ptr %t28, align 1
  %t29 = sub nsw i32 0, 16
  %t30 = trunc i32 %t29 to i8
  %t31 = getelementptr inbounds i8, ptr %v16, i64 15
  store i8 %t30, ptr %t31, align 1
  store <8 x i16> zeroinitializer, ptr %v17, align 1
  %t32 = trunc i32 10 to i16
  store i16 %t32, ptr %v17, align 2
  %t33 = trunc i32 20 to i16
  %t34 = getelementptr inbounds i8, ptr %v17, i64 2
  store i16 %t33, ptr %t34, align 2
  %t35 = trunc i32 30 to i16
  %t36 = getelementptr inbounds i8, ptr %v17, i64 4
  store i16 %t35, ptr %t36, align 2
  %t37 = trunc i32 40 to i16
  %t38 = getelementptr inbounds i8, ptr %v17, i64 6
  store i16 %t37, ptr %t38, align 2
  %t39 = trunc i32 50 to i16
  %t40 = getelementptr inbounds i8, ptr %v17, i64 8
  store i16 %t39, ptr %t40, align 2
  %t41 = trunc i32 60 to i16
  %t42 = getelementptr inbounds i8, ptr %v17, i64 10
  store i16 %t41, ptr %t42, align 2
  %t43 = trunc i32 70 to i16
  %t44 = getelementptr inbounds i8, ptr %v17, i64 12
  store i16 %t43, ptr %t44, align 2
  %t45 = sub nsw i32 0, 80
  %t46 = trunc i32 %t45 to i16
  %t47 = getelementptr inbounds i8, ptr %v17, i64 14
  store i16 %t46, ptr %t47, align 2
  store <4 x i32> zeroinitializer, ptr %v18, align 1
  store i32 100, ptr %v18, align 4
  %t48 = getelementptr inbounds i8, ptr %v18, i64 4
  store i32 200, ptr %t48, align 4
  %t49 = getelementptr inbounds i8, ptr %v18, i64 8
  store i32 300, ptr %t49, align 4
  %t50 = getelementptr inbounds i8, ptr %v18, i64 12
  store i32 400, ptr %t50, align 4
  store <2 x i64> zeroinitializer, ptr %v19, align 1
  %t51 = sext i32 1000 to i64
  store i64 %t51, ptr %v19, align 8
  %t52 = sext i32 2000 to i64
  %t53 = getelementptr inbounds i8, ptr %v19, i64 8
  store i64 %t52, ptr %t53, align 8
  %t54 = trunc i32 200 to i8
  store i8 %t54, ptr %v20, align 1
  %t55 = load <16 x i8>, ptr %v16, align 1
  %t56 = load i8, ptr %v20, align 1
  %t57 = insertelement <16 x i8> %t55, i8 %t56, i64 15
  store <16 x i8> %t57, ptr %v16, align 1
  %t58 = load <8 x i16>, ptr %v17, align 1
  %t59 = trunc i32 70000 to i16
  %t60 = insertelement <8 x i16> %t58, i16 %t59, i64 3
  store <8 x i16> %t60, ptr %v17, align 1
  %t61 = load <4 x i32>, ptr %v18, align 1
  %t62 = sub nsw i32 0, 7
  %t63 = insertelement <4 x i32> %t61, i32 %t62, i64 2
  store <4 x i32> %t63, ptr %v18, align 1
  %t64 = load <2 x i64>, ptr %v19, align 1
  %t65 = sub nsw i32 0, 5
  %t66 = sext i32 %t65 to i64
  %t67 = insertelement <2 x i64> %t64, i64 %t66, i64 1
  store <2 x i64> %t67, ptr %v19, align 1
  %t68 = sext i32 15 to i64
  %t69 = mul i64 %t68, 1
  %t70 = getelementptr inbounds i8, ptr %v16, i64 %t69
  %t71 = load i8, ptr %t70, align 1
  %t72 = sext i32 0 to i64
  %t73 = mul i64 %t72, 1
  %t74 = getelementptr inbounds i8, ptr %v16, i64 %t73
  %t75 = load i8, ptr %t74, align 1
  %t76 = sext i8 %t71 to i32
  %t77 = sext i8 %t75 to i32
  %t78 = add nsw i32 %t76, %t77
  %t79 = sext i32 3 to i64
  %t80 = mul i64 %t79, 2
  %t81 = getelementptr inbounds i8, ptr %v17, i64 %t80
  %t82 = load i16, ptr %t81, align 2
  %t83 = sext i16 %t82 to i32
  %t84 = add nsw i32 %t78, %t83
  %t85 = sext i32 7 to i64
  %t86 = mul i64 %t85, 2
  %t87 = getelementptr inbounds i8, ptr %v17, i64 %t86
  %t88 = load i16, ptr %t87, align 2
  %t89 = sext i16 %t88 to i32
  %t90 = add nsw i32 %t84, %t89
  %t91 = sext i32 2 to i64
  %t92 = mul i64 %t91, 4
  %t93 = getelementptr inbounds i8, ptr %v18, i64 %t92
  %t94 = load i32, ptr %t93, align 4
  %t95 = add nsw i32 %t90, %t94
  %t96 = sext i32 3 to i64
  %t97 = mul i64 %t96, 4
  %t98 = getelementptr inbounds i8, ptr %v18, i64 %t97
  %t99 = load i32, ptr %t98, align 4
  %t100 = add nsw i32 %t95, %t99
  %t101 = sext i32 1 to i64
  %t102 = mul i64 %t101, 8
  %t103 = getelementptr inbounds i8, ptr %v19, i64 %t102
  %t104 = load i64, ptr %t103, align 8
  %t105 = sext i32 3 to i64
  %t106 = mul nsw i64 %t104, %t105
  %t107 = sext i32 0 to i64
  %t108 = mul i64 %t107, 8
  %t109 = getelementptr inbounds i8, ptr %v19, i64 %t108
  %t110 = load i64, ptr %t109, align 8
  %t111 = add nsw i64 %t106, %t110
  %t112 = trunc i64 %t111 to i32
  %t113 = add nsw i32 %t100, %t112
  ret i32 %t113
}


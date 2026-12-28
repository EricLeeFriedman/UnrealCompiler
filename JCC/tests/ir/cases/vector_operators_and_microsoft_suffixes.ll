target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fits@@YAHH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = sext i8 127 to i32
  %t2 = sub nsw i32 0, %t1
  %t3 = sub nsw i32 %t2, 1
  %t4 = icmp sge i32 %t0, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i8 127 to i32
  %t7 = icmp sle i32 %t5, %t6
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  %t9 = zext i1 %t8 to i32
  ret i32 %t9
}

define dso_local i32 @"?sizes@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = sext i16 32767 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 5
  %t4 = trunc i64 7 to i32
  %t5 = add nsw i32 %t3, %t4
  %t6 = zext i8 9 to i32
  %t7 = add nsw i32 %t5, %t6
  %t8 = trunc i64 1 to i32
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = trunc i64 2 to i32
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  %t14 = trunc i64 8 to i32
  %t15 = mul nsw i32 %t14, 100000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define dso_local <4 x float> @"?andnot@@YA?AT__m128@@T1@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v21 = alloca <4 x float>, align 16
  %v22 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v21, align 1
  store <4 x float> %a1, ptr %v22, align 1
  %t0 = load <4 x float>, ptr %v21, align 1
  %t1 = bitcast <4 x float> %t0 to <4 x i32>
  %t2 = xor <4 x i32> %t1, splat (i32 -1)
  %t3 = load <4 x float>, ptr %v22, align 1
  %t4 = bitcast <4 x float> %t3 to <4 x i32>
  %t5 = and <4 x i32> %t2, %t4
  %t6 = bitcast <4 x i32> %t5 to <4 x float>
  ret <4 x float> %t6
}

define dso_local <4 x i32> @"?greater@@YA?AT?$__vector@H$03@__clang@@T12@0@Z"(<4 x i32> %a0, <4 x i32> %a1) {
L0:
  %v24 = alloca <4 x i32>, align 16
  %v25 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v24, align 1
  store <4 x i32> %a1, ptr %v25, align 1
  %t0 = load <4 x i32>, ptr %v24, align 1
  %t1 = load <4 x i32>, ptr %v25, align 1
  %t2 = icmp sgt <4 x i32> %t0, %t1
  %t3 = sext <4 x i1> %t2 to <4 x i32>
  ret <4 x i32> %t3
}

define dso_local <4 x i32> @"?below@@YA?AT?$__vector@H$03@__clang@@T?$__vector@I$03@2@0@Z"(<4 x i32> %a0, <4 x i32> %a1) {
L0:
  %v27 = alloca <4 x i32>, align 16
  %v28 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v27, align 1
  store <4 x i32> %a1, ptr %v28, align 1
  %t0 = load <4 x i32>, ptr %v27, align 1
  %t1 = load <4 x i32>, ptr %v28, align 1
  %t2 = icmp ult <4 x i32> %t0, %t1
  %t3 = sext <4 x i1> %t2 to <4 x i32>
  ret <4 x i32> %t3
}

define dso_local <4 x i32> @"?same@@YA?AT?$__vector@H$03@__clang@@T__m128@@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v30 = alloca <4 x float>, align 16
  %v31 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v30, align 1
  store <4 x float> %a1, ptr %v31, align 1
  %t0 = load <4 x float>, ptr %v30, align 1
  %t1 = load <4 x float>, ptr %v31, align 1
  %t2 = fcmp oeq <4 x float> %t0, %t1
  %t3 = sext <4 x i1> %t2 to <4 x i32>
  ret <4 x i32> %t3
}

define dso_local <2 x i64> @"?not_above@@YA?AT__m128i@@U__m128d@@0@Z"(<2 x double> %a0, <2 x double> %a1) {
L0:
  %v33 = alloca <2 x double>, align 16
  %v34 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v33, align 1
  store <2 x double> %a1, ptr %v34, align 1
  %t0 = load <2 x double>, ptr %v33, align 1
  %t1 = load <2 x double>, ptr %v34, align 1
  %t2 = fcmp ole <2 x double> %t0, %t1
  %t3 = sext <2 x i1> %t2 to <2 x i64>
  ret <2 x i64> %t3
}

define dso_local <8 x i16> @"?unequal@@YA?AT?$__vector@F$07@__clang@@T12@0@Z"(<8 x i16> %a0, <8 x i16> %a1) {
L0:
  %v36 = alloca <8 x i16>, align 16
  %v37 = alloca <8 x i16>, align 16
  store <8 x i16> %a0, ptr %v36, align 1
  store <8 x i16> %a1, ptr %v37, align 1
  %t0 = load <8 x i16>, ptr %v36, align 1
  %t1 = load <8 x i16>, ptr %v37, align 1
  %t2 = icmp ne <8 x i16> %t0, %t1
  %t3 = sext <8 x i1> %t2 to <8 x i16>
  ret <8 x i16> %t3
}

define dso_local <4 x i32> @"?negated@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %a0) {
L0:
  %v39 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v39, align 1
  %t0 = load <4 x i32>, ptr %v39, align 1
  %t1 = sub <4 x i32> zeroinitializer, %t0
  ret <4 x i32> %t1
}

define dso_local <4 x float> @"?negated_f@@YA?AT__m128@@T1@@Z"(<4 x float> %a0) {
L0:
  %v41 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v41, align 1
  %t0 = load <4 x float>, ptr %v41, align 1
  %t1 = fneg <4 x float> %t0
  ret <4 x float> %t1
}

define dso_local <4 x i32> @"?as_is@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %a0) {
L0:
  %v43 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v43, align 1
  %t0 = load <4 x i32>, ptr %v43, align 1
  ret <4 x i32> %t0
}

define dso_local i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %a0) {
L0:
  %v45 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v45, align 1
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v45, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v45, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t3, %t8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v45, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 5
  %t15 = add nsw i32 %t9, %t14
  %t16 = sext i32 3 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v45, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 7
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v48 = alloca <4 x i32>, align 16
  %v49 = alloca <4 x i32>, align 16
  %v50 = alloca <4 x i32>, align 16
  %v51 = alloca <4 x i32>, align 16
  %v52 = alloca <4 x float>, align 16
  %v53 = alloca <4 x float>, align 16
  %v54 = alloca <2 x double>, align 16
  %v55 = alloca <2 x double>, align 16
  %v56 = alloca <8 x i16>, align 16
  %v57 = alloca <8 x i16>, align 16
  %v58 = alloca <4 x i32>, align 16
  %v59 = alloca <4 x float>, align 16
  %v60 = alloca <2 x i64>, align 16
  %v61 = alloca <8 x i16>, align 16
  %v62 = alloca <4 x float>, align 16
  store <4 x i32> zeroinitializer, ptr %v48, align 1
  store i32 1, ptr %v48, align 4
  %t0 = sub nsw i32 0, 5
  %t1 = getelementptr inbounds i8, ptr %v48, i64 4
  store i32 %t0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v48, i64 8
  store i32 9, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v48, i64 12
  store i32 100, ptr %t3, align 4
  store <4 x i32> zeroinitializer, ptr %v49, align 1
  store i32 2, ptr %v49, align 4
  %t4 = sub nsw i32 0, 6
  %t5 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 %t4, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 9, ptr %t6, align 4
  %t7 = sub nsw i32 0, 100
  %t8 = getelementptr inbounds i8, ptr %v49, i64 12
  store i32 %t7, ptr %t8, align 4
  store <4 x i32> zeroinitializer, ptr %v50, align 1
  store i32 1, ptr %v50, align 4
  %t9 = getelementptr inbounds i8, ptr %v50, i64 4
  store i32 4294967280, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v50, i64 8
  store i32 9, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v50, i64 12
  store i32 100, ptr %t11, align 4
  store <4 x i32> zeroinitializer, ptr %v51, align 1
  store i32 2, ptr %v51, align 4
  %t12 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 6, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 9, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v51, i64 12
  store i32 2147483648, ptr %t14, align 4
  store <4 x float> zeroinitializer, ptr %v52, align 1
  store float 0x3FF8000000000000, ptr %v52, align 4
  %t15 = getelementptr inbounds i8, ptr %v52, i64 4
  store float 0x4004000000000000, ptr %t15, align 4
  %t16 = fneg float 0x400C000000000000
  %t17 = getelementptr inbounds i8, ptr %v52, i64 8
  store float %t16, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %v52, i64 12
  store float 0x4012000000000000, ptr %t18, align 4
  store <4 x float> zeroinitializer, ptr %v53, align 1
  store float 0x3FF8000000000000, ptr %v53, align 4
  %t19 = fneg float 0x4004000000000000
  %t20 = getelementptr inbounds i8, ptr %v53, i64 4
  store float %t19, ptr %t20, align 4
  %t21 = fneg float 0x400C000000000000
  %t22 = getelementptr inbounds i8, ptr %v53, i64 8
  store float %t21, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %v53, i64 12
  store float 0x0000000000000000, ptr %t23, align 4
  store <2 x double> zeroinitializer, ptr %v54, align 1
  store double 0x3FF0000000000000, ptr %v54, align 8
  %t24 = getelementptr inbounds i8, ptr %v54, i64 8
  store double 0x4014000000000000, ptr %t24, align 8
  store <2 x double> zeroinitializer, ptr %v55, align 1
  store double 0x4000000000000000, ptr %v55, align 8
  %t25 = getelementptr inbounds i8, ptr %v55, i64 8
  store double 0x4010000000000000, ptr %t25, align 8
  store <8 x i16> zeroinitializer, ptr %v56, align 1
  %t26 = trunc i32 1 to i16
  store i16 %t26, ptr %v56, align 2
  %t27 = trunc i32 2 to i16
  %t28 = getelementptr inbounds i8, ptr %v56, i64 2
  store i16 %t27, ptr %t28, align 2
  %t29 = trunc i32 3 to i16
  %t30 = getelementptr inbounds i8, ptr %v56, i64 4
  store i16 %t29, ptr %t30, align 2
  %t31 = trunc i32 4 to i16
  %t32 = getelementptr inbounds i8, ptr %v56, i64 6
  store i16 %t31, ptr %t32, align 2
  %t33 = trunc i32 5 to i16
  %t34 = getelementptr inbounds i8, ptr %v56, i64 8
  store i16 %t33, ptr %t34, align 2
  %t35 = trunc i32 6 to i16
  %t36 = getelementptr inbounds i8, ptr %v56, i64 10
  store i16 %t35, ptr %t36, align 2
  %t37 = trunc i32 7 to i16
  %t38 = getelementptr inbounds i8, ptr %v56, i64 12
  store i16 %t37, ptr %t38, align 2
  %t39 = trunc i32 8 to i16
  %t40 = getelementptr inbounds i8, ptr %v56, i64 14
  store i16 %t39, ptr %t40, align 2
  store <8 x i16> zeroinitializer, ptr %v57, align 1
  %t41 = trunc i32 1 to i16
  store i16 %t41, ptr %v57, align 2
  %t42 = trunc i32 0 to i16
  %t43 = getelementptr inbounds i8, ptr %v57, i64 2
  store i16 %t42, ptr %t43, align 2
  %t44 = trunc i32 3 to i16
  %t45 = getelementptr inbounds i8, ptr %v57, i64 4
  store i16 %t44, ptr %t45, align 2
  %t46 = trunc i32 0 to i16
  %t47 = getelementptr inbounds i8, ptr %v57, i64 6
  store i16 %t46, ptr %t47, align 2
  %t48 = trunc i32 5 to i16
  %t49 = getelementptr inbounds i8, ptr %v57, i64 8
  store i16 %t48, ptr %t49, align 2
  %t50 = trunc i32 0 to i16
  %t51 = getelementptr inbounds i8, ptr %v57, i64 10
  store i16 %t50, ptr %t51, align 2
  %t52 = trunc i32 7 to i16
  %t53 = getelementptr inbounds i8, ptr %v57, i64 12
  store i16 %t52, ptr %t53, align 2
  %t54 = trunc i32 0 to i16
  %t55 = getelementptr inbounds i8, ptr %v57, i64 14
  store i16 %t54, ptr %t55, align 2
  store <4 x i32> zeroinitializer, ptr %v58, align 1
  %t56 = sub nsw i32 0, 1
  store i32 %t56, ptr %v58, align 4
  %t57 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 0, ptr %t57, align 4
  %t58 = sub nsw i32 0, 1
  %t59 = getelementptr inbounds i8, ptr %v58, i64 8
  store i32 %t58, ptr %t59, align 4
  %t60 = getelementptr inbounds i8, ptr %v58, i64 12
  store i32 0, ptr %t60, align 4
  %t61 = load <4 x float>, ptr %v52, align 1
  %t62 = load <4 x i32>, ptr %v58, align 1
  %t63 = bitcast <4 x i32> %t62 to <4 x float>
  %t64 = call <4 x float> @"?andnot@@YA?AT__m128@@T1@0@Z"(<4 x float> %t63, <4 x float> %t61)
  store <4 x float> %t64, ptr %v59, align 1
  %t65 = load <2 x double>, ptr %v55, align 1
  %t66 = load <2 x double>, ptr %v54, align 1
  %t67 = call <2 x i64> @"?not_above@@YA?AT__m128i@@U__m128d@@0@Z"(<2 x double> %t66, <2 x double> %t65)
  store <2 x i64> %t67, ptr %v60, align 1
  %t68 = load <8 x i16>, ptr %v57, align 1
  %t69 = load <8 x i16>, ptr %v56, align 1
  %t70 = call <8 x i16> @"?unequal@@YA?AT?$__vector@F$07@__clang@@T12@0@Z"(<8 x i16> %t69, <8 x i16> %t68)
  store <8 x i16> %t70, ptr %v61, align 1
  %t71 = load <4 x float>, ptr %v52, align 1
  %t72 = call <4 x float> @"?negated_f@@YA?AT__m128@@T1@@Z"(<4 x float> %t71)
  store <4 x float> %t72, ptr %v62, align 1
  %t73 = call i32 @"?fits@@YAHH@Z"(i32 100)
  %t74 = call i32 @"?fits@@YAHH@Z"(i32 200)
  %t75 = mul nsw i32 %t74, 2
  %t76 = add nsw i32 %t73, %t75
  %t77 = sub nsw i32 0, 128
  %t78 = call i32 @"?fits@@YAHH@Z"(i32 %t77)
  %t79 = mul nsw i32 %t78, 4
  %t80 = add nsw i32 %t76, %t79
  %t81 = sub nsw i32 0, 129
  %t82 = call i32 @"?fits@@YAHH@Z"(i32 %t81)
  %t83 = mul nsw i32 %t82, 8
  %t84 = add nsw i32 %t80, %t83
  %t85 = call i32 @"?sizes@@YAHH@Z"(i32 1)
  %t86 = add nsw i32 %t84, %t85
  %t87 = load <4 x i32>, ptr %v49, align 1
  %t88 = load <4 x i32>, ptr %v48, align 1
  %t89 = call <4 x i32> @"?greater@@YA?AT?$__vector@H$03@__clang@@T12@0@Z"(<4 x i32> %t88, <4 x i32> %t87)
  %t90 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t89)
  %t91 = add nsw i32 %t86, %t90
  %t92 = load <4 x i32>, ptr %v51, align 1
  %t93 = load <4 x i32>, ptr %v50, align 1
  %t94 = call <4 x i32> @"?below@@YA?AT?$__vector@H$03@__clang@@T?$__vector@I$03@2@0@Z"(<4 x i32> %t93, <4 x i32> %t92)
  %t95 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t94)
  %t96 = mul nsw i32 %t95, 3
  %t97 = add nsw i32 %t91, %t96
  %t98 = load <4 x float>, ptr %v53, align 1
  %t99 = load <4 x float>, ptr %v52, align 1
  %t100 = call <4 x i32> @"?same@@YA?AT?$__vector@H$03@__clang@@T__m128@@0@Z"(<4 x float> %t99, <4 x float> %t98)
  %t101 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t100)
  %t102 = mul nsw i32 %t101, 5
  %t103 = add nsw i32 %t97, %t102
  %t104 = sext i32 0 to i64
  %t105 = mul i64 %t104, 8
  %t106 = getelementptr inbounds i8, ptr %v60, i64 %t105
  %t107 = load i64, ptr %t106, align 8
  %t108 = sext i32 1 to i64
  %t109 = mul i64 %t108, 8
  %t110 = getelementptr inbounds i8, ptr %v60, i64 %t109
  %t111 = load i64, ptr %t110, align 8
  %t112 = sext i32 2 to i64
  %t113 = mul nsw i64 %t111, %t112
  %t114 = add nsw i64 %t107, %t113
  %t115 = trunc i64 %t114 to i32
  %t116 = add nsw i32 %t103, %t115
  %t117 = sext i32 1 to i64
  %t118 = mul i64 %t117, 2
  %t119 = getelementptr inbounds i8, ptr %v61, i64 %t118
  %t120 = load i16, ptr %t119, align 2
  %t121 = sext i16 %t120 to i32
  %t122 = add nsw i32 %t116, %t121
  %t123 = sext i32 2 to i64
  %t124 = mul i64 %t123, 2
  %t125 = getelementptr inbounds i8, ptr %v61, i64 %t124
  %t126 = load i16, ptr %t125, align 2
  %t127 = sext i16 %t126 to i32
  %t128 = mul nsw i32 %t127, 2
  %t129 = add nsw i32 %t122, %t128
  %t130 = sext i32 7 to i64
  %t131 = mul i64 %t130, 2
  %t132 = getelementptr inbounds i8, ptr %v61, i64 %t131
  %t133 = load i16, ptr %t132, align 2
  %t134 = sext i16 %t133 to i32
  %t135 = mul nsw i32 %t134, 4
  %t136 = add nsw i32 %t129, %t135
  %t137 = load <4 x i32>, ptr %v48, align 1
  %t138 = call <4 x i32> @"?negated@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %t137)
  %t139 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t138)
  %t140 = add nsw i32 %t136, %t139
  %t141 = sext i32 0 to i64
  %t142 = mul i64 %t141, 4
  %t143 = getelementptr inbounds i8, ptr %v62, i64 %t142
  %t144 = load float, ptr %t143, align 4
  %t145 = sext i32 2 to i64
  %t146 = mul i64 %t145, 4
  %t147 = getelementptr inbounds i8, ptr %v62, i64 %t146
  %t148 = load float, ptr %t147, align 4
  %t149 = fadd float %t144, %t148
  %t150 = fptosi float %t149 to i32
  %t151 = add nsw i32 %t140, %t150
  %t152 = sext i32 1 to i64
  %t153 = mul i64 %t152, 4
  %t154 = getelementptr inbounds i8, ptr %v59, i64 %t153
  %t155 = load float, ptr %t154, align 4
  %t156 = sext i32 3 to i64
  %t157 = mul i64 %t156, 4
  %t158 = getelementptr inbounds i8, ptr %v59, i64 %t157
  %t159 = load float, ptr %t158, align 4
  %t160 = fadd float %t155, %t159
  %t161 = fptosi float %t160 to i32
  %t162 = add nsw i32 %t151, %t161
  %t163 = load <4 x i32>, ptr %v49, align 1
  %t164 = call <4 x i32> @"?as_is@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %t163)
  %t165 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t164)
  %t166 = add nsw i32 %t162, %t165
  ret i32 %t166
}


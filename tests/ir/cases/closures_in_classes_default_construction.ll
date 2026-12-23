target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v33, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %v27 = alloca i32, align 4
  %v28 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v32 = alloca [8 x i8], align 8
  %v34 = alloca [1 x i8], align 1
  %v36 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 1, ptr %v27, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m1, i64 1, i1 false)
  store ptr %v27, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v32, ptr align 8 %m2, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m3, i64 1, i1 false)
  store i32 2, ptr %m4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v36, ptr align 4 %m4, i64 4, i1 false)
  store i32 0, ptr %v39, align 4
  store i32 0, ptr %v40, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v39, align 4
  %t4 = load i32, ptr %v39, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 false to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v39, align 4
  %t8 = load i32, ptr %v39, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v39, align 4
  %t12 = load i32, ptr %v39, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 false to i32
  %t15 = add nsw i32 %t13, %t14
  %t16 = srem i32 %t15, 1000003
  store i32 %t16, ptr %v39, align 4
  %t17 = load i32, ptr %v39, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = zext i1 false to i32
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v39, align 4
  %t21 = load i32, ptr %v39, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = zext i1 false to i32
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v39, align 4
  %t25 = load i32, ptr %v39, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = zext i1 false to i32
  %t28 = add nsw i32 %t26, %t27
  %t29 = srem i32 %t28, 1000003
  store i32 %t29, ptr %v39, align 4
  %t30 = load i32, ptr %v39, align 4
  %t31 = mul nsw i32 %t30, 2
  %t32 = zext i1 false to i32
  %t33 = add nsw i32 %t31, %t32
  store i32 %t33, ptr %v39, align 4
  %t34 = load i32, ptr %v39, align 4
  %t35 = mul nsw i32 %t34, 2
  %t36 = zext i1 false to i32
  %t37 = add nsw i32 %t35, %t36
  store i32 %t37, ptr %v39, align 4
  %t38 = load i32, ptr %v39, align 4
  %t39 = mul nsw i32 %t38, 2
  %t40 = zext i1 false to i32
  %t41 = add nsw i32 %t39, %t40
  store i32 %t41, ptr %v39, align 4
  %t42 = load i32, ptr %v39, align 4
  %t43 = mul nsw i32 %t42, 2
  %t44 = zext i1 false to i32
  %t45 = add nsw i32 %t43, %t44
  store i32 %t45, ptr %v39, align 4
  %t46 = load i32, ptr %v39, align 4
  %t47 = mul nsw i32 %t46, 2
  %t48 = zext i1 false to i32
  %t49 = add nsw i32 %t47, %t48
  %t50 = srem i32 %t49, 1000003
  store i32 %t50, ptr %v39, align 4
  %t51 = load i32, ptr %v39, align 4
  %t52 = mul nsw i32 %t51, 2
  %t53 = zext i1 false to i32
  %t54 = add nsw i32 %t52, %t53
  store i32 %t54, ptr %v39, align 4
  %t55 = load i32, ptr %v39, align 4
  %t56 = mul nsw i32 %t55, 2
  %t57 = zext i1 false to i32
  %t58 = add nsw i32 %t56, %t57
  store i32 %t58, ptr %v39, align 4
  %t59 = load i32, ptr %v39, align 4
  %t60 = mul nsw i32 %t59, 2
  %t61 = zext i1 false to i32
  %t62 = add nsw i32 %t60, %t61
  %t63 = srem i32 %t62, 1000003
  store i32 %t63, ptr %v39, align 4
  %t64 = load i32, ptr %v39, align 4
  %t65 = mul nsw i32 %t64, 2
  %t66 = zext i1 false to i32
  %t67 = add nsw i32 %t65, %t66
  store i32 %t67, ptr %v39, align 4
  %t68 = load i32, ptr %v39, align 4
  %t69 = mul nsw i32 %t68, 2
  %t70 = zext i1 false to i32
  %t71 = add nsw i32 %t69, %t70
  store i32 %t71, ptr %v39, align 4
  %t72 = load i32, ptr %v39, align 4
  %t73 = mul nsw i32 %t72, 2
  %t74 = zext i1 false to i32
  %t75 = add nsw i32 %t73, %t74
  store i32 %t75, ptr %v39, align 4
  %t76 = load i32, ptr %v39, align 4
  %t77 = mul nsw i32 %t76, 2
  %t78 = zext i1 false to i32
  %t79 = add nsw i32 %t77, %t78
  store i32 %t79, ptr %v39, align 4
  %t80 = load i32, ptr %v39, align 4
  %t81 = mul nsw i32 %t80, 2
  %t82 = zext i1 false to i32
  %t83 = add nsw i32 %t81, %t82
  %t84 = srem i32 %t83, 1000003
  store i32 %t84, ptr %v39, align 4
  %t85 = load i32, ptr %v39, align 4
  %t86 = mul nsw i32 %t85, 2
  %t87 = zext i1 false to i32
  %t88 = add nsw i32 %t86, %t87
  store i32 %t88, ptr %v39, align 4
  %t89 = load i32, ptr %v39, align 4
  %t90 = mul nsw i32 %t89, 2
  %t91 = zext i1 false to i32
  %t92 = add nsw i32 %t90, %t91
  store i32 %t92, ptr %v39, align 4
  %t93 = load i32, ptr %v39, align 4
  %t94 = mul nsw i32 %t93, 2
  %t95 = zext i1 false to i32
  %t96 = add nsw i32 %t94, %t95
  %t97 = srem i32 %t96, 1000003
  store i32 %t97, ptr %v39, align 4
  %t98 = load i32, ptr %v39, align 4
  %t99 = mul nsw i32 %t98, 2
  %t100 = zext i1 false to i32
  %t101 = add nsw i32 %t99, %t100
  store i32 %t101, ptr %v39, align 4
  %t102 = load i32, ptr %v39, align 4
  %t103 = mul nsw i32 %t102, 2
  %t104 = zext i1 true to i32
  %t105 = add nsw i32 %t103, %t104
  store i32 %t105, ptr %v39, align 4
  %t106 = load i32, ptr %v39, align 4
  %t107 = mul nsw i32 %t106, 2
  %t108 = zext i1 true to i32
  %t109 = add nsw i32 %t107, %t108
  store i32 %t109, ptr %v39, align 4
  %t110 = load i32, ptr %v39, align 4
  %t111 = mul nsw i32 %t110, 2
  %t112 = zext i1 true to i32
  %t113 = add nsw i32 %t111, %t112
  store i32 %t113, ptr %v39, align 4
  %t114 = load i32, ptr %v39, align 4
  %t115 = mul nsw i32 %t114, 2
  %t116 = zext i1 true to i32
  %t117 = add nsw i32 %t115, %t116
  %t118 = srem i32 %t117, 1000003
  store i32 %t118, ptr %v39, align 4
  %t119 = load i32, ptr %v39, align 4
  %t120 = mul nsw i32 %t119, 2
  %t121 = zext i1 true to i32
  %t122 = add nsw i32 %t120, %t121
  store i32 %t122, ptr %v39, align 4
  %t123 = load i32, ptr %v39, align 4
  %t124 = mul nsw i32 %t123, 2
  %t125 = zext i1 true to i32
  %t126 = add nsw i32 %t124, %t125
  store i32 %t126, ptr %v39, align 4
  %t127 = load i32, ptr %v39, align 4
  %t128 = mul nsw i32 %t127, 2
  %t129 = zext i1 true to i32
  %t130 = add nsw i32 %t128, %t129
  %t131 = srem i32 %t130, 1000003
  store i32 %t131, ptr %v39, align 4
  %t132 = load i32, ptr %v39, align 4
  %t133 = mul nsw i32 %t132, 2
  %t134 = zext i1 true to i32
  %t135 = add nsw i32 %t133, %t134
  store i32 %t135, ptr %v39, align 4
  %t136 = load i32, ptr %v39, align 4
  %t137 = mul nsw i32 %t136, 2
  %t138 = zext i1 false to i32
  %t139 = add nsw i32 %t137, %t138
  store i32 %t139, ptr %v39, align 4
  %t140 = load i32, ptr %v39, align 4
  %t141 = mul nsw i32 %t140, 2
  %t142 = zext i1 false to i32
  %t143 = add nsw i32 %t141, %t142
  store i32 %t143, ptr %v39, align 4
  %t144 = load i32, ptr %v39, align 4
  %t145 = mul nsw i32 %t144, 2
  %t146 = zext i1 false to i32
  %t147 = add nsw i32 %t145, %t146
  store i32 %t147, ptr %v39, align 4
  %t148 = load i32, ptr %v39, align 4
  %t149 = mul nsw i32 %t148, 2
  %t150 = zext i1 false to i32
  %t151 = add nsw i32 %t149, %t150
  %t152 = srem i32 %t151, 1000003
  store i32 %t152, ptr %v39, align 4
  %t153 = load i32, ptr %v39, align 4
  %t154 = mul nsw i32 %t153, 2
  %t155 = zext i1 false to i32
  %t156 = add nsw i32 %t154, %t155
  store i32 %t156, ptr %v39, align 4
  %t157 = load i32, ptr %v39, align 4
  %t158 = mul nsw i32 %t157, 2
  %t159 = zext i1 false to i32
  %t160 = add nsw i32 %t158, %t159
  store i32 %t160, ptr %v39, align 4
  %t161 = load i32, ptr %v39, align 4
  %t162 = mul nsw i32 %t161, 2
  %t163 = zext i1 false to i32
  %t164 = add nsw i32 %t162, %t163
  %t165 = srem i32 %t164, 1000003
  store i32 %t165, ptr %v39, align 4
  %t166 = load i32, ptr %v39, align 4
  %t167 = mul nsw i32 %t166, 2
  %t168 = zext i1 false to i32
  %t169 = add nsw i32 %t167, %t168
  store i32 %t169, ptr %v39, align 4
  %t170 = load i32, ptr %v39, align 4
  %t171 = srem i32 %t170, 251
  ret i32 %t171
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v112 = alloca [8 x i32], align 4
  %v113 = alloca i32, align 4
  %v114 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v112, i8 0, i64 32, i1 false)
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v112, align 4
  %t10 = getelementptr inbounds i8, ptr %v112, i64 4
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 8
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 2
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %t10, align 4
  %t21 = getelementptr inbounds i8, ptr %v112, i64 8
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 8
  %t24 = zext i1 false to i32
  %t25 = mul nsw i32 %t24, 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = zext i1 false to i32
  %t28 = mul nsw i32 %t27, 2
  %t29 = add nsw i32 %t26, %t28
  %t30 = zext i1 false to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %t21, align 4
  %t32 = getelementptr inbounds i8, ptr %v112, i64 12
  %t33 = zext i1 false to i32
  %t34 = mul nsw i32 %t33, 8
  %t35 = zext i1 false to i32
  %t36 = mul nsw i32 %t35, 4
  %t37 = add nsw i32 %t34, %t36
  %t38 = zext i1 false to i32
  %t39 = mul nsw i32 %t38, 2
  %t40 = add nsw i32 %t37, %t39
  %t41 = zext i1 false to i32
  %t42 = add nsw i32 %t40, %t41
  store i32 %t42, ptr %t32, align 4
  %t43 = getelementptr inbounds i8, ptr %v112, i64 16
  %t44 = zext i1 false to i32
  %t45 = mul nsw i32 %t44, 8
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 %t46, 4
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 %t49, 2
  %t51 = add nsw i32 %t48, %t50
  %t52 = zext i1 false to i32
  %t53 = add nsw i32 %t51, %t52
  store i32 %t53, ptr %t43, align 4
  %t54 = getelementptr inbounds i8, ptr %v112, i64 20
  %t55 = zext i1 true to i32
  %t56 = mul nsw i32 %t55, 8
  %t57 = zext i1 true to i32
  %t58 = mul nsw i32 %t57, 4
  %t59 = add nsw i32 %t56, %t58
  %t60 = zext i1 true to i32
  %t61 = mul nsw i32 %t60, 2
  %t62 = add nsw i32 %t59, %t61
  %t63 = zext i1 true to i32
  %t64 = add nsw i32 %t62, %t63
  store i32 %t64, ptr %t54, align 4
  %t65 = getelementptr inbounds i8, ptr %v112, i64 24
  %t66 = zext i1 true to i32
  %t67 = mul nsw i32 %t66, 8
  %t68 = zext i1 true to i32
  %t69 = mul nsw i32 %t68, 4
  %t70 = add nsw i32 %t67, %t69
  %t71 = zext i1 true to i32
  %t72 = mul nsw i32 %t71, 2
  %t73 = add nsw i32 %t70, %t72
  %t74 = zext i1 true to i32
  %t75 = add nsw i32 %t73, %t74
  store i32 %t75, ptr %t65, align 4
  %t76 = getelementptr inbounds i8, ptr %v112, i64 28
  %t77 = zext i1 true to i32
  %t78 = mul nsw i32 %t77, 8
  %t79 = zext i1 true to i32
  %t80 = mul nsw i32 %t79, 4
  %t81 = add nsw i32 %t78, %t80
  %t82 = zext i1 true to i32
  %t83 = mul nsw i32 %t82, 2
  %t84 = add nsw i32 %t81, %t83
  %t85 = zext i1 false to i32
  %t86 = add nsw i32 %t84, %t85
  store i32 %t86, ptr %t76, align 4
  store i32 0, ptr %v113, align 4
  store ptr %v112, ptr %m0, align 8
  %t87 = getelementptr inbounds i8, ptr %v112, i64 32
  store ptr %t87, ptr %m1, align 8
  br label %L1
L1:
  %t88 = load ptr, ptr %m0, align 8
  %t89 = load ptr, ptr %m1, align 8
  %t90 = icmp ne ptr %t88, %t89
  br i1 %t90, label %L2, label %L4
L2:
  %t91 = load ptr, ptr %m0, align 8
  %t92 = load i32, ptr %t91, align 4
  store i32 %t92, ptr %v114, align 4
  %t93 = load i32, ptr %v113, align 4
  %t94 = mul i32 %t93, 16
  %t95 = load i32, ptr %v114, align 4
  %t96 = add i32 %t94, %t95
  store i32 %t96, ptr %v113, align 4
  br label %L3
L3:
  %t97 = load ptr, ptr %m0, align 8
  %t98 = getelementptr inbounds i8, ptr %t97, i64 4
  store ptr %t98, ptr %m0, align 8
  br label %L1
L4:
  %t99 = load i32, ptr %v113, align 4
  ret i32 %t99
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?kind@@YAHH@Z"(i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  ret i32 1
}

define dso_local i32 @"?kind@@YAHI@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  ret i32 2
}

define dso_local i32 @"?kind@@YAH_J@Z"(i64 %a0) {
L0:
  %v25 = alloca i64, align 8
  store i64 %a0, ptr %v25, align 8
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [32 x i8], align 8
  %v29 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v28, i8 0, i64 32, i1 false)
  %t0 = trunc i64 1 to i8
  %t1 = load i8, ptr %v28, align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v28, align 1
  %t6 = getelementptr inbounds i8, ptr %v28, i64 8
  %t7 = trunc i32 2 to i8
  %t8 = load i8, ptr %t6, align 1
  %t9 = and i8 %t8, -8
  %t10 = and i8 %t7, 7
  %t11 = shl i8 %t10, 0
  %t12 = or i8 %t9, %t11
  store i8 %t12, ptr %t6, align 1
  %t13 = getelementptr inbounds i8, ptr %v28, i64 16
  %t14 = sext i32 1 to i64
  %t15 = trunc i64 %t14 to i8
  %t16 = load i8, ptr %t13, align 1
  %t17 = and i8 %t16, -8
  %t18 = and i8 %t15, 7
  %t19 = shl i8 %t18, 0
  %t20 = or i8 %t17, %t19
  store i8 %t20, ptr %t13, align 1
  %t21 = getelementptr inbounds i8, ptr %v28, i64 24
  %t22 = trunc i32 2 to i8
  %t23 = load i8, ptr %t21, align 1
  %t24 = and i8 %t23, -8
  %t25 = and i8 %t22, 7
  %t26 = shl i8 %t25, 0
  %t27 = or i8 %t24, %t26
  store i8 %t27, ptr %t21, align 1
  %t28 = load i8, ptr %v28, align 1
  %t29 = trunc i8 %t28 to i3
  %t30 = sext i3 %t29 to i64
  %t31 = call i32 @"?kind@@YAH_J@Z"(i64 %t30)
  store i32 %t31, ptr %v29, align 4
  %t32 = load i32, ptr %v29, align 4
  %t33 = mul nsw i32 %t32, 10
  %t34 = load i8, ptr %v28, align 1
  %t35 = trunc i8 %t34 to i3
  %t36 = sext i3 %t35 to i64
  %t37 = sext i32 1 to i64
  %t38 = add nsw i64 %t36, %t37
  %t39 = call i32 @"?kind@@YAH_J@Z"(i64 %t38)
  %t40 = add nsw i32 %t33, %t39
  store i32 %t40, ptr %v29, align 4
  %t41 = load i32, ptr %v29, align 4
  %t42 = mul nsw i32 %t41, 10
  %t43 = getelementptr inbounds i8, ptr %v28, i64 8
  %t44 = load i8, ptr %t43, align 1
  %t45 = trunc i8 %t44 to i3
  %t46 = zext i3 %t45 to i32
  %t47 = add i32 %t46, 1
  %t48 = call i32 @"?kind@@YAHI@Z"(i32 %t47)
  %t49 = add nsw i32 %t42, %t48
  store i32 %t49, ptr %v29, align 4
  %t50 = load i32, ptr %v29, align 4
  %t51 = mul nsw i32 %t50, 10
  %t52 = getelementptr inbounds i8, ptr %v28, i64 16
  %t53 = load i8, ptr %t52, align 1
  %t54 = trunc i8 %t53 to i3
  %t55 = sext i3 %t54 to i32
  %t56 = add nsw i32 %t55, 1
  %t57 = call i32 @"?kind@@YAHH@Z"(i32 %t56)
  %t58 = add nsw i32 %t51, %t57
  store i32 %t58, ptr %v29, align 4
  %t59 = load i32, ptr %v29, align 4
  %t60 = mul nsw i32 %t59, 10
  %t61 = getelementptr inbounds i8, ptr %v28, i64 24
  %t62 = load i8, ptr %t61, align 1
  %t63 = trunc i8 %t62 to i3
  %t64 = zext i3 %t63 to i32
  %t65 = add nsw i32 %t64, 1
  %t66 = call i32 @"?kind@@YAHH@Z"(i32 %t65)
  %t67 = add nsw i32 %t60, %t66
  store i32 %t67, ptr %v29, align 4
  %t68 = load i32, ptr %v29, align 4
  %t69 = mul nsw i32 %t68, 10
  %t70 = getelementptr inbounds i8, ptr %v28, i64 8
  %t71 = load i8, ptr %t70, align 1
  %t72 = trunc i8 %t71 to i3
  %t73 = zext i3 %t72 to i32
  %t74 = sub i32 %t73, 3
  %t75 = icmp ugt i32 %t74, 0
  br i1 %t75, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t76 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t77 = add nsw i32 %t69, %t76
  %t78 = getelementptr inbounds i8, ptr %v28, i64 24
  %t79 = load i8, ptr %t78, align 1
  %t80 = trunc i8 %t79 to i3
  %t81 = zext i3 %t80 to i32
  %t82 = sub nsw i32 %t81, 3
  %t83 = icmp sgt i32 %t82, 0
  br i1 %t83, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t84 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t85 = add nsw i32 %t77, %t84
  %t86 = sext i32 4 to i64
  %t87 = udiv i64 8, %t86
  %t88 = trunc i64 %t87 to i32
  %t89 = add nsw i32 %t85, %t88
  ret i32 %t89
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


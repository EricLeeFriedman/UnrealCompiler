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
  %t0 = load i64, ptr %v28, align 1
  %t1 = and i64 %t0, -8
  %t2 = and i64 1, 7
  %t3 = shl i64 %t2, 0
  %t4 = or i64 %t1, %t3
  store i64 %t4, ptr %v28, align 1
  %t5 = getelementptr inbounds i8, ptr %v28, i64 8
  %t6 = load i32, ptr %t5, align 1
  %t7 = and i32 %t6, -8
  %t8 = and i32 2, 7
  %t9 = shl i32 %t8, 0
  %t10 = or i32 %t7, %t9
  store i32 %t10, ptr %t5, align 1
  %t11 = getelementptr inbounds i8, ptr %v28, i64 16
  %t12 = sext i32 1 to i64
  %t13 = load i64, ptr %t11, align 1
  %t14 = and i64 %t13, -8
  %t15 = and i64 %t12, 7
  %t16 = shl i64 %t15, 0
  %t17 = or i64 %t14, %t16
  store i64 %t17, ptr %t11, align 1
  %t18 = getelementptr inbounds i8, ptr %v28, i64 24
  %t19 = load i32, ptr %t18, align 1
  %t20 = and i32 %t19, -8
  %t21 = and i32 2, 7
  %t22 = shl i32 %t21, 0
  %t23 = or i32 %t20, %t22
  store i32 %t23, ptr %t18, align 1
  %t24 = load i8, ptr %v28, align 1
  %t25 = trunc i8 %t24 to i3
  %t26 = sext i3 %t25 to i64
  %t27 = call i32 @"?kind@@YAH_J@Z"(i64 %t26)
  store i32 %t27, ptr %v29, align 4
  %t28 = load i32, ptr %v29, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = load i8, ptr %v28, align 1
  %t31 = trunc i8 %t30 to i3
  %t32 = sext i3 %t31 to i64
  %t33 = sext i32 1 to i64
  %t34 = add nsw i64 %t32, %t33
  %t35 = call i32 @"?kind@@YAH_J@Z"(i64 %t34)
  %t36 = add nsw i32 %t29, %t35
  store i32 %t36, ptr %v29, align 4
  %t37 = load i32, ptr %v29, align 4
  %t38 = mul nsw i32 %t37, 10
  %t39 = getelementptr inbounds i8, ptr %v28, i64 8
  %t40 = load i8, ptr %t39, align 1
  %t41 = trunc i8 %t40 to i3
  %t42 = zext i3 %t41 to i32
  %t43 = add i32 %t42, 1
  %t44 = call i32 @"?kind@@YAHI@Z"(i32 %t43)
  %t45 = add nsw i32 %t38, %t44
  store i32 %t45, ptr %v29, align 4
  %t46 = load i32, ptr %v29, align 4
  %t47 = mul nsw i32 %t46, 10
  %t48 = getelementptr inbounds i8, ptr %v28, i64 16
  %t49 = load i8, ptr %t48, align 1
  %t50 = trunc i8 %t49 to i3
  %t51 = sext i3 %t50 to i32
  %t52 = add nsw i32 %t51, 1
  %t53 = call i32 @"?kind@@YAHH@Z"(i32 %t52)
  %t54 = add nsw i32 %t47, %t53
  store i32 %t54, ptr %v29, align 4
  %t55 = load i32, ptr %v29, align 4
  %t56 = mul nsw i32 %t55, 10
  %t57 = getelementptr inbounds i8, ptr %v28, i64 24
  %t58 = load i8, ptr %t57, align 1
  %t59 = trunc i8 %t58 to i3
  %t60 = zext i3 %t59 to i32
  %t61 = add nsw i32 %t60, 1
  %t62 = call i32 @"?kind@@YAHH@Z"(i32 %t61)
  %t63 = add nsw i32 %t56, %t62
  store i32 %t63, ptr %v29, align 4
  %t64 = load i32, ptr %v29, align 4
  %t65 = mul nsw i32 %t64, 10
  %t66 = getelementptr inbounds i8, ptr %v28, i64 8
  %t67 = load i8, ptr %t66, align 1
  %t68 = trunc i8 %t67 to i3
  %t69 = zext i3 %t68 to i32
  %t70 = sub i32 %t69, 3
  %t71 = icmp ugt i32 %t70, 0
  br i1 %t71, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t72 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t73 = add nsw i32 %t65, %t72
  %t74 = getelementptr inbounds i8, ptr %v28, i64 24
  %t75 = load i8, ptr %t74, align 1
  %t76 = trunc i8 %t75 to i3
  %t77 = zext i3 %t76 to i32
  %t78 = sub nsw i32 %t77, 3
  %t79 = icmp sgt i32 %t78, 0
  br i1 %t79, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t80 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t81 = add nsw i32 %t73, %t80
  %t82 = sext i32 4 to i64
  %t83 = udiv i64 8, %t82
  %t84 = trunc i64 %t83 to i32
  %t85 = add nsw i32 %t81, %t84
  ret i32 %t85
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


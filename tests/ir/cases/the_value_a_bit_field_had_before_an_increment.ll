target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca [24 x i8], align 8
  %v19 = alloca i64, align 8
  %v20 = alloca i64, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca i64, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v18, i8 0, i64 24, i1 false)
  %t0 = sext i32 2147483647 to i64
  %t1 = trunc i64 %t0 to i32
  %t2 = load i32, ptr %v18, align 1
  %t3 = and i32 %t2, -2147483648
  %t4 = and i32 %t1, 2147483647
  %t5 = shl i32 %t4, 0
  %t6 = or i32 %t3, %t5
  store i32 %t6, ptr %v18, align 1
  %t7 = sub nsw i32 0, 3
  %t8 = getelementptr inbounds i8, ptr %v18, i64 20
  %t9 = trunc i32 %t7 to i8
  %t10 = load i8, ptr %t8, align 1
  %t11 = and i8 %t10, -32
  %t12 = and i8 %t9, 31
  %t13 = shl i8 %t12, 0
  %t14 = or i8 %t11, %t13
  store i8 %t14, ptr %t8, align 1
  %t15 = load i32, ptr %v18, align 1
  %t16 = trunc i32 %t15 to i31
  %t17 = zext i31 %t16 to i32
  %t18 = add nsw i32 %t17, 1
  %t19 = load i32, ptr %v18, align 1
  %t20 = and i32 %t19, -2147483648
  %t21 = and i32 %t18, 2147483647
  %t22 = shl i32 %t21, 0
  %t23 = or i32 %t20, %t22
  store i32 %t23, ptr %v18, align 1
  %t24 = sext i32 %t17 to i64
  %t25 = sext i32 0 to i64
  %t26 = add i64 %t24, %t25
  store i64 %t26, ptr %v19, align 8
  %t27 = load i32, ptr %v18, align 1
  %t28 = trunc i32 %t27 to i31
  %t29 = zext i31 %t28 to i32
  %t30 = add nsw i32 %t29, -1
  %t31 = load i32, ptr %v18, align 1
  %t32 = and i32 %t31, -2147483648
  %t33 = and i32 %t30, 2147483647
  %t34 = shl i32 %t33, 0
  %t35 = or i32 %t32, %t34
  store i32 %t35, ptr %v18, align 1
  %t36 = sext i32 %t29 to i64
  %t37 = sext i32 1 to i64
  %t38 = sub i64 %t36, %t37
  store i64 %t38, ptr %v20, align 8
  %t39 = getelementptr inbounds i8, ptr %v18, i64 20
  %t40 = load i8, ptr %t39, align 1
  %t41 = trunc i8 %t40 to i5
  %t42 = sext i5 %t41 to i32
  %t43 = add nsw i32 %t42, 1
  %t44 = trunc i32 %t43 to i8
  %t45 = load i8, ptr %t39, align 1
  %t46 = and i8 %t45, -32
  %t47 = and i8 %t44, 31
  %t48 = shl i8 %t47, 0
  %t49 = or i8 %t46, %t48
  store i8 %t49, ptr %t39, align 1
  %t50 = mul i32 %t42, 2
  store i32 %t50, ptr %v21, align 4
  %t51 = getelementptr inbounds i8, ptr %v18, i64 8
  %t52 = load i40, ptr %t51, align 1
  %t53 = sext i40 %t52 to i64
  %t54 = add nsw i64 %t53, -1
  %t55 = trunc i64 %t54 to i40
  %t56 = load i40, ptr %t51, align 1
  %t57 = and i40 %t56, -1099511627776
  %t58 = and i40 %t55, 1099511627775
  %t59 = shl i40 %t58, 0
  %t60 = or i40 %t57, %t59
  store i40 %t60, ptr %t51, align 1
  %t61 = sext i32 0 to i64
  %t62 = add nsw i64 %t53, %t61
  store i64 %t62, ptr %v22, align 8
  %t63 = load i64, ptr %v19, align 8
  %t64 = sext i32 20 to i64
  %t65 = lshr i64 %t63, %t64
  %t66 = trunc i64 %t65 to i32
  %t67 = load i64, ptr %v20, align 8
  %t68 = sext i32 40 to i64
  %t69 = lshr i64 %t67, %t68
  %t70 = trunc i64 %t69 to i32
  %t71 = add nsw i32 %t66, %t70
  %t72 = load i32, ptr %v21, align 4
  %t73 = lshr i32 %t72, 28
  %t74 = add nsw i32 %t71, %t73
  %t75 = load i64, ptr %v22, align 8
  %t76 = sext i32 32 to i64
  %t77 = ashr i64 %t75, %t76
  %t78 = trunc i64 %t77 to i32
  %t79 = add nsw i32 %t74, %t78
  %t80 = load i32, ptr %v18, align 1
  %t81 = trunc i32 %t80 to i31
  %t82 = zext i31 %t81 to i32
  %t83 = add nsw i32 %t79, %t82
  %t84 = getelementptr inbounds i8, ptr %v18, i64 20
  %t85 = load i8, ptr %t84, align 1
  %t86 = trunc i8 %t85 to i5
  %t87 = sext i5 %t86 to i32
  %t88 = mul nsw i32 %t87, 1000
  %t89 = add nsw i32 %t83, %t88
  ret i32 %t89
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


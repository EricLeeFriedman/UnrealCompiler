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
  %t1 = load i64, ptr %v18, align 1
  %t2 = and i64 %t1, -2147483648
  %t3 = and i64 %t0, 2147483647
  %t4 = shl i64 %t3, 0
  %t5 = or i64 %t2, %t4
  store i64 %t5, ptr %v18, align 1
  %t6 = sub nsw i32 0, 3
  %t7 = getelementptr inbounds i8, ptr %v18, i64 20
  %t8 = load i32, ptr %t7, align 1
  %t9 = and i32 %t8, -32
  %t10 = and i32 %t6, 31
  %t11 = shl i32 %t10, 0
  %t12 = or i32 %t9, %t11
  store i32 %t12, ptr %t7, align 1
  %t13 = load i32, ptr %v18, align 1
  %t14 = trunc i32 %t13 to i31
  %t15 = zext i31 %t14 to i32
  %t16 = add nsw i32 %t15, 1
  %t17 = zext i32 %t16 to i64
  %t18 = load i64, ptr %v18, align 1
  %t19 = and i64 %t18, -2147483648
  %t20 = and i64 %t17, 2147483647
  %t21 = shl i64 %t20, 0
  %t22 = or i64 %t19, %t21
  store i64 %t22, ptr %v18, align 1
  %t23 = sext i32 %t15 to i64
  %t24 = sext i32 0 to i64
  %t25 = add i64 %t23, %t24
  store i64 %t25, ptr %v19, align 8
  %t26 = load i32, ptr %v18, align 1
  %t27 = trunc i32 %t26 to i31
  %t28 = zext i31 %t27 to i32
  %t29 = add nsw i32 %t28, -1
  %t30 = zext i32 %t29 to i64
  %t31 = load i64, ptr %v18, align 1
  %t32 = and i64 %t31, -2147483648
  %t33 = and i64 %t30, 2147483647
  %t34 = shl i64 %t33, 0
  %t35 = or i64 %t32, %t34
  store i64 %t35, ptr %v18, align 1
  %t36 = sext i32 %t28 to i64
  %t37 = sext i32 1 to i64
  %t38 = sub i64 %t36, %t37
  store i64 %t38, ptr %v20, align 8
  %t39 = getelementptr inbounds i8, ptr %v18, i64 20
  %t40 = load i8, ptr %t39, align 1
  %t41 = trunc i8 %t40 to i5
  %t42 = sext i5 %t41 to i32
  %t43 = add nsw i32 %t42, 1
  %t44 = load i32, ptr %t39, align 1
  %t45 = and i32 %t44, -32
  %t46 = and i32 %t43, 31
  %t47 = shl i32 %t46, 0
  %t48 = or i32 %t45, %t47
  store i32 %t48, ptr %t39, align 1
  %t49 = mul i32 %t42, 2
  store i32 %t49, ptr %v21, align 4
  %t50 = getelementptr inbounds i8, ptr %v18, i64 8
  %t51 = load i40, ptr %t50, align 1
  %t52 = sext i40 %t51 to i64
  %t53 = add nsw i64 %t52, -1
  %t54 = load i64, ptr %t50, align 1
  %t55 = and i64 %t54, -1099511627776
  %t56 = and i64 %t53, 1099511627775
  %t57 = shl i64 %t56, 0
  %t58 = or i64 %t55, %t57
  store i64 %t58, ptr %t50, align 1
  %t59 = sext i32 0 to i64
  %t60 = add nsw i64 %t52, %t59
  store i64 %t60, ptr %v22, align 8
  %t61 = load i64, ptr %v19, align 8
  %t62 = sext i32 20 to i64
  %t63 = lshr i64 %t61, %t62
  %t64 = trunc i64 %t63 to i32
  %t65 = load i64, ptr %v20, align 8
  %t66 = sext i32 40 to i64
  %t67 = lshr i64 %t65, %t66
  %t68 = trunc i64 %t67 to i32
  %t69 = add nsw i32 %t64, %t68
  %t70 = load i32, ptr %v21, align 4
  %t71 = lshr i32 %t70, 28
  %t72 = add nsw i32 %t69, %t71
  %t73 = load i64, ptr %v22, align 8
  %t74 = sext i32 32 to i64
  %t75 = ashr i64 %t73, %t74
  %t76 = trunc i64 %t75 to i32
  %t77 = add nsw i32 %t72, %t76
  %t78 = load i32, ptr %v18, align 1
  %t79 = trunc i32 %t78 to i31
  %t80 = zext i31 %t79 to i32
  %t81 = add nsw i32 %t77, %t80
  %t82 = getelementptr inbounds i8, ptr %v18, i64 20
  %t83 = load i8, ptr %t82, align 1
  %t84 = trunc i8 %t83 to i5
  %t85 = sext i5 %t84 to i32
  %t86 = mul nsw i32 %t85, 1000
  %t87 = add nsw i32 %t81, %t86
  ret i32 %t87
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v223 = alloca i32, align 4
  store i32 0, ptr %v223, align 4
  %t0 = load i32, ptr %v223, align 4
  %t1 = mul i32 %t0, 257
  %t2 = zext i1 false to i32
  %t3 = shl i32 %t2, 0
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 1
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 2
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 3
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 4
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 5
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 6
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 7
  %t24 = or i32 %t21, %t23
  %t25 = add i32 %t1, %t24
  store i32 %t25, ptr %v223, align 4
  %t26 = load i32, ptr %v223, align 4
  %t27 = mul i32 %t26, 257
  %t28 = zext i1 true to i32
  %t29 = shl i32 %t28, 0
  %t30 = zext i1 true to i32
  %t31 = shl i32 %t30, 1
  %t32 = or i32 %t29, %t31
  %t33 = zext i1 false to i32
  %t34 = shl i32 %t33, 2
  %t35 = or i32 %t32, %t34
  %t36 = zext i1 false to i32
  %t37 = shl i32 %t36, 3
  %t38 = or i32 %t35, %t37
  %t39 = zext i1 true to i32
  %t40 = shl i32 %t39, 4
  %t41 = or i32 %t38, %t40
  %t42 = zext i1 true to i32
  %t43 = shl i32 %t42, 5
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 false to i32
  %t46 = shl i32 %t45, 6
  %t47 = or i32 %t44, %t46
  %t48 = zext i1 true to i32
  %t49 = shl i32 %t48, 7
  %t50 = or i32 %t47, %t49
  %t51 = add i32 %t27, %t50
  store i32 %t51, ptr %v223, align 4
  %t52 = load i32, ptr %v223, align 4
  %t53 = mul i32 %t52, 257
  %t54 = zext i1 true to i32
  %t55 = shl i32 %t54, 0
  %t56 = zext i1 false to i32
  %t57 = shl i32 %t56, 1
  %t58 = or i32 %t55, %t57
  %t59 = zext i1 true to i32
  %t60 = shl i32 %t59, 2
  %t61 = or i32 %t58, %t60
  %t62 = zext i1 false to i32
  %t63 = shl i32 %t62, 3
  %t64 = or i32 %t61, %t63
  %t65 = zext i1 false to i32
  %t66 = shl i32 %t65, 4
  %t67 = or i32 %t64, %t66
  %t68 = zext i1 false to i32
  %t69 = shl i32 %t68, 5
  %t70 = or i32 %t67, %t69
  %t71 = zext i1 true to i32
  %t72 = shl i32 %t71, 6
  %t73 = or i32 %t70, %t72
  %t74 = zext i1 false to i32
  %t75 = shl i32 %t74, 7
  %t76 = or i32 %t73, %t75
  %t77 = add i32 %t53, %t76
  store i32 %t77, ptr %v223, align 4
  %t78 = load i32, ptr %v223, align 4
  %t79 = mul i32 %t78, 257
  %t80 = zext i1 false to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 false to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 true to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 3
  %t90 = or i32 %t87, %t89
  %t91 = add i32 %t79, %t90
  store i32 %t91, ptr %v223, align 4
  %t92 = load i32, ptr %v223, align 4
  %t93 = urem i32 %t92, 1000003
  ret i32 %t93
}


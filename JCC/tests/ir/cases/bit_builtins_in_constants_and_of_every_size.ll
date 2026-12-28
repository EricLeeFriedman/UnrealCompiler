target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?turn@@YAIEGI_K@Z"(i8 %a0, i16 %a1, i32 %a2, i64 %a3) {
L0:
  %v17 = alloca i8, align 1
  %v18 = alloca i16, align 2
  %v19 = alloca i32, align 4
  %v20 = alloca i64, align 8
  store i8 %a0, ptr %v17, align 1
  store i16 %a1, ptr %v18, align 2
  store i32 %a2, ptr %v19, align 4
  store i64 %a3, ptr %v20, align 8
  %t0 = load i8, ptr %v17, align 1
  %t2 = lshr i8 %t0, 4
  %t3 = and i8 %t2, 15
  %t4 = and i8 %t0, 15
  %t5 = shl i8 %t4, 4
  %t6 = or i8 %t3, %t5
  %t7 = lshr i8 %t6, 2
  %t8 = and i8 %t7, 51
  %t9 = and i8 %t6, 51
  %t10 = shl i8 %t9, 2
  %t11 = or i8 %t8, %t10
  %t12 = lshr i8 %t11, 1
  %t13 = and i8 %t12, 85
  %t14 = and i8 %t11, 85
  %t15 = shl i8 %t14, 1
  %t1 = or i8 %t13, %t15
  %t16 = load i16, ptr %v18, align 2
  %t18 = call i16 @llvm.bswap.i16(i16 %t16)
  %t19 = lshr i16 %t18, 4
  %t20 = and i16 %t19, 3855
  %t21 = and i16 %t18, 3855
  %t22 = shl i16 %t21, 4
  %t23 = or i16 %t20, %t22
  %t24 = lshr i16 %t23, 2
  %t25 = and i16 %t24, 13107
  %t26 = and i16 %t23, 13107
  %t27 = shl i16 %t26, 2
  %t28 = or i16 %t25, %t27
  %t29 = lshr i16 %t28, 1
  %t30 = and i16 %t29, 21845
  %t31 = and i16 %t28, 21845
  %t32 = shl i16 %t31, 1
  %t17 = or i16 %t30, %t32
  %t33 = zext i8 %t1 to i32
  %t34 = zext i16 %t17 to i32
  %t35 = add nsw i32 %t33, %t34
  %t36 = load i32, ptr %v19, align 4
  %t38 = call i32 @llvm.bswap.i32(i32 %t36)
  %t39 = lshr i32 %t38, 4
  %t40 = and i32 %t39, 252645135
  %t41 = and i32 %t38, 252645135
  %t42 = shl i32 %t41, 4
  %t43 = or i32 %t40, %t42
  %t44 = lshr i32 %t43, 2
  %t45 = and i32 %t44, 858993459
  %t46 = and i32 %t43, 858993459
  %t47 = shl i32 %t46, 2
  %t48 = or i32 %t45, %t47
  %t49 = lshr i32 %t48, 1
  %t50 = and i32 %t49, 1431655765
  %t51 = and i32 %t48, 1431655765
  %t52 = shl i32 %t51, 1
  %t37 = or i32 %t50, %t52
  %t53 = lshr i32 %t37, 8
  %t54 = add i32 %t35, %t53
  %t55 = load i64, ptr %v20, align 8
  %t57 = call i64 @llvm.bswap.i64(i64 %t55)
  %t58 = lshr i64 %t57, 4
  %t59 = and i64 %t58, 1085102592571150095
  %t60 = and i64 %t57, 1085102592571150095
  %t61 = shl i64 %t60, 4
  %t62 = or i64 %t59, %t61
  %t63 = lshr i64 %t62, 2
  %t64 = and i64 %t63, 3689348814741910323
  %t65 = and i64 %t62, 3689348814741910323
  %t66 = shl i64 %t65, 2
  %t67 = or i64 %t64, %t66
  %t68 = lshr i64 %t67, 1
  %t69 = and i64 %t68, 6148914691236517205
  %t70 = and i64 %t67, 6148914691236517205
  %t71 = shl i64 %t70, 1
  %t56 = or i64 %t69, %t71
  %t72 = sext i32 40 to i64
  %t73 = lshr i64 %t56, %t72
  %t74 = trunc i64 %t73 to i32
  %t75 = add i32 %t54, %t74
  ret i32 %t75
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca i32, align 4
  %t0 = add nsw i32 3, 29
  %t1 = add nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v23, align 4
  %t3 = load i32, ptr %v23, align 4
  %t4 = lshr i32 2147483648, 24
  %t5 = add nsw i32 %t3, %t4
  %t6 = sext i32 77 to i64
  %t7 = trunc i32 5 to i16
  %t8 = trunc i32 3 to i8
  %t9 = call i32 @"?turn@@YAIEGI_K@Z"(i8 %t8, i16 %t7, i32 9, i64 %t6)
  %t10 = and i32 %t9, 16777215
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

declare i16 @llvm.bswap.i16(i16)

declare i32 @llvm.bswap.i32(i32)

declare i64 @llvm.bswap.i64(i64)


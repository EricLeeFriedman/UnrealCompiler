target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?two@@YAHXZ"()
  store i32 %t0, ptr @"?seed@@3HA", align 4
  ret void
}

@"?seed@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = load i32, ptr @"?seed@@3HA", align 4
  %t1 = load i32, ptr @"?global@@3US@@A", align 1
  %t2 = and i32 %t1, -32
  %t3 = and i32 %t0, 31
  %t4 = shl i32 %t3, 0
  %t5 = or i32 %t2, %t4
  store i32 %t5, ptr @"?global@@3US@@A", align 1
  %t6 = load i8, ptr @"?global@@3US@@A", align 1
  %t7 = trunc i8 %t6 to i5
  %t8 = sext i5 %t7 to i32
  %t9 = add nsw i32 %t8, 1
  %t10 = load i32, ptr @"?global@@3US@@A", align 1
  %t11 = and i32 %t10, -2017
  %t12 = and i32 %t9, 63
  %t13 = shl i32 %t12, 5
  %t14 = or i32 %t11, %t13
  store i32 %t14, ptr @"?global@@3US@@A", align 1
  %t15 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 1
  %t16 = load i16, ptr @"?global@@3US@@A", align 1
  %t17 = lshr i16 %t16, 5
  %t18 = trunc i16 %t17 to i6
  %t19 = sext i6 %t18 to i32
  %t20 = load i32, ptr @"?seed@@3HA", align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = getelementptr inbounds i8, ptr %t15, i64 -1
  %t23 = load i32, ptr %t22, align 1
  %t24 = and i32 %t23, -129025
  %t25 = and i32 %t21, 63
  %t26 = shl i32 %t25, 11
  %t27 = or i32 %t24, %t26
  store i32 %t27, ptr %t22, align 1
  %t28 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 2
  %t29 = load i8, ptr @"?global@@3US@@A", align 1
  %t30 = trunc i8 %t29 to i5
  %t31 = sext i5 %t30 to i32
  %t32 = load i16, ptr @"?global@@3US@@A", align 1
  %t33 = lshr i16 %t32, 5
  %t34 = trunc i16 %t33 to i6
  %t35 = sext i6 %t34 to i32
  %t36 = add nsw i32 %t31, %t35
  %t37 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 1
  %t38 = load i16, ptr %t37, align 1
  %t39 = lshr i16 %t38, 3
  %t40 = trunc i16 %t39 to i6
  %t41 = sext i6 %t40 to i32
  %t42 = add nsw i32 %t36, %t41
  %t43 = getelementptr inbounds i8, ptr %t28, i64 -2
  %t44 = load i32, ptr %t43, align 1
  %t45 = and i32 %t44, -16646145
  %t46 = and i32 %t42, 127
  %t47 = shl i32 %t46, 17
  %t48 = or i32 %t45, %t47
  store i32 %t48, ptr %t43, align 1
  %t49 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 3
  %t50 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 2
  %t51 = load i8, ptr %t50, align 1
  %t52 = lshr i8 %t51, 1
  %t53 = trunc i8 %t52 to i7
  %t54 = sext i7 %t53 to i32
  %t55 = mul nsw i32 %t54, 2
  %t56 = getelementptr inbounds i8, ptr %t49, i64 -3
  %t57 = load i32, ptr %t56, align 1
  %t58 = and i32 %t57, -4278190081
  %t59 = and i32 %t55, 255
  %t60 = shl i32 %t59, 24
  %t61 = or i32 %t58, %t60
  store i32 %t61, ptr %t56, align 1
  %t62 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 4
  %t63 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 3
  %t64 = load i8, ptr %t63, align 1
  %t65 = sext i8 %t64 to i32
  %t66 = load i8, ptr @"?global@@3US@@A", align 1
  %t67 = trunc i8 %t66 to i5
  %t68 = sext i5 %t67 to i32
  %t69 = add nsw i32 %t65, %t68
  %t70 = load i32, ptr %t62, align 1
  %t71 = and i32 %t70, -512
  %t72 = and i32 %t69, 511
  %t73 = shl i32 %t72, 0
  %t74 = or i32 %t71, %t73
  store i32 %t74, ptr %t62, align 1
  ret void
}

@"?global@@3US@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?two@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [8 x i8], align 4
  %t0 = load i32, ptr @"?seed@@3HA", align 4
  %t1 = load i32, ptr %v23, align 1
  %t2 = and i32 %t1, -32
  %t3 = and i32 %t0, 31
  %t4 = shl i32 %t3, 0
  %t5 = or i32 %t2, %t4
  store i32 %t5, ptr %v23, align 1
  %t6 = load i8, ptr %v23, align 1
  %t7 = trunc i8 %t6 to i5
  %t8 = sext i5 %t7 to i32
  %t9 = add nsw i32 %t8, 1
  %t10 = load i32, ptr %v23, align 1
  %t11 = and i32 %t10, -2017
  %t12 = and i32 %t9, 63
  %t13 = shl i32 %t12, 5
  %t14 = or i32 %t11, %t13
  store i32 %t14, ptr %v23, align 1
  %t15 = getelementptr inbounds i8, ptr %v23, i64 1
  %t16 = load i16, ptr %v23, align 1
  %t17 = lshr i16 %t16, 5
  %t18 = trunc i16 %t17 to i6
  %t19 = sext i6 %t18 to i32
  %t20 = load i32, ptr @"?seed@@3HA", align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = getelementptr inbounds i8, ptr %t15, i64 -1
  %t23 = load i32, ptr %t22, align 1
  %t24 = and i32 %t23, -129025
  %t25 = and i32 %t21, 63
  %t26 = shl i32 %t25, 11
  %t27 = or i32 %t24, %t26
  store i32 %t27, ptr %t22, align 1
  %t28 = getelementptr inbounds i8, ptr %v23, i64 2
  %t29 = load i8, ptr %v23, align 1
  %t30 = trunc i8 %t29 to i5
  %t31 = sext i5 %t30 to i32
  %t32 = load i16, ptr %v23, align 1
  %t33 = lshr i16 %t32, 5
  %t34 = trunc i16 %t33 to i6
  %t35 = sext i6 %t34 to i32
  %t36 = add nsw i32 %t31, %t35
  %t37 = getelementptr inbounds i8, ptr %v23, i64 1
  %t38 = load i16, ptr %t37, align 1
  %t39 = lshr i16 %t38, 3
  %t40 = trunc i16 %t39 to i6
  %t41 = sext i6 %t40 to i32
  %t42 = add nsw i32 %t36, %t41
  %t43 = getelementptr inbounds i8, ptr %t28, i64 -2
  %t44 = load i32, ptr %t43, align 1
  %t45 = and i32 %t44, -16646145
  %t46 = and i32 %t42, 127
  %t47 = shl i32 %t46, 17
  %t48 = or i32 %t45, %t47
  store i32 %t48, ptr %t43, align 1
  %t49 = getelementptr inbounds i8, ptr %v23, i64 3
  %t50 = getelementptr inbounds i8, ptr %v23, i64 2
  %t51 = load i8, ptr %t50, align 1
  %t52 = lshr i8 %t51, 1
  %t53 = trunc i8 %t52 to i7
  %t54 = sext i7 %t53 to i32
  %t55 = mul nsw i32 %t54, 2
  %t56 = getelementptr inbounds i8, ptr %t49, i64 -3
  %t57 = load i32, ptr %t56, align 1
  %t58 = and i32 %t57, -4278190081
  %t59 = and i32 %t55, 255
  %t60 = shl i32 %t59, 24
  %t61 = or i32 %t58, %t60
  store i32 %t61, ptr %t56, align 1
  %t62 = getelementptr inbounds i8, ptr %v23, i64 4
  %t63 = getelementptr inbounds i8, ptr %v23, i64 3
  %t64 = load i8, ptr %t63, align 1
  %t65 = sext i8 %t64 to i32
  %t66 = load i8, ptr %v23, align 1
  %t67 = trunc i8 %t66 to i5
  %t68 = sext i5 %t67 to i32
  %t69 = add nsw i32 %t65, %t68
  %t70 = load i32, ptr %t62, align 1
  %t71 = and i32 %t70, -512
  %t72 = and i32 %t69, 511
  %t73 = shl i32 %t72, 0
  %t74 = or i32 %t71, %t73
  store i32 %t74, ptr %t62, align 1
  %t75 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 4
  %t76 = load i16, ptr %t75, align 1
  %t77 = trunc i16 %t76 to i9
  %t78 = sext i9 %t77 to i32
  %t79 = getelementptr inbounds i8, ptr %v23, i64 4
  %t80 = load i16, ptr %t79, align 1
  %t81 = trunc i16 %t80 to i9
  %t82 = sext i9 %t81 to i32
  %t83 = mul nsw i32 %t82, 100
  %t84 = add nsw i32 %t78, %t83
  %t85 = load i16, ptr %v23, align 1
  %t86 = lshr i16 %t85, 5
  %t87 = trunc i16 %t86 to i6
  %t88 = sext i6 %t87 to i32
  %t89 = add nsw i32 %t84, %t88
  ret i32 %t89
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


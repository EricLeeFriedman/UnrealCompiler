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
  %t1 = trunc i32 %t0 to i8
  %t2 = load i8, ptr @"?global@@3US@@A", align 1
  %t3 = and i8 %t2, -32
  %t4 = and i8 %t1, 31
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr @"?global@@3US@@A", align 1
  %t7 = load i8, ptr @"?global@@3US@@A", align 1
  %t8 = trunc i8 %t7 to i5
  %t9 = sext i5 %t8 to i32
  %t10 = add nsw i32 %t9, 1
  %t11 = trunc i32 %t10 to i16
  %t12 = load i16, ptr @"?global@@3US@@A", align 1
  %t13 = and i16 %t12, -2017
  %t14 = and i16 %t11, 63
  %t15 = shl i16 %t14, 5
  %t16 = or i16 %t13, %t15
  store i16 %t16, ptr @"?global@@3US@@A", align 1
  %t17 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 1
  %t18 = load i16, ptr @"?global@@3US@@A", align 1
  %t19 = lshr i16 %t18, 5
  %t20 = trunc i16 %t19 to i6
  %t21 = sext i6 %t20 to i32
  %t22 = load i32, ptr @"?seed@@3HA", align 4
  %t23 = add nsw i32 %t21, %t22
  %t24 = trunc i32 %t23 to i16
  %t25 = load i16, ptr %t17, align 1
  %t26 = and i16 %t25, -505
  %t27 = and i16 %t24, 63
  %t28 = shl i16 %t27, 3
  %t29 = or i16 %t26, %t28
  store i16 %t29, ptr %t17, align 1
  %t30 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 2
  %t31 = load i8, ptr @"?global@@3US@@A", align 1
  %t32 = trunc i8 %t31 to i5
  %t33 = sext i5 %t32 to i32
  %t34 = load i16, ptr @"?global@@3US@@A", align 1
  %t35 = lshr i16 %t34, 5
  %t36 = trunc i16 %t35 to i6
  %t37 = sext i6 %t36 to i32
  %t38 = add nsw i32 %t33, %t37
  %t39 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 1
  %t40 = load i16, ptr %t39, align 1
  %t41 = lshr i16 %t40, 3
  %t42 = trunc i16 %t41 to i6
  %t43 = sext i6 %t42 to i32
  %t44 = add nsw i32 %t38, %t43
  %t45 = trunc i32 %t44 to i8
  %t46 = load i8, ptr %t30, align 1
  %t47 = and i8 %t46, -255
  %t48 = and i8 %t45, 127
  %t49 = shl i8 %t48, 1
  %t50 = or i8 %t47, %t49
  store i8 %t50, ptr %t30, align 1
  %t51 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 3
  %t52 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 2
  %t53 = load i8, ptr %t52, align 1
  %t54 = lshr i8 %t53, 1
  %t55 = trunc i8 %t54 to i7
  %t56 = sext i7 %t55 to i32
  %t57 = mul nsw i32 %t56, 2
  %t58 = trunc i32 %t57 to i8
  %t59 = load i8, ptr %t51, align 1
  %t60 = and i8 %t59, -256
  %t61 = and i8 %t58, 255
  %t62 = shl i8 %t61, 0
  %t63 = or i8 %t60, %t62
  store i8 %t63, ptr %t51, align 1
  %t64 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 4
  %t65 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 3
  %t66 = load i8, ptr %t65, align 1
  %t67 = sext i8 %t66 to i32
  %t68 = load i8, ptr @"?global@@3US@@A", align 1
  %t69 = trunc i8 %t68 to i5
  %t70 = sext i5 %t69 to i32
  %t71 = add nsw i32 %t67, %t70
  %t72 = trunc i32 %t71 to i16
  %t73 = load i16, ptr %t64, align 1
  %t74 = and i16 %t73, -512
  %t75 = and i16 %t72, 511
  %t76 = shl i16 %t75, 0
  %t77 = or i16 %t74, %t76
  store i16 %t77, ptr %t64, align 1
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
  %t1 = trunc i32 %t0 to i8
  %t2 = load i8, ptr %v23, align 1
  %t3 = and i8 %t2, -32
  %t4 = and i8 %t1, 31
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %v23, align 1
  %t7 = load i8, ptr %v23, align 1
  %t8 = trunc i8 %t7 to i5
  %t9 = sext i5 %t8 to i32
  %t10 = add nsw i32 %t9, 1
  %t11 = trunc i32 %t10 to i16
  %t12 = load i16, ptr %v23, align 1
  %t13 = and i16 %t12, -2017
  %t14 = and i16 %t11, 63
  %t15 = shl i16 %t14, 5
  %t16 = or i16 %t13, %t15
  store i16 %t16, ptr %v23, align 1
  %t17 = getelementptr inbounds i8, ptr %v23, i64 1
  %t18 = load i16, ptr %v23, align 1
  %t19 = lshr i16 %t18, 5
  %t20 = trunc i16 %t19 to i6
  %t21 = sext i6 %t20 to i32
  %t22 = load i32, ptr @"?seed@@3HA", align 4
  %t23 = add nsw i32 %t21, %t22
  %t24 = trunc i32 %t23 to i16
  %t25 = load i16, ptr %t17, align 1
  %t26 = and i16 %t25, -505
  %t27 = and i16 %t24, 63
  %t28 = shl i16 %t27, 3
  %t29 = or i16 %t26, %t28
  store i16 %t29, ptr %t17, align 1
  %t30 = getelementptr inbounds i8, ptr %v23, i64 2
  %t31 = load i8, ptr %v23, align 1
  %t32 = trunc i8 %t31 to i5
  %t33 = sext i5 %t32 to i32
  %t34 = load i16, ptr %v23, align 1
  %t35 = lshr i16 %t34, 5
  %t36 = trunc i16 %t35 to i6
  %t37 = sext i6 %t36 to i32
  %t38 = add nsw i32 %t33, %t37
  %t39 = getelementptr inbounds i8, ptr %v23, i64 1
  %t40 = load i16, ptr %t39, align 1
  %t41 = lshr i16 %t40, 3
  %t42 = trunc i16 %t41 to i6
  %t43 = sext i6 %t42 to i32
  %t44 = add nsw i32 %t38, %t43
  %t45 = trunc i32 %t44 to i8
  %t46 = load i8, ptr %t30, align 1
  %t47 = and i8 %t46, -255
  %t48 = and i8 %t45, 127
  %t49 = shl i8 %t48, 1
  %t50 = or i8 %t47, %t49
  store i8 %t50, ptr %t30, align 1
  %t51 = getelementptr inbounds i8, ptr %v23, i64 3
  %t52 = getelementptr inbounds i8, ptr %v23, i64 2
  %t53 = load i8, ptr %t52, align 1
  %t54 = lshr i8 %t53, 1
  %t55 = trunc i8 %t54 to i7
  %t56 = sext i7 %t55 to i32
  %t57 = mul nsw i32 %t56, 2
  %t58 = trunc i32 %t57 to i8
  %t59 = load i8, ptr %t51, align 1
  %t60 = and i8 %t59, -256
  %t61 = and i8 %t58, 255
  %t62 = shl i8 %t61, 0
  %t63 = or i8 %t60, %t62
  store i8 %t63, ptr %t51, align 1
  %t64 = getelementptr inbounds i8, ptr %v23, i64 4
  %t65 = getelementptr inbounds i8, ptr %v23, i64 3
  %t66 = load i8, ptr %t65, align 1
  %t67 = sext i8 %t66 to i32
  %t68 = load i8, ptr %v23, align 1
  %t69 = trunc i8 %t68 to i5
  %t70 = sext i5 %t69 to i32
  %t71 = add nsw i32 %t67, %t70
  %t72 = trunc i32 %t71 to i16
  %t73 = load i16, ptr %t64, align 1
  %t74 = and i16 %t73, -512
  %t75 = and i16 %t72, 511
  %t76 = shl i16 %t75, 0
  %t77 = or i16 %t74, %t76
  store i16 %t77, ptr %t64, align 1
  %t78 = getelementptr inbounds i8, ptr @"?global@@3US@@A", i64 4
  %t79 = load i16, ptr %t78, align 1
  %t80 = trunc i16 %t79 to i9
  %t81 = sext i9 %t80 to i32
  %t82 = getelementptr inbounds i8, ptr %v23, i64 4
  %t83 = load i16, ptr %t82, align 1
  %t84 = trunc i16 %t83 to i9
  %t85 = sext i9 %t84 to i32
  %t86 = mul nsw i32 %t85, 100
  %t87 = add nsw i32 %t81, %t86
  %t88 = load i16, ptr %v23, align 1
  %t89 = lshr i16 %t88, 5
  %t90 = trunc i16 %t89 to i6
  %t91 = sext i6 %t90 to i32
  %t92 = add nsw i32 %t87, %t91
  ret i32 %t92
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


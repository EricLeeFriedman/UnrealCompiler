target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?b@R@@2QBEB" = dso_local constant [6 x i8] [i8 1, i8 2, i8 0, i8 0, i8 0, i8 0], align 1

@"?c@R@@2PAHA" = dso_local global [3 x i32] [i32 1, i32 0, i32 0], align 4

@"?own@R@@2PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?s@R@@2QBDB" = dso_local constant [8 x i8] c"abc\00\00\00\00\00", align 1

@"?rows@R@@2PAY01HA" = dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 16

@"?again@R@@2PAHA" = dso_local global [2 x i32] [i32 7, i32 8], align 4

@"?g@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 0, i32 0], align 16

@"?n@@3PADA" = dso_local global [8 x i8] c"abc\00\00\00\00\00", align 1

@"?k@N@@3PAHA" = dso_local global [3 x i32] [i32 5, i32 0, i32 0], align 4

@"?five@@3PAHA" = dso_local global [5 x i32] [i32 1, i32 0, i32 0, i32 0, i32 0], align 16

@"?later@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %t0 = sext i32 10 to i64
  %t1 = mul i64 %t0, 12
  %t2 = add i64 6, %t1
  %t3 = sext i32 100 to i64
  %t4 = mul i64 %t3, 16
  %t5 = add i64 %t2, %t4
  %t6 = sext i32 1000 to i64
  %t7 = mul i64 %t6, 8
  %t8 = add i64 %t5, %t7
  %t9 = sext i32 10000 to i64
  %t10 = mul i64 %t9, 24
  %t11 = add i64 %t8, %t10
  %t12 = add i64 %t11, 8
  %t13 = trunc i64 %t12 to i32
  store i32 %t13, ptr %v61, align 4
  %t14 = load i32, ptr %v61, align 4
  %t15 = mul nsw i32 %t14, 3
  %t16 = sext i32 %t15 to i64
  %t17 = add i64 %t16, 16
  %t18 = sext i32 10 to i64
  %t19 = mul i64 %t18, 8
  %t20 = add i64 %t17, %t19
  %t21 = sext i32 100 to i64
  %t22 = mul i64 %t21, 12
  %t23 = add i64 %t20, %t22
  %t24 = sext i32 1000 to i64
  %t25 = mul i64 %t24, 20
  %t26 = add i64 %t23, %t25
  %t27 = sext i32 10000 to i64
  %t28 = mul i64 %t27, 12
  %t29 = add i64 %t26, %t28
  %t30 = trunc i64 %t29 to i32
  store i32 %t30, ptr %v61, align 4
  %t31 = load i32, ptr %v61, align 4
  %t32 = mul nsw i32 %t31, 3
  %t33 = sext i32 %t32 to i64
  %t34 = add i64 %t33, 20
  %t35 = sext i32 10 to i64
  %t36 = mul i64 %t35, 6
  %t37 = add i64 %t34, %t36
  %t38 = sext i32 100 to i64
  %t39 = mul i64 %t38, 16
  %t40 = add i64 %t37, %t39
  %t41 = sext i32 1000 to i64
  %t42 = mul i64 %t41, 8
  %t43 = add i64 %t40, %t42
  %t44 = trunc i64 %t43 to i32
  store i32 %t44, ptr %v61, align 4
  %t45 = call i32 @"?sum@@YAHPEBHH@Z"(ptr @"?c@R@@2PAHA", i32 3)
  %t46 = call i32 @"?sum@@YAHPEBHH@Z"(ptr @"?own@R@@2PAHA", i32 4)
  %t47 = add nsw i32 %t45, %t46
  %t48 = sext i32 0 to i64
  %t49 = mul i64 %t48, 8
  %t50 = getelementptr inbounds i8, ptr @"?rows@R@@2PAY01HA", i64 %t49
  %t51 = sext i32 0 to i64
  %t52 = mul i64 %t51, 4
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = call i32 @"?sum@@YAHPEBHH@Z"(ptr %t53, i32 6)
  %t55 = add nsw i32 %t47, %t54
  %t56 = call i32 @"?sum@@YAHPEBHH@Z"(ptr @"?g@@3PAHA", i32 4)
  %t57 = add nsw i32 %t55, %t56
  %t58 = call i32 @"?sum@@YAHPEBHH@Z"(ptr @"?k@N@@3PAHA", i32 3)
  %t59 = add nsw i32 %t57, %t58
  %t60 = call i32 @"?sum@@YAHPEBHH@Z"(ptr @"?five@@3PAHA", i32 5)
  %t61 = add nsw i32 %t59, %t60
  %t62 = call i32 @"?sum@@YAHPEBHH@Z"(ptr @"?later@@3PAHA", i32 3)
  %t63 = add nsw i32 %t61, %t62
  %t64 = call i32 @"?sum@@YAHPEBHH@Z"(ptr @"?q@?$Q@H@@2PAHA", i32 5)
  %t65 = add nsw i32 %t63, %t64
  %t66 = call i32 @"?sum@@YAHPEBHH@Z"(ptr @"?v@?$S@$03@@2PAHA", i32 4)
  %t67 = add nsw i32 %t65, %t66
  %t68 = call i32 @"?sum@@YAHPEBHH@Z"(ptr @"?v@?$S@$01@@2PAHA", i32 2)
  %t69 = add nsw i32 %t67, %t68
  %t70 = call i32 @"?sum@@YAHPEBHH@Z"(ptr @"?again@R@@2PAHA", i32 2)
  %t71 = add nsw i32 %t69, %t70
  %t72 = load i32, ptr %v61, align 4
  %t73 = add nsw i32 %t72, %t71
  store i32 %t73, ptr %v61, align 4
  store i32 0, ptr %v62, align 4
  br label %L1
L1:
  %t74 = load i32, ptr %v62, align 4
  %t75 = icmp slt i32 %t74, 8
  br i1 %t75, label %L2, label %L4
L2:
  %t76 = load i32, ptr %v62, align 4
  %t77 = sext i32 %t76 to i64
  %t78 = getelementptr inbounds i8, ptr @"?s@R@@2QBDB", i64 %t77
  %t79 = load i8, ptr %t78, align 1
  %t80 = load i32, ptr %v62, align 4
  %t81 = sext i32 %t80 to i64
  %t82 = getelementptr inbounds i8, ptr @"?n@@3PADA", i64 %t81
  %t83 = load i8, ptr %t82, align 1
  %t84 = sext i8 %t79 to i32
  %t85 = sext i8 %t83 to i32
  %t86 = add nsw i32 %t84, %t85
  %t87 = load i32, ptr %v62, align 4
  %t88 = icmp slt i32 %t87, 6
  br i1 %t88, label %L5, label %L6
L5:
  %t89 = load i32, ptr %v62, align 4
  %t90 = sext i32 %t89 to i64
  %t91 = getelementptr inbounds i8, ptr @"?b@R@@2QBEB", i64 %t90
  %t92 = load i8, ptr %t91, align 1
  %t93 = zext i8 %t92 to i32
  br label %L7
L6:
  br label %L7
L7:
  %t94 = phi i32 [ %t93, %L5 ], [ 0, %L6 ]
  %t95 = add nsw i32 %t86, %t94
  %t96 = load i32, ptr %v62, align 4
  %t97 = icmp slt i32 %t96, 3
  br i1 %t97, label %L8, label %L9
L8:
  %t98 = load i32, ptr %v62, align 4
  %t99 = sext i32 %t98 to i64
  %t100 = mul i64 %t99, 2
  %t101 = getelementptr inbounds i8, ptr @"?own@?$Q@F@@2PAFA", i64 %t100
  %t102 = load i16, ptr %t101, align 2
  %t103 = sext i16 %t102 to i32
  br label %L10
L9:
  br label %L10
L10:
  %t104 = phi i32 [ %t103, %L8 ], [ 0, %L9 ]
  %t105 = add nsw i32 %t95, %t104
  %t106 = load i32, ptr %v61, align 4
  %t107 = add nsw i32 %t106, %t105
  store i32 %t107, ptr %v61, align 4
  br label %L3
L3:
  %t108 = load i32, ptr %v62, align 4
  %t109 = add nsw i32 %t108, 1
  store i32 %t109, ptr %v62, align 4
  br label %L1
L4:
  %t110 = load i32, ptr %v61, align 4
  ret i32 %t110
}

define internal i32 @"?sum@@YAHPEBHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  store ptr %a0, ptr %v55, align 8
  store i32 %a1, ptr %v56, align 4
  store i32 0, ptr %v58, align 4
  store i32 0, ptr %v59, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v59, align 4
  %t1 = load i32, ptr %v56, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v55, align 8
  %t4 = load i32, ptr %v59, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v59, align 4
  %t10 = add nsw i32 %t9, 1
  %t11 = mul nsw i32 %t8, %t10
  %t12 = load i32, ptr %v58, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v58, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v59, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v59, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v58, align 4
  ret i32 %t16
}

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

$"?q@?$Q@H@@2PAHA" = comdat any

@"?q@?$Q@H@@2PAHA" = linkonce_odr dso_local global [20 x i8] c"\01\00\00\00\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 16

$"?v@?$S@$03@@2PAHA" = comdat any

@"?v@?$S@$03@@2PAHA" = linkonce_odr dso_local global [16 x i8] c"\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 16

$"?v@?$S@$01@@2PAHA" = comdat any

@"?v@?$S@$01@@2PAHA" = linkonce_odr dso_local global [8 x i8] c"\03\00\00\00\00\00\00\00", comdat, align 4

$"?own@?$Q@F@@2PAFA" = comdat any

@"?own@?$Q@F@@2PAFA" = linkonce_odr dso_local global [6 x i8] c"\01\00\02\00\03\00", comdat, align 2


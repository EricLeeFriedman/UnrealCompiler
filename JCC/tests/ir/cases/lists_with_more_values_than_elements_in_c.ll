target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"global" = internal global [2 x i32] [i32 1, i32 2], align 4

@"first" = internal global [16 x i8] c"\04\00\00\00\00\00\00\00\05\00\06\00\00\00\00\00", align 8

@"u" = internal global [4 x i8] c"\01\00\00\00", align 4

@.compoundliteral.0 = internal global [4 x i8] c"\04\00\00\00", align 4

@"q" = internal global <{ ptr }> <{ ptr @.compoundliteral.0 }>, align 8

@.compoundliteral.1 = internal global [24 x i8] c"\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00\05\00\06\00\00\00\00\00", align 8

@"outer" = internal global <{ ptr }> <{ ptr @.compoundliteral.1 }>, align 8

@.compoundliteral.2 = internal global [32 x i8] c"\06\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"pairs" = internal global <{ ptr }> <{ ptr @.compoundliteral.2 }>, align 8

@"text" = internal global [4 x i8] c"abc\00", align 1

define dso_local i32 @"run"() {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca [2 x [2 x i32]], align 4
  %v43 = alloca [2 x i32], align 4
  %v44 = alloca [24 x i8], align 8
  %v45 = alloca [4 x i8], align 4
  %v47 = alloca [3 x i8], align 1
  %v48 = alloca i32, align 4
  store i32 3, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  store i32 %t0, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 8, i1 false)
  %t1 = load i32, ptr %v40, align 4
  store i32 %t1, ptr %v42, align 4
  %t2 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v42, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 4, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 8, i1 false)
  %t4 = load i32, ptr %v40, align 4
  store i32 %t4, ptr %v43, align 4
  %t5 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 6, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 24, i1 false)
  store i32 zeroinitializer, ptr %v44, align 4
  %t6 = getelementptr inbounds i8, ptr %v44, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t6, i8 0, i64 16, i1 false)
  %t7 = load i32, ptr %v40, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = trunc i64 %t8 to i40
  %t10 = load i40, ptr %t6, align 1
  %t11 = and i40 %t10, -137438953472
  %t12 = and i40 %t9, 137438953471
  %t13 = shl i40 %t12, 0
  %t14 = or i40 %t11, %t13
  store i40 %t14, ptr %t6, align 1
  %t15 = getelementptr inbounds i8, ptr %t6, i64 8
  call void @llvm.memset.p0.i64(ptr align 2 %t15, i8 0, i64 4, i1 false)
  %t16 = icmp ne i32 0, 0
  br i1 %t16, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t17 = phi i32 [ 9, %L1 ], [ 5, %L2 ]
  %t18 = trunc i32 %t17 to i16
  store i16 %t18, ptr %t15, align 2
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  %t19 = load i32, ptr %v40, align 4
  store i32 %t19, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v47, ptr align 1 @.str.2, i64 3, i1 false)
  %t20 = load i32, ptr %v41, align 4
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr %v42, i64 %t22
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 2
  %t29 = add nsw i32 %t20, %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 8
  %t32 = getelementptr inbounds i8, ptr %v42, i64 %t31
  %t33 = sext i32 0 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = add nsw i32 %t29, %t37
  %t39 = sext i32 1 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %v43, i64 %t40
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 5
  %t44 = add nsw i32 %t38, %t43
  %t45 = getelementptr inbounds i8, ptr %v44, i64 8
  %t46 = load i40, ptr %t45, align 1
  %t47 = trunc i40 %t46 to i37
  %t48 = zext i37 %t47 to i64
  %t49 = trunc i64 %t48 to i32
  %t50 = mul nsw i32 %t49, 7
  %t51 = add nsw i32 %t44, %t50
  %t52 = getelementptr inbounds i8, ptr %v44, i64 8
  %t53 = getelementptr inbounds i8, ptr %t52, i64 8
  %t54 = load i16, ptr %t53, align 2
  %t55 = zext i16 %t54 to i32
  %t56 = mul nsw i32 %t55, 11
  %t57 = add nsw i32 %t51, %t56
  %t58 = load i32, ptr %v45, align 4
  %t59 = mul nsw i32 %t58, 13
  %t60 = add nsw i32 %t57, %t59
  store i32 %t60, ptr %v48, align 4
  %t61 = sext i32 1 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr @"global", i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = mul nsw i32 %t64, 17
  %t66 = load i40, ptr @"first", align 1
  %t67 = trunc i40 %t66 to i37
  %t68 = zext i37 %t67 to i64
  %t69 = trunc i64 %t68 to i32
  %t70 = mul nsw i32 %t69, 19
  %t71 = add nsw i32 %t65, %t70
  %t72 = getelementptr inbounds i8, ptr @"first", i64 10
  %t73 = load i8, ptr %t72, align 1
  %t74 = zext i8 %t73 to i32
  %t75 = mul nsw i32 %t74, 23
  %t76 = add nsw i32 %t71, %t75
  %t77 = load i32, ptr @"u", align 4
  %t78 = mul nsw i32 %t77, 29
  %t79 = add nsw i32 %t76, %t78
  %t80 = load ptr, ptr @"q", align 8
  %t81 = load i32, ptr %t80, align 4
  %t82 = mul nsw i32 %t81, 31
  %t83 = add nsw i32 %t79, %t82
  %t84 = load ptr, ptr @"outer", align 8
  %t85 = getelementptr inbounds i8, ptr %t84, i64 8
  %t86 = getelementptr inbounds i8, ptr %t85, i64 10
  %t87 = load i8, ptr %t86, align 1
  %t88 = zext i8 %t87 to i32
  %t89 = mul nsw i32 %t88, 37
  %t90 = add nsw i32 %t83, %t89
  %t91 = load i32, ptr %v48, align 4
  %t92 = add nsw i32 %t91, %t90
  store i32 %t92, ptr %v48, align 4
  %t93 = load i32, ptr %v48, align 4
  %t94 = trunc i64 4 to i32
  %t95 = add nsw i32 %t93, %t94
  %t96 = sext i32 2 to i64
  %t97 = getelementptr inbounds i8, ptr @"text", i64 %t96
  %t98 = load i8, ptr %t97, align 1
  %t99 = sext i8 %t98 to i32
  %t100 = add nsw i32 %t95, %t99
  %t101 = trunc i64 6 to i32
  %t102 = add nsw i32 %t100, %t101
  %t103 = sext i32 1 to i64
  %t104 = mul i64 %t103, 2
  %t105 = getelementptr inbounds i8, ptr @"static.46.0", i64 %t104
  %t106 = load i16, ptr %t105, align 2
  %t107 = zext i16 %t106 to i32
  %t108 = add nsw i32 %t102, %t107
  %t109 = trunc i64 3 to i32
  %t110 = add nsw i32 %t108, %t109
  %t111 = sext i32 1 to i64
  %t112 = getelementptr inbounds i8, ptr %v47, i64 %t111
  %t113 = load i8, ptr %t112, align 1
  %t114 = zext i8 %t113 to i32
  %t115 = add nsw i32 %t110, %t114
  %t116 = load ptr, ptr @"pairs", align 8
  %t117 = sext i32 0 to i64
  %t118 = mul i64 %t117, 16
  %t119 = getelementptr inbounds i8, ptr %t116, i64 %t118
  %t120 = load i32, ptr %t119, align 4
  %t121 = mul nsw i32 %t120, 41
  %t122 = add nsw i32 %t115, %t121
  %t123 = load ptr, ptr @"pairs", align 8
  %t124 = sext i32 1 to i64
  %t125 = mul i64 %t124, 16
  %t126 = getelementptr inbounds i8, ptr %t123, i64 %t125
  %t127 = getelementptr inbounds i8, ptr %t126, i64 8
  %t128 = load double, ptr %t127, align 8
  %t129 = fptosi double %t128 to i32
  %t130 = add nsw i32 %t122, %t129
  ret i32 %t130
}

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [3 x i16] [i16 120, i16 121, i16 0], align 2

@.str.2 = private unnamed_addr constant [3 x i8] c"de\00", align 1

@"static.46.0" = internal global [6 x i8] c"x\00y\00\00\00", align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


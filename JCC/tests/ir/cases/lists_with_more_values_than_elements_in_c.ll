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
  %t9 = load i64, ptr %t6, align 1
  %t10 = and i64 %t9, -137438953472
  %t11 = and i64 %t8, 137438953471
  %t12 = shl i64 %t11, 0
  %t13 = or i64 %t10, %t12
  store i64 %t13, ptr %t6, align 1
  %t14 = getelementptr inbounds i8, ptr %t6, i64 8
  call void @llvm.memset.p0.i64(ptr align 2 %t14, i8 0, i64 4, i1 false)
  %t15 = icmp ne i32 0, 0
  br i1 %t15, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t16 = phi i32 [ 9, %L1 ], [ 5, %L2 ]
  %t17 = trunc i32 %t16 to i16
  store i16 %t17, ptr %t14, align 2
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  %t18 = load i32, ptr %v40, align 4
  store i32 %t18, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v47, ptr align 1 @.str.2, i64 3, i1 false)
  %t19 = load i32, ptr %v41, align 4
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %v42, i64 %t21
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 2
  %t28 = add nsw i32 %t19, %t27
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 8
  %t31 = getelementptr inbounds i8, ptr %v42, i64 %t30
  %t32 = sext i32 0 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 3
  %t37 = add nsw i32 %t28, %t36
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %v43, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 5
  %t43 = add nsw i32 %t37, %t42
  %t44 = getelementptr inbounds i8, ptr %v44, i64 8
  %t45 = load i40, ptr %t44, align 1
  %t46 = trunc i40 %t45 to i37
  %t47 = zext i37 %t46 to i64
  %t48 = trunc i64 %t47 to i32
  %t49 = mul nsw i32 %t48, 7
  %t50 = add nsw i32 %t43, %t49
  %t51 = getelementptr inbounds i8, ptr %v44, i64 8
  %t52 = getelementptr inbounds i8, ptr %t51, i64 8
  %t53 = load i16, ptr %t52, align 2
  %t54 = zext i16 %t53 to i32
  %t55 = mul nsw i32 %t54, 11
  %t56 = add nsw i32 %t50, %t55
  %t57 = load i32, ptr %v45, align 4
  %t58 = mul nsw i32 %t57, 13
  %t59 = add nsw i32 %t56, %t58
  store i32 %t59, ptr %v48, align 4
  %t60 = sext i32 1 to i64
  %t61 = mul i64 %t60, 4
  %t62 = getelementptr inbounds i8, ptr @"global", i64 %t61
  %t63 = load i32, ptr %t62, align 4
  %t64 = mul nsw i32 %t63, 17
  %t65 = load i40, ptr @"first", align 1
  %t66 = trunc i40 %t65 to i37
  %t67 = zext i37 %t66 to i64
  %t68 = trunc i64 %t67 to i32
  %t69 = mul nsw i32 %t68, 19
  %t70 = add nsw i32 %t64, %t69
  %t71 = getelementptr inbounds i8, ptr @"first", i64 10
  %t72 = load i8, ptr %t71, align 1
  %t73 = zext i8 %t72 to i32
  %t74 = mul nsw i32 %t73, 23
  %t75 = add nsw i32 %t70, %t74
  %t76 = load i32, ptr @"u", align 4
  %t77 = mul nsw i32 %t76, 29
  %t78 = add nsw i32 %t75, %t77
  %t79 = load ptr, ptr @"q", align 8
  %t80 = load i32, ptr %t79, align 4
  %t81 = mul nsw i32 %t80, 31
  %t82 = add nsw i32 %t78, %t81
  %t83 = load ptr, ptr @"outer", align 8
  %t84 = getelementptr inbounds i8, ptr %t83, i64 8
  %t85 = getelementptr inbounds i8, ptr %t84, i64 10
  %t86 = load i8, ptr %t85, align 1
  %t87 = zext i8 %t86 to i32
  %t88 = mul nsw i32 %t87, 37
  %t89 = add nsw i32 %t82, %t88
  %t90 = load i32, ptr %v48, align 4
  %t91 = add nsw i32 %t90, %t89
  store i32 %t91, ptr %v48, align 4
  %t92 = load i32, ptr %v48, align 4
  %t93 = trunc i64 4 to i32
  %t94 = add nsw i32 %t92, %t93
  %t95 = sext i32 2 to i64
  %t96 = getelementptr inbounds i8, ptr @"text", i64 %t95
  %t97 = load i8, ptr %t96, align 1
  %t98 = sext i8 %t97 to i32
  %t99 = add nsw i32 %t94, %t98
  %t100 = trunc i64 6 to i32
  %t101 = add nsw i32 %t99, %t100
  %t102 = sext i32 1 to i64
  %t103 = mul i64 %t102, 2
  %t104 = getelementptr inbounds i8, ptr @"static.46.0", i64 %t103
  %t105 = load i16, ptr %t104, align 2
  %t106 = zext i16 %t105 to i32
  %t107 = add nsw i32 %t101, %t106
  %t108 = trunc i64 3 to i32
  %t109 = add nsw i32 %t107, %t108
  %t110 = sext i32 1 to i64
  %t111 = getelementptr inbounds i8, ptr %v47, i64 %t110
  %t112 = load i8, ptr %t111, align 1
  %t113 = zext i8 %t112 to i32
  %t114 = add nsw i32 %t109, %t113
  %t115 = load ptr, ptr @"pairs", align 8
  %t116 = sext i32 0 to i64
  %t117 = mul i64 %t116, 16
  %t118 = getelementptr inbounds i8, ptr %t115, i64 %t117
  %t119 = load i32, ptr %t118, align 4
  %t120 = mul nsw i32 %t119, 41
  %t121 = add nsw i32 %t114, %t120
  %t122 = load ptr, ptr @"pairs", align 8
  %t123 = sext i32 1 to i64
  %t124 = mul i64 %t123, 16
  %t125 = getelementptr inbounds i8, ptr %t122, i64 %t124
  %t126 = getelementptr inbounds i8, ptr %t125, i64 8
  %t127 = load double, ptr %t126, align 8
  %t128 = fptosi double %t127 to i32
  %t129 = add nsw i32 %t121, %t128
  ret i32 %t129
}

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [3 x i16] [i16 120, i16 121, i16 0], align 2

@.str.2 = private unnamed_addr constant [3 x i8] c"de\00", align 1

@"static.46.0" = internal global [6 x i8] c"x\00y\00\00\00", align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


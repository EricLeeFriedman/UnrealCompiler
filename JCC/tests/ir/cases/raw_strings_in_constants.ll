target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?A@@3U?$Ref@D@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?B@@3U?$Ref@D@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?E@@3U?$Ref@D@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.2, [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

@"?F@@3U?$Ref@D@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.3, [8 x i8] c"\09\00\00\00\00\00\00\00" }>, align 8

@"?C@@3U?$Ref@D@@A" = internal global <{ ptr, [8 x i8] }> <{ ptr @.str.4, [8 x i8] c"\06\00\00\00\00\00\00\00" }>, align 8

@"?G@@3QBDB" = internal constant [6 x i8] c"fi\22ve\00", align 1

@"?W@@3QBU?$Ref@D@@B" = internal constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.6, [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @.str.7, [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @.str.8, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 16

@"?L@@3U?$Ref@_W@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.9, [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8

@"?U@@3U?$Ref@_S@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.10, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v33 = alloca i32, align 4
  %v34 = alloca [10 x ptr], align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr @"?A@@3U?$Ref@D@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = getelementptr inbounds i8, ptr @"?B@@3U?$Ref@D@@B", i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = getelementptr inbounds i8, ptr @"?C@@3U?$Ref@D@@A", i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 16
  %t13 = getelementptr inbounds i8, ptr @"?W@@3QBU?$Ref@D@@B", i64 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t10, %t15
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 16
  %t19 = getelementptr inbounds i8, ptr @"?W@@3QBU?$Ref@D@@B", i64 %t18
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t16, %t21
  %t23 = getelementptr inbounds i8, ptr @"?E@@3U?$Ref@D@@B", i64 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 7
  %t26 = add nsw i32 %t22, %t25
  %t27 = getelementptr inbounds i8, ptr @"?F@@3U?$Ref@D@@B", i64 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 3
  %t30 = add nsw i32 %t26, %t29
  %t31 = getelementptr inbounds i8, ptr @"?L@@3U?$Ref@_W@@B", i64 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 5
  %t34 = add nsw i32 %t30, %t33
  %t35 = getelementptr inbounds i8, ptr @"?U@@3U?$Ref@_S@@B", i64 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 11
  %t38 = add nsw i32 %t34, %t37
  store i32 %t38, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 80, i1 false)
  %t39 = load ptr, ptr @"?A@@3U?$Ref@D@@B", align 8
  store ptr %t39, ptr %v34, align 8
  %t40 = getelementptr inbounds i8, ptr %v34, i64 8
  %t41 = load ptr, ptr @"?B@@3U?$Ref@D@@B", align 8
  store ptr %t41, ptr %t40, align 8
  %t42 = getelementptr inbounds i8, ptr %v34, i64 16
  %t43 = load ptr, ptr @"?C@@3U?$Ref@D@@A", align 8
  store ptr %t43, ptr %t42, align 8
  %t44 = getelementptr inbounds i8, ptr %v34, i64 24
  store ptr @.str.11, ptr %t44, align 8
  %t45 = getelementptr inbounds i8, ptr %v34, i64 32
  store ptr @"?G@@3QBDB", ptr %t45, align 8
  %t46 = getelementptr inbounds i8, ptr %v34, i64 40
  %t47 = sext i32 0 to i64
  %t48 = mul i64 %t47, 16
  %t49 = getelementptr inbounds i8, ptr @"?W@@3QBU?$Ref@D@@B", i64 %t48
  %t50 = load ptr, ptr %t49, align 8
  store ptr %t50, ptr %t46, align 8
  %t51 = getelementptr inbounds i8, ptr %v34, i64 48
  %t52 = sext i32 1 to i64
  %t53 = mul i64 %t52, 16
  %t54 = getelementptr inbounds i8, ptr @"?W@@3QBU?$Ref@D@@B", i64 %t53
  %t55 = load ptr, ptr %t54, align 8
  store ptr %t55, ptr %t51, align 8
  %t56 = getelementptr inbounds i8, ptr %v34, i64 56
  %t57 = sext i32 2 to i64
  %t58 = mul i64 %t57, 16
  %t59 = getelementptr inbounds i8, ptr @"?W@@3QBU?$Ref@D@@B", i64 %t58
  %t60 = load ptr, ptr %t59, align 8
  store ptr %t60, ptr %t56, align 8
  %t61 = getelementptr inbounds i8, ptr %v34, i64 64
  %t62 = load ptr, ptr @"?E@@3U?$Ref@D@@B", align 8
  store ptr %t62, ptr %t61, align 8
  %t63 = getelementptr inbounds i8, ptr %v34, i64 72
  %t64 = load ptr, ptr @"?F@@3U?$Ref@D@@B", align 8
  store ptr %t64, ptr %t63, align 8
  store ptr %v34, ptr %m0, align 8
  %t65 = getelementptr inbounds i8, ptr %v34, i64 80
  store ptr %t65, ptr %m1, align 8
  br label %L1
L1:
  %t66 = load ptr, ptr %m0, align 8
  %t67 = load ptr, ptr %m1, align 8
  %t68 = icmp ne ptr %t66, %t67
  br i1 %t68, label %L2, label %L4
L2:
  %t69 = load ptr, ptr %m0, align 8
  %t70 = load ptr, ptr %t69, align 8
  store ptr %t70, ptr %v35, align 8
  br label %L5
L5:
  %t71 = load ptr, ptr %v35, align 8
  %t72 = load i8, ptr %t71, align 1
  %t73 = icmp ne i8 %t72, 0
  br i1 %t73, label %L6, label %L7
L6:
  %t74 = load i32, ptr %v33, align 4
  %t75 = mul nsw i32 %t74, 31
  %t76 = load ptr, ptr %v35, align 8
  %t77 = getelementptr inbounds i8, ptr %t76, i64 1
  store ptr %t77, ptr %v35, align 8
  %t78 = load i8, ptr %t76, align 1
  %t79 = sext i8 %t78 to i32
  %t80 = add nsw i32 %t75, %t79
  store i32 %t80, ptr %v33, align 4
  br label %L5
L7:
  br label %L3
L3:
  %t81 = load ptr, ptr %m0, align 8
  %t82 = getelementptr inbounds i8, ptr %t81, i64 8
  store ptr %t82, ptr %m0, align 8
  br label %L1
L4:
  store i32 0, ptr %v36, align 4
  br label %L8
L8:
  %t83 = load i32, ptr %v36, align 4
  %t84 = getelementptr inbounds i8, ptr @"?L@@3U?$Ref@_W@@B", i64 8
  %t85 = load i32, ptr %t84, align 4
  %t86 = icmp sle i32 %t83, %t85
  br i1 %t86, label %L9, label %L11
L9:
  %t87 = load i32, ptr %v33, align 4
  %t88 = mul nsw i32 %t87, 31
  %t89 = load ptr, ptr @"?L@@3U?$Ref@_W@@B", align 8
  %t90 = load i32, ptr %v36, align 4
  %t91 = sext i32 %t90 to i64
  %t92 = mul i64 %t91, 2
  %t93 = getelementptr inbounds i8, ptr %t89, i64 %t92
  %t94 = load i16, ptr %t93, align 2
  %t95 = zext i16 %t94 to i32
  %t96 = add nsw i32 %t88, %t95
  store i32 %t96, ptr %v33, align 4
  br label %L10
L10:
  %t97 = load i32, ptr %v36, align 4
  %t98 = add nsw i32 %t97, 1
  store i32 %t98, ptr %v36, align 4
  br label %L8
L11:
  store i32 0, ptr %v37, align 4
  br label %L12
L12:
  %t99 = load i32, ptr %v37, align 4
  %t100 = getelementptr inbounds i8, ptr @"?U@@3U?$Ref@_S@@B", i64 8
  %t101 = load i32, ptr %t100, align 4
  %t102 = icmp sle i32 %t99, %t101
  br i1 %t102, label %L13, label %L15
L13:
  %t103 = load i32, ptr %v33, align 4
  %t104 = mul nsw i32 %t103, 31
  %t105 = load ptr, ptr @"?U@@3U?$Ref@_S@@B", align 8
  %t106 = load i32, ptr %v37, align 4
  %t107 = sext i32 %t106 to i64
  %t108 = mul i64 %t107, 2
  %t109 = getelementptr inbounds i8, ptr %t105, i64 %t108
  %t110 = load i16, ptr %t109, align 2
  %t111 = zext i16 %t110 to i32
  %t112 = add nsw i32 %t104, %t111
  store i32 %t112, ptr %v33, align 4
  br label %L14
L14:
  %t113 = load i32, ptr %v37, align 4
  %t114 = add nsw i32 %t113, 1
  store i32 %t114, ptr %v37, align 4
  br label %L12
L15:
  %t115 = load i32, ptr %v33, align 4
  ret i32 %t115
}

@.str.0 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"two\00", align 1

@.str.2 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.3 = private unnamed_addr constant [10 x i8] c"ab\5Cn)\22 \22\0A\00", align 1

@.str.4 = private unnamed_addr constant [7 x i8] c"th\0Aree\00", align 1

@.str.5 = private unnamed_addr constant [6 x i8] c"fi\22ve\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.7 = private unnamed_addr constant [4 x i8] c"b\5Cc\00", align 1

@.str.8 = private unnamed_addr constant [3 x i8] c"q\0A\00", align 1

@.str.9 = private unnamed_addr constant [6 x i16] [i16 119, i16 92, i16 120, i16 52, i16 49, i16 0], align 2

@.str.10 = private unnamed_addr constant [4 x i16] [i16 119, i16 41, i16 34, i16 0], align 2

@.str.11 = private unnamed_addr constant [5 x i8] c"four\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


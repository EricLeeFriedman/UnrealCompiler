target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ArrayPrefix@TypeUtils@@3QB_WB" = internal constant [16 x i8] c"T\00A\00r\00r\00a\00y\00<\00\00\00", align 16

@"?SyntheticPrefix@FKey@@2PEB_WEB" = dso_local global <{ ptr }> <{ ptr @.str.1 }>, align 8

@"?OpNames@@3PAPEBDA" = dso_local global <{ ptr, ptr, ptr }> <{ ptr @.str.2, ptr @.str.3, ptr @.str.4 }>, align 16

@"?Mono@@3QBMB" = internal constant [8 x i8] c"\00\00\80?\00\00\00?", align 4

@"?Stereo@@3QBMB" = internal constant [8 x i8] c"\00\00\80>\00\00\00@", align 4

@"?Matrices@@3PAPEBMA" = dso_local global <{ ptr, ptr }> <{ ptr @"?Mono@@3QBMB", ptr @"?Stereo@@3QBMB" }>, align 16

@"?Zeros@@3PAMA" = internal global [16 x i8] zeroinitializer, align 16

@"?Points@@3QBUPoint@@B" = internal constant [16 x i8] c"\01\00\00\00\00\00 @\03\00\00\00\00\00\90@", align 16

@"?Value@@3HA" = dso_local global i32 7, align 4

@"?Buffer@@3PADA" = dso_local global [8 x i8] c"abc\00\00\00\00\00", align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?Zeros@@3PAMA", i64 %t1
  %t3 = load float, ptr %t2, align 4
  %t4 = fadd float %t3, 0x4008000000000000
  store float %t4, ptr %t2, align 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr @"?ArrayPrefix@TypeUtils@@3QB_WB", i64 %t6
  %t8 = load i16, ptr %t7, align 2
  %t9 = zext i16 %t8 to i32
  %t10 = zext i16 65 to i32
  %t11 = icmp eq i32 %t9, %t10
  br i1 %t11, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t12 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t13 = sext i32 7 to i64
  %t14 = mul i64 %t13, 2
  %t15 = getelementptr inbounds i8, ptr @.str.6, i64 %t14
  %t16 = load i16, ptr %t15, align 2
  %t17 = zext i16 %t16 to i32
  %t18 = zext i16 80 to i32
  %t19 = icmp eq i32 %t17, %t18
  br i1 %t19, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t20 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t21 = add nsw i32 %t12, %t20
  %t22 = load ptr, ptr @"?SyntheticPrefix@FKey@@2PEB_WEB", align 8
  %t23 = sext i32 9 to i64
  %t24 = mul i64 %t23, 2
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i16, ptr %t25, align 2
  %t27 = zext i16 %t26 to i32
  %t28 = zext i16 95 to i32
  %t29 = icmp eq i32 %t27, %t28
  br i1 %t29, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t30 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t31 = add nsw i32 %t21, %t30
  %t32 = sext i32 2 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr @"?OpNames@@3PAPEBDA", i64 %t33
  %t35 = load ptr, ptr %t34, align 8
  %t36 = sext i32 0 to i64
  %t37 = getelementptr inbounds i8, ptr %t35, i64 %t36
  %t38 = load i8, ptr %t37, align 1
  %t39 = sext i8 %t38 to i32
  %t40 = sext i8 109 to i32
  %t41 = icmp eq i32 %t39, %t40
  br i1 %t41, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t42 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t43 = add nsw i32 %t31, %t42
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 8
  %t46 = getelementptr inbounds i8, ptr @"?Matrices@@3PAPEBMA", i64 %t45
  %t47 = load ptr, ptr %t46, align 8
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr %t47, i64 %t49
  %t51 = load float, ptr %t50, align 4
  %t52 = fcmp oeq float %t51, 0x4000000000000000
  br i1 %t52, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t53 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t54 = add nsw i32 %t43, %t53
  %t55 = sext i32 1 to i64
  %t56 = mul i64 %t55, 8
  %t57 = getelementptr inbounds i8, ptr @"?Points@@3QBUPoint@@B", i64 %t56
  %t58 = getelementptr inbounds i8, ptr %t57, i64 4
  %t59 = load float, ptr %t58, align 4
  %t60 = fcmp oeq float %t59, 0x4012000000000000
  br i1 %t60, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t61 = phi i32 [ 32, %L16 ], [ 0, %L17 ]
  %t62 = add nsw i32 %t54, %t61
  %t63 = sext i32 1 to i64
  %t64 = mul i64 %t63, 4
  %t65 = getelementptr inbounds i8, ptr @"?Zeros@@3PAMA", i64 %t64
  %t66 = load float, ptr %t65, align 4
  %t67 = fcmp oeq float %t66, 0x4008000000000000
  br i1 %t67, label %L19, label %L20
L19:
  %t68 = sext i32 3 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr @"?Zeros@@3PAMA", i64 %t69
  %t71 = load float, ptr %t70, align 4
  %t72 = fcmp oeq float %t71, 0x0000000000000000
  br label %L20
L20:
  %t73 = phi i1 [ false, %L18 ], [ %t72, %L19 ]
  br i1 %t73, label %L21, label %L22
L21:
  br label %L23
L22:
  br label %L23
L23:
  %t74 = phi i32 [ 64, %L21 ], [ 0, %L22 ]
  %t75 = add nsw i32 %t62, %t74
  %t76 = load i32, ptr @"?Value@@3HA", align 4
  %t77 = mul nsw i32 %t76, 1000
  %t78 = add nsw i32 %t75, %t77
  %t79 = sext i32 2 to i64
  %t80 = getelementptr inbounds i8, ptr @"?Buffer@@3PADA", i64 %t79
  %t81 = load i8, ptr %t80, align 1
  %t82 = sext i8 %t81 to i32
  %t83 = sext i8 99 to i32
  %t84 = icmp eq i32 %t82, %t83
  br i1 %t84, label %L24, label %L25
L24:
  %t85 = sext i32 3 to i64
  %t86 = getelementptr inbounds i8, ptr @"?Buffer@@3PADA", i64 %t85
  %t87 = load i8, ptr %t86, align 1
  %t88 = sext i8 %t87 to i32
  %t89 = icmp eq i32 %t88, 0
  br label %L25
L25:
  %t90 = phi i1 [ false, %L23 ], [ %t89, %L24 ]
  br i1 %t90, label %L26, label %L27
L26:
  %t91 = sext i32 7 to i64
  %t92 = getelementptr inbounds i8, ptr @"?Buffer@@3PADA", i64 %t91
  %t93 = load i8, ptr %t92, align 1
  %t94 = sext i8 %t93 to i32
  %t95 = icmp eq i32 %t94, 0
  br label %L27
L27:
  %t96 = phi i1 [ false, %L25 ], [ %t95, %L26 ]
  br i1 %t96, label %L28, label %L29
L28:
  br label %L30
L29:
  br label %L30
L30:
  %t97 = phi i32 [ 10000, %L28 ], [ 0, %L29 ]
  %t98 = add nsw i32 %t78, %t97
  ret i32 %t98
}

@.str.0 = private unnamed_addr constant [8 x i16] [i16 84, i16 65, i16 114, i16 114, i16 97, i16 121, i16 60, i16 0], align 2

@.str.1 = private unnamed_addr constant [11 x i16] [i16 83, i16 121, i16 110, i16 116, i16 104, i16 101, i16 116, i16 105, i16 99, i16 95, i16 0], align 2

@.str.2 = private unnamed_addr constant [4 x i8] c"add\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"sub\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"mul\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.6 = private unnamed_addr constant [12 x i16] [i16 84, i16 79, i16 98, i16 106, i16 101, i16 99, i16 116, i16 80, i16 116, i16 114, i16 60, i16 0], align 2


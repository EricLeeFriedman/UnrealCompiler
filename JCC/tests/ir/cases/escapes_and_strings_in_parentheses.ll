target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?plain@@3PADA" = dso_local global [3 x i8] c"ab\00", align 1

@"?listed@@3PADA" = dso_local global [4 x i8] c"abc\00", align 1

@"?longer@@3PADA" = dso_local global [5 x i8] c"ab\00\00\00", align 1

@"?wide@@3QB_WB" = internal constant [6 x i8] c"a\00b\00\00\00", align 2

@"?s@@3PAUS@@A" = dso_local global <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\01\00\00\00ab\00\00", ptr @.str.3, [8 x i8] c"\02\00\00\00c\00\00\00", ptr @.str.5 }>, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  store i32 0, ptr %v32, align 4
  %t0 = sext i8 27 to i32
  %t1 = icmp ne i32 %t0, 27
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = sext i8 27 to i32
  %t3 = icmp ne i32 %t2, 27
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = sext i8 100 to i32
  %t6 = sext i8 100 to i32
  %t7 = icmp ne i32 %t5, %t6
  br label %L4
L4:
  %t8 = phi i1 [ true, %L2 ], [ %t7, %L3 ]
  br i1 %t8, label %L6, label %L5
L5:
  %t9 = zext i16 119 to i32
  %t10 = zext i16 119 to i32
  %t11 = icmp ne i32 %t9, %t10
  br label %L6
L6:
  %t12 = phi i1 [ true, %L4 ], [ %t11, %L5 ]
  br i1 %t12, label %L7, label %L8
L7:
  %t13 = load i32, ptr %v32, align 4
  %t14 = or i32 %t13, 1
  store i32 %t14, ptr %v32, align 4
  br label %L8
L8:
  %t15 = call i32 @"??$second@D$03@@YAHAEAY03$$CBD@Z"(ptr @.str.6)
  %t16 = icmp ne i32 %t15, 4027
  br i1 %t16, label %L10, label %L9
L9:
  %t17 = call i32 @"??$second@D$03@@YAHAEAY03$$CBD@Z"(ptr @.str.7)
  %t18 = icmp ne i32 %t17, 4100
  br label %L10
L10:
  %t19 = phi i1 [ true, %L8 ], [ %t18, %L9 ]
  br i1 %t19, label %L12, label %L11
L11:
  %t20 = call i32 @"??$second@_W$03@@YAHAEAY03$$CB_W@Z"(ptr @.str.8)
  %t21 = icmp ne i32 %t20, 4046
  br label %L12
L12:
  %t22 = phi i1 [ true, %L10 ], [ %t21, %L11 ]
  br i1 %t22, label %L14, label %L13
L13:
  %t23 = icmp ne i32 3054, 3054
  br label %L14
L14:
  %t24 = phi i1 [ true, %L12 ], [ %t23, %L13 ]
  br i1 %t24, label %L15, label %L16
L15:
  %t25 = load i32, ptr %v32, align 4
  %t26 = or i32 %t25, 2
  store i32 %t26, ptr %v32, align 4
  br label %L16
L16:
  %t27 = call i32 @"??$size_of@H@@YAHH@Z"(i32 97)
  %t28 = icmp ne i32 %t27, 4
  br i1 %t28, label %L18, label %L17
L17:
  %t29 = sext i8 97 to i32
  %t30 = icmp ne i32 97, %t29
  br label %L18
L18:
  %t31 = phi i1 [ true, %L16 ], [ %t30, %L17 ]
  br i1 %t31, label %L20, label %L19
L19:
  %t32 = icmp ne i32 353, 353
  br label %L20
L20:
  %t33 = phi i1 [ true, %L18 ], [ %t32, %L19 ]
  br i1 %t33, label %L22, label %L21
L21:
  %t34 = call i32 @"??$size_of@D@@YAHD@Z"(i8 65)
  %t35 = icmp ne i32 %t34, 1
  br label %L22
L22:
  %t36 = phi i1 [ true, %L20 ], [ %t35, %L21 ]
  br i1 %t36, label %L24, label %L23
L23:
  %t37 = icmp ne i32 16689, 16689
  br label %L24
L24:
  %t38 = phi i1 [ true, %L22 ], [ %t37, %L23 ]
  br i1 %t38, label %L26, label %L25
L25:
  %t39 = call i32 @"??$size_of@D@@YAHD@Z"(i8 65)
  %t40 = icmp ne i32 %t39, 1
  br label %L26
L26:
  %t41 = phi i1 [ true, %L24 ], [ %t40, %L25 ]
  br i1 %t41, label %L27, label %L28
L27:
  %t42 = load i32, ptr %v32, align 4
  %t43 = or i32 %t42, 4
  store i32 %t43, ptr %v32, align 4
  br label %L28
L28:
  %t44 = icmp ne i32 65535, 65535
  br i1 %t44, label %L30, label %L29
L29:
  %t45 = icmp ne i32 1650680933, 1650680933
  br label %L30
L30:
  %t46 = phi i1 [ true, %L28 ], [ %t45, %L29 ]
  br i1 %t46, label %L32, label %L31
L31:
  %t47 = sub nsw i32 0, 1
  %t48 = sext i8 255 to i32
  %t49 = icmp ne i32 %t48, %t47
  br label %L32
L32:
  %t50 = phi i1 [ true, %L30 ], [ %t49, %L31 ]
  br i1 %t50, label %L33, label %L34
L33:
  %t51 = load i32, ptr %v32, align 4
  %t52 = or i32 %t51, 8
  store i32 %t52, ptr %v32, align 4
  br label %L34
L34:
  %t53 = sext i32 3 to i64
  %t54 = icmp ne i64 3, %t53
  br i1 %t54, label %L36, label %L35
L35:
  %t55 = sext i32 4 to i64
  %t56 = icmp ne i64 4, %t55
  br label %L36
L36:
  %t57 = phi i1 [ true, %L34 ], [ %t56, %L35 ]
  br i1 %t57, label %L38, label %L37
L37:
  %t58 = sext i32 1 to i64
  %t59 = getelementptr inbounds i8, ptr @"?plain@@3PADA", i64 %t58
  %t60 = load i8, ptr %t59, align 1
  %t61 = sext i8 %t60 to i32
  %t62 = sext i8 98 to i32
  %t63 = icmp ne i32 %t61, %t62
  br label %L38
L38:
  %t64 = phi i1 [ true, %L36 ], [ %t63, %L37 ]
  br i1 %t64, label %L40, label %L39
L39:
  %t65 = sext i32 2 to i64
  %t66 = getelementptr inbounds i8, ptr @"?listed@@3PADA", i64 %t65
  %t67 = load i8, ptr %t66, align 1
  %t68 = sext i8 %t67 to i32
  %t69 = sext i8 99 to i32
  %t70 = icmp ne i32 %t68, %t69
  br label %L40
L40:
  %t71 = phi i1 [ true, %L38 ], [ %t70, %L39 ]
  br i1 %t71, label %L42, label %L41
L41:
  %t72 = sext i32 1 to i64
  %t73 = getelementptr inbounds i8, ptr @"?longer@@3PADA", i64 %t72
  %t74 = load i8, ptr %t73, align 1
  %t75 = sext i8 %t74 to i32
  %t76 = sext i8 98 to i32
  %t77 = icmp ne i32 %t75, %t76
  br label %L42
L42:
  %t78 = phi i1 [ true, %L40 ], [ %t77, %L41 ]
  br i1 %t78, label %L44, label %L43
L43:
  %t79 = sext i32 3 to i64
  %t80 = getelementptr inbounds i8, ptr @"?longer@@3PADA", i64 %t79
  %t81 = load i8, ptr %t80, align 1
  %t82 = sext i8 %t81 to i32
  %t83 = icmp ne i32 %t82, 0
  br label %L44
L44:
  %t84 = phi i1 [ true, %L42 ], [ %t83, %L43 ]
  br i1 %t84, label %L45, label %L46
L45:
  %t85 = load i32, ptr %v32, align 4
  %t86 = or i32 %t85, 16
  store i32 %t86, ptr %v32, align 4
  br label %L46
L46:
  %t87 = sext i32 6 to i64
  %t88 = icmp ne i64 6, %t87
  br i1 %t88, label %L48, label %L47
L47:
  %t89 = sext i32 1 to i64
  %t90 = mul i64 %t89, 2
  %t91 = getelementptr inbounds i8, ptr @"?wide@@3QB_WB", i64 %t90
  %t92 = load i16, ptr %t91, align 2
  %t93 = zext i16 %t92 to i32
  %t94 = zext i16 98 to i32
  %t95 = icmp ne i32 %t93, %t94
  br label %L48
L48:
  %t96 = phi i1 [ true, %L46 ], [ %t95, %L47 ]
  br i1 %t96, label %L50, label %L49
L49:
  %t97 = sext i32 0 to i64
  %t98 = mul i64 %t97, 16
  %t99 = getelementptr inbounds i8, ptr @"?s@@3PAUS@@A", i64 %t98
  %t100 = getelementptr inbounds i8, ptr %t99, i64 4
  %t101 = sext i32 1 to i64
  %t102 = getelementptr inbounds i8, ptr %t100, i64 %t101
  %t103 = load i8, ptr %t102, align 1
  %t104 = sext i8 %t103 to i32
  %t105 = sext i8 98 to i32
  %t106 = icmp ne i32 %t104, %t105
  br label %L50
L50:
  %t107 = phi i1 [ true, %L48 ], [ %t106, %L49 ]
  br i1 %t107, label %L52, label %L51
L51:
  %t108 = sext i32 0 to i64
  %t109 = mul i64 %t108, 16
  %t110 = getelementptr inbounds i8, ptr @"?s@@3PAUS@@A", i64 %t109
  %t111 = getelementptr inbounds i8, ptr %t110, i64 8
  %t112 = load ptr, ptr %t111, align 8
  %t113 = sext i32 1 to i64
  %t114 = getelementptr inbounds i8, ptr %t112, i64 %t113
  %t115 = load i8, ptr %t114, align 1
  %t116 = sext i8 %t115 to i32
  %t117 = sext i8 100 to i32
  %t118 = icmp ne i32 %t116, %t117
  br label %L52
L52:
  %t119 = phi i1 [ true, %L50 ], [ %t118, %L51 ]
  br i1 %t119, label %L54, label %L53
L53:
  %t120 = sext i32 1 to i64
  %t121 = mul i64 %t120, 16
  %t122 = getelementptr inbounds i8, ptr @"?s@@3PAUS@@A", i64 %t121
  %t123 = getelementptr inbounds i8, ptr %t122, i64 4
  %t124 = sext i32 0 to i64
  %t125 = getelementptr inbounds i8, ptr %t123, i64 %t124
  %t126 = load i8, ptr %t125, align 1
  %t127 = sext i8 %t126 to i32
  %t128 = sext i8 99 to i32
  %t129 = icmp ne i32 %t127, %t128
  br label %L54
L54:
  %t130 = phi i1 [ true, %L52 ], [ %t129, %L53 ]
  br i1 %t130, label %L55, label %L56
L55:
  %t131 = load i32, ptr %v32, align 4
  %t132 = or i32 %t131, 32
  store i32 %t132, ptr %v32, align 4
  br label %L56
L56:
  %t133 = call i32 @"??$second@_U$03@@YAHAEAY03$$CB_U@Z"(ptr @.str.9)
  %t134 = add nsw i32 4000, 16777215
  %t135 = icmp ne i32 %t133, %t134
  br i1 %t135, label %L57, label %L58
L57:
  %t136 = load i32, ptr %v32, align 4
  %t137 = or i32 %t136, 64
  store i32 %t137, ptr %v32, align 4
  br label %L58
L58:
  %t138 = load i32, ptr %v32, align 4
  ret i32 %t138
}

define linkonce_odr dso_local i32 @"??$second@D$03@@YAHAEAY03$$CBD@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v13, align 8
  %t3 = sext i32 1 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = and i32 %t6, 16777215
  %t8 = add nsw i32 %t1, %t7
  ret i32 %t8
}

$"??$second@D$03@@YAHAEAY03$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$second@_W$03@@YAHAEAY03$$CB_W@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v13, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 2
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i16, ptr %t5, align 2
  %t7 = zext i16 %t6 to i32
  %t8 = and i32 %t7, 16777215
  %t9 = add nsw i32 %t1, %t8
  ret i32 %t9
}

$"??$second@_W$03@@YAHAEAY03$$CB_W@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$size_of@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v17 = alloca i8, align 1
  store i8 %a0, ptr %v17, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$size_of@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$second@_U$03@@YAHAEAY03$$CB_U@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v13, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = and i32 %t6, 16777215
  %t8 = add nsw i32 %t1, %t7
  ret i32 %t8
}

$"??$second@_U$03@@YAHAEAY03$$CB_U@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.2 = private unnamed_addr constant [3 x i16] [i16 97, i16 98, i16 0], align 2

@.str.3 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"c\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"e\00", align 1

@.str.6 = private unnamed_addr constant [4 x i8] c"a\1Bb\00", align 1

@.str.7 = private unnamed_addr constant [4 x i8] c"adb\00", align 1

@.str.8 = private unnamed_addr constant [4 x i16] [i16 97, i16 46, i16 98, i16 0], align 2

@.str.9 = private unnamed_addr constant [4 x i32] [i32 97, i32 4294967295, i32 103, i32 0], align 4


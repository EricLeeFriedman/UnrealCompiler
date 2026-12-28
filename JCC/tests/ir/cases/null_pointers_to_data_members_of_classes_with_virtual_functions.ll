target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?global@@3PEQS@@HEQ1@" = dso_local global i32 0, align 4

@"?list@@3PAPEQS@@HA" = dso_local global [12 x i8] c"\08\00\00\00\00\00\00\00\00\00\00\00", align 4

@"?rows@@3PAY02PEQV@@HA" = dso_local global [48 x i8] c"\00\00\00\00\FF\FF\FF\FF\00\00\00\00\FF\FF\FF\FF\00\00\00\00\FF\FF\FF\FF\00\00\00\00\FF\FF\FF\FF\00\00\00\00\FF\FF\FF\FF\00\00\00\00\FF\FF\FF\FF", align 16

@"?many@@3PAY0MI@PEQA@@HA" = dso_local global [1600 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF", align 16

define internal void @"global.init.0"() {
L0:
  ret void
}

@"?first@@3UH@@A" = dso_local global [20 x i8] c"\FF\FF\FF\FF\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00", align 4

@"?second@@3UH@@A" = dso_local global [20 x i8] c"\04\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00", align 4

define dso_local i32 @"?none@@YAPEQS@@HXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?wider@@YAPEQT@@HPEQS@@H@Z"(i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  ret i32 %t0
}

define dso_local i32 @"?narrower@@YAPEQS@@HPEQT@@H@Z"(i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [20 x i8], align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 20, i1 false)
  store i32 -1, ptr %v46, align 4
  %t0 = getelementptr inbounds i8, ptr %v46, i64 12
  store i32 -1, ptr %t0, align 4
  store i32 0, ptr %v47, align 4
  %t1 = call i32 @"?wider@@YAPEQT@@HPEQS@@H@Z"(i32 0)
  store i32 %t1, ptr %v48, align 4
  store i32 0, ptr %v49, align 4
  store i32 0, ptr %v50, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v50, align 4
  %t3 = icmp slt i32 %t2, 2
  br i1 %t3, label %L2, label %L4
L2:
  store i32 0, ptr %v51, align 4
  br label %L5
L5:
  %t4 = load i32, ptr %v51, align 4
  %t5 = icmp slt i32 %t4, 3
  br i1 %t5, label %L6, label %L8
L6:
  %t6 = load i32, ptr %v50, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 24
  %t9 = getelementptr inbounds i8, ptr @"?rows@@3PAY02PEQV@@HA", i64 %t8
  %t10 = load i32, ptr %v51, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = load { i32, i32 }, ptr %t13, align 4
  %t15 = extractvalue { i32, i32 } %t14, 0
  %t16 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 0
  %t17 = icmp eq i32 %t15, %t16
  %t18 = extractvalue { i32, i32 } %t14, 1
  %t19 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 1
  %t20 = icmp eq i32 %t18, %t19
  %t21 = and i1 %t17, %t20
  %t22 = xor i1 %t21, true
  %t23 = load i32, ptr %v49, align 4
  %t24 = zext i1 %t22 to i32
  %t25 = add nsw i32 %t23, %t24
  store i32 %t25, ptr %v49, align 4
  br label %L7
L7:
  %t26 = load i32, ptr %v51, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v51, align 4
  br label %L5
L8:
  store i32 0, ptr %v52, align 4
  br label %L9
L9:
  %t28 = load i32, ptr %v52, align 4
  %t29 = icmp slt i32 %t28, 200
  br i1 %t29, label %L10, label %L12
L10:
  %t30 = load i32, ptr %v50, align 4
  %t31 = sext i32 %t30 to i64
  %t32 = mul i64 %t31, 800
  %t33 = getelementptr inbounds i8, ptr @"?many@@3PAY0MI@PEQA@@HA", i64 %t32
  %t34 = load i32, ptr %v52, align 4
  %t35 = sext i32 %t34 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t33, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = icmp ne i32 %t38, -1
  %t40 = load i32, ptr %v49, align 4
  %t41 = zext i1 %t39 to i32
  %t42 = add nsw i32 %t40, %t41
  store i32 %t42, ptr %v49, align 4
  br label %L11
L11:
  %t43 = load i32, ptr %v52, align 4
  %t44 = add nsw i32 %t43, 1
  store i32 %t44, ptr %v52, align 4
  br label %L9
L12:
  br label %L3
L3:
  %t45 = load i32, ptr %v50, align 4
  %t46 = add nsw i32 %t45, 1
  store i32 %t46, ptr %v50, align 4
  br label %L1
L4:
  %t47 = load i32, ptr @"?global@@3PEQS@@HEQ1@", align 4
  %t48 = icmp ne i32 %t47, 0
  %t49 = xor i1 %t48, true
  %t50 = sext i32 0 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr @"?list@@3PAPEQS@@HA", i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = icmp ne i32 %t53, 0
  %t55 = zext i1 %t54 to i32
  %t56 = mul nsw i32 2, %t55
  %t57 = zext i1 %t49 to i32
  %t58 = add nsw i32 %t57, %t56
  %t59 = sext i32 2 to i64
  %t60 = mul i64 %t59, 4
  %t61 = getelementptr inbounds i8, ptr @"?list@@3PAPEQS@@HA", i64 %t60
  %t62 = load i32, ptr %t61, align 4
  %t63 = icmp ne i32 %t62, 0
  %t64 = xor i1 %t63, true
  %t65 = zext i1 %t64 to i32
  %t66 = mul nsw i32 4, %t65
  %t67 = add nsw i32 %t58, %t66
  %t68 = call i32 @"?none@@YAPEQS@@HXZ"()
  %t69 = load i32, ptr %v47, align 4
  %t70 = icmp eq i32 %t68, %t69
  %t71 = zext i1 %t70 to i32
  %t72 = mul nsw i32 8, %t71
  %t73 = add nsw i32 %t67, %t72
  %t74 = load i32, ptr %v48, align 4
  %t75 = icmp eq i32 %t74, 0
  %t76 = zext i1 %t75 to i32
  %t77 = mul nsw i32 16, %t76
  %t78 = add nsw i32 %t73, %t77
  %t79 = load i32, ptr %v49, align 4
  %t80 = add nsw i32 %t79, %t78
  store i32 %t80, ptr %v49, align 4
  %t81 = load i32, ptr %v48, align 4
  %t82 = call i32 @"?narrower@@YAPEQS@@HPEQT@@H@Z"(i32 %t81)
  %t83 = icmp eq i32 %t82, 0
  %t84 = zext i1 %t83 to i32
  %t85 = mul nsw i32 32, %t84
  %t86 = call i32 @"?wider@@YAPEQT@@HPEQS@@H@Z"(i32 8)
  %t87 = call i32 @"?narrower@@YAPEQS@@HPEQT@@H@Z"(i32 %t86)
  %t88 = icmp eq i32 %t87, 8
  %t89 = zext i1 %t88 to i32
  %t90 = mul nsw i32 64, %t89
  %t91 = add nsw i32 %t85, %t90
  %t92 = load i32, ptr %v49, align 4
  %t93 = add nsw i32 %t92, %t91
  store i32 %t93, ptr %v49, align 4
  %t94 = load i32, ptr @"?first@@3UH@@A", align 4
  %t95 = icmp ne i32 %t94, -1
  %t96 = xor i1 %t95, true
  %t97 = zext i1 %t96 to i32
  %t98 = mul nsw i32 100, %t97
  %t99 = getelementptr inbounds i8, ptr @"?first@@3UH@@A", i64 4
  %t100 = load i32, ptr %t99, align 4
  %t101 = icmp ne i32 %t100, 0
  %t102 = xor i1 %t101, true
  %t103 = zext i1 %t102 to i32
  %t104 = mul nsw i32 200, %t103
  %t105 = add nsw i32 %t98, %t104
  %t106 = getelementptr inbounds i8, ptr @"?first@@3UH@@A", i64 8
  %t107 = load { i32, i32 }, ptr %t106, align 4
  %t108 = extractvalue { i32, i32 } %t107, 1
  %t109 = icmp ne i32 %t108, -1
  %t110 = xor i1 %t109, true
  %t111 = zext i1 %t110 to i32
  %t112 = mul nsw i32 400, %t111
  %t113 = add nsw i32 %t105, %t112
  %t114 = load i32, ptr @"?second@@3UH@@A", align 4
  %t115 = icmp ne i32 %t114, -1
  %t116 = zext i1 %t115 to i32
  %t117 = mul nsw i32 800, %t116
  %t118 = add nsw i32 %t113, %t117
  %t119 = getelementptr inbounds i8, ptr @"?second@@3UH@@A", i64 4
  %t120 = load i32, ptr %t119, align 4
  %t121 = icmp ne i32 %t120, 0
  %t122 = xor i1 %t121, true
  %t123 = zext i1 %t122 to i32
  %t124 = mul nsw i32 1600, %t123
  %t125 = add nsw i32 %t118, %t124
  %t126 = load i32, ptr %v49, align 4
  %t127 = add nsw i32 %t126, %t125
  store i32 %t127, ptr %v49, align 4
  %t128 = load i32, ptr @"static.45.0", align 4
  %t129 = icmp ne i32 %t128, -1
  %t130 = xor i1 %t129, true
  %t131 = zext i1 %t130 to i32
  %t132 = mul nsw i32 10000, %t131
  %t133 = getelementptr inbounds i8, ptr @"static.45.0", i64 4
  %t134 = load i32, ptr %t133, align 4
  %t135 = icmp ne i32 %t134, 0
  %t136 = xor i1 %t135, true
  %t137 = zext i1 %t136 to i32
  %t138 = mul nsw i32 20000, %t137
  %t139 = add nsw i32 %t132, %t138
  %t140 = getelementptr inbounds i8, ptr @"static.45.0", i64 8
  %t141 = load { i32, i32 }, ptr %t140, align 4
  %t142 = extractvalue { i32, i32 } %t141, 1
  %t143 = icmp ne i32 %t142, -1
  %t144 = xor i1 %t143, true
  %t145 = zext i1 %t144 to i32
  %t146 = mul nsw i32 40000, %t145
  %t147 = add nsw i32 %t139, %t146
  %t148 = load i32, ptr %v49, align 4
  %t149 = add nsw i32 %t148, %t147
  store i32 %t149, ptr %v49, align 4
  %t150 = load i32, ptr %v46, align 4
  %t151 = icmp ne i32 %t150, -1
  %t152 = xor i1 %t151, true
  %t153 = zext i1 %t152 to i32
  %t154 = mul nsw i32 100000, %t153
  %t155 = getelementptr inbounds i8, ptr %v46, i64 4
  %t156 = load i32, ptr %t155, align 4
  %t157 = icmp ne i32 %t156, 0
  %t158 = xor i1 %t157, true
  %t159 = zext i1 %t158 to i32
  %t160 = mul nsw i32 200000, %t159
  %t161 = add nsw i32 %t154, %t160
  %t162 = getelementptr inbounds i8, ptr %v46, i64 8
  %t163 = load { i32, i32 }, ptr %t162, align 4
  %t164 = extractvalue { i32, i32 } %t163, 1
  %t165 = icmp ne i32 %t164, -1
  %t166 = xor i1 %t165, true
  %t167 = zext i1 %t166 to i32
  %t168 = mul nsw i32 400000, %t167
  %t169 = add nsw i32 %t161, %t168
  %t170 = load i32, ptr %v49, align 4
  %t171 = add nsw i32 %t170, %t169
  store i32 %t171, ptr %v49, align 4
  %t172 = load i32, ptr %v49, align 4
  ret i32 %t172
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.45.0" = internal global [20 x i8] c"\FF\FF\FF\FF\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00", align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


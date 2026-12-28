target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?words@@3PAIA" = internal global [4 x i32] [i32 1, i32 2, i32 0, i32 2147483648], align 16

@"?wide@@3PA_JA" = internal global [2 x i64] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store i32 0, ptr %v41, align 4
  store ptr @"?words@@3PAIA", ptr %v42, align 8
  store i32 0, ptr %v43, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v43, align 4
  %t1 = icmp slt i32 %t0, 128
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v41, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = srem i32 %t3, 100003
  %t5 = load ptr, ptr %v42, align 8
  %t6 = load i32, ptr %v43, align 4
  %t7 = ashr i32 %t6, 5
  %t8 = getelementptr i32, ptr %t5, i32 %t7
  %t9 = and i32 %t6, 31
  %t10 = shl i32 1, %t9
  %t11 = load i32, ptr %t8, align 4
  %t12 = and i32 %t11, %t10
  %t13 = icmp ne i32 %t12, 0
  %t14 = zext i1 %t13 to i8
  %t15 = zext i8 %t14 to i32
  %t16 = add nsw i32 %t4, %t15
  store i32 %t16, ptr %v41, align 4
  br label %L3
L3:
  %t17 = load i32, ptr %v43, align 4
  %t18 = add nsw i32 %t17, 3
  store i32 %t18, ptr %v43, align 4
  br label %L1
L4:
  %t19 = load i32, ptr %v41, align 4
  %t20 = mul nsw i32 %t19, 2
  %t21 = load ptr, ptr %v42, align 8
  %t22 = sext i32 3 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = sub nsw i32 0, 63
  %t26 = ashr i32 %t25, 5
  %t27 = getelementptr i32, ptr %t24, i32 %t26
  %t28 = and i32 %t25, 31
  %t29 = shl i32 1, %t28
  %t30 = load i32, ptr %t27, align 4
  %t31 = and i32 %t30, %t29
  %t32 = icmp ne i32 %t31, 0
  %t33 = zext i1 %t32 to i8
  %t34 = zext i8 %t33 to i32
  %t35 = add nsw i32 %t20, %t34
  store i32 %t35, ptr %v41, align 4
  %t36 = load i32, ptr %v41, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = call zeroext i1 @"??$set@I@@YA_NPEAII@Z"(ptr @"?words@@3PAIA", i32 40)
  %t39 = zext i1 %t38 to i32
  %t40 = add nsw i32 %t37, %t39
  store i32 %t40, ptr %v41, align 4
  %t41 = load i32, ptr %v41, align 4
  %t42 = mul nsw i32 %t41, 2
  %t43 = call zeroext i1 @"??$set@I@@YA_NPEAII@Z"(ptr @"?words@@3PAIA", i32 40)
  %t44 = zext i1 %t43 to i32
  %t45 = add nsw i32 %t42, %t44
  store i32 %t45, ptr %v41, align 4
  %t46 = load i32, ptr %v41, align 4
  %t47 = mul nsw i32 %t46, 2
  %t48 = ashr i32 33, 5
  %t49 = getelementptr i32, ptr @"?words@@3PAIA", i32 %t48
  %t50 = and i32 33, 31
  %t51 = shl i32 1, %t50
  %t53 = xor i32 %t51, -1
  %t52 = atomicrmw and ptr %t49, i32 %t53 seq_cst, align 4
  %t54 = and i32 %t52, %t51
  %t55 = icmp ne i32 %t54, 0
  %t56 = zext i1 %t55 to i8
  %t57 = zext i8 %t56 to i32
  %t58 = add nsw i32 %t47, %t57
  store i32 %t58, ptr %v41, align 4
  %t59 = load i32, ptr %v41, align 4
  %t60 = mul nsw i32 %t59, 2
  %t61 = ashr i32 69, 5
  %t62 = getelementptr i32, ptr @"?words@@3PAIA", i32 %t61
  %t63 = and i32 69, 31
  %t64 = shl i32 1, %t63
  %t65 = load i32, ptr %t62, align 4
  %t66 = or i32 %t65, %t64
  store i32 %t66, ptr %t62, align 4
  %t67 = and i32 %t65, %t64
  %t68 = icmp ne i32 %t67, 0
  %t69 = zext i1 %t68 to i8
  %t70 = zext i8 %t69 to i32
  %t71 = add nsw i32 %t60, %t70
  store i32 %t71, ptr %v41, align 4
  %t72 = load i32, ptr %v41, align 4
  %t73 = mul nsw i32 %t72, 2
  %t74 = ashr i32 127, 5
  %t75 = getelementptr i32, ptr @"?words@@3PAIA", i32 %t74
  %t76 = and i32 127, 31
  %t77 = shl i32 1, %t76
  %t79 = xor i32 %t77, -1
  %t78 = load i32, ptr %t75, align 4
  %t80 = and i32 %t78, %t79
  store i32 %t80, ptr %t75, align 4
  %t81 = and i32 %t78, %t77
  %t82 = icmp ne i32 %t81, 0
  %t83 = zext i1 %t82 to i8
  %t84 = zext i8 %t83 to i32
  %t85 = add nsw i32 %t73, %t84
  store i32 %t85, ptr %v41, align 4
  %t86 = load i32, ptr %v41, align 4
  %t87 = mul nsw i32 %t86, 2
  %t88 = sext i32 77 to i64
  %t89 = ashr i64 %t88, 6
  %t90 = getelementptr i64, ptr @"?wide@@3PA_JA", i64 %t89
  %t91 = and i64 %t88, 63
  %t92 = shl i64 1, %t91
  %t93 = load i64, ptr %t90, align 8
  %t94 = xor i64 %t93, %t92
  store i64 %t94, ptr %t90, align 8
  %t95 = and i64 %t93, %t92
  %t96 = icmp ne i64 %t95, 0
  %t97 = zext i1 %t96 to i8
  %t98 = zext i8 %t97 to i32
  %t99 = add nsw i32 %t87, %t98
  store i32 %t99, ptr %v41, align 4
  %t100 = load i32, ptr %v41, align 4
  %t101 = mul nsw i32 %t100, 2
  %t102 = sext i32 77 to i64
  %t103 = ashr i64 %t102, 6
  %t104 = getelementptr i64, ptr @"?wide@@3PA_JA", i64 %t103
  %t105 = and i64 %t102, 63
  %t106 = shl i64 1, %t105
  %t107 = atomicrmw or ptr %t104, i64 %t106 seq_cst, align 8
  %t108 = and i64 %t107, %t106
  %t109 = icmp ne i64 %t108, 0
  %t110 = zext i1 %t109 to i8
  %t111 = zext i8 %t110 to i32
  %t112 = add nsw i32 %t101, %t111
  store i32 %t112, ptr %v41, align 4
  %t113 = load i32, ptr %v41, align 4
  %t114 = sub nsw i32 0, 1
  %t115 = icmp eq i32 %t113, %t114
  br i1 %t115, label %L5, label %L6
L5:
  call void @llvm.debugtrap()
  br label %L6
L6:
  %t116 = load i32, ptr %v41, align 4
  %t117 = sext i32 0 to i64
  %t118 = mul i64 %t117, 4
  %t119 = getelementptr inbounds i8, ptr @"?words@@3PAIA", i64 %t118
  %t120 = load i32, ptr %t119, align 4
  %t121 = sext i32 1 to i64
  %t122 = mul i64 %t121, 4
  %t123 = getelementptr inbounds i8, ptr @"?words@@3PAIA", i64 %t122
  %t124 = load i32, ptr %t123, align 4
  %t125 = mul i32 %t124, 3
  %t126 = add i32 %t120, %t125
  %t127 = sext i32 2 to i64
  %t128 = mul i64 %t127, 4
  %t129 = getelementptr inbounds i8, ptr @"?words@@3PAIA", i64 %t128
  %t130 = load i32, ptr %t129, align 4
  %t131 = mul i32 %t130, 5
  %t132 = add i32 %t126, %t131
  %t133 = sext i32 3 to i64
  %t134 = mul i64 %t133, 4
  %t135 = getelementptr inbounds i8, ptr @"?words@@3PAIA", i64 %t134
  %t136 = load i32, ptr %t135, align 4
  %t137 = add i32 %t132, %t136
  %t138 = add nsw i32 %t116, %t137
  %t139 = sext i32 1 to i64
  %t140 = mul i64 %t139, 8
  %t141 = getelementptr inbounds i8, ptr @"?wide@@3PA_JA", i64 %t140
  %t142 = load i64, ptr %t141, align 8
  %t143 = trunc i64 %t142 to i32
  %t144 = add nsw i32 %t138, %t143
  ret i32 %t144
}

define linkonce_odr dso_local zeroext i1 @"??$set@I@@YA_NPEAII@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v36, align 8
  store i32 %a1, ptr %v37, align 4
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %v37, align 4
  %t2 = ashr i32 %t1, 5
  %t3 = getelementptr i32, ptr %t0, i32 %t2
  %t4 = and i32 %t1, 31
  %t5 = shl i32 1, %t4
  %t6 = atomicrmw or ptr %t3, i32 %t5 seq_cst, align 4
  %t7 = and i32 %t6, %t5
  %t8 = icmp ne i32 %t7, 0
  %t9 = zext i1 %t8 to i8
  %t10 = zext i8 %t9 to i32
  %t11 = icmp ne i32 %t10, 0
  ret i1 %t11
}

$"??$set@I@@YA_NPEAII@Z" = comdat any

declare void @llvm.debugtrap()


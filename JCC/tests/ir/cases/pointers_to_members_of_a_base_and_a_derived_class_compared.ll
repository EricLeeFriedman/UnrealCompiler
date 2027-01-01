target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  %v31 = alloca [40 x i8], align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca { ptr, i32 }, align 8
  store i32 8, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = icmp eq i32 %t0, -1
  %t2 = add i32 %t0, 24
  %t3 = select i1 %t1, i32 -1, i32 %t2
  store i32 %t3, ptr %v30, align 4
  store i32 7, ptr %v31, align 4
  %t4 = getelementptr inbounds i8, ptr %v31, i64 8
  %t5 = sext i32 1 to i64
  store i64 %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 2, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 16
  %t8 = sext i32 3 to i64
  store i64 %t8, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 4, ptr %t9, align 4
  store ptr @"?fb@B@@QEAAHXZ", ptr %v32, align 8
  %t10 = load ptr, ptr %v32, align 8
  %t11 = insertvalue { ptr, i32 } zeroinitializer, ptr %t10, 0
  %t12 = extractvalue { ptr, i32 } %t11, 0
  %t13 = extractvalue { ptr, i32 } %t11, 1
  %t14 = add i32 %t13, 24
  %t15 = insertvalue { ptr, i32 } %t11, i32 %t14, 1
  %t16 = icmp eq ptr %t12, null
  %t17 = select i1 %t16, { ptr, i32 } zeroinitializer, { ptr, i32 } %t15
  store { ptr, i32 } %t17, ptr %v33, align 8
  %t18 = load i32, ptr %v30, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = getelementptr inbounds i8, ptr %v31, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 1000
  %t23 = load i32, ptr %v30, align 4
  %t24 = icmp eq i32 8, -1
  %t25 = add i32 8, 24
  %t26 = select i1 %t24, i32 -1, i32 %t25
  %t27 = icmp eq i32 %t23, %t26
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 %t28, 512
  %t30 = add nsw i32 %t22, %t29
  %t31 = load i32, ptr %v30, align 4
  %t32 = icmp eq i32 8, -1
  %t33 = add i32 8, 24
  %t34 = select i1 %t32, i32 -1, i32 %t33
  %t35 = icmp eq i32 %t31, %t34
  %t36 = zext i1 %t35 to i32
  %t37 = mul nsw i32 %t36, 256
  %t38 = add nsw i32 %t30, %t37
  %t39 = load i32, ptr %v30, align 4
  %t40 = icmp eq i32 8, -1
  %t41 = add i32 8, 24
  %t42 = select i1 %t40, i32 -1, i32 %t41
  %t43 = icmp eq i32 %t42, %t39
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 %t44, 128
  %t46 = add nsw i32 %t38, %t45
  %t47 = load i32, ptr %v30, align 4
  %t48 = load i32, ptr %v29, align 4
  %t49 = icmp eq i32 %t48, -1
  %t50 = add i32 %t48, 24
  %t51 = select i1 %t49, i32 -1, i32 %t50
  %t52 = icmp ne i32 %t47, %t51
  %t53 = zext i1 %t52 to i32
  %t54 = mul nsw i32 %t53, 64
  %t55 = add nsw i32 %t46, %t54
  %t56 = load i32, ptr %v29, align 4
  %t57 = load i32, ptr %v30, align 4
  %t58 = icmp eq i32 %t56, -1
  %t59 = add i32 %t56, 24
  %t60 = select i1 %t58, i32 -1, i32 %t59
  %t61 = icmp eq i32 %t60, %t57
  %t62 = zext i1 %t61 to i32
  %t63 = mul nsw i32 %t62, 32
  %t64 = add nsw i32 %t55, %t63
  %t65 = load i32, ptr %v29, align 4
  %t66 = icmp eq i32 8, %t65
  %t67 = zext i1 %t66 to i32
  %t68 = mul nsw i32 %t67, 16
  %t69 = add nsw i32 %t64, %t68
  %t70 = load { ptr, i32 }, ptr %v33, align 8
  %t71 = extractvalue { ptr, i32 } %t70, 0
  %t72 = extractvalue { ptr, i32 } { ptr @"?fb@B@@QEAAHXZ", i32 24 }, 0
  %t73 = extractvalue { ptr, i32 } %t70, 1
  %t74 = extractvalue { ptr, i32 } { ptr @"?fb@B@@QEAAHXZ", i32 24 }, 1
  %t75 = icmp eq ptr %t71, %t72
  %t76 = icmp eq ptr %t71, null
  %t77 = icmp eq i32 %t73, %t74
  %t78 = or i1 %t76, %t77
  %t79 = and i1 %t75, %t78
  %t80 = zext i1 %t79 to i32
  %t81 = mul nsw i32 %t80, 8
  %t82 = add nsw i32 %t69, %t81
  %t83 = load { ptr, i32 }, ptr %v33, align 8
  %t84 = load ptr, ptr %v32, align 8
  %t85 = insertvalue { ptr, i32 } zeroinitializer, ptr %t84, 0
  %t86 = extractvalue { ptr, i32 } %t85, 0
  %t87 = extractvalue { ptr, i32 } %t85, 1
  %t88 = add i32 %t87, 24
  %t89 = insertvalue { ptr, i32 } %t85, i32 %t88, 1
  %t90 = icmp eq ptr %t86, null
  %t91 = select i1 %t90, { ptr, i32 } zeroinitializer, { ptr, i32 } %t89
  %t92 = extractvalue { ptr, i32 } %t83, 0
  %t93 = extractvalue { ptr, i32 } %t91, 0
  %t94 = extractvalue { ptr, i32 } %t83, 1
  %t95 = extractvalue { ptr, i32 } %t91, 1
  %t96 = icmp eq ptr %t92, %t93
  %t97 = icmp eq ptr %t92, null
  %t98 = icmp eq i32 %t94, %t95
  %t99 = or i1 %t97, %t98
  %t100 = and i1 %t96, %t99
  %t101 = zext i1 %t100 to i32
  %t102 = mul nsw i32 %t101, 4
  %t103 = add nsw i32 %t82, %t102
  %t104 = load ptr, ptr %v32, align 8
  %t105 = load { ptr, i32 }, ptr %v33, align 8
  %t106 = insertvalue { ptr, i32 } zeroinitializer, ptr %t104, 0
  %t107 = extractvalue { ptr, i32 } %t106, 0
  %t108 = extractvalue { ptr, i32 } %t106, 1
  %t109 = add i32 %t108, 24
  %t110 = insertvalue { ptr, i32 } %t106, i32 %t109, 1
  %t111 = icmp eq ptr %t107, null
  %t112 = select i1 %t111, { ptr, i32 } zeroinitializer, { ptr, i32 } %t110
  %t113 = extractvalue { ptr, i32 } %t112, 0
  %t114 = extractvalue { ptr, i32 } %t105, 0
  %t115 = extractvalue { ptr, i32 } %t112, 1
  %t116 = extractvalue { ptr, i32 } %t105, 1
  %t117 = icmp eq ptr %t113, %t114
  %t118 = icmp eq ptr %t113, null
  %t119 = icmp eq i32 %t115, %t116
  %t120 = or i1 %t118, %t119
  %t121 = and i1 %t117, %t120
  %t122 = xor i1 %t121, true
  %t123 = zext i1 %t122 to i32
  %t124 = mul nsw i32 %t123, 2
  %t125 = add nsw i32 %t103, %t124
  %t126 = load { ptr, i32 }, ptr %v33, align 8
  %t127 = extractvalue { ptr, i32 } %t126, 0
  %t128 = extractvalue { ptr, i32 } { ptr @"?fb@B@@QEAAHXZ", i32 24 }, 0
  %t129 = extractvalue { ptr, i32 } %t126, 1
  %t130 = extractvalue { ptr, i32 } { ptr @"?fb@B@@QEAAHXZ", i32 24 }, 1
  %t131 = icmp eq ptr %t127, %t128
  %t132 = icmp eq ptr %t127, null
  %t133 = icmp eq i32 %t129, %t130
  %t134 = or i1 %t132, %t133
  %t135 = and i1 %t131, %t134
  %t136 = zext i1 %t135 to i32
  %t137 = add nsw i32 %t125, %t136
  ret i32 %t137
}

define linkonce_odr dso_local i32 @"?fb@B@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?fb@B@@QEAAHXZ" = comdat any


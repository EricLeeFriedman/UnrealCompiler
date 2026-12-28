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
  %t71 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?fb@B@@QEAAHXZ", 0
  %t72 = extractvalue { ptr, i32 } %t71, 0
  %t73 = extractvalue { ptr, i32 } %t71, 1
  %t74 = add i32 %t73, 24
  %t75 = insertvalue { ptr, i32 } %t71, i32 %t74, 1
  %t76 = icmp eq ptr %t72, null
  %t77 = select i1 %t76, { ptr, i32 } zeroinitializer, { ptr, i32 } %t75
  %t78 = extractvalue { ptr, i32 } %t70, 0
  %t79 = extractvalue { ptr, i32 } %t77, 0
  %t80 = extractvalue { ptr, i32 } %t70, 1
  %t81 = extractvalue { ptr, i32 } %t77, 1
  %t82 = icmp eq ptr %t78, %t79
  %t83 = icmp eq ptr %t78, null
  %t84 = icmp eq i32 %t80, %t81
  %t85 = or i1 %t83, %t84
  %t86 = and i1 %t82, %t85
  %t87 = zext i1 %t86 to i32
  %t88 = mul nsw i32 %t87, 8
  %t89 = add nsw i32 %t69, %t88
  %t90 = load { ptr, i32 }, ptr %v33, align 8
  %t91 = load ptr, ptr %v32, align 8
  %t92 = insertvalue { ptr, i32 } zeroinitializer, ptr %t91, 0
  %t93 = extractvalue { ptr, i32 } %t92, 0
  %t94 = extractvalue { ptr, i32 } %t92, 1
  %t95 = add i32 %t94, 24
  %t96 = insertvalue { ptr, i32 } %t92, i32 %t95, 1
  %t97 = icmp eq ptr %t93, null
  %t98 = select i1 %t97, { ptr, i32 } zeroinitializer, { ptr, i32 } %t96
  %t99 = extractvalue { ptr, i32 } %t90, 0
  %t100 = extractvalue { ptr, i32 } %t98, 0
  %t101 = extractvalue { ptr, i32 } %t90, 1
  %t102 = extractvalue { ptr, i32 } %t98, 1
  %t103 = icmp eq ptr %t99, %t100
  %t104 = icmp eq ptr %t99, null
  %t105 = icmp eq i32 %t101, %t102
  %t106 = or i1 %t104, %t105
  %t107 = and i1 %t103, %t106
  %t108 = zext i1 %t107 to i32
  %t109 = mul nsw i32 %t108, 4
  %t110 = add nsw i32 %t89, %t109
  %t111 = load ptr, ptr %v32, align 8
  %t112 = load { ptr, i32 }, ptr %v33, align 8
  %t113 = insertvalue { ptr, i32 } zeroinitializer, ptr %t111, 0
  %t114 = extractvalue { ptr, i32 } %t113, 0
  %t115 = extractvalue { ptr, i32 } %t113, 1
  %t116 = add i32 %t115, 24
  %t117 = insertvalue { ptr, i32 } %t113, i32 %t116, 1
  %t118 = icmp eq ptr %t114, null
  %t119 = select i1 %t118, { ptr, i32 } zeroinitializer, { ptr, i32 } %t117
  %t120 = extractvalue { ptr, i32 } %t119, 0
  %t121 = extractvalue { ptr, i32 } %t112, 0
  %t122 = extractvalue { ptr, i32 } %t119, 1
  %t123 = extractvalue { ptr, i32 } %t112, 1
  %t124 = icmp eq ptr %t120, %t121
  %t125 = icmp eq ptr %t120, null
  %t126 = icmp eq i32 %t122, %t123
  %t127 = or i1 %t125, %t126
  %t128 = and i1 %t124, %t127
  %t129 = xor i1 %t128, true
  %t130 = zext i1 %t129 to i32
  %t131 = mul nsw i32 %t130, 2
  %t132 = add nsw i32 %t110, %t131
  %t133 = load { ptr, i32 }, ptr %v33, align 8
  %t134 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?fb@B@@QEAAHXZ", 0
  %t135 = extractvalue { ptr, i32 } %t134, 0
  %t136 = extractvalue { ptr, i32 } %t134, 1
  %t137 = add i32 %t136, 24
  %t138 = insertvalue { ptr, i32 } %t134, i32 %t137, 1
  %t139 = icmp eq ptr %t135, null
  %t140 = select i1 %t139, { ptr, i32 } zeroinitializer, { ptr, i32 } %t138
  %t141 = extractvalue { ptr, i32 } %t133, 0
  %t142 = extractvalue { ptr, i32 } %t140, 0
  %t143 = extractvalue { ptr, i32 } %t133, 1
  %t144 = extractvalue { ptr, i32 } %t140, 1
  %t145 = icmp eq ptr %t141, %t142
  %t146 = icmp eq ptr %t141, null
  %t147 = icmp eq i32 %t143, %t144
  %t148 = or i1 %t146, %t147
  %t149 = and i1 %t145, %t148
  %t150 = zext i1 %t149 to i32
  %t151 = add nsw i32 %t132, %t150
  ret i32 %t151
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


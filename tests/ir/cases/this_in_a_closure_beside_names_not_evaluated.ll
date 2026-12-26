target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@@3US@@A" = dso_local global <{ [8 x i8], ptr }> <{ [8 x i8] c"\07\00\00\00\00\00\00\00", ptr @"?s@@3US@@A" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v315 = alloca i32, align 4
  store i32 0, ptr %v315, align 4
  %t0 = load i32, ptr %v315, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?a1@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v315, align 4
  %t4 = load i32, ptr %v315, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?a2@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v315, align 4
  %t8 = load i32, ptr %v315, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?a3@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v315, align 4
  %t12 = load i32, ptr %v315, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?a4@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v315, align 4
  %t16 = load i32, ptr %v315, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?a5@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v315, align 4
  %t20 = load i32, ptr %v315, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?a6@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v315, align 4
  %t24 = load i32, ptr %v315, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?a7@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v315, align 4
  %t28 = load i32, ptr %v315, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?a8@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v315, align 4
  %t32 = load i32, ptr %v315, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?a9@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v315, align 4
  %t36 = load i32, ptr %v315, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?b1@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v315, align 4
  %t40 = load i32, ptr %v315, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?b2@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v315, align 4
  %t44 = load i32, ptr %v315, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?b3@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v315, align 4
  %t48 = load i32, ptr %v315, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?b4@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v315, align 4
  %t52 = load i32, ptr %v315, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?b5@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v315, align 4
  %t56 = load i32, ptr %v315, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?b6@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v315, align 4
  %t60 = load i32, ptr %v315, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?b7@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v315, align 4
  %t64 = load i32, ptr %v315, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?b8@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v315, align 4
  %t68 = load i32, ptr %v315, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?b9@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v315, align 4
  %t72 = load i32, ptr %v315, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?c1@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v315, align 4
  %t76 = load i32, ptr %v315, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?c2@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v315, align 4
  %t80 = load i32, ptr %v315, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?c3@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v315, align 4
  %t84 = load i32, ptr %v315, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"?c4@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v315, align 4
  %t88 = load i32, ptr %v315, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?c5@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v315, align 4
  %t92 = load i32, ptr %v315, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"?c6@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v315, align 4
  %t96 = load i32, ptr %v315, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"?c7@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v315, align 4
  %t100 = load i32, ptr %v315, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"?c8@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v315, align 4
  %t104 = load i32, ptr %v315, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?c9@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v315, align 4
  %t108 = load i32, ptr %v315, align 4
  %t109 = mul i32 %t108, 31
  %t110 = call i32 @"?d1@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t111 = add i32 %t109, %t110
  store i32 %t111, ptr %v315, align 4
  %t112 = load i32, ptr %v315, align 4
  %t113 = mul i32 %t112, 31
  %t114 = call i32 @"?d2@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t115 = add i32 %t113, %t114
  store i32 %t115, ptr %v315, align 4
  %t116 = load i32, ptr %v315, align 4
  %t117 = mul i32 %t116, 31
  %t118 = call i32 @"?d3@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t119 = add i32 %t117, %t118
  store i32 %t119, ptr %v315, align 4
  %t120 = load i32, ptr %v315, align 4
  %t121 = mul i32 %t120, 31
  %t122 = call i32 @"?d4@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t123 = add i32 %t121, %t122
  store i32 %t123, ptr %v315, align 4
  %t124 = load i32, ptr %v315, align 4
  %t125 = mul i32 %t124, 31
  %t126 = call i32 @"?d5@S@@QEAAHHH@Z"(ptr @"?s@@3US@@A", i32 2, i32 3)
  %t127 = add i32 %t125, %t126
  store i32 %t127, ptr %v315, align 4
  %t128 = load i32, ptr %v315, align 4
  %t129 = and i32 %t128, 2147483647
  ret i32 %t129
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"??$fmt@HH@@YAHHH@Z"(i32 %t3, i32 %t1)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?a1@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v131 = alloca [16 x i8], align 8
  %v132 = alloca i32, align 4
  %v133 = alloca ptr, align 8
  %v134 = alloca i32, align 4
  %v135 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v31, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v131, ptr align 8 %m0, i64 16, i1 false)
  %t2 = sext i32 7 to i64
  %t3 = mul i64 16, %t2
  %t4 = call i32 @"lambda.0"(ptr %v131)
  %t5 = zext i32 %t4 to i64
  %t6 = add i64 %t3, %t5
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %v132, align 4
  store ptr %v131, ptr %v133, align 8
  %t8 = sub nsw i32 0, 1
  store i32 %t8, ptr %v134, align 4
  store i32 0, ptr %v135, align 4
  br label %L1
L1:
  %t9 = load i32, ptr %v135, align 4
  %t10 = add i32 %t9, 8
  %t11 = zext i32 %t10 to i64
  %t12 = icmp ule i64 %t11, 16
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %v133, align 8
  %t14 = load i32, ptr %v135, align 4
  %t15 = zext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = icmp eq ptr %t17, %t18
  br i1 %t19, label %L5, label %L6
L5:
  %t20 = load i32, ptr %v135, align 4
  store i32 %t20, ptr %v134, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t21 = load i32, ptr %v135, align 4
  %t22 = add i32 %t21, 8
  store i32 %t22, ptr %v135, align 4
  br label %L1
L4:
  %t23 = load i32, ptr %v132, align 4
  %t24 = mul i32 %t23, 100
  %t25 = load i32, ptr %v134, align 4
  %t26 = add i32 %t24, %t25
  ret i32 %t26
}

$"?a1@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v34, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v34, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?a2@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v136 = alloca [16 x i8], align 8
  %v137 = alloca i32, align 4
  %v138 = alloca ptr, align 8
  %v139 = alloca i32, align 4
  %v140 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  store i32 %a1, ptr %v35, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %v34, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v136, ptr align 8 %m0, i64 16, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 16, %t3
  %t5 = call i32 @"lambda.1"(ptr %v136)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v137, align 4
  store ptr %v136, ptr %v138, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v139, align 4
  store i32 0, ptr %v140, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v140, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 16
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v138, align 8
  %t15 = load i32, ptr %v140, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v140, align 4
  store i32 %t21, ptr %v139, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v140, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v140, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v137, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v139, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?a2@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v142 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v37, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v142, align 4
  %t2 = load i32, ptr %v142, align 4
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?a3@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v141 = alloca [16 x i8], align 8
  %v143 = alloca i32, align 4
  %v144 = alloca ptr, align 8
  %v145 = alloca i32, align 4
  %v146 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %v37, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v141, ptr align 8 %m0, i64 16, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 16, %t3
  %t5 = call i32 @"lambda.2"(ptr %v141)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v143, align 4
  store ptr %v141, ptr %v144, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v145, align 4
  store i32 0, ptr %v146, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v146, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 16
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v144, align 8
  %t15 = load i32, ptr %v146, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v146, align 4
  store i32 %t21, ptr %v145, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v146, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v146, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v143, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v145, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?a3@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c1, ptr %v41, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = load ptr, ptr %v40, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = load ptr, ptr %v41, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?a4@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v147 = alloca [16 x i8], align 8
  %v148 = alloca i32, align 4
  %v149 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  %v151 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %v40, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 12
  %t3 = load i32, ptr %v41, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v147, ptr align 8 %m0, i64 16, i1 false)
  %t5 = sext i32 7 to i64
  %t6 = mul i64 16, %t5
  %t7 = call i32 @"lambda.3"(ptr %v147)
  %t8 = zext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr %v148, align 4
  store ptr %v147, ptr %v149, align 8
  %t11 = sub nsw i32 0, 1
  store i32 %t11, ptr %v150, align 4
  store i32 0, ptr %v151, align 4
  br label %L1
L1:
  %t12 = load i32, ptr %v151, align 4
  %t13 = add i32 %t12, 8
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ule i64 %t14, 16
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v149, align 8
  %t17 = load i32, ptr %v151, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = icmp eq ptr %t20, %t21
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v151, align 4
  store i32 %t23, ptr %v150, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t24 = load i32, ptr %v151, align 4
  %t25 = add i32 %t24, 8
  store i32 %t25, ptr %v151, align 4
  br label %L1
L4:
  %t26 = load i32, ptr %v148, align 4
  %t27 = mul i32 %t26, 100
  %t28 = load i32, ptr %v150, align 4
  %t29 = add i32 %t27, %t28
  ret i32 %t29
}

$"?a4@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?a5@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %v152 = alloca [24 x i8], align 8
  %v154 = alloca i32, align 4
  %v155 = alloca ptr, align 8
  %v156 = alloca i32, align 4
  %v157 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  store i32 %a1, ptr %v44, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v43, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v44, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v152, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.4"(ptr %v152)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v154, align 4
  store ptr %v152, ptr %v155, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v156, align 4
  store i32 0, ptr %v157, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v157, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v155, align 8
  %t15 = load i32, ptr %v157, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v157, align 4
  store i32 %t21, ptr %v156, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v157, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v157, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v154, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v156, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?a5@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v46, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v47, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  %t1 = load ptr, ptr %v46, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = load ptr, ptr %v47, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?a6@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v158 = alloca [24 x i8], align 8
  %v159 = alloca i32, align 4
  %v160 = alloca ptr, align 8
  %v161 = alloca i32, align 4
  %v162 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  store i32 %a1, ptr %v47, align 4
  store ptr %v46, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v47, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v158, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.5"(ptr %v158)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v159, align 4
  store ptr %v158, ptr %v160, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v161, align 4
  store i32 0, ptr %v162, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v162, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v160, align 8
  %t15 = load i32, ptr %v162, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v162, align 4
  store i32 %t21, ptr %v161, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v162, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v162, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v159, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v161, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?a6@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v49, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v49, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v49, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load ptr, ptr %v49, align 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store ptr %t3, ptr %m0, align 8
  %t4 = call i32 @"lambda.7"(ptr %m0)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?a7@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v163 = alloca [16 x i8], align 8
  %v164 = alloca i32, align 4
  %v165 = alloca ptr, align 8
  %v166 = alloca i32, align 4
  %v167 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %v49, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v163, ptr align 8 %m0, i64 16, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 16, %t3
  %t5 = call i32 @"lambda.6"(ptr %v163)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v164, align 4
  store ptr %v163, ptr %v165, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v166, align 4
  store i32 0, ptr %v167, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v167, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 16
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v165, align 8
  %t15 = load i32, ptr %v167, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v167, align 4
  store i32 %t21, ptr %v166, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v167, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v167, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v164, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v166, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?a7@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v53, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
L2:
  %t5 = load ptr, ptr %v53, align 8
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?a8@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v168 = alloca [24 x i8], align 8
  %v169 = alloca i32, align 4
  %v170 = alloca ptr, align 8
  %v171 = alloca i32, align 4
  %v172 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  store i32 %a1, ptr %v53, align 4
  %t0 = load i32, ptr %v52, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  %t2 = load i32, ptr %v53, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t3, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v168, ptr align 8 %m0, i64 24, i1 false)
  %t5 = sext i32 7 to i64
  %t6 = mul i64 24, %t5
  %t7 = call i32 @"lambda.8"(ptr %v168)
  %t8 = zext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr %v169, align 4
  store ptr %v168, ptr %v170, align 8
  %t11 = sub nsw i32 0, 1
  store i32 %t11, ptr %v171, align 4
  store i32 0, ptr %v172, align 4
  br label %L1
L1:
  %t12 = load i32, ptr %v172, align 4
  %t13 = add i32 %t12, 8
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ule i64 %t14, 24
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v170, align 8
  %t17 = load i32, ptr %v172, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = icmp eq ptr %t20, %t21
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v172, align 4
  store i32 %t23, ptr %v171, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t24 = load i32, ptr %v172, align 4
  %t25 = add i32 %t24, 8
  store i32 %t25, ptr %v172, align 4
  br label %L1
L4:
  %t26 = load i32, ptr %v169, align 4
  %t27 = mul i32 %t26, 100
  %t28 = load i32, ptr %v171, align 4
  %t29 = add i32 %t27, %t28
  ret i32 %t29
}

$"?a8@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v174 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v55, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v56, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v174, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v174, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp slt i32 %t0, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v174, align 4
  %t5 = load ptr, ptr %v55, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  br label %L3
L3:
  %t8 = load i32, ptr %v174, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v174, align 4
  br label %L1
L4:
  %t10 = load ptr, ptr %v55, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load ptr, ptr %v56, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"?a9@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  %v173 = alloca [24 x i8], align 8
  %v175 = alloca i32, align 4
  %v176 = alloca ptr, align 8
  %v177 = alloca i32, align 4
  %v178 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  store i32 %a1, ptr %v56, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v55, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v56, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v173, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.9"(ptr %v173)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v175, align 4
  store ptr %v173, ptr %v176, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v177, align 4
  store i32 0, ptr %v178, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v178, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v176, align 8
  %t15 = load i32, ptr %v178, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v178, align 4
  store i32 %t21, ptr %v177, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v178, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v178, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v175, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v177, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?a9@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v183 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v58, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v183, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v183, align 4
  %t2 = load i32, ptr %v183, align 4
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?b1@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  %v179 = alloca [16 x i8], align 8
  %v184 = alloca i32, align 4
  %v185 = alloca ptr, align 8
  %v186 = alloca i32, align 4
  %v187 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  store i32 %a1, ptr %v59, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v58, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v179, ptr align 8 %m0, i64 16, i1 false)
  %t2 = sext i32 7 to i64
  %t3 = mul i64 16, %t2
  %t4 = call i32 @"lambda.10"(ptr %v179)
  %t5 = zext i32 %t4 to i64
  %t6 = add i64 %t3, %t5
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %v184, align 4
  store ptr %v179, ptr %v185, align 8
  %t8 = sub nsw i32 0, 1
  store i32 %t8, ptr %v186, align 4
  store i32 0, ptr %v187, align 4
  br label %L1
L1:
  %t9 = load i32, ptr %v187, align 4
  %t10 = add i32 %t9, 8
  %t11 = zext i32 %t10 to i64
  %t12 = icmp ule i64 %t11, 16
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %v185, align 8
  %t14 = load i32, ptr %v187, align 4
  %t15 = zext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = icmp eq ptr %t17, %t18
  br i1 %t19, label %L5, label %L6
L5:
  %t20 = load i32, ptr %v187, align 4
  store i32 %t20, ptr %v186, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t21 = load i32, ptr %v187, align 4
  %t22 = add i32 %t21, 8
  store i32 %t22, ptr %v187, align 4
  br label %L1
L4:
  %t23 = load i32, ptr %v184, align 4
  %t24 = mul i32 %t23, 100
  %t25 = load i32, ptr %v186, align 4
  %t26 = add i32 %t24, %t25
  ret i32 %t26
}

$"?b1@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v61, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v62, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v61, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?f@S@@QEAAHH@Z"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %v62, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?b2@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %v188 = alloca [24 x i8], align 8
  %v189 = alloca i32, align 4
  %v190 = alloca ptr, align 8
  %v191 = alloca i32, align 4
  %v192 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v61, align 4
  store i32 %a1, ptr %v62, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v61, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v62, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v188, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.11"(ptr %v188)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v189, align 4
  store ptr %v188, ptr %v190, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v191, align 4
  store i32 0, ptr %v192, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v192, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v190, align 8
  %t15 = load i32, ptr %v192, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v192, align 4
  store i32 %t21, ptr %v191, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v192, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v192, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v189, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v191, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?b2@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v65, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %v64, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"?f@S@@QEAAHH@Z"(ptr %t2, i32 %t4)
  %t6 = load ptr, ptr %v65, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?b3@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  %v193 = alloca [24 x i8], align 8
  %v194 = alloca i32, align 4
  %v195 = alloca ptr, align 8
  %v196 = alloca i32, align 4
  %v197 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v64, align 4
  store i32 %a1, ptr %v65, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v64, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v65, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v193, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.12"(ptr %v193)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v194, align 4
  store ptr %v193, ptr %v195, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v196, align 4
  store i32 0, ptr %v197, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v197, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v195, align 8
  %t15 = load i32, ptr %v197, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v197, align 4
  store i32 %t21, ptr %v196, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v197, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v197, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v194, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v196, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?b3@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v67, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v67, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v67, align 8
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?b4@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v198 = alloca [16 x i8], align 8
  %v199 = alloca i32, align 4
  %v200 = alloca ptr, align 8
  %v201 = alloca i32, align 4
  %v202 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v67, align 4
  store i32 %a1, ptr %v68, align 4
  store ptr %v67, ptr %m0, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t0, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v198, ptr align 8 %m0, i64 16, i1 false)
  %t2 = sext i32 7 to i64
  %t3 = mul i64 16, %t2
  %t4 = call i32 @"lambda.13"(ptr %v198)
  %t5 = zext i32 %t4 to i64
  %t6 = add i64 %t3, %t5
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %v199, align 4
  store ptr %v198, ptr %v200, align 8
  %t8 = sub nsw i32 0, 1
  store i32 %t8, ptr %v201, align 4
  store i32 0, ptr %v202, align 4
  br label %L1
L1:
  %t9 = load i32, ptr %v202, align 4
  %t10 = add i32 %t9, 8
  %t11 = zext i32 %t10 to i64
  %t12 = icmp ule i64 %t11, 16
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %v200, align 8
  %t14 = load i32, ptr %v202, align 4
  %t15 = zext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = icmp eq ptr %t17, %t18
  br i1 %t19, label %L5, label %L6
L5:
  %t20 = load i32, ptr %v202, align 4
  store i32 %t20, ptr %v201, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t21 = load i32, ptr %v202, align 4
  %t22 = add i32 %t21, 8
  store i32 %t22, ptr %v202, align 4
  br label %L1
L4:
  %t23 = load i32, ptr %v199, align 4
  %t24 = mul i32 %t23, 100
  %t25 = load i32, ptr %v201, align 4
  %t26 = add i32 %t24, %t25
  ret i32 %t26
}

$"?b4@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v203 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v203, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c1, ptr %v70, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  %t1 = load ptr, ptr %v70, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v203, align 8
  %t6 = icmp ne ptr %t5, null
  %t7 = call i32 @"??$fmt@_NHH@@YAH_NHH@Z"(i1 zeroext %t6, i32 %t4, i32 %t2)
  %t8 = add nsw i32 %t0, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?b5@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %v71 = alloca i32, align 4
  %v203 = alloca i32, align 4
  %v204 = alloca [16 x i8], align 8
  %v205 = alloca i32, align 4
  %v206 = alloca ptr, align 8
  %v207 = alloca i32, align 4
  %v208 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  store i32 %a1, ptr %v71, align 4
  store i32 4, ptr %v203, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %v203, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 12
  %t3 = load i32, ptr %v70, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v204, ptr align 8 %m0, i64 16, i1 false)
  %t5 = sext i32 7 to i64
  %t6 = mul i64 16, %t5
  %t7 = call i32 @"lambda.14"(ptr %v204)
  %t8 = zext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr %v205, align 4
  store ptr %v204, ptr %v206, align 8
  %t11 = sub nsw i32 0, 1
  store i32 %t11, ptr %v207, align 4
  store i32 0, ptr %v208, align 4
  br label %L1
L1:
  %t12 = load i32, ptr %v208, align 4
  %t13 = add i32 %t12, 8
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ule i64 %t14, 16
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v206, align 8
  %t17 = load i32, ptr %v208, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = icmp eq ptr %t20, %t21
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v208, align 4
  store i32 %t23, ptr %v207, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t24 = load i32, ptr %v208, align 4
  %t25 = add i32 %t24, 8
  store i32 %t25, ptr %v208, align 4
  br label %L1
L4:
  %t26 = load i32, ptr %v205, align 4
  %t27 = mul i32 %t26, 100
  %t28 = load i32, ptr %v207, align 4
  %t29 = add i32 %t27, %t28
  ret i32 %t29
}

$"?b5@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v73, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c1, ptr %v74, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  switch i32 %t1, label %L3 [
    i32 7, label %L2
  ]
L2:
  %t2 = load ptr, ptr %v73, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
L3:
  %t4 = load ptr, ptr %v74, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
L1:
  unreachable
}

define linkonce_odr dso_local i32 @"?b6@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  %v74 = alloca i32, align 4
  %v209 = alloca [16 x i8], align 8
  %v210 = alloca i32, align 4
  %v211 = alloca ptr, align 8
  %v212 = alloca i32, align 4
  %v213 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  store i32 %a1, ptr %v74, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %v73, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 12
  %t3 = load i32, ptr %v74, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v209, ptr align 8 %m0, i64 16, i1 false)
  %t5 = sext i32 7 to i64
  %t6 = mul i64 16, %t5
  %t7 = call i32 @"lambda.15"(ptr %v209)
  %t8 = zext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr %v210, align 4
  store ptr %v209, ptr %v211, align 8
  %t11 = sub nsw i32 0, 1
  store i32 %t11, ptr %v212, align 4
  store i32 0, ptr %v213, align 4
  br label %L1
L1:
  %t12 = load i32, ptr %v213, align 4
  %t13 = add i32 %t12, 8
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ule i64 %t14, 16
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v211, align 8
  %t17 = load i32, ptr %v213, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = icmp eq ptr %t20, %t21
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v213, align 4
  store i32 %t23, ptr %v212, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t24 = load i32, ptr %v213, align 4
  %t25 = add i32 %t24, 8
  store i32 %t25, ptr %v213, align 4
  br label %L1
L4:
  %t26 = load i32, ptr %v210, align 4
  %t27 = mul i32 %t26, 100
  %t28 = load i32, ptr %v212, align 4
  %t29 = add i32 %t27, %t28
  ret i32 %t29
}

$"?b6@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v76, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v77, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  br label %L2
L2:
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp sgt i32 %t4, %t6
  br i1 %t7, label %L1, label %L3
L3:
  %t8 = load ptr, ptr %v77, align 8
  %t9 = load i32, ptr %t8, align 4
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?b7@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  %v214 = alloca [24 x i8], align 8
  %v215 = alloca i32, align 4
  %v216 = alloca ptr, align 8
  %v217 = alloca i32, align 4
  %v218 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v76, align 4
  store i32 %a1, ptr %v77, align 4
  store ptr %v76, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v77, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v214, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.16"(ptr %v214)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v215, align 4
  store ptr %v214, ptr %v216, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v217, align 4
  store i32 0, ptr %v218, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v218, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v216, align 8
  %t15 = load i32, ptr %v218, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v218, align 4
  store i32 %t21, ptr %v217, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v218, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v218, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v215, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v217, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?b7@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %v80 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v220 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v80, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v79, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v80, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.18"(ptr %m0)
  store i32 %t1, ptr %v220, align 4
  %t2 = load i32, ptr %v220, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v79, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?b8@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  %v219 = alloca [24 x i8], align 8
  %v221 = alloca i32, align 4
  %v222 = alloca ptr, align 8
  %v223 = alloca i32, align 4
  %v224 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v79, align 4
  store i32 %a1, ptr %v80, align 4
  store ptr %v80, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v79, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v219, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.17"(ptr %v219)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v221, align 4
  store ptr %v219, ptr %v222, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v223, align 4
  store i32 0, ptr %v224, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v224, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v222, align 8
  %t15 = load i32, ptr %v224, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v224, align 4
  store i32 %t21, ptr %v223, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v224, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v224, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v221, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v223, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?b8@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.20"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v227 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v227, align 4
  %t0 = load i32, ptr %v227, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %v226 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v82, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v83, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v226, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load ptr, ptr %v82, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.20"(ptr %v226, i32 %t2)
  %t4 = load ptr, ptr %v83, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?b9@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v82 = alloca i32, align 4
  %v83 = alloca i32, align 4
  %v225 = alloca [24 x i8], align 8
  %v228 = alloca i32, align 4
  %v229 = alloca ptr, align 8
  %v230 = alloca i32, align 4
  %v231 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v82, align 4
  store i32 %a1, ptr %v83, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v82, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v83, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v225, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.19"(ptr %v225)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v228, align 4
  store ptr %v225, ptr %v229, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v230, align 4
  store i32 0, ptr %v231, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v231, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v229, align 8
  %t15 = load i32, ptr %v231, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v231, align 4
  store i32 %t21, ptr %v230, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v231, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v231, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v228, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v230, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?b9@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.22"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v234 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v86, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v234, align 4
  %t0 = load i32, ptr %v234, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v86, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v233 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v86, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v85, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load ptr, ptr %v86, align 8
  store ptr %t1, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v233, ptr align 8 %m0, i64 16, i1 false)
  %t3 = load ptr, ptr %v85, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"lambda.22"(ptr %v233, i32 %t4)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?c1@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v85 = alloca i32, align 4
  %v86 = alloca i32, align 4
  %v232 = alloca [24 x i8], align 8
  %v235 = alloca i32, align 4
  %v236 = alloca ptr, align 8
  %v237 = alloca i32, align 4
  %v238 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v85, align 4
  store i32 %a1, ptr %v86, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v86, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v85, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v232, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.21"(ptr %v232)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v235, align 4
  store ptr %v232, ptr %v236, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v237, align 4
  store i32 0, ptr %v238, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v238, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v236, align 8
  %t15 = load i32, ptr %v238, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v238, align 4
  store i32 %t21, ptr %v237, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v238, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v238, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v235, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v237, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?c1@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v240 = alloca [3 x i32], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v89, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v88, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v240, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v240, align 4
  %t2 = getelementptr inbounds i8, ptr %v240, i64 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v240, i64 8
  %t6 = load ptr, ptr %v88, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v240, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 4
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v240, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = add nsw i32 %t12, %t17
  %t19 = sext i32 2 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %v240, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t18, %t22
  ret i32 %t23
}

define linkonce_odr dso_local i32 @"?c2@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v88 = alloca i32, align 4
  %v89 = alloca i32, align 4
  %v239 = alloca [24 x i8], align 8
  %v241 = alloca i32, align 4
  %v242 = alloca ptr, align 8
  %v243 = alloca i32, align 4
  %v244 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v88, align 4
  store i32 %a1, ptr %v89, align 4
  %t0 = load i32, ptr %v89, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  %t2 = load i32, ptr %v88, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t3, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v239, ptr align 8 %m0, i64 24, i1 false)
  %t5 = sext i32 7 to i64
  %t6 = mul i64 24, %t5
  %t7 = call i32 @"lambda.23"(ptr %v239)
  %t8 = zext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr %v241, align 4
  store ptr %v239, ptr %v242, align 8
  %t11 = sub nsw i32 0, 1
  store i32 %t11, ptr %v243, align 4
  store i32 0, ptr %v244, align 4
  br label %L1
L1:
  %t12 = load i32, ptr %v244, align 4
  %t13 = add i32 %t12, 8
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ule i64 %t14, 24
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v242, align 8
  %t17 = load i32, ptr %v244, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = icmp eq ptr %t20, %t21
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v244, align 4
  store i32 %t23, ptr %v243, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t24 = load i32, ptr %v244, align 4
  %t25 = add i32 %t24, 8
  store i32 %t25, ptr %v244, align 4
  br label %L1
L4:
  %t26 = load i32, ptr %v241, align 4
  %t27 = mul i32 %t26, 100
  %t28 = load i32, ptr %v243, align 4
  %t29 = add i32 %t27, %t28
  ret i32 %t29
}

$"?c2@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.24"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v91, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v91, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?c3@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v91 = alloca i32, align 4
  %v92 = alloca i32, align 4
  %v245 = alloca [16 x i8], align 8
  %v246 = alloca i32, align 4
  %v247 = alloca ptr, align 8
  %v248 = alloca i32, align 4
  %v249 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v91, align 4
  store i32 %a1, ptr %v92, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v91, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v245, ptr align 8 %m0, i64 16, i1 false)
  %t2 = sext i32 7 to i64
  %t3 = mul i64 16, %t2
  %t4 = call i32 @"lambda.24"(ptr %v245)
  %t5 = zext i32 %t4 to i64
  %t6 = add i64 %t3, %t5
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %v246, align 4
  store ptr %v245, ptr %v247, align 8
  %t8 = sub nsw i32 0, 1
  store i32 %t8, ptr %v248, align 4
  store i32 0, ptr %v249, align 4
  br label %L1
L1:
  %t9 = load i32, ptr %v249, align 4
  %t10 = add i32 %t9, 8
  %t11 = zext i32 %t10 to i64
  %t12 = icmp ule i64 %t11, 16
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %v247, align 8
  %t14 = load i32, ptr %v249, align 4
  %t15 = zext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = icmp eq ptr %t17, %t18
  br i1 %t19, label %L5, label %L6
L5:
  %t20 = load i32, ptr %v249, align 4
  store i32 %t20, ptr %v248, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t21 = load i32, ptr %v249, align 4
  %t22 = add i32 %t21, 8
  store i32 %t22, ptr %v249, align 4
  br label %L1
L4:
  %t23 = load i32, ptr %v246, align 4
  %t24 = mul i32 %t23, 100
  %t25 = load i32, ptr %v248, align 4
  %t26 = add i32 %t24, %t25
  ret i32 %t26
}

$"?c3@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.25"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v95, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v95, align 8
  br label %L3
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  br label %L3
L3:
  %t7 = phi ptr [ %t5, %L1 ], [ %t6, %L2 ]
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?c4@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  %v250 = alloca [24 x i8], align 8
  %v251 = alloca i32, align 4
  %v252 = alloca ptr, align 8
  %v253 = alloca i32, align 4
  %v254 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  store ptr %v94, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v95, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v250, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.25"(ptr %v250)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v251, align 4
  store ptr %v250, ptr %v252, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v253, align 4
  store i32 0, ptr %v254, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v254, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v252, align 8
  %t15 = load i32, ptr %v254, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v254, align 4
  store i32 %t21, ptr %v253, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v254, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v254, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v251, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v253, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?c4@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.26"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v97, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v98, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v98, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?c5@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v97 = alloca i32, align 4
  %v98 = alloca i32, align 4
  %v255 = alloca [24 x i8], align 8
  %v256 = alloca i32, align 4
  %v257 = alloca ptr, align 8
  %v258 = alloca i32, align 4
  %v259 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v97, align 4
  store i32 %a1, ptr %v98, align 4
  %t0 = load i32, ptr %v97, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  %t2 = load i32, ptr %v98, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t3, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v255, ptr align 8 %m0, i64 24, i1 false)
  %t5 = sext i32 7 to i64
  %t6 = mul i64 24, %t5
  %t7 = call i32 @"lambda.26"(ptr %v255)
  %t8 = zext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr %v256, align 4
  store ptr %v255, ptr %v257, align 8
  %t11 = sub nsw i32 0, 1
  store i32 %t11, ptr %v258, align 4
  store i32 0, ptr %v259, align 4
  br label %L1
L1:
  %t12 = load i32, ptr %v259, align 4
  %t13 = add i32 %t12, 8
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ule i64 %t14, 24
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v257, align 8
  %t17 = load i32, ptr %v259, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = icmp eq ptr %t20, %t21
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v259, align 4
  store i32 %t23, ptr %v258, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t24 = load i32, ptr %v259, align 4
  %t25 = add i32 %t24, 8
  store i32 %t25, ptr %v259, align 4
  br label %L1
L4:
  %t26 = load i32, ptr %v256, align 4
  %t27 = mul i32 %t26, 100
  %t28 = load i32, ptr %v258, align 4
  %t29 = add i32 %t27, %t28
  ret i32 %t29
}

$"?c5@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.27"(ptr %closure) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %this.addr = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v100, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v101, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v100, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t5 = load ptr, ptr %v101, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %m0
  catchret from %cp3 to label %L4
L4:
  %t7 = load i32, ptr %m0
  ret i32 %t7
L2:
  unreachable
}

define linkonce_odr dso_local i32 @"?c6@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v100 = alloca i32, align 4
  %v101 = alloca i32, align 4
  %v260 = alloca [24 x i8], align 8
  %v261 = alloca i32, align 4
  %v262 = alloca ptr, align 8
  %v263 = alloca i32, align 4
  %v264 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v100, align 4
  store i32 %a1, ptr %v101, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v100, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v101, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v260, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.27"(ptr %v260)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v261, align 4
  store ptr %v260, ptr %v262, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v263, align 4
  store i32 0, ptr %v264, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v264, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v262, align 8
  %t15 = load i32, ptr %v264, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v264, align 4
  store i32 %t21, ptr %v263, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v264, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v264, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v261, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v263, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?c6@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.28"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v104, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v103, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v104, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v103, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v104, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?c7@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v103 = alloca i32, align 4
  %v104 = alloca i32, align 4
  %v265 = alloca [24 x i8], align 8
  %v266 = alloca i32, align 4
  %v267 = alloca ptr, align 8
  %v268 = alloca i32, align 4
  %v269 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v103, align 4
  store i32 %a1, ptr %v104, align 4
  store ptr %v104, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v103, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v265, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.28"(ptr %v265)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v266, align 4
  store ptr %v265, ptr %v267, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v268, align 4
  store i32 0, ptr %v269, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v269, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v267, align 8
  %t15 = load i32, ptr %v269, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v269, align 4
  store i32 %t21, ptr %v268, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v269, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v269, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v266, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v268, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?c7@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.29"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v270 = alloca ptr, align 8
  %v106 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v270, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c1, ptr %v106, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v270, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v106, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?c8@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v106 = alloca i32, align 4
  %v107 = alloca i32, align 4
  %v270 = alloca i32, align 4
  %v271 = alloca [16 x i8], align 8
  %v272 = alloca i32, align 4
  %v273 = alloca ptr, align 8
  %v274 = alloca i32, align 4
  %v275 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v106, align 4
  store i32 %a1, ptr %v107, align 4
  store i32 0, ptr %v270, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %v270, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 12
  %t3 = load i32, ptr %v106, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v271, ptr align 8 %m0, i64 16, i1 false)
  %t5 = sext i32 7 to i64
  %t6 = mul i64 16, %t5
  %t7 = call i32 @"lambda.29"(ptr %v271)
  %t8 = zext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr %v272, align 4
  store ptr %v271, ptr %v273, align 8
  %t11 = sub nsw i32 0, 1
  store i32 %t11, ptr %v274, align 4
  store i32 0, ptr %v275, align 4
  br label %L1
L1:
  %t12 = load i32, ptr %v275, align 4
  %t13 = add i32 %t12, 8
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ule i64 %t14, 16
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v273, align 8
  %t17 = load i32, ptr %v275, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = icmp eq ptr %t20, %t21
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v275, align 4
  store i32 %t23, ptr %v274, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t24 = load i32, ptr %v275, align 4
  %t25 = add i32 %t24, 8
  store i32 %t25, ptr %v275, align 4
  br label %L1
L4:
  %t26 = load i32, ptr %v272, align 4
  %t27 = mul i32 %t26, 100
  %t28 = load i32, ptr %v274, align 4
  %t29 = add i32 %t27, %t28
  ret i32 %t29
}

$"?c8@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.30"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  %v276 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v109, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v276, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v109, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v276, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t1, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?c9@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  %v110 = alloca i32, align 4
  %v276 = alloca i32, align 4
  %v277 = alloca [24 x i8], align 8
  %v278 = alloca i32, align 4
  %v279 = alloca ptr, align 8
  %v280 = alloca i32, align 4
  %v281 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  store i32 %a1, ptr %v110, align 4
  store i32 0, ptr %v276, align 4
  %t0 = load i32, ptr %v109, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  %t2 = load i32, ptr %v276, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t3, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v277, ptr align 8 %m0, i64 24, i1 false)
  %t5 = sext i32 7 to i64
  %t6 = mul i64 24, %t5
  %t7 = call i32 @"lambda.30"(ptr %v277)
  %t8 = zext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr %v278, align 4
  store ptr %v277, ptr %v279, align 8
  %t11 = sub nsw i32 0, 1
  store i32 %t11, ptr %v280, align 4
  store i32 0, ptr %v281, align 4
  br label %L1
L1:
  %t12 = load i32, ptr %v281, align 4
  %t13 = add i32 %t12, 8
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ule i64 %t14, 24
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v279, align 8
  %t17 = load i32, ptr %v281, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = icmp eq ptr %t20, %t21
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v281, align 4
  store i32 %t23, ptr %v280, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t24 = load i32, ptr %v281, align 4
  %t25 = add i32 %t24, 8
  store i32 %t25, ptr %v281, align 4
  br label %L1
L4:
  %t26 = load i32, ptr %v278, align 4
  %t27 = mul i32 %t26, 100
  %t28 = load i32, ptr %v280, align 4
  %t29 = add i32 %t27, %t28
  ret i32 %t29
}

$"?c9@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.31"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v112 = alloca ptr, align 8
  %v113 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v112, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v113, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v112, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?g@S@@QEBAHXZ"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v113, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?d1@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v112 = alloca i32, align 4
  %v113 = alloca i32, align 4
  %v282 = alloca [24 x i8], align 8
  %v283 = alloca i32, align 4
  %v284 = alloca ptr, align 8
  %v285 = alloca i32, align 4
  %v286 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v112, align 4
  store i32 %a1, ptr %v113, align 4
  %t0 = load i32, ptr %v112, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  %t2 = load i32, ptr %v113, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t3, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v282, ptr align 8 %m0, i64 24, i1 false)
  %t5 = sext i32 7 to i64
  %t6 = mul i64 24, %t5
  %t7 = call i32 @"lambda.31"(ptr %v282)
  %t8 = zext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr %v283, align 4
  store ptr %v282, ptr %v284, align 8
  %t11 = sub nsw i32 0, 1
  store i32 %t11, ptr %v285, align 4
  store i32 0, ptr %v286, align 4
  br label %L1
L1:
  %t12 = load i32, ptr %v286, align 4
  %t13 = add i32 %t12, 8
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ule i64 %t14, 24
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v284, align 8
  %t17 = load i32, ptr %v286, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = icmp eq ptr %t20, %t21
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v286, align 4
  store i32 %t23, ptr %v285, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t24 = load i32, ptr %v286, align 4
  %t25 = add i32 %t24, 8
  store i32 %t25, ptr %v286, align 4
  br label %L1
L4:
  %t26 = load i32, ptr %v283, align 4
  %t27 = mul i32 %t26, 100
  %t28 = load i32, ptr %v285, align 4
  %t29 = add i32 %t27, %t28
  ret i32 %t29
}

$"?d1@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.32"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v287 = alloca ptr, align 8
  %v115 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v287, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v115, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v287, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 %t2, 7
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v115, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?d2@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v115 = alloca i32, align 4
  %v116 = alloca i32, align 4
  %v287 = alloca [2 x i32], align 4
  %v288 = alloca [24 x i8], align 8
  %v289 = alloca i32, align 4
  %v290 = alloca ptr, align 8
  %v291 = alloca i32, align 4
  %v292 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v115, align 4
  store i32 %a1, ptr %v116, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v287, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v115, align 4
  store i32 %t0, ptr %v287, align 4
  %t1 = getelementptr inbounds i8, ptr %v287, i64 4
  %t2 = load i32, ptr %v116, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v287, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load i32, ptr %v115, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t5, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v288, ptr align 8 %m0, i64 24, i1 false)
  %t7 = sext i32 7 to i64
  %t8 = mul i64 24, %t7
  %t9 = call i32 @"lambda.32"(ptr %v288)
  %t10 = zext i32 %t9 to i64
  %t11 = add i64 %t8, %t10
  %t12 = trunc i64 %t11 to i32
  store i32 %t12, ptr %v289, align 4
  store ptr %v288, ptr %v290, align 8
  %t13 = sub nsw i32 0, 1
  store i32 %t13, ptr %v291, align 4
  store i32 0, ptr %v292, align 4
  br label %L1
L1:
  %t14 = load i32, ptr %v292, align 4
  %t15 = add i32 %t14, 8
  %t16 = zext i32 %t15 to i64
  %t17 = icmp ule i64 %t16, 24
  br i1 %t17, label %L2, label %L4
L2:
  %t18 = load ptr, ptr %v290, align 8
  %t19 = load i32, ptr %v292, align 4
  %t20 = zext i32 %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load ptr, ptr %t21, align 8
  %t23 = load ptr, ptr %this.addr, align 8
  %t24 = icmp eq ptr %t22, %t23
  br i1 %t24, label %L5, label %L6
L5:
  %t25 = load i32, ptr %v292, align 4
  store i32 %t25, ptr %v291, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t26 = load i32, ptr %v292, align 4
  %t27 = add i32 %t26, 8
  store i32 %t27, ptr %v292, align 4
  br label %L1
L4:
  %t28 = load i32, ptr %v289, align 4
  %t29 = mul i32 %t28, 100
  %t30 = load i32, ptr %v291, align 4
  %t31 = add i32 %t29, %t30
  ret i32 %t31
}

$"?d2@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.33"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v294 = alloca ptr, align 8
  %v295 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v294, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v295, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v294, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v295, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?d3@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v118 = alloca i32, align 4
  %v119 = alloca i32, align 4
  %v293 = alloca [8 x i8], align 4
  %v294 = alloca ptr, align 8
  %v295 = alloca ptr, align 8
  %v296 = alloca [24 x i8], align 8
  %v297 = alloca i32, align 4
  %v298 = alloca ptr, align 8
  %v299 = alloca i32, align 4
  %v300 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v118, align 4
  store i32 %a1, ptr %v119, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  %t1 = load i32, ptr %v118, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = load i32, ptr %v119, align 4
  store i32 %t3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v293, ptr align 4 %t0, i64 8, i1 false)
  store ptr %v293, ptr %v294, align 8
  %t4 = getelementptr inbounds i8, ptr %v293, i64 4
  store ptr %t4, ptr %v295, align 8
  %t5 = load ptr, ptr %v294, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %m0, align 4
  %t7 = getelementptr inbounds i8, ptr %m0, i64 16
  %t8 = load ptr, ptr %v295, align 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t10, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v296, ptr align 8 %m0, i64 24, i1 false)
  %t12 = sext i32 7 to i64
  %t13 = mul i64 24, %t12
  %t14 = call i32 @"lambda.33"(ptr %v296)
  %t15 = zext i32 %t14 to i64
  %t16 = add i64 %t13, %t15
  %t17 = trunc i64 %t16 to i32
  store i32 %t17, ptr %v297, align 4
  store ptr %v296, ptr %v298, align 8
  %t18 = sub nsw i32 0, 1
  store i32 %t18, ptr %v299, align 4
  store i32 0, ptr %v300, align 4
  br label %L1
L1:
  %t19 = load i32, ptr %v300, align 4
  %t20 = add i32 %t19, 8
  %t21 = zext i32 %t20 to i64
  %t22 = icmp ule i64 %t21, 24
  br i1 %t22, label %L2, label %L4
L2:
  %t23 = load ptr, ptr %v298, align 8
  %t24 = load i32, ptr %v300, align 4
  %t25 = zext i32 %t24 to i64
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load ptr, ptr %t26, align 8
  %t28 = load ptr, ptr %this.addr, align 8
  %t29 = icmp eq ptr %t27, %t28
  br i1 %t29, label %L5, label %L6
L5:
  %t30 = load i32, ptr %v300, align 4
  store i32 %t30, ptr %v299, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t31 = load i32, ptr %v300, align 4
  %t32 = add i32 %t31, 8
  store i32 %t32, ptr %v300, align 4
  br label %L1
L4:
  %t33 = load i32, ptr %v297, align 4
  %t34 = mul i32 %t33, 100
  %t35 = load i32, ptr %v299, align 4
  %t36 = add i32 %t34, %t35
  ret i32 %t36
}

$"?d3@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.34"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v302 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v121, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v122, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v302, align 4
  %t2 = load i32, ptr %v302, align 4
  %t3 = load ptr, ptr %v121, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp sgt i32 %t2, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v122, align 8
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
L2:
  ret i32 0
}

define linkonce_odr dso_local i32 @"?d4@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v301 = alloca [24 x i8], align 8
  %v303 = alloca i32, align 4
  %v304 = alloca ptr, align 8
  %v305 = alloca i32, align 4
  %v306 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v121, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v122, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v301, ptr align 8 %m0, i64 24, i1 false)
  %t3 = sext i32 7 to i64
  %t4 = mul i64 24, %t3
  %t5 = call i32 @"lambda.34"(ptr %v301)
  %t6 = zext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v303, align 4
  store ptr %v301, ptr %v304, align 8
  %t9 = sub nsw i32 0, 1
  store i32 %t9, ptr %v305, align 4
  store i32 0, ptr %v306, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v306, align 4
  %t11 = add i32 %t10, 8
  %t12 = zext i32 %t11 to i64
  %t13 = icmp ule i64 %t12, 24
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %v304, align 8
  %t15 = load i32, ptr %v306, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = icmp eq ptr %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v306, align 4
  store i32 %t21, ptr %v305, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v306, align 4
  %t23 = add i32 %t22, 8
  store i32 %t23, ptr %v306, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v303, align 4
  %t25 = mul i32 %t24, 100
  %t26 = load i32, ptr %v305, align 4
  %t27 = add i32 %t25, %t26
  ret i32 %t27
}

$"?d4@S@@QEAAHHH@Z" = comdat any

define internal i32 @"lambda.35"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  %v308 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v125, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v308, i8 0, i64 4, i1 false)
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr %v308, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i8 %t2 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = load ptr, ptr %v125, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?d5@S@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v124 = alloca i32, align 4
  %v125 = alloca i32, align 4
  %v307 = alloca [16 x i8], align 8
  %v309 = alloca i32, align 4
  %v310 = alloca ptr, align 8
  %v311 = alloca i32, align 4
  %v312 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v124, align 4
  store i32 %a1, ptr %v125, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v125, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v307, ptr align 8 %m0, i64 16, i1 false)
  %t2 = sext i32 7 to i64
  %t3 = mul i64 16, %t2
  %t4 = call i32 @"lambda.35"(ptr %v307)
  %t5 = zext i32 %t4 to i64
  %t6 = add i64 %t3, %t5
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %v309, align 4
  store ptr %v307, ptr %v310, align 8
  %t8 = sub nsw i32 0, 1
  store i32 %t8, ptr %v311, align 4
  store i32 0, ptr %v312, align 4
  br label %L1
L1:
  %t9 = load i32, ptr %v312, align 4
  %t10 = add i32 %t9, 8
  %t11 = zext i32 %t10 to i64
  %t12 = icmp ule i64 %t11, 16
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %v310, align 8
  %t14 = load i32, ptr %v312, align 4
  %t15 = zext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = icmp eq ptr %t17, %t18
  br i1 %t19, label %L5, label %L6
L5:
  %t20 = load i32, ptr %v312, align 4
  store i32 %t20, ptr %v311, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t21 = load i32, ptr %v312, align 4
  %t22 = add i32 %t21, 8
  store i32 %t22, ptr %v312, align 4
  br label %L1
L4:
  %t23 = load i32, ptr %v309, align 4
  %t24 = mul i32 %t23, 100
  %t25 = load i32, ptr %v311, align 4
  %t26 = add i32 %t24, %t25
  ret i32 %t26
}

$"?d5@S@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fmt@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v317 = alloca i32, align 4
  %v318 = alloca i32, align 4
  store i32 %a0, ptr %v317, align 4
  store i32 %a1, ptr %v318, align 4
  %t0 = load i32, ptr %v317, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v318, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$fmt@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?f@S@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fmt@_NHH@@YAH_NHH@Z"(i1 zeroext %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v317 = alloca i8, align 1
  %v318 = alloca i32, align 4
  %v319 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v317, align 1
  store i32 %a1, ptr %v318, align 4
  store i32 %a2, ptr %v319, align 4
  %t1 = load i8, ptr %v317, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 0, %t3
  %t5 = load i32, ptr %v318, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr %v319, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??$fmt@_NHH@@YAH_NHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@S@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?g@S@@QEBAHXZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


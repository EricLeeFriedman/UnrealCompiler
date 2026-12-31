target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [132 x i8], align 2
  %v61 = alloca [24 x i8], align 8
  %v62 = alloca i64, align 8
  %v63 = alloca [132 x i8], align 2
  %v64 = alloca [132 x i8], align 2
  %v65 = alloca [132 x i8], align 2
  %v66 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v61, i8 0, i64 24, i1 false)
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v61, align 1
  %t1 = getelementptr inbounds i8, ptr %v61, i64 1
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v61, i64 5
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v61, i64 16
  %t4 = sext i32 3 to i64
  store i64 %t4, ptr %t3, align 8
  %t5 = sext i32 4 to i64
  store i64 %t5, ptr %v62, align 8
  %t6 = call ptr @"??0T5@@QEAA@XZ"(ptr %v63, i32 1)
  %t7 = getelementptr inbounds i8, ptr %v63, i64 8
  %t8 = zext i1 true to i8
  %t9 = load i8, ptr %t7, align 1
  %t10 = and i8 %t9, -2
  %t11 = and i8 %t8, 1
  %t12 = shl i8 %t11, 0
  %t13 = or i8 %t10, %t12
  store i8 %t13, ptr %t7, align 1
  %t14 = getelementptr inbounds i8, ptr %v63, i64 90
  %t15 = trunc i32 5 to i8
  store i8 %t15, ptr %t14, align 1
  %t16 = load ptr, ptr %v63, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = getelementptr inbounds i8, ptr %v63, i64 %t19
  store i32 7, ptr %t20, align 4
  %t21 = load ptr, ptr %v63, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = getelementptr inbounds i8, ptr %v63, i64 %t24
  %t26 = getelementptr inbounds i8, ptr %t25, i64 32
  %t27 = sext i32 9 to i64
  %t28 = trunc i64 %t27 to i56
  %t29 = load i56, ptr %t26, align 1
  %t30 = and i56 %t29, -36028797018963968
  %t31 = and i56 %t28, 36028797018963967
  %t32 = shl i56 %t31, 0
  %t33 = or i56 %t30, %t32
  store i56 %t33, ptr %t26, align 1
  %t34 = getelementptr inbounds i8, ptr %v63, i64 10
  %t35 = sext i32 0 to i64
  %t36 = mul i64 %t35, 40
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  store i32 11, ptr %t37, align 4
  %t38 = getelementptr inbounds i8, ptr %v63, i64 10
  %t39 = sext i32 0 to i64
  %t40 = mul i64 %t39, 40
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = getelementptr inbounds i8, ptr %t41, i64 32
  %t43 = sext i32 13 to i64
  %t44 = trunc i64 %t43 to i56
  %t45 = load i56, ptr %t42, align 1
  %t46 = and i56 %t45, -36028797018963968
  %t47 = and i56 %t44, 36028797018963967
  %t48 = shl i56 %t47, 0
  %t49 = or i56 %t46, %t48
  store i56 %t49, ptr %t42, align 1
  %t50 = getelementptr inbounds i8, ptr %v63, i64 10
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 40
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  store i32 17, ptr %t53, align 4
  %t54 = getelementptr inbounds i8, ptr %v63, i64 10
  %t55 = sext i32 1 to i64
  %t56 = mul i64 %t55, 40
  %t57 = getelementptr inbounds i8, ptr %t54, i64 %t56
  %t58 = getelementptr inbounds i8, ptr %t57, i64 32
  %t59 = sext i32 19 to i64
  %t60 = trunc i64 %t59 to i56
  %t61 = load i56, ptr %t58, align 1
  %t62 = and i56 %t61, -36028797018963968
  %t63 = and i56 %t60, 36028797018963967
  %t64 = shl i56 %t63, 0
  %t65 = or i56 %t62, %t64
  store i56 %t65, ptr %t58, align 1
  %t66 = call ptr @"??0T5@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v63, i32 1)
  call void @"?give@@YA?AUT5@@U1@H@Z"(ptr sret([132 x i8]) align 2 %v64, ptr %m0, i32 2)
  %t67 = call ptr @"??0T5@@QEAA@AEBU0@@Z"(ptr %v65, ptr %v64, i32 1)
  %t68 = sext i32 100 to i64
  %t69 = mul i64 24, %t68
  %t70 = add i64 6, %t69
  %t71 = sext i32 10000 to i64
  %t72 = mul i64 1, %t71
  %t73 = add i64 %t70, %t72
  %t74 = sext i32 100000 to i64
  %t75 = mul i64 2, %t74
  %t76 = add i64 %t73, %t75
  %t77 = sext i32 1000000 to i64
  %t78 = mul i64 2, %t77
  %t79 = add i64 %t76, %t78
  %t80 = sext i32 10000000 to i64
  %t81 = mul i64 1, %t80
  %t82 = add i64 %t79, %t81
  %t83 = trunc i64 %t82 to i32
  store i32 %t83, ptr %v66, align 4
  %t84 = sext i32 3 to i64
  %t85 = mul i64 1, %t84
  %t86 = sext i32 5 to i64
  %t87 = mul i64 1, %t86
  %t88 = add i64 %t85, %t87
  %t89 = sext i32 7 to i64
  %t90 = mul i64 1, %t89
  %t91 = add i64 %t88, %t90
  %t92 = sext i32 11 to i64
  %t93 = mul i64 2, %t92
  %t94 = add i64 %t91, %t93
  %t95 = trunc i64 %t94 to i32
  %t96 = load i32, ptr %v66, align 4
  %t97 = add nsw i32 %t96, %t95
  store i32 %t97, ptr %v66, align 4
  %t98 = load i32, ptr %v66, align 4
  %t99 = getelementptr inbounds i8, ptr %v65, i64 8
  %t100 = load i8, ptr %t99, align 1
  %t101 = trunc i8 %t100 to i1
  %t102 = zext i1 %t101 to i32
  %t103 = add nsw i32 %t98, %t102
  %t104 = getelementptr inbounds i8, ptr %v65, i64 90
  %t105 = load i8, ptr %t104, align 1
  %t106 = sext i8 %t105 to i32
  %t107 = add nsw i32 %t103, %t106
  %t108 = load ptr, ptr %v65, align 8
  %t109 = getelementptr inbounds i8, ptr %t108, i64 4
  %t110 = load i32, ptr %t109, align 4
  %t111 = sext i32 %t110 to i64
  %t112 = getelementptr inbounds i8, ptr %v65, i64 %t111
  %t113 = load i32, ptr %t112, align 4
  %t114 = add nsw i32 %t107, %t113
  %t115 = load ptr, ptr %v65, align 8
  %t116 = getelementptr inbounds i8, ptr %t115, i64 4
  %t117 = load i32, ptr %t116, align 4
  %t118 = sext i32 %t117 to i64
  %t119 = getelementptr inbounds i8, ptr %v65, i64 %t118
  %t120 = getelementptr inbounds i8, ptr %t119, i64 32
  %t121 = load i56, ptr %t120, align 1
  %t122 = trunc i56 %t121 to i55
  %t123 = sext i55 %t122 to i64
  %t124 = trunc i64 %t123 to i32
  %t125 = add nsw i32 %t114, %t124
  %t126 = getelementptr inbounds i8, ptr %v65, i64 10
  %t127 = sext i32 0 to i64
  %t128 = mul i64 %t127, 40
  %t129 = getelementptr inbounds i8, ptr %t126, i64 %t128
  %t130 = load i32, ptr %t129, align 4
  %t131 = add nsw i32 %t125, %t130
  %t132 = getelementptr inbounds i8, ptr %v65, i64 10
  %t133 = sext i32 0 to i64
  %t134 = mul i64 %t133, 40
  %t135 = getelementptr inbounds i8, ptr %t132, i64 %t134
  %t136 = getelementptr inbounds i8, ptr %t135, i64 32
  %t137 = load i56, ptr %t136, align 1
  %t138 = trunc i56 %t137 to i55
  %t139 = sext i55 %t138 to i64
  %t140 = trunc i64 %t139 to i32
  %t141 = add nsw i32 %t131, %t140
  %t142 = getelementptr inbounds i8, ptr %v65, i64 10
  %t143 = sext i32 1 to i64
  %t144 = mul i64 %t143, 40
  %t145 = getelementptr inbounds i8, ptr %t142, i64 %t144
  %t146 = load i32, ptr %t145, align 4
  %t147 = add nsw i32 %t141, %t146
  %t148 = getelementptr inbounds i8, ptr %v65, i64 10
  %t149 = sext i32 1 to i64
  %t150 = mul i64 %t149, 40
  %t151 = getelementptr inbounds i8, ptr %t148, i64 %t150
  %t152 = getelementptr inbounds i8, ptr %t151, i64 32
  %t153 = load i56, ptr %t152, align 1
  %t154 = trunc i56 %t153 to i55
  %t155 = sext i55 %t154 to i64
  %t156 = trunc i64 %t155 to i32
  %t157 = add nsw i32 %t147, %t156
  ret i32 %t157
}

define linkonce_odr dso_local ptr @"??0T5@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8T5@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 92
  br label %L2
L2:
  ret ptr %this
}

$"??0T5@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T5@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8T5@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 92
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t0, ptr align 8 %t5, i64 40, i1 false)
  br label %L2
L2:
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  %t7 = getelementptr inbounds i8, ptr %other, i64 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = trunc i8 %t8 to i1
  %t10 = zext i1 %t9 to i8
  %t11 = load i8, ptr %t6, align 1
  %t12 = and i8 %t11, -2
  %t13 = and i8 %t10, 1
  %t14 = shl i8 %t13, 0
  %t15 = or i8 %t12, %t14
  store i8 %t15, ptr %t6, align 1
  %t16 = getelementptr inbounds i8, ptr %this, i64 10
  %t17 = getelementptr inbounds i8, ptr %other, i64 10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t16, ptr align 1 %t17, i64 80, i1 false)
  %t18 = getelementptr inbounds i8, ptr %this, i64 90
  %t19 = getelementptr inbounds i8, ptr %other, i64 90
  %t20 = load i8, ptr %t19, align 1
  store i8 %t20, ptr %t18, align 1
  ret ptr %this
}

$"??0T5@@QEAA@AEBU0@@Z" = comdat any

define internal void @"?give@@YA?AUT5@@U1@H@Z"(ptr sret([132 x i8]) align 2 %ret, ptr %a0, i32 %a1) {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %a0, ptr %v57, align 8
  store i32 %a1, ptr %v58, align 4
  %t0 = load ptr, ptr %v57, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 90
  %t2 = load i8, ptr %t1, align 1
  %t3 = load i32, ptr %v58, align 4
  %t4 = sext i8 %t2 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = trunc i32 %t5 to i8
  %t7 = load ptr, ptr %v57, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 90
  store i8 %t6, ptr %t8, align 1
  %t9 = load i32, ptr %v58, align 4
  %t10 = load ptr, ptr %v57, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 40
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, %t9
  store i32 %t16, ptr %t14, align 4
  %t17 = load ptr, ptr %v57, align 8
  %t18 = call ptr @"??0T5@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t17, i32 1)
  ret void
}

define linkonce_odr dso_local ptr @"??0T5@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8T5@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 92
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t0, ptr align 8 %t5, i64 40, i1 false)
  br label %L2
L2:
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  %t7 = getelementptr inbounds i8, ptr %other, i64 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = trunc i8 %t8 to i1
  %t10 = zext i1 %t9 to i8
  %t11 = load i8, ptr %t6, align 1
  %t12 = and i8 %t11, -2
  %t13 = and i8 %t10, 1
  %t14 = shl i8 %t13, 0
  %t15 = or i8 %t12, %t14
  store i8 %t15, ptr %t6, align 1
  %t16 = getelementptr inbounds i8, ptr %this, i64 10
  %t17 = getelementptr inbounds i8, ptr %other, i64 10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t16, ptr align 1 %t17, i64 80, i1 false)
  %t18 = getelementptr inbounds i8, ptr %this, i64 90
  %t19 = getelementptr inbounds i8, ptr %other, i64 90
  %t20 = load i8, ptr %t19, align 1
  store i8 %t20, ptr %t18, align 1
  ret ptr %this
}

$"??0T5@@QEAA@$$QEAU0@@Z" = comdat any

$"??_8T5@@7B@" = comdat any

@"??_8T5@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 92], comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


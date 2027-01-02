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
  store i32 7, ptr %t20, align 2
  %t21 = load ptr, ptr %v63, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = getelementptr inbounds i8, ptr %v63, i64 %t24
  %t26 = getelementptr inbounds i8, ptr %t25, i64 32
  %t27 = sext i32 9 to i64
  %t28 = load i64, ptr %t26, align 1
  %t29 = and i64 %t28, -36028797018963968
  %t30 = and i64 %t27, 36028797018963967
  %t31 = shl i64 %t30, 0
  %t32 = or i64 %t29, %t31
  store i64 %t32, ptr %t26, align 1
  %t33 = getelementptr inbounds i8, ptr %v63, i64 10
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 40
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  store i32 11, ptr %t36, align 1
  %t37 = getelementptr inbounds i8, ptr %v63, i64 10
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 40
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  %t41 = getelementptr inbounds i8, ptr %t40, i64 32
  %t42 = sext i32 13 to i64
  %t43 = load i64, ptr %t41, align 1
  %t44 = and i64 %t43, -36028797018963968
  %t45 = and i64 %t42, 36028797018963967
  %t46 = shl i64 %t45, 0
  %t47 = or i64 %t44, %t46
  store i64 %t47, ptr %t41, align 1
  %t48 = getelementptr inbounds i8, ptr %v63, i64 10
  %t49 = sext i32 1 to i64
  %t50 = mul i64 %t49, 40
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  store i32 17, ptr %t51, align 1
  %t52 = getelementptr inbounds i8, ptr %v63, i64 10
  %t53 = sext i32 1 to i64
  %t54 = mul i64 %t53, 40
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = getelementptr inbounds i8, ptr %t55, i64 32
  %t57 = sext i32 19 to i64
  %t58 = load i64, ptr %t56, align 1
  %t59 = and i64 %t58, -36028797018963968
  %t60 = and i64 %t57, 36028797018963967
  %t61 = shl i64 %t60, 0
  %t62 = or i64 %t59, %t61
  store i64 %t62, ptr %t56, align 1
  %t63 = call ptr @"??0T5@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v63, i32 1)
  call void @"?give@@YA?AUT5@@U1@H@Z"(ptr sret([132 x i8]) align 2 %v64, ptr %m0, i32 2)
  %t64 = call ptr @"??0T5@@QEAA@AEBU0@@Z"(ptr %v65, ptr %v64, i32 1)
  %t65 = sext i32 100 to i64
  %t66 = mul i64 24, %t65
  %t67 = add i64 6, %t66
  %t68 = sext i32 10000 to i64
  %t69 = mul i64 1, %t68
  %t70 = add i64 %t67, %t69
  %t71 = sext i32 100000 to i64
  %t72 = mul i64 2, %t71
  %t73 = add i64 %t70, %t72
  %t74 = sext i32 1000000 to i64
  %t75 = mul i64 2, %t74
  %t76 = add i64 %t73, %t75
  %t77 = sext i32 10000000 to i64
  %t78 = mul i64 1, %t77
  %t79 = add i64 %t76, %t78
  %t80 = trunc i64 %t79 to i32
  store i32 %t80, ptr %v66, align 4
  %t81 = sext i32 3 to i64
  %t82 = mul i64 1, %t81
  %t83 = sext i32 5 to i64
  %t84 = mul i64 1, %t83
  %t85 = add i64 %t82, %t84
  %t86 = sext i32 7 to i64
  %t87 = mul i64 1, %t86
  %t88 = add i64 %t85, %t87
  %t89 = sext i32 11 to i64
  %t90 = mul i64 2, %t89
  %t91 = add i64 %t88, %t90
  %t92 = trunc i64 %t91 to i32
  %t93 = load i32, ptr %v66, align 4
  %t94 = add nsw i32 %t93, %t92
  store i32 %t94, ptr %v66, align 4
  %t95 = load i32, ptr %v66, align 4
  %t96 = getelementptr inbounds i8, ptr %v65, i64 8
  %t97 = load i8, ptr %t96, align 1
  %t98 = trunc i8 %t97 to i1
  %t99 = zext i1 %t98 to i32
  %t100 = add nsw i32 %t95, %t99
  %t101 = getelementptr inbounds i8, ptr %v65, i64 90
  %t102 = load i8, ptr %t101, align 1
  %t103 = sext i8 %t102 to i32
  %t104 = add nsw i32 %t100, %t103
  %t105 = load ptr, ptr %v65, align 8
  %t106 = getelementptr inbounds i8, ptr %t105, i64 4
  %t107 = load i32, ptr %t106, align 4
  %t108 = sext i32 %t107 to i64
  %t109 = getelementptr inbounds i8, ptr %v65, i64 %t108
  %t110 = load i32, ptr %t109, align 2
  %t111 = add nsw i32 %t104, %t110
  %t112 = load ptr, ptr %v65, align 8
  %t113 = getelementptr inbounds i8, ptr %t112, i64 4
  %t114 = load i32, ptr %t113, align 4
  %t115 = sext i32 %t114 to i64
  %t116 = getelementptr inbounds i8, ptr %v65, i64 %t115
  %t117 = getelementptr inbounds i8, ptr %t116, i64 32
  %t118 = load i56, ptr %t117, align 1
  %t119 = trunc i56 %t118 to i55
  %t120 = sext i55 %t119 to i64
  %t121 = trunc i64 %t120 to i32
  %t122 = add nsw i32 %t111, %t121
  %t123 = getelementptr inbounds i8, ptr %v65, i64 10
  %t124 = sext i32 0 to i64
  %t125 = mul i64 %t124, 40
  %t126 = getelementptr inbounds i8, ptr %t123, i64 %t125
  %t127 = load i32, ptr %t126, align 1
  %t128 = add nsw i32 %t122, %t127
  %t129 = getelementptr inbounds i8, ptr %v65, i64 10
  %t130 = sext i32 0 to i64
  %t131 = mul i64 %t130, 40
  %t132 = getelementptr inbounds i8, ptr %t129, i64 %t131
  %t133 = getelementptr inbounds i8, ptr %t132, i64 32
  %t134 = load i56, ptr %t133, align 1
  %t135 = trunc i56 %t134 to i55
  %t136 = sext i55 %t135 to i64
  %t137 = trunc i64 %t136 to i32
  %t138 = add nsw i32 %t128, %t137
  %t139 = getelementptr inbounds i8, ptr %v65, i64 10
  %t140 = sext i32 1 to i64
  %t141 = mul i64 %t140, 40
  %t142 = getelementptr inbounds i8, ptr %t139, i64 %t141
  %t143 = load i32, ptr %t142, align 1
  %t144 = add nsw i32 %t138, %t143
  %t145 = getelementptr inbounds i8, ptr %v65, i64 10
  %t146 = sext i32 1 to i64
  %t147 = mul i64 %t146, 40
  %t148 = getelementptr inbounds i8, ptr %t145, i64 %t147
  %t149 = getelementptr inbounds i8, ptr %t148, i64 32
  %t150 = load i56, ptr %t149, align 1
  %t151 = trunc i56 %t150 to i55
  %t152 = sext i55 %t151 to i64
  %t153 = trunc i64 %t152 to i32
  %t154 = add nsw i32 %t144, %t153
  ret i32 %t154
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
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %t6, ptr align 2 %t7, i64 83, i1 false)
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
  %t15 = load i32, ptr %t14, align 1
  %t16 = add nsw i32 %t15, %t9
  store i32 %t16, ptr %t14, align 1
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
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %t6, ptr align 2 %t7, i64 83, i1 false)
  ret ptr %this
}

$"??0T5@@QEAA@$$QEAU0@@Z" = comdat any

$"??_8T5@@7B@" = comdat any

@"??_8T5@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 92], comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


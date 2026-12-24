target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca <4 x float>, align 16
  %v23 = alloca <4 x float>, align 16
  %v24 = alloca <4 x float>, align 16
  %v25 = alloca <2 x double>, align 16
  %v26 = alloca <2 x double>, align 16
  %v27 = alloca i32, align 4
  %v28 = alloca <4 x float>, align 16
  %v29 = alloca <2 x double>, align 16
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store <4 x float> zeroinitializer, ptr %v22, align 1
  store float 0x3FF8000000000000, ptr %v22, align 4
  %t0 = getelementptr inbounds i8, ptr %v22, i64 4
  store float 0x4000000000000000, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v22, i64 8
  store float 0x4008000000000000, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v22, i64 12
  store float 0x4010000000000000, ptr %t2, align 4
  store <4 x float> zeroinitializer, ptr %v23, align 1
  store float 0x4004000000000000, ptr %v23, align 4
  %t3 = getelementptr inbounds i8, ptr %v23, i64 4
  store float 0x4022000000000000, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v23, i64 8
  store float 0x4022000000000000, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v23, i64 12
  store float 0x4022000000000000, ptr %t5, align 4
  store <4 x float> zeroinitializer, ptr %v24, align 1
  store float 0x7FF8000000000000, ptr %v24, align 4
  %t6 = getelementptr inbounds i8, ptr %v24, i64 4
  store float 0x4000000000000000, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v24, i64 8
  store float 0x4008000000000000, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v24, i64 12
  store float 0x4010000000000000, ptr %t8, align 4
  store <2 x double> zeroinitializer, ptr %v25, align 1
  store double 0x3FF4000000000000, ptr %v25, align 8
  %t9 = getelementptr inbounds i8, ptr %v25, i64 8
  store double 0x4008000000000000, ptr %t9, align 8
  store <2 x double> zeroinitializer, ptr %v26, align 1
  store double 0x3FF4000000000000, ptr %v26, align 8
  %t10 = getelementptr inbounds i8, ptr %v26, i64 8
  store double 0x401C000000000000, ptr %t10, align 8
  %t11 = load <4 x float>, ptr %v22, align 1
  %t12 = load <4 x float>, ptr %v23, align 1
  %t13 = call <4 x float> @llvm.x86.sse.cmp.ss(<4 x float> %t11, <4 x float> %t12, i8 1)
  %t14 = call i32 @"?lanes@@YAHT__m128@@@Z"(<4 x float> %t13)
  %t15 = load <4 x float>, ptr %v23, align 1
  %t16 = load <4 x float>, ptr %v22, align 1
  %t17 = call <4 x float> @llvm.x86.sse.cmp.ss(<4 x float> %t15, <4 x float> %t16, i8 2)
  %t18 = call i32 @"?lanes@@YAHT__m128@@@Z"(<4 x float> %t17)
  %t19 = mul nsw i32 %t18, 8
  %t20 = add nsw i32 %t14, %t19
  %t21 = load <4 x float>, ptr %v24, align 1
  %t22 = load <4 x float>, ptr %v22, align 1
  %t23 = call <4 x float> @llvm.x86.sse.cmp.ss(<4 x float> %t21, <4 x float> %t22, i8 3)
  %t24 = call i32 @"?lanes@@YAHT__m128@@@Z"(<4 x float> %t23)
  %t25 = mul nsw i32 %t24, 64
  %t26 = add nsw i32 %t20, %t25
  %t27 = load <4 x float>, ptr %v22, align 1
  %t28 = load <4 x float>, ptr %v23, align 1
  %t29 = call <4 x float> @llvm.x86.sse.cmp.ss(<4 x float> %t27, <4 x float> %t28, i8 5)
  %t30 = call i32 @"?lanes@@YAHT__m128@@@Z"(<4 x float> %t29)
  %t31 = mul nsw i32 %t30, 512
  %t32 = add nsw i32 %t26, %t31
  %t33 = load <2 x double>, ptr %v25, align 1
  %t34 = load <2 x double>, ptr %v26, align 1
  %t35 = call <2 x double> @llvm.x86.sse2.cmp.sd(<2 x double> %t33, <2 x double> %t34, i8 0)
  %t36 = call i32 @"?lanes2@@YAHU__m128d@@@Z"(<2 x double> %t35)
  %t37 = mul nsw i32 %t36, 4096
  %t38 = add nsw i32 %t32, %t37
  %t39 = load <2 x double>, ptr %v25, align 1
  %t40 = load <2 x double>, ptr %v26, align 1
  %t41 = call <2 x double> @llvm.x86.sse2.cmp.sd(<2 x double> %t39, <2 x double> %t40, i8 4)
  %t42 = call i32 @"?lanes2@@YAHU__m128d@@@Z"(<2 x double> %t41)
  %t43 = mul nsw i32 %t42, 16384
  %t44 = add nsw i32 %t38, %t43
  store i32 %t44, ptr %v27, align 4
  %t45 = load <4 x float>, ptr %v23, align 1
  %t46 = load <4 x float>, ptr %v22, align 1
  %t47 = call <4 x float> @llvm.x86.sse41.round.ss(<4 x float> %t45, <4 x float> %t46, i32 1)
  store <4 x float> %t47, ptr %v28, align 1
  %t48 = load <2 x double>, ptr %v25, align 1
  %t49 = load <2 x double>, ptr %v26, align 1
  %t50 = call <2 x double> @llvm.x86.sse41.round.sd(<2 x double> %t48, <2 x double> %t49, i32 2)
  store <2 x double> %t50, ptr %v29, align 1
  %t51 = sext i32 0 to i64
  %t52 = mul i64 %t51, 4
  %t53 = getelementptr inbounds i8, ptr %v28, i64 %t52
  %t54 = load float, ptr %t53, align 4
  %t55 = fptosi float %t54 to i32
  %t56 = mul nsw i32 %t55, 10
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 4
  %t59 = getelementptr inbounds i8, ptr %v28, i64 %t58
  %t60 = load float, ptr %t59, align 4
  %t61 = fptosi float %t60 to i32
  %t62 = add nsw i32 %t56, %t61
  %t63 = sext i32 0 to i64
  %t64 = mul i64 %t63, 8
  %t65 = getelementptr inbounds i8, ptr %v29, i64 %t64
  %t66 = load double, ptr %t65, align 8
  %t67 = sitofp i32 100 to double
  %t68 = fmul double %t66, %t67
  %t69 = fptosi double %t68 to i32
  %t70 = add nsw i32 %t62, %t69
  %t71 = sext i32 1 to i64
  %t72 = mul i64 %t71, 8
  %t73 = getelementptr inbounds i8, ptr %v29, i64 %t72
  %t74 = load double, ptr %t73, align 8
  %t75 = fptosi double %t74 to i32
  %t76 = mul nsw i32 %t75, 1000
  %t77 = add nsw i32 %t70, %t76
  store i32 %t77, ptr %v30, align 4
  %t78 = load <4 x float>, ptr %v22, align 1
  %t79 = load <4 x float>, ptr %v23, align 1
  %t80 = call i32 @llvm.x86.sse.comilt.ss(<4 x float> %t78, <4 x float> %t79)
  %t81 = load <4 x float>, ptr %v22, align 1
  %t82 = load <4 x float>, ptr %v23, align 1
  %t83 = call i32 @llvm.x86.sse.comigt.ss(<4 x float> %t81, <4 x float> %t82)
  %t84 = mul nsw i32 %t83, 2
  %t85 = add nsw i32 %t80, %t84
  %t86 = load <4 x float>, ptr %v22, align 1
  %t87 = load <4 x float>, ptr %v22, align 1
  %t88 = call i32 @llvm.x86.sse.ucomieq.ss(<4 x float> %t86, <4 x float> %t87)
  %t89 = mul nsw i32 %t88, 4
  %t90 = add nsw i32 %t85, %t89
  %t91 = load <4 x float>, ptr %v24, align 1
  %t92 = load <4 x float>, ptr %v22, align 1
  %t93 = call i32 @llvm.x86.sse.ucomineq.ss(<4 x float> %t91, <4 x float> %t92)
  %t94 = mul nsw i32 %t93, 8
  %t95 = add nsw i32 %t90, %t94
  %t96 = load <2 x double>, ptr %v25, align 1
  %t97 = load <2 x double>, ptr %v26, align 1
  %t98 = call i32 @llvm.x86.sse2.comieq.sd(<2 x double> %t96, <2 x double> %t97)
  %t99 = mul nsw i32 %t98, 16
  %t100 = add nsw i32 %t95, %t99
  %t101 = load <2 x double>, ptr %v26, align 1
  %t102 = load <2 x double>, ptr %v25, align 1
  %t103 = call i32 @llvm.x86.sse2.ucomilt.sd(<2 x double> %t101, <2 x double> %t102)
  %t104 = mul nsw i32 %t103, 32
  %t105 = add nsw i32 %t100, %t104
  %t106 = load <2 x double>, ptr %v25, align 1
  %t107 = load <2 x double>, ptr %v26, align 1
  %t108 = call i32 @llvm.x86.sse2.comige.sd(<2 x double> %t106, <2 x double> %t107)
  %t109 = mul nsw i32 %t108, 64
  %t110 = add nsw i32 %t105, %t109
  store i32 %t110, ptr %v31, align 4
  %t111 = load i32, ptr %v27, align 4
  %t112 = load i32, ptr %v30, align 4
  %t113 = shl i32 %t112, 8
  %t114 = xor i32 %t111, %t113
  %t115 = load i32, ptr %v31, align 4
  %t116 = shl i32 %t115, 22
  %t117 = xor i32 %t114, %t116
  ret i32 %t117
}

define internal i32 @"?lanes@@YAHT__m128@@@Z"(<4 x float> %a0) {
L0:
  %v15 = alloca <4 x float>, align 16
  %v17 = alloca <4 x i32>, align 16
  store <4 x float> %a0, ptr %v15, align 1
  %t0 = load <4 x float>, ptr %v15, align 1
  %t1 = bitcast <4 x float> %t0 to <4 x i32>
  store <4 x i32> %t1, ptr %v17, align 1
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v17, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v17, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp eq i32 %t11, 1073741824
  br i1 %t12, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t13 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t14 = add nsw i32 %t7, %t13
  %t15 = sext i32 3 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v17, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = icmp eq i32 %t18, 1082130432
  br i1 %t19, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t20 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t21 = add nsw i32 %t14, %t20
  ret i32 %t21
}

define internal i32 @"?lanes2@@YAHU__m128d@@@Z"(<2 x double> %a0) {
L0:
  %v18 = alloca <2 x double>, align 16
  %v20 = alloca <2 x i64>, align 16
  store <2 x double> %a0, ptr %v18, align 1
  %t0 = load <2 x double>, ptr %v18, align 1
  %t1 = bitcast <2 x double> %t0 to <2 x i64>
  store <2 x i64> %t1, ptr %v20, align 1
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %v20, i64 %t3
  %t5 = load i64, ptr %t4, align 8
  %t6 = sext i32 0 to i64
  %t7 = icmp ne i64 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %v20, i64 %t10
  %t12 = load i64, ptr %t11, align 8
  %t13 = icmp eq i64 %t12, 4613937818241073152
  br i1 %t13, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t14 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t15 = add nsw i32 %t8, %t14
  ret i32 %t15
}

declare <4 x float> @llvm.x86.sse.cmp.ss(<4 x float>, <4 x float>, i8)

declare <2 x double> @llvm.x86.sse2.cmp.sd(<2 x double>, <2 x double>, i8)

declare <4 x float> @llvm.x86.sse41.round.ss(<4 x float>, <4 x float>, i32)

declare <2 x double> @llvm.x86.sse41.round.sd(<2 x double>, <2 x double>, i32)

declare i32 @llvm.x86.sse.comilt.ss(<4 x float>, <4 x float>)

declare i32 @llvm.x86.sse.comigt.ss(<4 x float>, <4 x float>)

declare i32 @llvm.x86.sse.ucomieq.ss(<4 x float>, <4 x float>)

declare i32 @llvm.x86.sse.ucomineq.ss(<4 x float>, <4 x float>)

declare i32 @llvm.x86.sse2.comieq.sd(<2 x double>, <2 x double>)

declare i32 @llvm.x86.sse2.ucomilt.sd(<2 x double>, <2 x double>)

declare i32 @llvm.x86.sse2.comige.sd(<2 x double>, <2 x double>)


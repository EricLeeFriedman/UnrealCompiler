target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca <4 x float>, align 16
  %v31 = alloca <8 x i16>, align 16
  %v32 = alloca <4 x float>, align 16
  %v33 = alloca <8 x i16>, align 16
  %v34 = alloca <8 x i16>, align 16
  %v35 = alloca <4 x i32>, align 16
  %v36 = alloca <8 x i16>, align 16
  %v37 = alloca <8 x i16>, align 16
  %v38 = alloca <2 x i64>, align 16
  %v39 = alloca <2 x i64>, align 16
  %v40 = alloca <2 x i64>, align 16
  %v41 = alloca <16 x i8>, align 16
  %v42 = alloca <16 x i8>, align 16
  %v43 = alloca <4 x i32>, align 16
  %v44 = alloca i32, align 4
  store <4 x float> zeroinitializer, ptr %v30, align 1
  store float 0x3FF8000000000000, ptr %v30, align 4
  %t0 = fneg float 0x4000000000000000
  %t1 = getelementptr inbounds i8, ptr %v30, i64 4
  store float %t0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v30, i64 8
  store float 0x3FD0000000000000, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v30, i64 12
  store float 0x4020000000000000, ptr %t3, align 4
  %t4 = load <4 x float>, ptr %v30, align 1
  %t5 = call <8 x i16> @"?cvtps@@YA?AT?$__vector@F$07@__clang@@T__m128@@@Z"(<4 x float> %t4)
  store <8 x i16> %t5, ptr %v31, align 1
  %t6 = load <8 x i16>, ptr %v31, align 1
  %t7 = call <4 x float> @"?cvtph@@YA?AT__m128@@T?$__vector@F$07@__clang@@@Z"(<8 x i16> %t6)
  store <4 x float> %t7, ptr %v32, align 1
  store <8 x i16> zeroinitializer, ptr %v33, align 1
  %t8 = trunc i32 1 to i16
  store i16 %t8, ptr %v33, align 2
  %t9 = trunc i32 2 to i16
  %t10 = getelementptr inbounds i8, ptr %v33, i64 2
  store i16 %t9, ptr %t10, align 2
  %t11 = trunc i32 3 to i16
  %t12 = getelementptr inbounds i8, ptr %v33, i64 4
  store i16 %t11, ptr %t12, align 2
  %t13 = trunc i32 4 to i16
  %t14 = getelementptr inbounds i8, ptr %v33, i64 6
  store i16 %t13, ptr %t14, align 2
  %t15 = trunc i32 5 to i16
  %t16 = getelementptr inbounds i8, ptr %v33, i64 8
  store i16 %t15, ptr %t16, align 2
  %t17 = trunc i32 6 to i16
  %t18 = getelementptr inbounds i8, ptr %v33, i64 10
  store i16 %t17, ptr %t18, align 2
  %t19 = trunc i32 7 to i16
  %t20 = getelementptr inbounds i8, ptr %v33, i64 12
  store i16 %t19, ptr %t20, align 2
  %t21 = trunc i32 8 to i16
  %t22 = getelementptr inbounds i8, ptr %v33, i64 14
  store i16 %t21, ptr %t22, align 2
  store <8 x i16> zeroinitializer, ptr %v34, align 1
  %t23 = trunc i32 9 to i16
  store i16 %t23, ptr %v34, align 2
  %t24 = trunc i32 10 to i16
  %t25 = getelementptr inbounds i8, ptr %v34, i64 2
  store i16 %t24, ptr %t25, align 2
  %t26 = trunc i32 11 to i16
  %t27 = getelementptr inbounds i8, ptr %v34, i64 4
  store i16 %t26, ptr %t27, align 2
  %t28 = trunc i32 12 to i16
  %t29 = getelementptr inbounds i8, ptr %v34, i64 6
  store i16 %t28, ptr %t29, align 2
  %t30 = trunc i32 13 to i16
  %t31 = getelementptr inbounds i8, ptr %v34, i64 8
  store i16 %t30, ptr %t31, align 2
  %t32 = trunc i32 14 to i16
  %t33 = getelementptr inbounds i8, ptr %v34, i64 10
  store i16 %t32, ptr %t33, align 2
  %t34 = trunc i32 15 to i16
  %t35 = getelementptr inbounds i8, ptr %v34, i64 12
  store i16 %t34, ptr %t35, align 2
  %t36 = trunc i32 16 to i16
  %t37 = getelementptr inbounds i8, ptr %v34, i64 14
  store i16 %t36, ptr %t37, align 2
  %t38 = load <8 x i16>, ptr %v33, align 1
  %t39 = load <8 x i16>, ptr %v34, align 1
  %t40 = call <4 x i32> @llvm.x86.sse2.pmadd.wd(<8 x i16> %t38, <8 x i16> %t39)
  store <4 x i32> %t40, ptr %v35, align 1
  store <8 x i16> zeroinitializer, ptr %v36, align 1
  %t41 = trunc i32 4096 to i16
  store i16 %t41, ptr %v36, align 2
  %t42 = trunc i32 8192 to i16
  %t43 = getelementptr inbounds i8, ptr %v36, i64 2
  store i16 %t42, ptr %t43, align 2
  %t44 = sub nsw i32 0, 12288
  %t45 = trunc i32 %t44 to i16
  %t46 = getelementptr inbounds i8, ptr %v36, i64 4
  store i16 %t45, ptr %t46, align 2
  %t47 = trunc i32 16384 to i16
  %t48 = getelementptr inbounds i8, ptr %v36, i64 6
  store i16 %t47, ptr %t48, align 2
  %t49 = trunc i32 20480 to i16
  %t50 = getelementptr inbounds i8, ptr %v36, i64 8
  store i16 %t49, ptr %t50, align 2
  %t51 = trunc i32 24576 to i16
  %t52 = getelementptr inbounds i8, ptr %v36, i64 10
  store i16 %t51, ptr %t52, align 2
  %t53 = trunc i32 28672 to i16
  %t54 = getelementptr inbounds i8, ptr %v36, i64 12
  store i16 %t53, ptr %t54, align 2
  %t55 = sub nsw i32 0, 32768
  %t56 = trunc i32 %t55 to i16
  %t57 = getelementptr inbounds i8, ptr %v36, i64 14
  store i16 %t56, ptr %t57, align 2
  %t58 = load <8 x i16>, ptr %v36, align 1
  %t59 = load <8 x i16>, ptr %v36, align 1
  %t60 = call <8 x i16> @llvm.x86.sse2.pmulhu.w(<8 x i16> %t58, <8 x i16> %t59)
  store <8 x i16> %t60, ptr %v37, align 1
  %t61 = load <8 x i16>, ptr %v33, align 1
  %t62 = bitcast <8 x i16> %t61 to <2 x i64>
  store <2 x i64> %t62, ptr %v38, align 1
  %t63 = load <2 x i64>, ptr %v38, align 1
  %t64 = bitcast <2 x i64> %t63 to <16 x i8>
  %t65 = shufflevector <16 x i8> %t64, <16 x i8> zeroinitializer, <16 x i32> <i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 29, i32 30, i32 31>
  %t66 = bitcast <16 x i8> %t65 to <2 x i64>
  store <2 x i64> %t66, ptr %v39, align 1
  %t67 = load <2 x i64>, ptr %v38, align 1
  %t68 = bitcast <2 x i64> %t67 to <16 x i8>
  %t69 = shufflevector <16 x i8> %t68, <16 x i8> zeroinitializer, <16 x i32> <i32 16, i32 17, i32 18, i32 19, i32 20, i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10>
  %t70 = bitcast <16 x i8> %t69 to <2 x i64>
  store <2 x i64> %t70, ptr %v40, align 1
  store <16 x i8> zeroinitializer, ptr %v41, align 1
  store i8 97, ptr %v41, align 1
  %t71 = getelementptr inbounds i8, ptr %v41, i64 1
  store i8 98, ptr %t71, align 1
  %t72 = getelementptr inbounds i8, ptr %v41, i64 2
  store i8 99, ptr %t72, align 1
  %t73 = trunc i32 0 to i8
  %t74 = getelementptr inbounds i8, ptr %v41, i64 3
  store i8 %t73, ptr %t74, align 1
  store <16 x i8> zeroinitializer, ptr %v42, align 1
  store i8 120, ptr %v42, align 1
  %t75 = getelementptr inbounds i8, ptr %v42, i64 1
  store i8 98, ptr %t75, align 1
  %t76 = trunc i32 0 to i8
  %t77 = getelementptr inbounds i8, ptr %v42, i64 2
  store i8 %t76, ptr %t77, align 1
  %t78 = load <8 x i16>, ptr %v34, align 1
  %t79 = bitcast <8 x i16> %t78 to <4 x i32>
  %t80 = load <8 x i16>, ptr %v33, align 1
  %t81 = bitcast <8 x i16> %t80 to <4 x i32>
  %t82 = call <4 x i32> @"?sha@@YA?AT?$__vector@H$03@__clang@@T12@0@Z"(<4 x i32> %t81, <4 x i32> %t79)
  store <4 x i32> %t82, ptr %v43, align 1
  %t83 = sext i32 0 to i64
  %t84 = mul i64 %t83, 4
  %t85 = getelementptr inbounds i8, ptr %v32, i64 %t84
  %t86 = load float, ptr %t85, align 4
  %t87 = fptosi float %t86 to i32
  %t88 = mul nsw i32 %t87, 2
  %t89 = sext i32 3 to i64
  %t90 = mul i64 %t89, 4
  %t91 = getelementptr inbounds i8, ptr %v32, i64 %t90
  %t92 = load float, ptr %t91, align 4
  %t93 = fptosi float %t92 to i32
  %t94 = add nsw i32 %t88, %t93
  %t95 = sext i32 1 to i64
  %t96 = mul i64 %t95, 4
  %t97 = getelementptr inbounds i8, ptr %v35, i64 %t96
  %t98 = load i32, ptr %t97, align 4
  %t99 = add nsw i32 %t94, %t98
  %t100 = load <8 x i16>, ptr %v37, align 1
  %t101 = extractelement <8 x i16> %t100, i64 7
  %t102 = sext i16 %t101 to i32
  %t103 = add nsw i32 %t99, %t102
  %t104 = sext i32 0 to i64
  %t105 = mul i64 %t104, 8
  %t106 = getelementptr inbounds i8, ptr %v39, i64 %t105
  %t107 = load i64, ptr %t106, align 8
  %t108 = sext i32 255 to i64
  %t109 = and i64 %t107, %t108
  %t110 = trunc i64 %t109 to i32
  %t111 = add nsw i32 %t103, %t110
  %t112 = sext i32 0 to i64
  %t113 = mul i64 %t112, 8
  %t114 = getelementptr inbounds i8, ptr %v40, i64 %t113
  %t115 = load i64, ptr %t114, align 8
  %t116 = sext i32 40 to i64
  %t117 = ashr i64 %t115, %t116
  %t118 = sext i32 255 to i64
  %t119 = and i64 %t117, %t118
  %t120 = trunc i64 %t119 to i32
  %t121 = add nsw i32 %t111, %t120
  %t122 = load <16 x i8>, ptr %v42, align 1
  %t123 = load <16 x i8>, ptr %v41, align 1
  %t124 = call i32 @"?cmpc@@YAHT?$__vector@D$0BA@@__clang@@0@Z"(<16 x i8> %t123, <16 x i8> %t122)
  %t125 = add nsw i32 %t121, %t124
  %t126 = load <2 x i64>, ptr %v38, align 1
  %t127 = load <2 x i64>, ptr %v38, align 1
  %t128 = call i32 @"?testz@@YAHT__m128i@@0@Z"(<2 x i64> %t127, <2 x i64> %t126)
  %t129 = mul nsw i32 %t128, 3
  %t130 = add nsw i32 %t125, %t129
  %t131 = sext i32 0 to i64
  %t132 = mul i64 %t131, 4
  %t133 = getelementptr inbounds i8, ptr %v43, i64 %t132
  %t134 = load i32, ptr %t133, align 4
  %t135 = and i32 %t134, 7
  %t136 = add nsw i32 %t130, %t135
  store i32 %t136, ptr %v44, align 4
  %t137 = load i32, ptr %v44, align 4
  ret i32 %t137
}

define internal <8 x i16> @"?cvtps@@YA?AT?$__vector@F$07@__clang@@T__m128@@@Z"(<4 x float> %a0) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+f16c" {
L0:
  %v18 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v18, align 1
  %t0 = load <4 x float>, ptr %v18, align 1
  %t1 = call <8 x i16> @llvm.x86.vcvtps2ph.128(<4 x float> %t0, i32 0)
  ret <8 x i16> %t1
}

define internal <4 x float> @"?cvtph@@YA?AT__m128@@T?$__vector@F$07@__clang@@@Z"(<8 x i16> %a0) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+f16c" {
L0:
  %v16 = alloca <8 x i16>, align 16
  store <8 x i16> %a0, ptr %v16, align 1
  %t0 = load <8 x i16>, ptr %v16, align 1
  %t1 = shufflevector <8 x i16> %t0, <8 x i16> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %t2 = bitcast <4 x i16> %t1 to <4 x half>
  %t3 = fpext <4 x half> %t2 to <4 x float>
  ret <4 x float> %t3
}

define internal <4 x i32> @"?sha@@YA?AT?$__vector@H$03@__clang@@T12@0@Z"(<4 x i32> %a0, <4 x i32> %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sha" {
L0:
  %v26 = alloca <4 x i32>, align 16
  %v27 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v26, align 1
  store <4 x i32> %a1, ptr %v27, align 1
  %t0 = load <4 x i32>, ptr %v26, align 1
  %t1 = load <4 x i32>, ptr %v27, align 1
  %t2 = call <4 x i32> @llvm.x86.sha1rnds4(<4 x i32> %t0, <4 x i32> %t1, i8 1)
  ret <4 x i32> %t2
}

define internal i32 @"?cmpc@@YAHT?$__vector@D$0BA@@__clang@@0@Z"(<16 x i8> %a0, <16 x i8> %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sse4.2" {
L0:
  %v20 = alloca <16 x i8>, align 16
  %v21 = alloca <16 x i8>, align 16
  store <16 x i8> %a0, ptr %v20, align 1
  store <16 x i8> %a1, ptr %v21, align 1
  %t0 = load <16 x i8>, ptr %v20, align 1
  %t1 = load <16 x i8>, ptr %v21, align 1
  %t2 = call i32 @llvm.x86.sse42.pcmpistric128(<16 x i8> %t0, <16 x i8> %t1, i8 12)
  ret i32 %t2
}

define internal i32 @"?testz@@YAHT__m128i@@0@Z"(<2 x i64> %a0, <2 x i64> %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sse4.1" {
L0:
  %v23 = alloca <2 x i64>, align 16
  %v24 = alloca <2 x i64>, align 16
  store <2 x i64> %a0, ptr %v23, align 1
  store <2 x i64> %a1, ptr %v24, align 1
  %t0 = load <2 x i64>, ptr %v23, align 1
  %t1 = load <2 x i64>, ptr %v24, align 1
  %t2 = call i32 @llvm.x86.sse41.ptestz(<2 x i64> %t0, <2 x i64> %t1)
  ret i32 %t2
}

declare <4 x i32> @llvm.x86.sse2.pmadd.wd(<8 x i16>, <8 x i16>)

declare <8 x i16> @llvm.x86.sse2.pmulhu.w(<8 x i16>, <8 x i16>)

declare <8 x i16> @llvm.x86.vcvtps2ph.128(<4 x float>, i32)

declare <4 x i32> @llvm.x86.sha1rnds4(<4 x i32>, <4 x i32>, i8)

declare i32 @llvm.x86.sse42.pcmpistric128(<16 x i8>, <16 x i8>, i8)

declare i32 @llvm.x86.sse41.ptestz(<2 x i64>, <2 x i64>)


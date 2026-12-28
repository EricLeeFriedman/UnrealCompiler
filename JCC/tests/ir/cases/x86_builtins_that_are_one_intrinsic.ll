target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?narrow@@YAHXZ"()
  %t1 = call i32 @"?wide@@YAHXZ"()
  %t2 = xor i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"?narrow@@YAHXZ"() "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sse4.2" {
L0:
  %v27 = alloca <16 x i8>, align 16
  %v28 = alloca <8 x i16>, align 16
  %v29 = alloca <4 x i32>, align 16
  %v30 = alloca <4 x float>, align 16
  %v31 = alloca <16 x i8>, align 16
  %v32 = alloca <8 x i16>, align 16
  %v33 = alloca <4 x i32>, align 16
  %v34 = alloca <4 x float>, align 16
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  store <16 x i8> zeroinitializer, ptr %v27, align 1
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = sub nsw i32 0, 2
  %t2 = trunc i32 %t1 to i8
  %t3 = getelementptr inbounds i8, ptr %v27, i64 1
  store i8 %t2, ptr %t3, align 1
  %t4 = trunc i32 3 to i8
  %t5 = getelementptr inbounds i8, ptr %v27, i64 2
  store i8 %t4, ptr %t5, align 1
  %t6 = sub nsw i32 0, 4
  %t7 = trunc i32 %t6 to i8
  %t8 = getelementptr inbounds i8, ptr %v27, i64 3
  store i8 %t7, ptr %t8, align 1
  %t9 = trunc i32 5 to i8
  %t10 = getelementptr inbounds i8, ptr %v27, i64 4
  store i8 %t9, ptr %t10, align 1
  %t11 = sub nsw i32 0, 6
  %t12 = trunc i32 %t11 to i8
  %t13 = getelementptr inbounds i8, ptr %v27, i64 5
  store i8 %t12, ptr %t13, align 1
  %t14 = trunc i32 7 to i8
  %t15 = getelementptr inbounds i8, ptr %v27, i64 6
  store i8 %t14, ptr %t15, align 1
  %t16 = sub nsw i32 0, 8
  %t17 = trunc i32 %t16 to i8
  %t18 = getelementptr inbounds i8, ptr %v27, i64 7
  store i8 %t17, ptr %t18, align 1
  %t19 = trunc i32 90 to i8
  %t20 = getelementptr inbounds i8, ptr %v27, i64 8
  store i8 %t19, ptr %t20, align 1
  %t21 = trunc i32 100 to i8
  %t22 = getelementptr inbounds i8, ptr %v27, i64 9
  store i8 %t21, ptr %t22, align 1
  %t23 = sub nsw i32 0, 110
  %t24 = trunc i32 %t23 to i8
  %t25 = getelementptr inbounds i8, ptr %v27, i64 10
  store i8 %t24, ptr %t25, align 1
  %t26 = trunc i32 120 to i8
  %t27 = getelementptr inbounds i8, ptr %v27, i64 11
  store i8 %t26, ptr %t27, align 1
  %t28 = trunc i32 13 to i8
  %t29 = getelementptr inbounds i8, ptr %v27, i64 12
  store i8 %t28, ptr %t29, align 1
  %t30 = trunc i32 14 to i8
  %t31 = getelementptr inbounds i8, ptr %v27, i64 13
  store i8 %t30, ptr %t31, align 1
  %t32 = trunc i32 15 to i8
  %t33 = getelementptr inbounds i8, ptr %v27, i64 14
  store i8 %t32, ptr %t33, align 1
  %t34 = trunc i32 16 to i8
  %t35 = getelementptr inbounds i8, ptr %v27, i64 15
  store i8 %t34, ptr %t35, align 1
  store <8 x i16> zeroinitializer, ptr %v28, align 1
  %t36 = trunc i32 1000 to i16
  store i16 %t36, ptr %v28, align 2
  %t37 = sub nsw i32 0, 2000
  %t38 = trunc i32 %t37 to i16
  %t39 = getelementptr inbounds i8, ptr %v28, i64 2
  store i16 %t38, ptr %t39, align 2
  %t40 = trunc i32 3000 to i16
  %t41 = getelementptr inbounds i8, ptr %v28, i64 4
  store i16 %t40, ptr %t41, align 2
  %t42 = trunc i32 30000 to i16
  %t43 = getelementptr inbounds i8, ptr %v28, i64 6
  store i16 %t42, ptr %t43, align 2
  %t44 = trunc i32 5 to i16
  %t45 = getelementptr inbounds i8, ptr %v28, i64 8
  store i16 %t44, ptr %t45, align 2
  %t46 = sub nsw i32 0, 6
  %t47 = trunc i32 %t46 to i16
  %t48 = getelementptr inbounds i8, ptr %v28, i64 10
  store i16 %t47, ptr %t48, align 2
  %t49 = trunc i32 700 to i16
  %t50 = getelementptr inbounds i8, ptr %v28, i64 12
  store i16 %t49, ptr %t50, align 2
  %t51 = sub nsw i32 0, 800
  %t52 = trunc i32 %t51 to i16
  %t53 = getelementptr inbounds i8, ptr %v28, i64 14
  store i16 %t52, ptr %t53, align 2
  store <4 x i32> zeroinitializer, ptr %v29, align 1
  store i32 100000, ptr %v29, align 4
  %t54 = sub nsw i32 0, 7
  %t55 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 %t54, ptr %t55, align 4
  %t56 = getelementptr inbounds i8, ptr %v29, i64 8
  store i32 9, ptr %t56, align 4
  %t57 = getelementptr inbounds i8, ptr %v29, i64 12
  store i32 1234567, ptr %t57, align 4
  store <4 x float> zeroinitializer, ptr %v30, align 1
  store float 0x3FF8000000000000, ptr %v30, align 4
  %t58 = fneg float 0x4004000000000000
  %t59 = getelementptr inbounds i8, ptr %v30, i64 4
  store float %t58, ptr %t59, align 4
  %t60 = getelementptr inbounds i8, ptr %v30, i64 8
  store float 0x4020000000000000, ptr %t60, align 4
  %t61 = getelementptr inbounds i8, ptr %v30, i64 12
  store float 0x4059000000000000, ptr %t61, align 4
  %t62 = load <16 x i8>, ptr %v27, align 1
  %t63 = load <16 x i8>, ptr %v27, align 1
  %t64 = call <16 x i8> @llvm.x86.ssse3.pshuf.b.128(<16 x i8> %t62, <16 x i8> %t63)
  store <16 x i8> %t64, ptr %v31, align 1
  %t65 = load <8 x i16>, ptr %v28, align 1
  %t66 = load <8 x i16>, ptr %v28, align 1
  %t67 = call <8 x i16> @llvm.x86.sse2.pmulh.w(<8 x i16> %t65, <8 x i16> %t66)
  store <8 x i16> %t67, ptr %v32, align 1
  %t68 = load <8 x i16>, ptr %v28, align 1
  %t69 = load <8 x i16>, ptr %v28, align 1
  %t70 = call <4 x i32> @llvm.x86.sse2.pmadd.wd(<8 x i16> %t68, <8 x i16> %t69)
  store <4 x i32> %t70, ptr %v33, align 1
  %t71 = load <4 x float>, ptr %v30, align 1
  %t72 = call <4 x float> @llvm.x86.sse.rsqrt.ps(<4 x float> %t71)
  store <4 x float> %t72, ptr %v34, align 1
  %t73 = call i32 @llvm.x86.sse42.crc32.32.8(i32 1, i8 7)
  %t74 = call i32 @llvm.x86.sse42.crc32.32.32(i32 %t73, i32 305419896)
  store i32 %t74, ptr %v35, align 4
  %t75 = call i32 @"?sum@@YAHPEBXH@Z"(ptr %v31, i32 16)
  %t76 = call i32 @"?sum@@YAHPEBXH@Z"(ptr %v32, i32 16)
  %t77 = xor i32 %t75, %t76
  %t78 = call i32 @"?sum@@YAHPEBXH@Z"(ptr %v33, i32 16)
  %t79 = xor i32 %t77, %t78
  %t80 = load <4 x i32>, ptr %v29, align 1
  %t81 = bitcast <4 x i32> %t80 to <2 x i64>
  %t82 = load <4 x i32>, ptr %v29, align 1
  %t83 = bitcast <4 x i32> %t82 to <2 x i64>
  %t84 = call i32 @llvm.x86.sse41.ptestz(<2 x i64> %t81, <2 x i64> %t83)
  %t85 = xor i32 %t79, %t84
  store i32 %t85, ptr %v36, align 4
  %t86 = load i32, ptr %v36, align 4
  %t87 = call i32 @"?sum@@YAHPEBXH@Z"(ptr %v34, i32 4)
  %t88 = xor i32 %t86, %t87
  %t89 = load i32, ptr %v35, align 4
  %t90 = xor i32 %t88, %t89
  %t91 = load <16 x i8>, ptr %v27, align 1
  %t92 = call i32 @llvm.x86.sse2.pmovmskb.128(<16 x i8> %t91)
  %t93 = xor i32 %t90, %t92
  ret i32 %t93
}

define internal i32 @"?wide@@YAHXZ"() "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx2,+fma,+bmi,+bmi2,+lzcnt" {
L0:
  %v38 = alloca <8 x i32>, align 32
  %v39 = alloca <8 x float>, align 32
  %v40 = alloca <32 x i8>, align 32
  %v41 = alloca i32, align 4
  %v42 = alloca <8 x i32>, align 32
  %v43 = alloca <8 x float>, align 32
  %v44 = alloca <8 x float>, align 32
  %v45 = alloca i64, align 8
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  store <8 x i32> zeroinitializer, ptr %v38, align 1
  store i32 1, ptr %v38, align 4
  %t0 = sub nsw i32 0, 2
  %t1 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 %t0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 300, ptr %t2, align 4
  %t3 = sub nsw i32 0, 40000
  %t4 = getelementptr inbounds i8, ptr %v38, i64 12
  store i32 %t3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v38, i64 16
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v38, i64 20
  store i32 6, ptr %t6, align 4
  %t7 = sub nsw i32 0, 7
  %t8 = getelementptr inbounds i8, ptr %v38, i64 24
  store i32 %t7, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v38, i64 28
  store i32 8, ptr %t9, align 4
  store <8 x float> zeroinitializer, ptr %v39, align 1
  store float 0x3FF0000000000000, ptr %v39, align 4
  %t10 = getelementptr inbounds i8, ptr %v39, i64 4
  store float 0x4000000000000000, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v39, i64 8
  store float 0x4008000000000000, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v39, i64 12
  store float 0x4010000000000000, ptr %t12, align 4
  %t13 = fneg float 0x4014000000000000
  %t14 = getelementptr inbounds i8, ptr %v39, i64 16
  store float %t13, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v39, i64 20
  store float 0x4018000000000000, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v39, i64 24
  store float 0x401C000000000000, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %v39, i64 28
  store float 0x4020000000000000, ptr %t17, align 4
  store <32 x i8> zeroinitializer, ptr %v40, align 1
  store i32 0, ptr %v41, align 4
  br label %L1
L1:
  %t18 = load i32, ptr %v41, align 4
  %t19 = icmp slt i32 %t18, 32
  br i1 %t19, label %L2, label %L4
L2:
  %t20 = load i32, ptr %v41, align 4
  %t21 = mul nsw i32 %t20, 9
  %t22 = sub nsw i32 %t21, 100
  %t23 = trunc i32 %t22 to i8
  %t24 = load i32, ptr %v41, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = mul i64 %t25, 1
  %t27 = getelementptr inbounds i8, ptr %v40, i64 %t26
  store i8 %t23, ptr %t27, align 1
  br label %L3
L3:
  %t28 = load i32, ptr %v41, align 4
  %t29 = add nsw i32 %t28, 1
  store i32 %t29, ptr %v41, align 4
  br label %L1
L4:
  %t30 = load <8 x i32>, ptr %v38, align 1
  %t31 = insertelement <8 x i32> zeroinitializer, i32 1, i32 0
  %t32 = insertelement <8 x i32> %t31, i32 2, i32 1
  %t33 = insertelement <8 x i32> %t32, i32 3, i32 2
  %t34 = insertelement <8 x i32> %t33, i32 4, i32 3
  %t35 = insertelement <8 x i32> %t34, i32 5, i32 4
  %t36 = insertelement <8 x i32> %t35, i32 6, i32 5
  %t37 = insertelement <8 x i32> %t36, i32 7, i32 6
  %t38 = insertelement <8 x i32> %t37, i32 40, i32 7
  %t39 = call <8 x i32> @llvm.x86.avx2.psllv.d.256(<8 x i32> %t30, <8 x i32> %t38)
  store <8 x i32> %t39, ptr %v42, align 1
  %t40 = load <8 x float>, ptr %v39, align 1
  %t41 = load <8 x float>, ptr %v39, align 1
  %t42 = call <8 x float> @llvm.x86.avx.hadd.ps.256(<8 x float> %t40, <8 x float> %t41)
  store <8 x float> %t42, ptr %v43, align 1
  %t43 = load <8 x float>, ptr %v39, align 1
  %t44 = load <8 x float>, ptr %v43, align 1
  %t45 = load <8 x float>, ptr %v39, align 1
  %t46 = call <8 x float> @llvm.x86.avx.blendv.ps.256(<8 x float> %t43, <8 x float> %t44, <8 x float> %t45)
  store <8 x float> %t46, ptr %v44, align 1
  %t47 = call i64 @llvm.x86.bmi.pext.64(i64 1311768467463790320, i64 4278255360)
  store i64 %t47, ptr %v45, align 8
  %t48 = call i32 @llvm.x86.bmi.pdep.32(i32 171, i32 61680)
  %t49 = call i32 @llvm.x86.bmi.bzhi.32(i32 4294967295, i32 11)
  %t50 = add i32 %t48, %t49
  store i32 %t50, ptr %v46, align 4
  %t51 = call i32 @"?sum@@YAHPEBXH@Z"(ptr %v42, i32 32)
  %t52 = call i32 @"?sum@@YAHPEBXH@Z"(ptr %v44, i32 32)
  %t53 = xor i32 %t51, %t52
  %t54 = load <32 x i8>, ptr %v40, align 1
  %t55 = call i32 @llvm.x86.avx2.pmovmskb(<32 x i8> %t54)
  %t56 = xor i32 %t53, %t55
  store i32 %t56, ptr %v47, align 4
  %t57 = load i32, ptr %v46, align 4
  %t58 = load i32, ptr %v47, align 4
  %t59 = xor i32 %t58, %t57
  store i32 %t59, ptr %v47, align 4
  call void @llvm.x86.avx.vzeroupper()
  %t60 = load i32, ptr %v47, align 4
  ret i32 %t60
}

define internal i32 @"?sum@@YAHPEBXH@Z"(ptr %a0, i32 %a1) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %v20, align 8
  store ptr %t0, ptr %v23, align 8
  store i32 17, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v25, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v24, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load ptr, ptr %v23, align 8
  %t7 = load i32, ptr %v25, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = zext i8 %t10 to i32
  %t12 = add i32 %t5, %t11
  store i32 %t12, ptr %v24, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v25, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v25, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v24, align 4
  ret i32 %t15
}

declare <16 x i8> @llvm.x86.ssse3.pshuf.b.128(<16 x i8>, <16 x i8>)

declare <8 x i16> @llvm.x86.sse2.pmulh.w(<8 x i16>, <8 x i16>)

declare <4 x i32> @llvm.x86.sse2.pmadd.wd(<8 x i16>, <8 x i16>)

declare <4 x float> @llvm.x86.sse.rsqrt.ps(<4 x float>)

declare i32 @llvm.x86.sse42.crc32.32.8(i32, i8)

declare i32 @llvm.x86.sse42.crc32.32.32(i32, i32)

declare i32 @llvm.x86.sse41.ptestz(<2 x i64>, <2 x i64>)

declare i32 @llvm.x86.sse2.pmovmskb.128(<16 x i8>)

declare <8 x i32> @llvm.x86.avx2.psllv.d.256(<8 x i32>, <8 x i32>)

declare <8 x float> @llvm.x86.avx.hadd.ps.256(<8 x float>, <8 x float>)

declare <8 x float> @llvm.x86.avx.blendv.ps.256(<8 x float>, <8 x float>, <8 x float>)

declare i64 @llvm.x86.bmi.pext.64(i64, i64)

declare i32 @llvm.x86.bmi.pdep.32(i32, i32)

declare i32 @llvm.x86.bmi.bzhi.32(i32, i32)

declare i32 @llvm.x86.avx2.pmovmskb(<32 x i8>)

declare void @llvm.x86.avx.vzeroupper()


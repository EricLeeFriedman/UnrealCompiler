target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local <4 x float> @"?down@@YA?AT__m128@@T1@@Z"(<4 x float> %a0) {
L0:
  %v19 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v19, align 1
  %t0 = load <4 x float>, ptr %v19, align 1
  %t1 = call <4 x float> @llvm.x86.sse41.round.ps(<4 x float> %t0, i32 1)
  ret <4 x float> %t1
}

define dso_local <2 x double> @"?nearest@@YA?AU__m128d@@U1@@Z"(<2 x double> %a0) {
L0:
  %v21 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v21, align 1
  %t0 = load <2 x double>, ptr %v21, align 1
  %t1 = call <2 x double> @llvm.x86.sse41.round.pd(<2 x double> %t0, i32 0)
  ret <2 x double> %t1
}

define dso_local <4 x float> @"?least@@YA?AT__m128@@T1@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v23 = alloca <4 x float>, align 16
  %v24 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v23, align 1
  store <4 x float> %a1, ptr %v24, align 1
  %t0 = load <4 x float>, ptr %v23, align 1
  %t1 = load <4 x float>, ptr %v24, align 1
  %t2 = call <4 x float> @llvm.x86.sse.min.ps(<4 x float> %t0, <4 x float> %t1)
  ret <4 x float> %t2
}

define dso_local <2 x double> @"?most@@YA?AU__m128d@@U1@0@Z"(<2 x double> %a0, <2 x double> %a1) {
L0:
  %v26 = alloca <2 x double>, align 16
  %v27 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v26, align 1
  store <2 x double> %a1, ptr %v27, align 1
  %t0 = load <2 x double>, ptr %v26, align 1
  %t1 = load <2 x double>, ptr %v27, align 1
  %t2 = call <2 x double> @llvm.x86.sse2.max.pd(<2 x double> %t0, <2 x double> %t1)
  ret <2 x double> %t2
}

define dso_local i32 @"?signs@@YAHT__m128@@@Z"(<4 x float> %a0) {
L0:
  %v29 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v29, align 1
  %t0 = load <4 x float>, ptr %v29, align 1
  %t1 = call i32 @llvm.x86.sse.movmsk.ps(<4 x float> %t0)
  ret i32 %t1
}

define dso_local i32 @"?signs2@@YAHU__m128d@@@Z"(<2 x double> %a0) {
L0:
  %v31 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v31, align 1
  %t0 = load <2 x double>, ptr %v31, align 1
  %t1 = call i32 @llvm.x86.sse2.movmsk.pd(<2 x double> %t0)
  ret i32 %t1
}

define dso_local <4 x float> @"?root_of_first@@YA?AT__m128@@T1@@Z"(<4 x float> %a0) {
L0:
  %v33 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v33, align 1
  %t0 = load <4 x float>, ptr %v33, align 1
  %t1 = extractelement <4 x float> %t0, i64 0
  %t2 = call float @llvm.sqrt.f32(float %t1)
  %t3 = insertelement <4 x float> %t0, float %t2, i64 0
  ret <4 x float> %t3
}

define dso_local <2 x double> @"?root_of_first2@@YA?AU__m128d@@U1@@Z"(<2 x double> %a0) {
L0:
  %v35 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v35, align 1
  %t0 = load <2 x double>, ptr %v35, align 1
  %t1 = extractelement <2 x double> %t0, i64 0
  %t2 = call double @llvm.sqrt.f64(double %t1)
  %t3 = insertelement <2 x double> %t0, double %t2, i64 0
  ret <2 x double> %t3
}

define dso_local i32 @"?whole@@YAHT__m128@@@Z"(<4 x float> %a0) {
L0:
  %v37 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v37, align 1
  %t0 = load <4 x float>, ptr %v37, align 1
  %t1 = call i32 @llvm.x86.sse.cvtss2si(<4 x float> %t0)
  %t2 = load <4 x float>, ptr %v37, align 1
  %t3 = call i32 @llvm.x86.sse.cvttss2si(<4 x float> %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i64 @"?whole2@@YA_JU__m128d@@@Z"(<2 x double> %a0) {
L0:
  %v39 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v39, align 1
  %t0 = load <2 x double>, ptr %v39, align 1
  %t1 = call i64 @llvm.x86.sse2.cvtsd2si64(<2 x double> %t0)
  %t2 = load <2 x double>, ptr %v39, align 1
  %t3 = call i32 @llvm.x86.sse2.cvttsd2si(<2 x double> %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = sext i32 %t4 to i64
  %t6 = add nsw i64 %t1, %t5
  ret i64 %t6
}

define dso_local <4 x i32> @"?wholes@@YA?AT?$__vector@H$03@__clang@@T__m128@@@Z"(<4 x float> %a0) {
L0:
  %v41 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v41, align 1
  %t0 = load <4 x float>, ptr %v41, align 1
  %t1 = call <4 x i32> @llvm.x86.sse2.cvtps2dq(<4 x float> %t0)
  ret <4 x i32> %t1
}

define dso_local <4 x i32> @"?cut@@YA?AT?$__vector@H$03@__clang@@T__m128@@@Z"(<4 x float> %a0) {
L0:
  %v43 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v43, align 1
  %t0 = load <4 x float>, ptr %v43, align 1
  %t1 = call <4 x i32> @llvm.x86.sse2.cvttps2dq(<4 x float> %t0)
  ret <4 x i32> %t1
}

define dso_local <4 x i32> @"?cut2@@YA?AT?$__vector@H$03@__clang@@U__m128d@@@Z"(<2 x double> %a0) {
L0:
  %v45 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v45, align 1
  %t0 = load <2 x double>, ptr %v45, align 1
  %t1 = call <4 x i32> @llvm.x86.sse2.cvttpd2dq(<2 x double> %t0)
  ret <4 x i32> %t1
}

define dso_local <4 x float> @"?narrow@@YA?AT__m128@@U__m128d@@@Z"(<2 x double> %a0) {
L0:
  %v47 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v47, align 1
  %t0 = load <2 x double>, ptr %v47, align 1
  %t1 = call <4 x float> @llvm.x86.sse2.cvtpd2ps(<2 x double> %t0)
  ret <4 x float> %t1
}

define dso_local <4 x i32> @"?order@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %a0) {
L0:
  %v49 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v49, align 1
  %t0 = load <4 x i32>, ptr %v49, align 1
  %t1 = shufflevector <4 x i32> %t0, <4 x i32> poison, <4 x i32> <i32 3, i32 2, i32 1, i32 0>
  ret <4 x i32> %t1
}

define dso_local <4 x float> @"?blend@@YA?AT__m128@@T1@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v51 = alloca <4 x float>, align 16
  %v52 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v51, align 1
  store <4 x float> %a1, ptr %v52, align 1
  %t0 = load <4 x float>, ptr %v51, align 1
  %t1 = load <4 x float>, ptr %v52, align 1
  %t2 = shufflevector <4 x float> %t0, <4 x float> %t1, <4 x i32> <i32 4, i32 1, i32 6, i32 3>
  ret <4 x float> %t2
}

define dso_local <4 x i32> @"?shifts@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %a0) {
L0:
  %v54 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v54, align 1
  %t0 = load <4 x i32>, ptr %v54, align 1
  %t1 = call <4 x i32> @llvm.x86.sse2.pslli.d(<4 x i32> %t0, i32 3)
  %t2 = load <4 x i32>, ptr %v54, align 1
  %t3 = call <4 x i32> @llvm.x86.sse2.psrli.d(<4 x i32> %t2, i32 1)
  %t4 = add <4 x i32> %t1, %t3
  %t5 = load <4 x i32>, ptr %v54, align 1
  %t6 = call <4 x i32> @llvm.x86.sse2.psrai.d(<4 x i32> %t5, i32 2)
  %t7 = add <4 x i32> %t4, %t6
  ret <4 x i32> %t7
}

define dso_local <16 x i8> @"?bytes@@YA?AT?$__vector@D$0BA@@__clang@@T?$__vector@F$07@2@0@Z"(<8 x i16> %a0, <8 x i16> %a1) {
L0:
  %v56 = alloca <8 x i16>, align 16
  %v57 = alloca <8 x i16>, align 16
  store <8 x i16> %a0, ptr %v56, align 1
  store <8 x i16> %a1, ptr %v57, align 1
  %t0 = load <8 x i16>, ptr %v56, align 1
  %t1 = load <8 x i16>, ptr %v57, align 1
  %t2 = call <16 x i8> @llvm.x86.sse2.packsswb.128(<8 x i16> %t0, <8 x i16> %t1)
  ret <16 x i8> %t2
}

define dso_local <8 x i16> @"?words@@YA?AT?$__vector@F$07@__clang@@T?$__vector@H$03@2@0@Z"(<4 x i32> %a0, <4 x i32> %a1) {
L0:
  %v59 = alloca <4 x i32>, align 16
  %v60 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v59, align 1
  store <4 x i32> %a1, ptr %v60, align 1
  %t0 = load <4 x i32>, ptr %v59, align 1
  %t1 = load <4 x i32>, ptr %v60, align 1
  %t2 = call <8 x i16> @llvm.x86.sse2.packssdw.128(<4 x i32> %t0, <4 x i32> %t1)
  ret <8 x i16> %t2
}

define dso_local <4 x i32> @"?lower@@YA?AT?$__vector@H$03@__clang@@T12@0@Z"(<4 x i32> %a0, <4 x i32> %a1) {
L0:
  %v62 = alloca <4 x i32>, align 16
  %v63 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v62, align 1
  store <4 x i32> %a1, ptr %v63, align 1
  %t0 = load <4 x i32>, ptr %v62, align 1
  %t1 = load <4 x i32>, ptr %v63, align 1
  %t2 = call <4 x i32> @llvm.smin.v4i32(<4 x i32> %t0, <4 x i32> %t1)
  ret <4 x i32> %t2
}

define dso_local <4 x i32> @"?higher@@YA?AT?$__vector@I$03@__clang@@T12@0@Z"(<4 x i32> %a0, <4 x i32> %a1) {
L0:
  %v65 = alloca <4 x i32>, align 16
  %v66 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v65, align 1
  store <4 x i32> %a1, ptr %v66, align 1
  %t0 = load <4 x i32>, ptr %v65, align 1
  %t1 = load <4 x i32>, ptr %v66, align 1
  %t2 = call <4 x i32> @llvm.umax.v4i32(<4 x i32> %t0, <4 x i32> %t1)
  ret <4 x i32> %t2
}

define dso_local <4 x float> @"?higher_f@@YA?AT__m128@@T1@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v68 = alloca <4 x float>, align 16
  %v69 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v68, align 1
  store <4 x float> %a1, ptr %v69, align 1
  %t0 = load <4 x float>, ptr %v68, align 1
  %t1 = load <4 x float>, ptr %v69, align 1
  %t2 = call <4 x float> @llvm.maxnum.v4f32(<4 x float> %t0, <4 x float> %t1)
  ret <4 x float> %t2
}

define dso_local <4 x i32> @"?size@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %a0) {
L0:
  %v71 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v71, align 1
  %t0 = load <4 x i32>, ptr %v71, align 1
  %t1 = call <4 x i32> @llvm.abs.v4i32(<4 x i32> %t0, i1 false)
  ret <4 x i32> %t1
}

define dso_local <4 x float> @"?to_float@@YA?AT__m128@@T?$__vector@H$03@__clang@@@Z"(<4 x i32> %a0) {
L0:
  %v73 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v73, align 1
  %t0 = load <4 x i32>, ptr %v73, align 1
  %t1 = sitofp <4 x i32> %t0 to <4 x float>
  ret <4 x float> %t1
}

define dso_local <4 x float> @"?from_unsigned@@YA?AT__m128@@T?$__vector@I$03@__clang@@@Z"(<4 x i32> %a0) {
L0:
  %v75 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v75, align 1
  %t0 = load <4 x i32>, ptr %v75, align 1
  %t1 = uitofp <4 x i32> %t0 to <4 x float>
  ret <4 x float> %t1
}

define dso_local <2 x double> @"?wider@@YA?AU__m128d@@T?$__vector@M$01@__clang@@@Z"(<2 x float> %a0) {
L0:
  %v77 = alloca <2 x float>, align 8
  store <2 x float> %a0, ptr %v77, align 1
  %t0 = load <2 x float>, ptr %v77, align 1
  %t1 = fpext <2 x float> %t0 to <2 x double>
  ret <2 x double> %t1
}

define dso_local <2 x double> @"?wider_i@@YA?AU__m128d@@T?$__vector@H$01@__clang@@@Z"(<2 x i32> %a0) {
L0:
  %v79 = alloca <2 x i32>, align 8
  store <2 x i32> %a0, ptr %v79, align 1
  %t0 = load <2 x i32>, ptr %v79, align 1
  %t1 = sitofp <2 x i32> %t0 to <2 x double>
  ret <2 x double> %t1
}

define dso_local <4 x i32> @"?to_int@@YA?AT?$__vector@H$03@__clang@@T__m128@@@Z"(<4 x float> %a0) {
L0:
  %v81 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v81, align 1
  %t0 = load <4 x float>, ptr %v81, align 1
  %t1 = fptosi <4 x float> %t0 to <4 x i32>
  ret <4 x i32> %t1
}

define dso_local void @"?keep@@YAXT__m128@@PEAT1@@Z"(<4 x float> %a0, ptr %a1) {
L0:
  %v83 = alloca <4 x float>, align 16
  %v84 = alloca ptr, align 8
  store <4 x float> %a0, ptr %v83, align 1
  store ptr %a1, ptr %v84, align 8
  %t0 = load <4 x float>, ptr %v83, align 1
  %t1 = load ptr, ptr %v84, align 8
  store <4 x float> %t0, ptr %t1, align 1
  ret void
}

define dso_local i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %a0) {
L0:
  %v86 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v86, align 1
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v86, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v86, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t3, %t8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v86, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 5
  %t15 = add nsw i32 %t9, %t14
  %t16 = sext i32 3 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v86, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 7
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

define dso_local i32 @"?sum_f@@YAHT__m128@@@Z"(<4 x float> %a0) {
L0:
  %v88 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v88, align 1
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v88, i64 %t1
  %t3 = load float, ptr %t2, align 4
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v88, i64 %t5
  %t7 = load float, ptr %t6, align 4
  %t8 = sitofp i32 3 to float
  %t9 = fmul float %t7, %t8
  %t10 = fadd float %t3, %t9
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v88, i64 %t12
  %t14 = load float, ptr %t13, align 4
  %t15 = sitofp i32 5 to float
  %t16 = fmul float %t14, %t15
  %t17 = fadd float %t10, %t16
  %t18 = sext i32 3 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v88, i64 %t19
  %t21 = load float, ptr %t20, align 4
  %t22 = sitofp i32 7 to float
  %t23 = fmul float %t21, %t22
  %t24 = fadd float %t17, %t23
  %t25 = fptosi float %t24 to i32
  ret i32 %t25
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v91 = alloca <4 x float>, align 16
  %v92 = alloca <4 x float>, align 16
  %v93 = alloca <2 x double>, align 16
  %v94 = alloca <2 x double>, align 16
  %v95 = alloca <4 x i32>, align 16
  %v96 = alloca <4 x i32>, align 16
  %v97 = alloca <4 x i32>, align 16
  %v98 = alloca <4 x i32>, align 16
  %v99 = alloca <8 x i16>, align 16
  %v100 = alloca <8 x i16>, align 16
  %v101 = alloca <4 x float>, align 16
  %v102 = alloca <16 x i8>, align 16
  %v103 = alloca <8 x i16>, align 16
  %v104 = alloca <2 x double>, align 16
  %v105 = alloca <2 x double>, align 16
  %v106 = alloca <4 x float>, align 16
  %v107 = alloca <2 x double>, align 16
  %v108 = alloca <2 x float>, align 8
  %v109 = alloca <2 x i32>, align 8
  %v110 = alloca <2 x double>, align 16
  %v111 = alloca <4 x float>, align 16
  %v112 = alloca <2 x double>, align 16
  %v113 = alloca <2 x double>, align 16
  %v114 = alloca i32, align 4
  store <4 x float> zeroinitializer, ptr %v91, align 1
  store float 0x3FF8000000000000, ptr %v91, align 4
  %t0 = fneg float 0x4004000000000000
  %t1 = getelementptr inbounds i8, ptr %v91, i64 4
  store float %t0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v91, i64 8
  store float 0x400A000000000000, ptr %t2, align 4
  %t3 = fneg float 0x4013000000000000
  %t4 = getelementptr inbounds i8, ptr %v91, i64 12
  store float %t3, ptr %t4, align 4
  store <4 x float> zeroinitializer, ptr %v92, align 1
  store float 0x4000000000000000, ptr %v92, align 4
  %t5 = fneg float 0x4008000000000000
  %t6 = getelementptr inbounds i8, ptr %v92, i64 4
  store float %t5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v92, i64 8
  store float 0x3FF0000000000000, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v92, i64 12
  store float 0x4020000000000000, ptr %t8, align 4
  store <2 x double> zeroinitializer, ptr %v93, align 1
  store double 0x4004000000000000, ptr %v93, align 8
  %t9 = fneg double 0x401F000000000000
  %t10 = getelementptr inbounds i8, ptr %v93, i64 8
  store double %t9, ptr %t10, align 8
  store <2 x double> zeroinitializer, ptr %v94, align 1
  %t11 = fneg double 0x3FF0000000000000
  store double %t11, ptr %v94, align 8
  %t12 = getelementptr inbounds i8, ptr %v94, i64 8
  store double 0x4030000000000000, ptr %t12, align 8
  store <4 x i32> zeroinitializer, ptr %v95, align 1
  store i32 7, ptr %v95, align 4
  %t13 = sub nsw i32 0, 9
  %t14 = getelementptr inbounds i8, ptr %v95, i64 4
  store i32 %t13, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v95, i64 8
  store i32 100, ptr %t15, align 4
  %t16 = sub nsw i32 0, 100000
  %t17 = getelementptr inbounds i8, ptr %v95, i64 12
  store i32 %t16, ptr %t17, align 4
  store <4 x i32> zeroinitializer, ptr %v96, align 1
  %t18 = sub nsw i32 0, 3
  store i32 %t18, ptr %v96, align 4
  %t19 = getelementptr inbounds i8, ptr %v96, i64 4
  store i32 40, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %v96, i64 8
  store i32 100, ptr %t20, align 4
  %t21 = getelementptr inbounds i8, ptr %v96, i64 12
  store i32 70000, ptr %t21, align 4
  store <4 x i32> zeroinitializer, ptr %v97, align 1
  store i32 1, ptr %v97, align 4
  %t22 = getelementptr inbounds i8, ptr %v97, i64 4
  store i32 4294967280, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %v97, i64 8
  store i32 5, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %v97, i64 12
  store i32 9, ptr %t24, align 4
  store <4 x i32> zeroinitializer, ptr %v98, align 1
  store i32 2, ptr %v98, align 4
  %t25 = getelementptr inbounds i8, ptr %v98, i64 4
  store i32 3, ptr %t25, align 4
  %t26 = getelementptr inbounds i8, ptr %v98, i64 8
  store i32 4, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %v98, i64 12
  store i32 2147483648, ptr %t27, align 4
  store <8 x i16> zeroinitializer, ptr %v99, align 1
  %t28 = trunc i32 1 to i16
  store i16 %t28, ptr %v99, align 2
  %t29 = sub nsw i32 0, 2
  %t30 = trunc i32 %t29 to i16
  %t31 = getelementptr inbounds i8, ptr %v99, i64 2
  store i16 %t30, ptr %t31, align 2
  %t32 = trunc i32 300 to i16
  %t33 = getelementptr inbounds i8, ptr %v99, i64 4
  store i16 %t32, ptr %t33, align 2
  %t34 = sub nsw i32 0, 300
  %t35 = trunc i32 %t34 to i16
  %t36 = getelementptr inbounds i8, ptr %v99, i64 6
  store i16 %t35, ptr %t36, align 2
  %t37 = trunc i32 5 to i16
  %t38 = getelementptr inbounds i8, ptr %v99, i64 8
  store i16 %t37, ptr %t38, align 2
  %t39 = trunc i32 6 to i16
  %t40 = getelementptr inbounds i8, ptr %v99, i64 10
  store i16 %t39, ptr %t40, align 2
  %t41 = trunc i32 7 to i16
  %t42 = getelementptr inbounds i8, ptr %v99, i64 12
  store i16 %t41, ptr %t42, align 2
  %t43 = trunc i32 8 to i16
  %t44 = getelementptr inbounds i8, ptr %v99, i64 14
  store i16 %t43, ptr %t44, align 2
  store <8 x i16> zeroinitializer, ptr %v100, align 1
  %t45 = trunc i32 9 to i16
  store i16 %t45, ptr %v100, align 2
  %t46 = trunc i32 10 to i16
  %t47 = getelementptr inbounds i8, ptr %v100, i64 2
  store i16 %t46, ptr %t47, align 2
  %t48 = trunc i32 11 to i16
  %t49 = getelementptr inbounds i8, ptr %v100, i64 4
  store i16 %t48, ptr %t49, align 2
  %t50 = trunc i32 12 to i16
  %t51 = getelementptr inbounds i8, ptr %v100, i64 6
  store i16 %t50, ptr %t51, align 2
  %t52 = trunc i32 13 to i16
  %t53 = getelementptr inbounds i8, ptr %v100, i64 8
  store i16 %t52, ptr %t53, align 2
  %t54 = trunc i32 14 to i16
  %t55 = getelementptr inbounds i8, ptr %v100, i64 10
  store i16 %t54, ptr %t55, align 2
  %t56 = sub nsw i32 0, 129
  %t57 = trunc i32 %t56 to i16
  %t58 = getelementptr inbounds i8, ptr %v100, i64 12
  store i16 %t57, ptr %t58, align 2
  %t59 = trunc i32 127 to i16
  %t60 = getelementptr inbounds i8, ptr %v100, i64 14
  store i16 %t59, ptr %t60, align 2
  store <4 x float> zeroinitializer, ptr %v101, align 1
  %t61 = sitofp i32 0 to float
  store float %t61, ptr %v101, align 4
  %t62 = sitofp i32 0 to float
  %t63 = getelementptr inbounds i8, ptr %v101, i64 4
  store float %t62, ptr %t63, align 4
  %t64 = sitofp i32 0 to float
  %t65 = getelementptr inbounds i8, ptr %v101, i64 8
  store float %t64, ptr %t65, align 4
  %t66 = sitofp i32 0 to float
  %t67 = getelementptr inbounds i8, ptr %v101, i64 12
  store float %t66, ptr %t67, align 4
  %t68 = load <4 x float>, ptr %v92, align 1
  call void @"?keep@@YAXT__m128@@PEAT1@@Z"(<4 x float> %t68, ptr %v101)
  %t69 = load <8 x i16>, ptr %v100, align 1
  %t70 = load <8 x i16>, ptr %v99, align 1
  %t71 = call <16 x i8> @"?bytes@@YA?AT?$__vector@D$0BA@@__clang@@T?$__vector@F$07@2@0@Z"(<8 x i16> %t70, <8 x i16> %t69)
  store <16 x i8> %t71, ptr %v102, align 1
  %t72 = load <4 x i32>, ptr %v96, align 1
  %t73 = load <4 x i32>, ptr %v95, align 1
  %t74 = call <8 x i16> @"?words@@YA?AT?$__vector@F$07@__clang@@T?$__vector@H$03@2@0@Z"(<4 x i32> %t73, <4 x i32> %t72)
  store <8 x i16> %t74, ptr %v103, align 1
  %t75 = load <2 x double>, ptr %v94, align 1
  %t76 = load <2 x double>, ptr %v93, align 1
  %t77 = call <2 x double> @"?most@@YA?AU__m128d@@U1@0@Z"(<2 x double> %t76, <2 x double> %t75)
  store <2 x double> %t77, ptr %v104, align 1
  %t78 = load <2 x double>, ptr %v93, align 1
  %t79 = call <2 x double> @"?nearest@@YA?AU__m128d@@U1@@Z"(<2 x double> %t78)
  store <2 x double> %t79, ptr %v105, align 1
  store <4 x float> zeroinitializer, ptr %v106, align 1
  store float 0x4030000000000000, ptr %v106, align 4
  %t80 = getelementptr inbounds i8, ptr %v106, i64 4
  store float 0x4000000000000000, ptr %t80, align 4
  %t81 = getelementptr inbounds i8, ptr %v106, i64 8
  store float 0x4008000000000000, ptr %t81, align 4
  %t82 = getelementptr inbounds i8, ptr %v106, i64 12
  store float 0x4010000000000000, ptr %t82, align 4
  store <2 x double> zeroinitializer, ptr %v107, align 1
  store double 0x4054400000000000, ptr %v107, align 8
  %t83 = getelementptr inbounds i8, ptr %v107, i64 8
  store double 0x4014000000000000, ptr %t83, align 8
  store <2 x float> zeroinitializer, ptr %v108, align 1
  store float 0x3FF8000000000000, ptr %v108, align 4
  %t84 = getelementptr inbounds i8, ptr %v108, i64 4
  store float 0x4004000000000000, ptr %t84, align 4
  store <2 x i32> zeroinitializer, ptr %v109, align 1
  %t85 = sub nsw i32 0, 4
  store i32 %t85, ptr %v109, align 4
  %t86 = getelementptr inbounds i8, ptr %v109, i64 4
  store i32 9, ptr %t86, align 4
  %t87 = load <2 x double>, ptr %v107, align 1
  %t88 = call <2 x double> @"?root_of_first2@@YA?AU__m128d@@U1@@Z"(<2 x double> %t87)
  store <2 x double> %t88, ptr %v110, align 1
  %t89 = load <4 x i32>, ptr %v97, align 1
  %t90 = call <4 x float> @"?from_unsigned@@YA?AT__m128@@T?$__vector@I$03@__clang@@@Z"(<4 x i32> %t89)
  store <4 x float> %t90, ptr %v111, align 1
  %t91 = load <2 x float>, ptr %v108, align 1
  %t92 = call <2 x double> @"?wider@@YA?AU__m128d@@T?$__vector@M$01@__clang@@@Z"(<2 x float> %t91)
  store <2 x double> %t92, ptr %v112, align 1
  %t93 = load <2 x i32>, ptr %v109, align 1
  %t94 = call <2 x double> @"?wider_i@@YA?AU__m128d@@T?$__vector@H$01@__clang@@@Z"(<2 x i32> %t93)
  store <2 x double> %t94, ptr %v113, align 1
  %t95 = load <4 x float>, ptr %v91, align 1
  %t96 = call <4 x float> @"?down@@YA?AT__m128@@T1@@Z"(<4 x float> %t95)
  %t97 = call i32 @"?sum_f@@YAHT__m128@@@Z"(<4 x float> %t96)
  %t98 = load <4 x float>, ptr %v92, align 1
  %t99 = load <4 x float>, ptr %v91, align 1
  %t100 = call <4 x float> @"?least@@YA?AT__m128@@T1@0@Z"(<4 x float> %t99, <4 x float> %t98)
  %t101 = call i32 @"?sum_f@@YAHT__m128@@@Z"(<4 x float> %t100)
  %t102 = add nsw i32 %t97, %t101
  %t103 = sext i32 0 to i64
  %t104 = mul i64 %t103, 8
  %t105 = getelementptr inbounds i8, ptr %v104, i64 %t104
  %t106 = load double, ptr %t105, align 8
  %t107 = sitofp i32 2 to double
  %t108 = fmul double %t106, %t107
  %t109 = sext i32 1 to i64
  %t110 = mul i64 %t109, 8
  %t111 = getelementptr inbounds i8, ptr %v104, i64 %t110
  %t112 = load double, ptr %t111, align 8
  %t113 = fadd double %t108, %t112
  %t114 = fptosi double %t113 to i32
  %t115 = add nsw i32 %t102, %t114
  %t116 = sext i32 0 to i64
  %t117 = mul i64 %t116, 8
  %t118 = getelementptr inbounds i8, ptr %v105, i64 %t117
  %t119 = load double, ptr %t118, align 8
  %t120 = sext i32 1 to i64
  %t121 = mul i64 %t120, 8
  %t122 = getelementptr inbounds i8, ptr %v105, i64 %t121
  %t123 = load double, ptr %t122, align 8
  %t124 = sitofp i32 3 to double
  %t125 = fmul double %t123, %t124
  %t126 = fadd double %t119, %t125
  %t127 = fptosi double %t126 to i32
  %t128 = add nsw i32 %t115, %t127
  store i32 %t128, ptr %v114, align 4
  %t129 = load <4 x float>, ptr %v91, align 1
  %t130 = call i32 @"?signs@@YAHT__m128@@@Z"(<4 x float> %t129)
  %t131 = mul nsw i32 %t130, 3
  %t132 = load <2 x double>, ptr %v93, align 1
  %t133 = call i32 @"?signs2@@YAHU__m128d@@@Z"(<2 x double> %t132)
  %t134 = mul nsw i32 %t133, 5
  %t135 = add nsw i32 %t131, %t134
  %t136 = load <4 x float>, ptr %v106, align 1
  %t137 = call <4 x float> @"?root_of_first@@YA?AT__m128@@T1@@Z"(<4 x float> %t136)
  %t138 = call i32 @"?sum_f@@YAHT__m128@@@Z"(<4 x float> %t137)
  %t139 = add nsw i32 %t135, %t138
  %t140 = sext i32 0 to i64
  %t141 = mul i64 %t140, 8
  %t142 = getelementptr inbounds i8, ptr %v110, i64 %t141
  %t143 = load double, ptr %t142, align 8
  %t144 = sext i32 1 to i64
  %t145 = mul i64 %t144, 8
  %t146 = getelementptr inbounds i8, ptr %v110, i64 %t145
  %t147 = load double, ptr %t146, align 8
  %t148 = fadd double %t143, %t147
  %t149 = fptosi double %t148 to i32
  %t150 = add nsw i32 %t139, %t149
  %t151 = load i32, ptr %v114, align 4
  %t152 = add nsw i32 %t151, %t150
  store i32 %t152, ptr %v114, align 4
  %t153 = load <4 x float>, ptr %v91, align 1
  %t154 = call i32 @"?whole@@YAHT__m128@@@Z"(<4 x float> %t153)
  %t155 = load <2 x double>, ptr %v93, align 1
  %t156 = call i64 @"?whole2@@YA_JU__m128d@@@Z"(<2 x double> %t155)
  %t157 = trunc i64 %t156 to i32
  %t158 = add nsw i32 %t154, %t157
  %t159 = load <4 x float>, ptr %v91, align 1
  %t160 = call <4 x i32> @"?wholes@@YA?AT?$__vector@H$03@__clang@@T__m128@@@Z"(<4 x float> %t159)
  %t161 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t160)
  %t162 = add nsw i32 %t158, %t161
  %t163 = load <4 x float>, ptr %v91, align 1
  %t164 = call <4 x i32> @"?cut@@YA?AT?$__vector@H$03@__clang@@T__m128@@@Z"(<4 x float> %t163)
  %t165 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t164)
  %t166 = add nsw i32 %t162, %t165
  %t167 = load <2 x double>, ptr %v93, align 1
  %t168 = call <4 x i32> @"?cut2@@YA?AT?$__vector@H$03@__clang@@U__m128d@@@Z"(<2 x double> %t167)
  %t169 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t168)
  %t170 = add nsw i32 %t166, %t169
  %t171 = load <2 x double>, ptr %v93, align 1
  %t172 = call <4 x float> @"?narrow@@YA?AT__m128@@U__m128d@@@Z"(<2 x double> %t171)
  %t173 = call i32 @"?sum_f@@YAHT__m128@@@Z"(<4 x float> %t172)
  %t174 = add nsw i32 %t170, %t173
  %t175 = load i32, ptr %v114, align 4
  %t176 = add nsw i32 %t175, %t174
  store i32 %t176, ptr %v114, align 4
  %t177 = load <4 x i32>, ptr %v95, align 1
  %t178 = call <4 x i32> @"?order@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %t177)
  %t179 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t178)
  %t180 = srem i32 %t179, 1000
  %t181 = load <4 x float>, ptr %v92, align 1
  %t182 = load <4 x float>, ptr %v91, align 1
  %t183 = call <4 x float> @"?blend@@YA?AT__m128@@T1@0@Z"(<4 x float> %t182, <4 x float> %t181)
  %t184 = call i32 @"?sum_f@@YAHT__m128@@@Z"(<4 x float> %t183)
  %t185 = add nsw i32 %t180, %t184
  %t186 = load <4 x i32>, ptr %v95, align 1
  %t187 = call <4 x i32> @"?shifts@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %t186)
  %t188 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t187)
  %t189 = srem i32 %t188, 1000
  %t190 = add nsw i32 %t185, %t189
  %t191 = load i32, ptr %v114, align 4
  %t192 = add nsw i32 %t191, %t190
  store i32 %t192, ptr %v114, align 4
  %t193 = sext i32 0 to i64
  %t194 = mul i64 %t193, 1
  %t195 = getelementptr inbounds i8, ptr %v102, i64 %t194
  %t196 = load i8, ptr %t195, align 1
  %t197 = sext i32 2 to i64
  %t198 = mul i64 %t197, 1
  %t199 = getelementptr inbounds i8, ptr %v102, i64 %t198
  %t200 = load i8, ptr %t199, align 1
  %t201 = sext i8 %t200 to i32
  %t202 = mul nsw i32 %t201, 2
  %t203 = sext i8 %t196 to i32
  %t204 = add nsw i32 %t203, %t202
  %t205 = sext i32 3 to i64
  %t206 = mul i64 %t205, 1
  %t207 = getelementptr inbounds i8, ptr %v102, i64 %t206
  %t208 = load i8, ptr %t207, align 1
  %t209 = sext i8 %t208 to i32
  %t210 = mul nsw i32 %t209, 3
  %t211 = add nsw i32 %t204, %t210
  %t212 = sext i32 14 to i64
  %t213 = mul i64 %t212, 1
  %t214 = getelementptr inbounds i8, ptr %v102, i64 %t213
  %t215 = load i8, ptr %t214, align 1
  %t216 = sext i8 %t215 to i32
  %t217 = mul nsw i32 %t216, 5
  %t218 = add nsw i32 %t211, %t217
  %t219 = sext i32 15 to i64
  %t220 = mul i64 %t219, 1
  %t221 = getelementptr inbounds i8, ptr %v102, i64 %t220
  %t222 = load i8, ptr %t221, align 1
  %t223 = sext i8 %t222 to i32
  %t224 = mul nsw i32 %t223, 7
  %t225 = add nsw i32 %t218, %t224
  %t226 = sext i32 0 to i64
  %t227 = mul i64 %t226, 2
  %t228 = getelementptr inbounds i8, ptr %v103, i64 %t227
  %t229 = load i16, ptr %t228, align 2
  %t230 = sext i16 %t229 to i32
  %t231 = add nsw i32 %t225, %t230
  %t232 = sext i32 3 to i64
  %t233 = mul i64 %t232, 2
  %t234 = getelementptr inbounds i8, ptr %v103, i64 %t233
  %t235 = load i16, ptr %t234, align 2
  %t236 = sext i16 %t235 to i32
  %t237 = mul nsw i32 %t236, 2
  %t238 = add nsw i32 %t231, %t237
  %t239 = sext i32 7 to i64
  %t240 = mul i64 %t239, 2
  %t241 = getelementptr inbounds i8, ptr %v103, i64 %t240
  %t242 = load i16, ptr %t241, align 2
  %t243 = sext i16 %t242 to i32
  %t244 = mul nsw i32 %t243, 3
  %t245 = add nsw i32 %t238, %t244
  %t246 = load i32, ptr %v114, align 4
  %t247 = add nsw i32 %t246, %t245
  store i32 %t247, ptr %v114, align 4
  %t248 = load <4 x i32>, ptr %v96, align 1
  %t249 = load <4 x i32>, ptr %v95, align 1
  %t250 = call <4 x i32> @"?lower@@YA?AT?$__vector@H$03@__clang@@T12@0@Z"(<4 x i32> %t249, <4 x i32> %t248)
  %t251 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t250)
  %t252 = srem i32 %t251, 1000
  %t253 = load <4 x i32>, ptr %v98, align 1
  %t254 = load <4 x i32>, ptr %v97, align 1
  %t255 = call <4 x i32> @"?higher@@YA?AT?$__vector@I$03@__clang@@T12@0@Z"(<4 x i32> %t254, <4 x i32> %t253)
  %t256 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t255)
  %t257 = srem i32 %t256, 1000
  %t258 = add nsw i32 %t252, %t257
  %t259 = load <4 x float>, ptr %v92, align 1
  %t260 = load <4 x float>, ptr %v91, align 1
  %t261 = call <4 x float> @"?higher_f@@YA?AT__m128@@T1@0@Z"(<4 x float> %t260, <4 x float> %t259)
  %t262 = call i32 @"?sum_f@@YAHT__m128@@@Z"(<4 x float> %t261)
  %t263 = add nsw i32 %t258, %t262
  %t264 = load <4 x i32>, ptr %v95, align 1
  %t265 = call <4 x i32> @"?size@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %t264)
  %t266 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t265)
  %t267 = srem i32 %t266, 1000
  %t268 = add nsw i32 %t263, %t267
  %t269 = load i32, ptr %v114, align 4
  %t270 = add nsw i32 %t269, %t268
  store i32 %t270, ptr %v114, align 4
  %t271 = load <4 x i32>, ptr %v95, align 1
  %t272 = call <4 x float> @"?to_float@@YA?AT__m128@@T?$__vector@H$03@__clang@@@Z"(<4 x i32> %t271)
  %t273 = call i32 @"?sum_f@@YAHT__m128@@@Z"(<4 x float> %t272)
  %t274 = srem i32 %t273, 1000
  %t275 = sext i32 1 to i64
  %t276 = mul i64 %t275, 4
  %t277 = getelementptr inbounds i8, ptr %v111, i64 %t276
  %t278 = load float, ptr %t277, align 4
  %t279 = fdiv float %t278, 0x412E848000000000
  %t280 = fptosi float %t279 to i32
  %t281 = add nsw i32 %t274, %t280
  %t282 = sext i32 0 to i64
  %t283 = mul i64 %t282, 8
  %t284 = getelementptr inbounds i8, ptr %v112, i64 %t283
  %t285 = load double, ptr %t284, align 8
  %t286 = sitofp i32 2 to double
  %t287 = fmul double %t285, %t286
  %t288 = sext i32 1 to i64
  %t289 = mul i64 %t288, 8
  %t290 = getelementptr inbounds i8, ptr %v112, i64 %t289
  %t291 = load double, ptr %t290, align 8
  %t292 = sitofp i32 2 to double
  %t293 = fmul double %t291, %t292
  %t294 = fadd double %t287, %t293
  %t295 = fptosi double %t294 to i32
  %t296 = add nsw i32 %t281, %t295
  %t297 = sext i32 0 to i64
  %t298 = mul i64 %t297, 8
  %t299 = getelementptr inbounds i8, ptr %v113, i64 %t298
  %t300 = load double, ptr %t299, align 8
  %t301 = sext i32 1 to i64
  %t302 = mul i64 %t301, 8
  %t303 = getelementptr inbounds i8, ptr %v113, i64 %t302
  %t304 = load double, ptr %t303, align 8
  %t305 = fadd double %t300, %t304
  %t306 = fptosi double %t305 to i32
  %t307 = add nsw i32 %t296, %t306
  %t308 = load i32, ptr %v114, align 4
  %t309 = add nsw i32 %t308, %t307
  store i32 %t309, ptr %v114, align 4
  %t310 = load <4 x float>, ptr %v91, align 1
  %t311 = call <4 x i32> @"?to_int@@YA?AT?$__vector@H$03@__clang@@T__m128@@@Z"(<4 x float> %t310)
  %t312 = call i32 @"?sum@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t311)
  %t313 = load <4 x float>, ptr %v101, align 1
  %t314 = call i32 @"?sum_f@@YAHT__m128@@@Z"(<4 x float> %t313)
  %t315 = add nsw i32 %t312, %t314
  %t316 = load i32, ptr %v114, align 4
  %t317 = add nsw i32 %t316, %t315
  store i32 %t317, ptr %v114, align 4
  %t318 = load i32, ptr %v114, align 4
  ret i32 %t318
}

declare <4 x float> @llvm.x86.sse41.round.ps(<4 x float>, i32)

declare <2 x double> @llvm.x86.sse41.round.pd(<2 x double>, i32)

declare <4 x float> @llvm.x86.sse.min.ps(<4 x float>, <4 x float>)

declare <2 x double> @llvm.x86.sse2.max.pd(<2 x double>, <2 x double>)

declare i32 @llvm.x86.sse.movmsk.ps(<4 x float>)

declare i32 @llvm.x86.sse2.movmsk.pd(<2 x double>)

declare float @llvm.sqrt.f32(float)

declare double @llvm.sqrt.f64(double)

declare i32 @llvm.x86.sse.cvtss2si(<4 x float>)

declare i32 @llvm.x86.sse.cvttss2si(<4 x float>)

declare i64 @llvm.x86.sse2.cvtsd2si64(<2 x double>)

declare i32 @llvm.x86.sse2.cvttsd2si(<2 x double>)

declare <4 x i32> @llvm.x86.sse2.cvtps2dq(<4 x float>)

declare <4 x i32> @llvm.x86.sse2.cvttps2dq(<4 x float>)

declare <4 x i32> @llvm.x86.sse2.cvttpd2dq(<2 x double>)

declare <4 x float> @llvm.x86.sse2.cvtpd2ps(<2 x double>)

declare <4 x i32> @llvm.x86.sse2.pslli.d(<4 x i32>, i32)

declare <4 x i32> @llvm.x86.sse2.psrli.d(<4 x i32>, i32)

declare <4 x i32> @llvm.x86.sse2.psrai.d(<4 x i32>, i32)

declare <16 x i8> @llvm.x86.sse2.packsswb.128(<8 x i16>, <8 x i16>)

declare <8 x i16> @llvm.x86.sse2.packssdw.128(<4 x i32>, <4 x i32>)

declare <4 x i32> @llvm.smin.v4i32(<4 x i32>, <4 x i32>)

declare <4 x i32> @llvm.umax.v4i32(<4 x i32>, <4 x i32>)

declare <4 x float> @llvm.maxnum.v4f32(<4 x float>, <4 x float>)

declare <4 x i32> @llvm.abs.v4i32(<4 x i32>, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local <4 x float> @"?add@@YA?AT__m128@@T1@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v25 = alloca <4 x float>, align 16
  %v26 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v25, align 1
  store <4 x float> %a1, ptr %v26, align 1
  %t0 = load <4 x float>, ptr %v25, align 1
  %t1 = load <4 x float>, ptr %v26, align 1
  %t2 = fadd <4 x float> %t0, %t1
  ret <4 x float> %t2
}

define dso_local <4 x float> @"?blend@@YA?AT__m128@@T1@00@Z"(<4 x float> %a0, <4 x float> %a1, <4 x float> %a2) {
L0:
  %v28 = alloca <4 x float>, align 16
  %v29 = alloca <4 x float>, align 16
  %v30 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v28, align 1
  store <4 x float> %a1, ptr %v29, align 1
  store <4 x float> %a2, ptr %v30, align 1
  %t0 = load <4 x float>, ptr %v28, align 1
  %t1 = load <4 x float>, ptr %v30, align 1
  %t2 = load <4 x float>, ptr %v30, align 1
  %t3 = fsub <4 x float> %t1, %t2
  %t4 = load <4 x float>, ptr %v30, align 1
  %t5 = fadd <4 x float> %t3, %t4
  %t6 = fmul <4 x float> %t0, %t5
  %t7 = load <4 x float>, ptr %v29, align 1
  %t8 = fadd <4 x float> %t6, %t7
  %t9 = load <4 x float>, ptr %v28, align 1
  %t10 = load <4 x float>, ptr %v30, align 1
  %t11 = fdiv <4 x float> %t9, %t10
  %t12 = fsub <4 x float> %t8, %t11
  ret <4 x float> %t12
}

define dso_local <4 x i32> @"?ints@@YA?AT?$__vector@H$03@__clang@@T12@0@Z"(<4 x i32> %a0, <4 x i32> %a1) {
L0:
  %v32 = alloca <4 x i32>, align 16
  %v33 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v32, align 1
  store <4 x i32> %a1, ptr %v33, align 1
  %t0 = load <4 x i32>, ptr %v32, align 1
  %t1 = load <4 x i32>, ptr %v33, align 1
  %t2 = add <4 x i32> %t0, %t1
  %t3 = load <4 x i32>, ptr %v32, align 1
  %t4 = mul <4 x i32> %t2, %t3
  %t5 = load <4 x i32>, ptr %v33, align 1
  %t6 = sub <4 x i32> %t4, %t5
  %t7 = load <4 x i32>, ptr %v32, align 1
  %t8 = load <4 x i32>, ptr %v33, align 1
  %t9 = and <4 x i32> %t7, %t8
  %t10 = xor <4 x i32> %t6, %t9
  %t11 = load <4 x i32>, ptr %v32, align 1
  %t12 = load <4 x i32>, ptr %v33, align 1
  %t13 = srem <4 x i32> %t11, %t12
  %t14 = or <4 x i32> %t10, %t13
  %t15 = load <4 x i32>, ptr %v32, align 1
  %t16 = load <4 x i32>, ptr %v33, align 1
  %t17 = shl <4 x i32> %t15, %t16
  %t18 = or <4 x i32> %t14, %t17
  %t19 = load <4 x i32>, ptr %v32, align 1
  %t20 = load <4 x i32>, ptr %v33, align 1
  %t21 = ashr <4 x i32> %t19, %t20
  %t22 = or <4 x i32> %t18, %t21
  ret <4 x i32> %t22
}

define dso_local <2 x i64> @"?as_bits@@YA?AT__m128i@@U__m128d@@@Z"(<2 x double> %a0) {
L0:
  %v35 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v35, align 1
  %t0 = load <2 x double>, ptr %v35, align 1
  %t1 = bitcast <2 x double> %t0 to <2 x i64>
  ret <2 x i64> %t1
}

define dso_local <4 x i32> @"?reinterpret@@YA?AT?$__vector@H$03@__clang@@T__m128@@@Z"(<4 x float> %a0) {
L0:
  %v37 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v37, align 1
  %t0 = load <4 x float>, ptr %v37, align 1
  %t1 = bitcast <4 x float> %t0 to <4 x i32>
  ret <4 x i32> %t1
}

define dso_local <2 x double> @"?from_bits@@YA?AU__m128d@@T__m128i@@@Z"(<2 x i64> %a0) {
L0:
  %v39 = alloca <2 x i64>, align 16
  store <2 x i64> %a0, ptr %v39, align 1
  %t0 = load <2 x i64>, ptr %v39, align 1
  %t1 = bitcast <2 x i64> %t0 to <2 x double>
  ret <2 x double> %t1
}

define dso_local void @"?make@@YA?AURegister@@NN@Z"(ptr sret([32 x i8]) align 16 %ret, double %a0, double %a1) {
L0:
  %v41 = alloca double, align 8
  %v42 = alloca double, align 8
  %v44 = getelementptr inbounds i8, ptr %ret, i64 0
  %v45 = alloca <2 x double>, align 16
  %v46 = alloca <2 x double>, align 16
  store double %a0, ptr %v41, align 8
  store double %a1, ptr %v42, align 8
  store <2 x double> zeroinitializer, ptr %v45, align 1
  %t0 = load double, ptr %v41, align 8
  store double %t0, ptr %v45, align 8
  %t1 = load double, ptr %v42, align 8
  %t2 = getelementptr inbounds i8, ptr %v45, i64 8
  store double %t1, ptr %t2, align 8
  store <2 x double> zeroinitializer, ptr %v46, align 1
  %t3 = load double, ptr %v42, align 8
  store double %t3, ptr %v46, align 8
  %t4 = load double, ptr %v41, align 8
  %t5 = getelementptr inbounds i8, ptr %v46, i64 8
  store double %t4, ptr %t5, align 8
  %t6 = load <2 x double>, ptr %v45, align 1
  %t7 = load <2 x double>, ptr %v46, align 1
  %t8 = fadd <2 x double> %t6, %t7
  store <2 x double> %t8, ptr %v44, align 1
  %t9 = load <2 x double>, ptr %v45, align 1
  %t10 = load <2 x double>, ptr %v46, align 1
  %t11 = fmul <2 x double> %t9, %t10
  %t12 = getelementptr inbounds i8, ptr %v44, i64 16
  store <2 x double> %t11, ptr %t12, align 1
  ret void
}

define dso_local void @"?sum@@YA?AURegister@@AEBU1@U1@@Z"(ptr sret([32 x i8]) align 16 %ret, ptr %a0, ptr %a1) {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v50 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  call void @llvm.memset.p0.i64(ptr align 16 %v50, i8 0, i64 32, i1 false)
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load <2 x double>, ptr %t0, align 1
  %t2 = load ptr, ptr %v48, align 8
  %t3 = load <2 x double>, ptr %t2, align 1
  %t4 = fadd <2 x double> %t1, %t3
  store <2 x double> %t4, ptr %v50, align 1
  %t5 = getelementptr inbounds i8, ptr %v50, i64 16
  %t6 = load ptr, ptr %v47, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 16
  %t8 = load <2 x double>, ptr %t7, align 1
  %t9 = load ptr, ptr %v48, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 16
  %t11 = load <2 x double>, ptr %t10, align 1
  %t12 = fsub <2 x double> %t8, %t11
  store <2 x double> %t12, ptr %t5, align 1
  ret void
}

define dso_local double @"?lane@@YANU__m128d@@H@Z"(<2 x double> %a0, i32 %a1) {
L0:
  %v51 = alloca <2 x double>, align 16
  %v52 = alloca i32, align 4
  %v54 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v51, align 1
  store i32 %a1, ptr %v52, align 4
  %t0 = load <2 x double>, ptr %v51, align 1
  store <2 x double> %t0, ptr %v54, align 1
  %t1 = load i32, ptr %v52, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %v54, i64 %t3
  %t5 = load double, ptr %t4, align 8
  ret double %t5
}

define dso_local void @"?set_lane@@YAXAEAT__m128@@HM@Z"(ptr %a0, i32 %a1, float %a2) {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %v57 = alloca float, align 4
  store ptr %a0, ptr %v55, align 8
  store i32 %a1, ptr %v56, align 4
  store float %a2, ptr %v57, align 4
  %t0 = load float, ptr %v57, align 4
  %t1 = load ptr, ptr %v55, align 8
  %t2 = load i32, ptr %v56, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  store float %t0, ptr %t5, align 4
  ret void
}

define dso_local void @"?mixed@@YA?AUMixed@@T__m128@@@Z"(ptr sret([48 x i8]) align 16 %ret, <4 x float> %a0) {
L0:
  %v59 = alloca <4 x float>, align 16
  %v61 = getelementptr inbounds i8, ptr %ret, i64 0
  store <4 x float> %a0, ptr %v59, align 1
  call void @llvm.memset.p0.i64(ptr align 16 %v61, i8 0, i64 48, i1 false)
  store i32 7, ptr %v61, align 4
  %t0 = getelementptr inbounds i8, ptr %v61, i64 16
  %t1 = load <4 x float>, ptr %v59, align 1
  store <4 x float> %t1, ptr %t0, align 1
  %t2 = getelementptr inbounds i8, ptr %v61, i64 32
  store i8 120, ptr %t2, align 1
  %t3 = getelementptr inbounds i8, ptr %v61, i64 16
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load float, ptr %t6, align 4
  %t8 = sitofp i32 1 to float
  %t9 = fadd float %t7, %t8
  store float %t9, ptr %t6, align 4
  ret void
}

define dso_local <4 x double> @"?wide@@YA?AU__m256d@@U1@0@Z"(<4 x double> %a0, <4 x double> %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx" {
L0:
  %v62 = alloca <4 x double>, align 32
  %v63 = alloca <4 x double>, align 32
  store <4 x double> %a0, ptr %v62, align 1
  store <4 x double> %a1, ptr %v63, align 1
  %t0 = load <4 x double>, ptr %v62, align 1
  %t1 = load <4 x double>, ptr %v63, align 1
  %t2 = load <4 x double>, ptr %v62, align 1
  %t3 = fmul <4 x double> %t1, %t2
  %t4 = fadd <4 x double> %t0, %t3
  ret <4 x double> %t4
}

define dso_local i32 @"?run@@YAHXZ"() "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx" {
L0:
  %m0 = alloca [32 x i8], align 16
  %v66 = alloca <4 x float>, align 16
  %v67 = alloca <4 x float>, align 16
  %v68 = alloca <4 x float>, align 16
  %v69 = alloca <4 x float>, align 16
  %v70 = alloca <4 x float>, align 16
  %v71 = alloca <4 x i32>, align 16
  %v72 = alloca <4 x i32>, align 16
  %v73 = alloca <4 x i32>, align 16
  %v74 = alloca <2 x double>, align 16
  %v75 = alloca <2 x i64>, align 16
  %v76 = alloca <2 x double>, align 16
  %v77 = alloca <4 x i32>, align 16
  %v78 = alloca [32 x i8], align 16
  %v79 = alloca [32 x i8], align 16
  %v80 = alloca [48 x i8], align 16
  %v81 = alloca <4 x double>, align 32
  %v82 = alloca <4 x double>, align 32
  %v83 = alloca <4 x float>, align 16
  store <4 x float> zeroinitializer, ptr %v66, align 1
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v66, align 4
  %t1 = sitofp i32 2 to float
  %t2 = getelementptr inbounds i8, ptr %v66, i64 4
  store float %t1, ptr %t2, align 4
  %t3 = sitofp i32 3 to float
  %t4 = getelementptr inbounds i8, ptr %v66, i64 8
  store float %t3, ptr %t4, align 4
  %t5 = sitofp i32 4 to float
  %t6 = getelementptr inbounds i8, ptr %v66, i64 12
  store float %t5, ptr %t6, align 4
  store <4 x float> zeroinitializer, ptr %v67, align 1
  %t7 = sitofp i32 10 to float
  store float %t7, ptr %v67, align 4
  %t8 = sitofp i32 20 to float
  %t9 = getelementptr inbounds i8, ptr %v67, i64 4
  store float %t8, ptr %t9, align 4
  %t10 = sitofp i32 30 to float
  %t11 = getelementptr inbounds i8, ptr %v67, i64 8
  store float %t10, ptr %t11, align 4
  %t12 = sitofp i32 40 to float
  %t13 = getelementptr inbounds i8, ptr %v67, i64 12
  store float %t12, ptr %t13, align 4
  store <4 x float> zeroinitializer, ptr %v68, align 1
  %t14 = sitofp i32 2 to float
  store float %t14, ptr %v68, align 4
  %t15 = sitofp i32 2 to float
  %t16 = getelementptr inbounds i8, ptr %v68, i64 4
  store float %t15, ptr %t16, align 4
  %t17 = sitofp i32 4 to float
  %t18 = getelementptr inbounds i8, ptr %v68, i64 8
  store float %t17, ptr %t18, align 4
  %t19 = sitofp i32 4 to float
  %t20 = getelementptr inbounds i8, ptr %v68, i64 12
  store float %t19, ptr %t20, align 4
  %t21 = load <4 x float>, ptr %v67, align 1
  %t22 = load <4 x float>, ptr %v66, align 1
  %t23 = call <4 x float> @"?add@@YA?AT__m128@@T1@0@Z"(<4 x float> %t22, <4 x float> %t21)
  store <4 x float> %t23, ptr %v69, align 1
  %t24 = load <4 x float>, ptr %v68, align 1
  %t25 = load <4 x float>, ptr %v67, align 1
  %t26 = load <4 x float>, ptr %v66, align 1
  %t27 = call <4 x float> @"?blend@@YA?AT__m128@@T1@00@Z"(<4 x float> %t26, <4 x float> %t25, <4 x float> %t24)
  store <4 x float> %t27, ptr %v70, align 1
  call void @"?set_lane@@YAXAEAT__m128@@HM@Z"(ptr %v69, i32 1, float 0x4059200000000000)
  store <4 x i32> zeroinitializer, ptr %v71, align 1
  store i32 1, ptr %v71, align 4
  %t28 = getelementptr inbounds i8, ptr %v71, i64 4
  store i32 2, ptr %t28, align 4
  %t29 = getelementptr inbounds i8, ptr %v71, i64 8
  store i32 3, ptr %t29, align 4
  %t30 = getelementptr inbounds i8, ptr %v71, i64 12
  store i32 4, ptr %t30, align 4
  store <4 x i32> zeroinitializer, ptr %v72, align 1
  store i32 4, ptr %v72, align 4
  %t31 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 3, ptr %t31, align 4
  %t32 = getelementptr inbounds i8, ptr %v72, i64 8
  store i32 2, ptr %t32, align 4
  %t33 = getelementptr inbounds i8, ptr %v72, i64 12
  store i32 1, ptr %t33, align 4
  %t34 = load <4 x i32>, ptr %v72, align 1
  %t35 = load <4 x i32>, ptr %v71, align 1
  %t36 = call <4 x i32> @"?ints@@YA?AT?$__vector@H$03@__clang@@T12@0@Z"(<4 x i32> %t35, <4 x i32> %t34)
  store <4 x i32> %t36, ptr %v73, align 1
  store <2 x double> zeroinitializer, ptr %v74, align 1
  store double 0x3FF8000000000000, ptr %v74, align 8
  %t37 = fneg double 0x4004000000000000
  %t38 = getelementptr inbounds i8, ptr %v74, i64 8
  store double %t37, ptr %t38, align 8
  %t39 = load <2 x double>, ptr %v74, align 1
  %t40 = call <2 x i64> @"?as_bits@@YA?AT__m128i@@U__m128d@@@Z"(<2 x double> %t39)
  store <2 x i64> %t40, ptr %v75, align 1
  %t41 = load <2 x i64>, ptr %v75, align 1
  %t42 = call <2 x double> @"?from_bits@@YA?AU__m128d@@T__m128i@@@Z"(<2 x i64> %t41)
  store <2 x double> %t42, ptr %v76, align 1
  %t43 = load <4 x float>, ptr %v66, align 1
  %t44 = call <4 x i32> @"?reinterpret@@YA?AT?$__vector@H$03@__clang@@T__m128@@@Z"(<4 x float> %t43)
  store <4 x i32> %t44, ptr %v77, align 1
  %t45 = sitofp i32 4 to double
  %t46 = sitofp i32 3 to double
  call void @"?make@@YA?AURegister@@NN@Z"(ptr sret([32 x i8]) align 16 %v78, double %t46, double %t45)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %m0, ptr align 16 %v78, i64 32, i1 false)
  call void @"?sum@@YA?AURegister@@AEBU1@U1@@Z"(ptr sret([32 x i8]) align 16 %v79, ptr %v78, ptr %m0)
  %t47 = load <4 x float>, ptr %v66, align 1
  call void @"?mixed@@YA?AUMixed@@T__m128@@@Z"(ptr sret([48 x i8]) align 16 %v80, <4 x float> %t47)
  store <4 x double> zeroinitializer, ptr %v81, align 1
  %t48 = sitofp i32 1 to double
  store double %t48, ptr %v81, align 8
  %t49 = sitofp i32 2 to double
  %t50 = getelementptr inbounds i8, ptr %v81, i64 8
  store double %t49, ptr %t50, align 8
  %t51 = sitofp i32 3 to double
  %t52 = getelementptr inbounds i8, ptr %v81, i64 16
  store double %t51, ptr %t52, align 8
  %t53 = sitofp i32 4 to double
  %t54 = getelementptr inbounds i8, ptr %v81, i64 24
  store double %t53, ptr %t54, align 8
  %t55 = load <4 x double>, ptr %v81, align 1
  %t56 = load <4 x double>, ptr %v81, align 1
  %t57 = call <4 x double> @"?wide@@YA?AU__m256d@@U1@0@Z"(<4 x double> %t56, <4 x double> %t55)
  store <4 x double> %t57, ptr %v82, align 1
  store <4 x float> zeroinitializer, ptr %v83, align 1
  %t58 = sext i32 0 to i64
  %t59 = mul i64 %t58, 4
  %t60 = getelementptr inbounds i8, ptr %v69, i64 %t59
  %t61 = load float, ptr %t60, align 4
  %t62 = sext i32 1 to i64
  %t63 = mul i64 %t62, 4
  %t64 = getelementptr inbounds i8, ptr %v69, i64 %t63
  %t65 = load float, ptr %t64, align 4
  %t66 = fadd float %t61, %t65
  %t67 = sext i32 3 to i64
  %t68 = mul i64 %t67, 4
  %t69 = getelementptr inbounds i8, ptr %v69, i64 %t68
  %t70 = load float, ptr %t69, align 4
  %t71 = fadd float %t66, %t70
  %t72 = fptosi float %t71 to i32
  %t73 = sext i32 0 to i64
  %t74 = mul i64 %t73, 4
  %t75 = getelementptr inbounds i8, ptr %v70, i64 %t74
  %t76 = load float, ptr %t75, align 4
  %t77 = sext i32 2 to i64
  %t78 = mul i64 %t77, 4
  %t79 = getelementptr inbounds i8, ptr %v70, i64 %t78
  %t80 = load float, ptr %t79, align 4
  %t81 = sitofp i32 3 to float
  %t82 = fmul float %t80, %t81
  %t83 = fadd float %t76, %t82
  %t84 = fptosi float %t83 to i32
  %t85 = add nsw i32 %t72, %t84
  %t86 = sext i32 0 to i64
  %t87 = mul i64 %t86, 4
  %t88 = getelementptr inbounds i8, ptr %v73, i64 %t87
  %t89 = load i32, ptr %t88, align 4
  %t90 = add nsw i32 %t85, %t89
  %t91 = sext i32 1 to i64
  %t92 = mul i64 %t91, 4
  %t93 = getelementptr inbounds i8, ptr %v73, i64 %t92
  %t94 = load i32, ptr %t93, align 4
  %t95 = mul nsw i32 %t94, 3
  %t96 = add nsw i32 %t90, %t95
  %t97 = sext i32 2 to i64
  %t98 = mul i64 %t97, 4
  %t99 = getelementptr inbounds i8, ptr %v73, i64 %t98
  %t100 = load i32, ptr %t99, align 4
  %t101 = mul nsw i32 %t100, 5
  %t102 = add nsw i32 %t96, %t101
  %t103 = sext i32 3 to i64
  %t104 = mul i64 %t103, 4
  %t105 = getelementptr inbounds i8, ptr %v73, i64 %t104
  %t106 = load i32, ptr %t105, align 4
  %t107 = mul nsw i32 %t106, 7
  %t108 = add nsw i32 %t102, %t107
  %t109 = sext i32 0 to i64
  %t110 = mul i64 %t109, 8
  %t111 = getelementptr inbounds i8, ptr %v75, i64 %t110
  %t112 = load i64, ptr %t111, align 8
  %t113 = sext i32 52 to i64
  %t114 = ashr i64 %t112, %t113
  %t115 = trunc i64 %t114 to i32
  %t116 = add nsw i32 %t108, %t115
  %t117 = sext i32 1 to i64
  %t118 = mul i64 %t117, 8
  %t119 = getelementptr inbounds i8, ptr %v76, i64 %t118
  %t120 = load double, ptr %t119, align 8
  %t121 = fptosi double %t120 to i32
  %t122 = add nsw i32 %t116, %t121
  %t123 = sext i32 0 to i64
  %t124 = mul i64 %t123, 4
  %t125 = getelementptr inbounds i8, ptr %v77, i64 %t124
  %t126 = load i32, ptr %t125, align 4
  %t127 = ashr i32 %t126, 20
  %t128 = add nsw i32 %t122, %t127
  %t129 = load <2 x double>, ptr %v79, align 1
  %t130 = call double @"?lane@@YANU__m128d@@H@Z"(<2 x double> %t129, i32 0)
  %t131 = getelementptr inbounds i8, ptr %v79, i64 16
  %t132 = load <2 x double>, ptr %t131, align 1
  %t133 = call double @"?lane@@YANU__m128d@@H@Z"(<2 x double> %t132, i32 1)
  %t134 = fadd double %t130, %t133
  %t135 = fptosi double %t134 to i32
  %t136 = add nsw i32 %t128, %t135
  %t137 = load i32, ptr %v80, align 4
  %t138 = add nsw i32 %t136, %t137
  %t139 = getelementptr inbounds i8, ptr %v80, i64 16
  %t140 = sext i32 2 to i64
  %t141 = mul i64 %t140, 4
  %t142 = getelementptr inbounds i8, ptr %t139, i64 %t141
  %t143 = load float, ptr %t142, align 4
  %t144 = fptosi float %t143 to i32
  %t145 = add nsw i32 %t138, %t144
  %t146 = getelementptr inbounds i8, ptr %v80, i64 32
  %t147 = load i8, ptr %t146, align 1
  %t148 = sext i8 %t147 to i32
  %t149 = add nsw i32 %t145, %t148
  %t150 = sext i32 0 to i64
  %t151 = mul i64 %t150, 8
  %t152 = getelementptr inbounds i8, ptr %v82, i64 %t151
  %t153 = load double, ptr %t152, align 8
  %t154 = sext i32 3 to i64
  %t155 = mul i64 %t154, 8
  %t156 = getelementptr inbounds i8, ptr %v82, i64 %t155
  %t157 = load double, ptr %t156, align 8
  %t158 = fadd double %t153, %t157
  %t159 = fptosi double %t158 to i32
  %t160 = add nsw i32 %t149, %t159
  %t161 = sext i32 2 to i64
  %t162 = mul i64 %t161, 4
  %t163 = getelementptr inbounds i8, ptr %v83, i64 %t162
  %t164 = load float, ptr %t163, align 4
  %t165 = fptosi float %t164 to i32
  %t166 = add nsw i32 %t160, %t165
  %t167 = trunc i64 48 to i32
  %t168 = add nsw i32 %t166, %t167
  %t169 = trunc i64 32 to i32
  %t170 = add nsw i32 %t168, %t169
  ret i32 %t170
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


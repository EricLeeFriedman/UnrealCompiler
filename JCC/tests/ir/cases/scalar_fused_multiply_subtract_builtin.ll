target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca <2 x double>, align 16
  %v19 = alloca <2 x double>, align 16
  %v20 = alloca <2 x double>, align 16
  %v21 = alloca <2 x double>, align 16
  store <2 x double> zeroinitializer, ptr %v18, align 1
  store double 0x4000000000000000, ptr %v18, align 8
  %t0 = getelementptr inbounds i8, ptr %v18, i64 8
  store double 0x4022000000000000, ptr %t0, align 8
  store <2 x double> zeroinitializer, ptr %v19, align 1
  store double 0x4008000000000000, ptr %v19, align 8
  %t1 = getelementptr inbounds i8, ptr %v19, i64 8
  store double 0x3FF0000000000000, ptr %t1, align 8
  store <2 x double> zeroinitializer, ptr %v20, align 1
  store double 0x3FF0000000000000, ptr %v20, align 8
  %t2 = getelementptr inbounds i8, ptr %v20, i64 8
  store double 0x3FF0000000000000, ptr %t2, align 8
  %t3 = load <2 x double>, ptr %v20, align 1
  %t4 = load <2 x double>, ptr %v19, align 1
  %t5 = load <2 x double>, ptr %v18, align 1
  %t6 = call <2 x double> @"?fmsub_sd@@YA?AU__m128d@@U1@00@Z"(<2 x double> %t5, <2 x double> %t4, <2 x double> %t3)
  store <2 x double> %t6, ptr %v21, align 1
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v21, i64 %t8
  %t10 = load double, ptr %t9, align 8
  %t11 = sitofp i32 10 to double
  %t12 = fmul double %t10, %t11
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %v21, i64 %t14
  %t16 = load double, ptr %t15, align 8
  %t17 = fadd double %t12, %t16
  %t18 = fptosi double %t17 to i32
  ret i32 %t18
}

define internal <2 x double> @"?fmsub_sd@@YA?AU__m128d@@U1@00@Z"(<2 x double> %a0, <2 x double> %a1, <2 x double> %a2) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+fma" {
L0:
  %v13 = alloca <2 x double>, align 16
  %v14 = alloca <2 x double>, align 16
  %v15 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v13, align 1
  store <2 x double> %a1, ptr %v14, align 1
  store <2 x double> %a2, ptr %v15, align 1
  %t0 = load <2 x double>, ptr %v13, align 1
  %t1 = load <2 x double>, ptr %v14, align 1
  %t2 = load <2 x double>, ptr %v15, align 1
  %t3 = fneg <2 x double> %t2
  %t4 = extractelement <2 x double> %t0, i64 0
  %t5 = extractelement <2 x double> %t1, i64 0
  %t6 = extractelement <2 x double> %t3, i64 0
  %t7 = call double @llvm.fma.f64(double %t4, double %t5, double %t6)
  %t8 = insertelement <2 x double> %t0, double %t7, i64 0
  ret <2 x double> %t8
}

declare double @llvm.fma.f64(double, double, double)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca [24 x i8], align 8
  %v65 = alloca double, align 8
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v64, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v64, i8 0, i64 24, i1 false)
  store double 0x3FF0000000000000, ptr %v64, align 8
  %t0 = getelementptr inbounds i8, ptr %v64, i64 8
  store double 0x4000000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v64, i64 16
  store double 0x4008000000000000, ptr %t1, align 8
  %t2 = sitofp i32 0 to double
  store double %t2, ptr %v65, align 8
  call void @"??$CalculateVolume@N@Chaos@@YAXAEBU?$TParticles@N$02@0@AEAN@Z"(ptr %v64, ptr %v65)
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 4, i1 false)
  store i32 0, ptr %v66, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 4, i1 false)
  store float 0x4000000000000000, ptr %v67, align 4
  %t3 = call ptr @"??$?6M$03@@YAAEAUArchive@@AEAU0@AEAU?$PerPlatform@M$03@@@Z"(ptr %v66, ptr %v67)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  store i32 1, ptr %v68, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 4, i1 false)
  store i32 2, ptr %v69, align 4
  %t4 = load double, ptr %v65, align 8
  %t5 = fptosi double %t4 to i32
  %t6 = load i32, ptr %v66, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$Unique@UWatch@@U1@@Util@@YAHPEAUWatch@@PEBU1@@Z"(ptr %v68, ptr %v69)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define weak_odr dso_local dllexport void @"??$CalculateVolume@N@Chaos@@YAXAEBU?$TParticles@N$02@0@AEAN@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = load ptr, ptr %v24, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load double, ptr %t8, align 8
  %t10 = fadd double %t4, %t9
  %t11 = load ptr, ptr %v24, align 8
  %t12 = sext i32 2 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load double, ptr %t14, align 8
  %t16 = fadd double %t10, %t15
  %t17 = load ptr, ptr %v25, align 8
  store double %t16, ptr %t17, align 8
  ret void
}

$"??$CalculateVolume@N@Chaos@@YAXAEBU?$TParticles@N$02@0@AEAN@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??$?6M$03@@YAAEAUArchive@@AEAU0@AEAU?$PerPlatform@M$03@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = fptosi float %t1 to i32
  %t3 = add nsw i32 %t2, 4
  %t4 = load ptr, ptr %v41, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %v41, align 8
  ret ptr %t7
}

$"??$?6M$03@@YAAEAUArchive@@AEAU0@AEAU?$PerPlatform@M$03@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Unique@UWatch@@U1@@Util@@YAHPEAUWatch@@PEBU1@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v60, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$Unique@UWatch@@U1@@Util@@YAHPEAUWatch@@PEBU1@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


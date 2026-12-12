target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport i64 @"??$Get@M@Ext@@SA?AU?$VoE@MW4Res@@@@AEBHH@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %a0, ptr %v34, align 8
  store i32 %a1, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store float 0x3FF8000000000000, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  ret i64 %t1
}

define dso_local dllexport void @"??$Get@N@Ext@@SA?AU?$VoE@NW4Res@@@@AEBHH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i32 %a1) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %a0, ptr %v37, align 8
  store i32 %a1, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  store double 0x4004000000000000, ptr %ret, align 8
  %t0 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 0, ptr %t0, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  store i32 0, ptr %v41, align 4
  %t0 = call i64 @"??$Get@M@Ext@@SA?AU?$VoE@MW4Res@@@@AEBHH@Z"(ptr %v41, i32 1)
  store i64 %t0, ptr %m0, align 4
  %t1 = load float, ptr %m0, align 4
  call void @"??$Get@N@Ext@@SA?AU?$VoE@NW4Res@@@@AEBHH@Z"(ptr sret([16 x i8]) align 8 %m1, ptr %v41, i32 2)
  %t2 = load double, ptr %m1, align 8
  %t3 = fpext float %t1 to double
  %t4 = fadd double %t3, %t2
  %t5 = fptosi double %t4 to i32
  ret i32 %t5
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


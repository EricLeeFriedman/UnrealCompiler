target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %v22 = alloca [3 x float], align 4
  %v23 = alloca [2 x float], align 4
  %v24 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 12, i1 false)
  store float 0x3FF0000000000000, ptr %v22, align 4
  %t0 = getelementptr inbounds i8, ptr %v22, i64 4
  store float 0x4000000000000000, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v22, i64 8
  store float 0x4010000000000000, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 8, i1 false)
  store float 0x4020000000000000, ptr %v23, align 4
  %t2 = getelementptr inbounds i8, ptr %v23, i64 4
  store float 0x4030000000000000, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 12, i1 false)
  store i32 1, ptr %v24, align 4
  %t3 = getelementptr inbounds i8, ptr %v24, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v24, i64 8
  store i32 32, ptr %t4, align 4
  %t5 = call float @"sum"(i32 2, ptr %v22, ptr %v23, ptr %v24)
  %t6 = fptosi float %t5 to i32
  ret i32 %t6
}

define internal float @"sum"(i32 %a0, ptr %a1, ptr %a2, ptr %a3) {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store i32 %a0, ptr %v16, align 4
  store ptr %a1, ptr %v17, align 8
  store ptr %a2, ptr %v18, align 8
  store ptr %a3, ptr %v19, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load float, ptr %t3, align 4
  %t5 = load ptr, ptr %v17, align 8
  %t6 = load i32, ptr %v16, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load float, ptr %t9, align 4
  %t11 = fadd float %t4, %t10
  %t12 = load ptr, ptr %v18, align 8
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load float, ptr %t15, align 4
  %t17 = fadd float %t11, %t16
  %t18 = load ptr, ptr %v19, align 8
  %t19 = sext i32 2 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = sitofp i32 %t22 to float
  %t24 = fadd float %t17, %t23
  ret float %t24
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


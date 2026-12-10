target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [16 x i8], align 4
  %v29 = alloca [16 x i8], align 4
  %v30 = alloca [1 x i32], align 4
  %v31 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v28, align 4
  %t1 = getelementptr inbounds i8, ptr %v28, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v28, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v28, i64 12
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 2, ptr %v30, align 4
  call void @"??$Extract@UArr@@U1@@@YAXAEBUArr@@AEAU0@QEAH@Z"(ptr %v28, ptr %v29, ptr %v30)
  store ptr %v30, ptr %v31, align 8
  %t7 = load ptr, ptr %v31, align 8
  call void @"??$Extract@UArr@@U1@@@YAXAEBUArr@@AEAU0@QEAH@Z"(ptr %v28, ptr %v29, ptr %t7)
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v29, i64 %t9
  %t11 = load float, ptr %t10, align 4
  %t12 = fptosi float %t11 to i32
  ret i32 %t12
}

define linkonce_odr dso_local void @"??$Extract@UArr@@U1@@@YAXAEBUArr@@AEAU0@QEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  store ptr %a2, ptr %v24, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  %t9 = load float, ptr %t8, align 4
  %t10 = load ptr, ptr %v23, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  store float %t9, ptr %t13, align 4
  ret void
}

$"??$Extract@UArr@@U1@@@YAXAEBUArr@@AEAU0@QEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


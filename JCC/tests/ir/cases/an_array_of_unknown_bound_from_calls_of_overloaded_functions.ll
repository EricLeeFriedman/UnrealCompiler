target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local <4 x float> @"?Make@@YA?AT__m128@@IIII@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) {
L0:
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v20 = alloca <4 x float>, align 16
  store i32 %a0, ptr %v15, align 4
  store i32 %a1, ptr %v16, align 4
  store i32 %a2, ptr %v17, align 4
  store i32 %a3, ptr %v18, align 4
  store <4 x float> zeroinitializer, ptr %v20, align 1
  %t0 = load i32, ptr %v15, align 4
  %t1 = uitofp i32 %t0 to float
  store float %t1, ptr %v20, align 4
  %t2 = load i32, ptr %v16, align 4
  %t3 = uitofp i32 %t2 to float
  %t4 = getelementptr inbounds i8, ptr %v20, i64 4
  store float %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v17, align 4
  %t6 = uitofp i32 %t5 to float
  %t7 = getelementptr inbounds i8, ptr %v20, i64 8
  store float %t6, ptr %t7, align 4
  %t8 = load i32, ptr %v18, align 4
  %t9 = uitofp i32 %t8 to float
  %t10 = getelementptr inbounds i8, ptr %v20, i64 12
  store float %t9, ptr %t10, align 4
  %t11 = load <4 x float>, ptr %v20, align 1
  ret <4 x float> %t11
}

define dso_local <4 x float> @"?Make@@YA?AT__m128@@MMMM@Z"(float %a0, float %a1, float %a2, float %a3) {
L0:
  %v21 = alloca float, align 4
  %v22 = alloca float, align 4
  %v23 = alloca float, align 4
  %v24 = alloca float, align 4
  %v26 = alloca <4 x float>, align 16
  store float %a0, ptr %v21, align 4
  store float %a1, ptr %v22, align 4
  store float %a2, ptr %v23, align 4
  store float %a3, ptr %v24, align 4
  store <4 x float> zeroinitializer, ptr %v26, align 1
  %t0 = load float, ptr %v21, align 4
  store float %t0, ptr %v26, align 4
  %t1 = load float, ptr %v22, align 4
  %t2 = getelementptr inbounds i8, ptr %v26, i64 4
  store float %t1, ptr %t2, align 4
  %t3 = load float, ptr %v23, align 4
  %t4 = getelementptr inbounds i8, ptr %v26, i64 8
  store float %t3, ptr %t4, align 4
  %t5 = load float, ptr %v24, align 4
  %t6 = getelementptr inbounds i8, ptr %v26, i64 12
  store float %t5, ptr %t6, align 4
  %t7 = load <4 x float>, ptr %v26, align 1
  ret <4 x float> %t7
}

define dso_local void @"?Make@@YA?AUD4@@NNNN@Z"(ptr sret([32 x i8]) align 8 %ret, double %a0, double %a1, double %a2, double %a3) {
L0:
  %v27 = alloca double, align 8
  %v28 = alloca double, align 8
  %v29 = alloca double, align 8
  %v30 = alloca double, align 8
  store double %a0, ptr %v27, align 8
  store double %a1, ptr %v28, align 8
  store double %a2, ptr %v29, align 8
  store double %a3, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 32, i1 false)
  %t0 = load double, ptr %v27, align 8
  store double %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load double, ptr %v28, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %ret, i64 16
  %t4 = load double, ptr %v29, align 8
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %ret, i64 24
  %t6 = load double, ptr %v30, align 8
  store double %t6, ptr %t5, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$Count@MT__m128@@@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$Count@MT__m128@@@@YAHXZ"() comdat {
L0:
  %v36 = alloca [2 x <4 x float>], align 16
  call void @llvm.memset.p0.i64(ptr align 16 %v36, i8 0, i64 32, i1 false)
  %t0 = call <4 x float> @"?Make@@YA?AT__m128@@MMMM@Z"(float 0x3FF0000000000000, float 0x3FF0000000000000, float 0x3FF0000000000000, float 0x3FF0000000000000)
  store <4 x float> %t0, ptr %v36, align 1
  %t1 = getelementptr inbounds i8, ptr %v36, i64 16
  %t2 = fneg float 0x3FF0000000000000
  %t3 = fneg float 0x3FF0000000000000
  %t4 = fneg float 0x3FF0000000000000
  %t5 = fneg float 0x3FF0000000000000
  %t6 = call <4 x float> @"?Make@@YA?AT__m128@@MMMM@Z"(float %t5, float %t4, float %t3, float %t2)
  store <4 x float> %t6, ptr %t1, align 1
  %t7 = trunc i64 32 to i32
  ret i32 %t7
}

$"??$Count@MT__m128@@@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


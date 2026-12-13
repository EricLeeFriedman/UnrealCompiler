target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal float @"lambda.0"(ptr %closure, float %a0, float %a1) {
L0:
  %v38 = alloca float, align 4
  %v39 = alloca float, align 4
  store float %a0, ptr %v38, align 4
  store float %a1, ptr %v39, align 4
  %t0 = load float, ptr %v38, align 4
  %t1 = load float, ptr %v39, align 4
  %t2 = fadd float %t0, %t1
  ret float %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v35 = alloca [16 x i8], align 4
  %v36 = alloca [16 x i8], align 4
  %v37 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v35, align 4
  %t1 = getelementptr inbounds i8, ptr %v35, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v35, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v35, i64 12
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 16, i1 false)
  %t7 = sitofp i32 10 to float
  store float %t7, ptr %v36, align 4
  %t8 = getelementptr inbounds i8, ptr %v36, i64 4
  %t9 = sitofp i32 20 to float
  store float %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v36, i64 8
  %t11 = sitofp i32 30 to float
  store float %t11, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %v36, i64 12
  %t13 = sitofp i32 40 to float
  store float %t13, ptr %t12, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t14 = load i8, ptr %m0, align 1
  call void @"??$map@V<lambda_1>@?0??run@@YAHXZ@U?$Vec@$03M@@U3@$0A@$00$01$02@@YA?AU?$Vec@$03M@@U?$index_sequence@$0A@$00$01$02@std@@$$QEAV<lambda_1>@?0??run@@YAHXZ@AEBU0@2@Z"(ptr sret([16 x i8]) align 4 %v37, i8 %t14, ptr %m1, ptr %v35, ptr %v36)
  %t15 = call float @"??A?$Vec@$03M@@QEBAMH@Z"(ptr %v37, i32 0)
  %t16 = call float @"??A?$Vec@$03M@@QEBAMH@Z"(ptr %v37, i32 1)
  %t17 = sitofp i32 10 to float
  %t18 = fmul float %t16, %t17
  %t19 = fadd float %t15, %t18
  %t20 = call float @"??A?$Vec@$03M@@QEBAMH@Z"(ptr %v37, i32 3)
  %t21 = sitofp i32 100 to float
  %t22 = fmul float %t20, %t21
  %t23 = fadd float %t19, %t22
  %t24 = fptosi float %t23 to i32
  ret i32 %t24
}

define internal float @"lambda.1"(ptr %closure, i64 %a0) {
L0:
  %v28 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v33 = alloca i64, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v41, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v42, align 8
  store i64 %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = load i64, ptr %v33, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = call float @"??A?$Vec@$03M@@QEBAMH@Z"(ptr %t1, i32 %t3)
  %t5 = load ptr, ptr %v42, align 8
  %t6 = load i64, ptr %v33, align 8
  %t7 = trunc i64 %t6 to i32
  %t8 = call float @"??A?$Vec@$03M@@QEBAMH@Z"(ptr %t5, i32 %t7)
  %t9 = call float @"lambda.0"(ptr %t0, float %t4, float %t8)
  ret float %t9
}

define linkonce_odr dso_local void @"??$map@V<lambda_1>@?0??run@@YAHXZ@U?$Vec@$03M@@U3@$0A@$00$01$02@@YA?AU?$Vec@$03M@@U?$index_sequence@$0A@$00$01$02@std@@$$QEAV<lambda_1>@?0??run@@YAHXZ@AEBU0@2@Z"(ptr sret([16 x i8]) align 4 %ret, i8 %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v32 = alloca [24 x i8], align 8
  store i8 %a0, ptr %v27, align 1
  store ptr %a1, ptr %v28, align 8
  store ptr %a2, ptr %v41, align 8
  store ptr %a3, ptr %v42, align 8
  %t0 = load ptr, ptr %v28, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v41, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load ptr, ptr %v42, align 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v32, ptr align 8 %m0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  %t5 = call float @"lambda.1"(ptr %v32, i64 0)
  store float %t5, ptr %ret, align 4
  %t6 = getelementptr inbounds i8, ptr %ret, i64 4
  %t7 = call float @"lambda.1"(ptr %v32, i64 1)
  store float %t7, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %ret, i64 8
  %t9 = call float @"lambda.1"(ptr %v32, i64 2)
  store float %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %ret, i64 12
  %t11 = call float @"lambda.1"(ptr %v32, i64 3)
  store float %t11, ptr %t10, align 4
  ret void
}

$"??$map@V<lambda_1>@?0??run@@YAHXZ@U?$Vec@$03M@@U3@$0A@$00$01$02@@YA?AU?$Vec@$03M@@U?$index_sequence@$0A@$00$01$02@std@@$$QEAV<lambda_1>@?0??run@@YAHXZ@AEBU0@2@Z" = comdat any

define linkonce_odr dso_local float @"??A?$Vec@$03M@@QEBAMH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v22, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load float, ptr %t4, align 4
  ret float %t5
}

$"??A?$Vec@$03M@@QEBAMH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


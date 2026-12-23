target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?g@Q@@3HA" = comdat any

@"?g@Q@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define internal void @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = sitofp i32 5 to float
  store float %t5, ptr %t4, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v54 = alloca [2 x float], align 4
  %v55 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v54, align 4
  %t1 = getelementptr inbounds i8, ptr %v54, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 16, i1 false)
  store ptr %v54, ptr %v55, align 8
  %t3 = getelementptr inbounds i8, ptr %v55, i64 8
  store i32 2, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  call void @"??$L@V<lambda_1>@?1??run@@YAHXZ@M@Q@@YAXV<lambda_1>@?1??run@@YAHXZ@AEAU?$Arr@M@@AEBU3@HM_NH@Z"(i8 %t4, ptr %v55, ptr %v55, i32 3, float 0x3F1A36E2E0000000, i1 zeroext false, i32 1000)
  %t5 = load i32, ptr @"?g@Q@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v54, i64 %t8
  %t10 = load float, ptr %t9, align 4
  %t11 = fptosi float %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 0
}

define internal void @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  store ptr %a0, ptr %v33, align 8
  ret void
}

define linkonce_odr dso_local void @"??$L@V<lambda_1>@?1??run@@YAHXZ@M@Q@@YAXV<lambda_1>@?1??run@@YAHXZ@AEAU?$Arr@M@@AEBU3@HM_NH@Z"(i8 %a0, ptr %a1, ptr %a2, i32 %a3, float %a4, i1 zeroext %a5, i32 %a6) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v21 = alloca [1 x i8], align 1
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca float, align 4
  %v26 = alloca i8, align 1
  %v27 = alloca i32, align 4
  %v30 = alloca [1 x i8], align 1
  %v32 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v21, align 1
  store ptr %a1, ptr %v22, align 8
  store ptr %a2, ptr %v23, align 8
  store i32 %a3, ptr %v24, align 4
  store float %a4, ptr %v25, align 4
  %t0 = zext i1 %a5 to i8
  store i8 %t0, ptr %v26, align 1
  store i32 %a6, ptr %v27, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m0, i64 1, i1 false)
  %t1 = load i32, ptr %v27, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v32, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i8, ptr %v26, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = load float, ptr %v25, align 4
  %t5 = load i32, ptr %v24, align 4
  %t6 = load ptr, ptr %v23, align 8
  %t7 = load ptr, ptr %v22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v32, i64 4, i1 false)
  %t8 = load i32, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v32, i64 4, i1 false)
  %t9 = load i32, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v32, i64 4, i1 false)
  %t10 = load i32, ptr %m4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %v30, i64 1, i1 false)
  %t11 = load i8, ptr %m5, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %v21, i64 1, i1 false)
  %t12 = load i8, ptr %m6, align 1
  call void @"??$L@MMV<lambda_1>@?1??run@@YAHXZ@V1?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@Q@@YAXV1?1??2@YAHXZ@AEAU?$Arr@M@@AEBU4@HM_NH@Z@V<lambda_2>@?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@3@YAX012HM3H@Z@V5?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@3@YAX012HM3H@Z@V5?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@3@YAX012HM3H@Z@@Q@@YAXV<lambda_1>@?1??run@@YAHXZ@V1?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@0@YAX0AEAU?$Arr@M@@AEBU3@HM_NH@Z@V<lambda_2>@?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@0@YAX012HM3H@Z@5512HM3@Z"(i8 %t12, i8 %t11, i32 %t10, i32 %t9, i32 %t8, ptr %t7, ptr %t6, i32 %t5, float %t4, i1 zeroext %t3)
  ret void
}

$"??$L@V<lambda_1>@?1??run@@YAHXZ@M@Q@@YAXV<lambda_1>@?1??run@@YAHXZ@AEAU?$Arr@M@@AEBU3@HM_NH@Z" = comdat any

define linkonce_odr dso_local void @"??$L@MMV<lambda_1>@?1??run@@YAHXZ@V1?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@Q@@YAXV1?1??2@YAHXZ@AEAU?$Arr@M@@AEBU4@HM_NH@Z@V<lambda_2>@?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@3@YAX012HM3H@Z@V5?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@3@YAX012HM3H@Z@V5?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@3@YAX012HM3H@Z@@Q@@YAXV<lambda_1>@?1??run@@YAHXZ@V1?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@0@YAX0AEAU?$Arr@M@@AEBU3@HM_NH@Z@V<lambda_2>@?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@0@YAX012HM3H@Z@5512HM3@Z"(i8 %a0, i8 %a1, i32 %a2, i32 %a3, i32 %a4, ptr %a5, ptr %a6, i32 %a7, float %a8, i1 zeroext %a9) comdat {
L0:
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca float, align 4
  %v50 = alloca i8, align 1
  store i8 %a0, ptr %v41, align 1
  store i8 %a1, ptr %v42, align 1
  store i32 %a2, ptr %v43, align 4
  store i32 %a3, ptr %v44, align 4
  store i32 %a4, ptr %v45, align 4
  store ptr %a5, ptr %v46, align 8
  store ptr %a6, ptr %v47, align 8
  store i32 %a7, ptr %v48, align 4
  store float %a8, ptr %v49, align 4
  %t0 = zext i1 %a9 to i8
  store i8 %t0, ptr %v50, align 1
  %t1 = load ptr, ptr %v46, align 8
  call void @"lambda.0"(ptr %v41, ptr %t1)
  %t2 = load ptr, ptr %v46, align 8
  %t3 = call i32 @"lambda.1"(ptr %v42, ptr %t2)
  %t4 = load ptr, ptr %v46, align 8
  call void @"lambda.2"(ptr %v45, ptr %t4)
  %t5 = load i32, ptr %v48, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i8, ptr %v50, align 1
  %t8 = trunc i8 %t7 to i1
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr @"?g@Q@@3HA", align 4
  ret void
}

$"??$L@MMV<lambda_1>@?1??run@@YAHXZ@V1?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@Q@@YAXV1?1??2@YAHXZ@AEAU?$Arr@M@@AEBU4@HM_NH@Z@V<lambda_2>@?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@3@YAX012HM3H@Z@V5?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@3@YAX012HM3H@Z@V5?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@3@YAX012HM3H@Z@@Q@@YAXV<lambda_1>@?1??run@@YAHXZ@V1?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@0@YAX0AEAU?$Arr@M@@AEBU3@HM_NH@Z@V<lambda_2>@?1???$L@V<lambda_1>@?1??run@@YAHXZ@M@0@YAX012HM3H@Z@5512HM3@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


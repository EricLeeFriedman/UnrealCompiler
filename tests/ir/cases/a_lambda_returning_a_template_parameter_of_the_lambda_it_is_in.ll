target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 3, ptr %v37, align 4
  %t0 = trunc i32 0 to i16
  %t1 = call zeroext i1 @"?Do@E@@QEBA_NG@Z"(ptr %v37, i16 %t0)
  %t2 = trunc i32 1 to i16
  %t3 = call zeroext i1 @"?Do@E@@QEBA_NG@Z"(ptr %v37, i16 %t2)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = trunc i32 5 to i16
  %t9 = call zeroext i1 @"?Do@E@@QEBA_NG@Z"(ptr %v37, i16 %t8)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 4
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define linkonce_odr dso_local zeroext i1 @"?Do@E@@QEBA_NG@Z"(ptr %this, i16 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v31 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v31, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = load i16, ptr %v31, align 2
  %t3 = call zeroext i1 @"??$WithType@V<lambda_1>@?1??Do@E@@QEBA_NG@Z@@@YA?A_TGV<lambda_1>@?1??Do@E@@QEBA_NG@Z@@Z"(i16 %t2, i64 %t1)
  ret i1 %t3
}

$"?Do@E@@QEBA_NG@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?Parse@?$Traits@H@@SAHH@Z"(i32 %t1)
  ret i32 %t2
}

define internal zeroext i1 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call zeroext i1 @"??$Unary@HV<lambda_2_9afcc224ca4997ef>@?1??Do@E@@QEBA_NG@Z@@E@@QEBA_NV<lambda_2_9afcc224ca4997ef>@?1??Do@0@QEBA_NG@Z@@Z"(ptr %t0, i8 %t1)
  ret i1 %t2
}

define internal float @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call float @"?Parse@?$Traits@M@@SAMH@Z"(i32 %t1)
  ret float %t2
}

define internal zeroext i1 @"lambda.3"(ptr %closure, float %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v34 = alloca float, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call zeroext i1 @"??$Unary@MV<lambda_2_b250a16aa1f32b65>@?1??Do@E@@QEBA_NG@Z@@E@@QEBA_NV<lambda_2_b250a16aa1f32b65>@?1??Do@0@QEBA_NG@Z@@Z"(ptr %t0, i8 %t1)
  ret i1 %t2
}

define linkonce_odr dso_local zeroext i1 @"??$WithType@V<lambda_1>@?1??Do@E@@QEBA_NG@Z@@@YA?A_TGV<lambda_1>@?1??Do@E@@QEBA_NG@Z@@Z"(i16 %a0, i64 %a1) comdat {
L0:
  %v18 = alloca i16, align 2
  %v19 = alloca [8 x i8], align 8
  store i16 %a0, ptr %v18, align 2
  store i64 %a1, ptr %v19, align 8
  %t0 = load i16, ptr %v18, align 2
  %t1 = zext i16 %t0 to i32
  switch i32 %t1, label %L4 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  %t2 = call zeroext i1 @"lambda.1"(ptr %v19, i32 0)
  ret i1 %t2
L3:
  %t3 = call zeroext i1 @"lambda.3"(ptr %v19, float 0.0)
  ret i1 %t3
L4:
  ret i1 false
L1:
  unreachable
}

$"??$WithType@V<lambda_1>@?1??Do@E@@QEBA_NG@Z@@@YA?A_TGV<lambda_1>@?1??Do@E@@QEBA_NG@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Parse@?$Traits@H@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?Parse@?$Traits@H@@SAHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Unary@HV<lambda_2_9afcc224ca4997ef>@?1??Do@E@@QEBA_NG@Z@@E@@QEBA_NV<lambda_2_9afcc224ca4997ef>@?1??Do@0@QEBA_NG@Z@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v28, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.2"(ptr %v28, ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = icmp eq i32 %t1, %t4
  ret i1 %t5
}

$"??$Unary@HV<lambda_2_9afcc224ca4997ef>@?1??Do@E@@QEBA_NG@Z@@E@@QEBA_NV<lambda_2_9afcc224ca4997ef>@?1??Do@0@QEBA_NG@Z@@Z" = comdat any

define linkonce_odr dso_local float @"?Parse@?$Traits@M@@SAMH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = sitofp i32 %t1 to float
  ret float %t2
}

$"?Parse@?$Traits@M@@SAMH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Unary@MV<lambda_2_b250a16aa1f32b65>@?1??Do@E@@QEBA_NG@Z@@E@@QEBA_NV<lambda_2_b250a16aa1f32b65>@?1??Do@0@QEBA_NG@Z@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v28, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call float @"lambda.4"(ptr %v28, ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = sitofp i32 %t4 to float
  %t6 = fcmp oeq float %t1, %t5
  ret i1 %t6
}

$"??$Unary@MV<lambda_2_b250a16aa1f32b65>@?1??Do@E@@QEBA_NG@Z@@E@@QEBA_NV<lambda_2_b250a16aa1f32b65>@?1??Do@0@QEBA_NG@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v25, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local void @"?One@@YA@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  store i32 5, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal float @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v20, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v22, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 32
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v19, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = fptrunc double %t2 to float
  %t4 = load ptr, ptr %v20, align 8
  %t5 = load float, ptr %t4, align 4
  %t6 = fmul float %t3, %t5
  %t7 = load ptr, ptr %v19, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = sitofp i32 %t8 to float
  %t10 = fadd float %t6, %t9
  %t11 = load i32, ptr %v23, align 4
  %t12 = sitofp i32 %t11 to float
  %t13 = fadd float %t10, %t12
  ret float %t13
}

define internal void @"?Weight@@YA@AEBUPrm@@M@Z"(ptr sret([40 x i8]) align 8 %ret, ptr %a0, float %a1) {
L0:
  %m0 = alloca [40 x i8], align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca float, align 4
  %v22 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v19, align 8
  store float %a1, ptr %v20, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v22, i8 0, i64 24, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v22, align 8
  %t1 = getelementptr inbounds i8, ptr %v22, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v22, i64 16
  %t4 = sitofp i32 3 to double
  store double %t4, ptr %t3, align 8
  %t5 = load float, ptr %v20, align 4
  store float %t5, ptr %m0, align 4
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t6, ptr align 1 %v22, i64 24, i1 false)
  %t7 = getelementptr inbounds i8, ptr %m0, i64 32
  %t8 = load ptr, ptr %v19, align 8
  store ptr %t8, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 40, i1 false)
  ret void
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define linkonce_odr dso_local i8 @"?Two@@YA@XZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"?Two@@YA@XZ" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [40 x i8], align 8
  %m5 = alloca [40 x i8], align 8
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [40 x i8], align 8
  %v36 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 7, ptr %v34, align 4
  call void @"?Weight@@YA@AEBUPrm@@M@Z"(ptr sret([40 x i8]) align 8 %m0, ptr %v34, float 0x4000000000000000)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v35, ptr align 8 %m0, i64 40, i1 false)
  %t0 = call float @"lambda.1"(ptr %v35, i32 1)
  %t1 = fptosi float %t0 to i32
  call void @"?One@@YA@XZ"(ptr sret([4 x i8]) align 4 %m1)
  %t2 = call i32 @"lambda.0"(ptr %m1, i32 2)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i8 @"?Two@@YA@XZ"()
  store i8 %t5, ptr %m3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 @"??$Use@V<lambda_1>@?1??Two@@YA@XZ@@@YAHV<lambda_1>@?1??Two@@YA@XZ@@Z"(i8 %t6)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t4, %t8
  call void @"?Weight@@YA@AEBUPrm@@M@Z"(ptr sret([40 x i8]) align 8 %m5, ptr %v34, float 0x3FF0000000000000)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 40, i1 false)
  %t10 = call i32 @"??$Use@V<lambda_1>@?1??Weight@?A0x74C3D617@@YA@AEBUPrm@@M@Z@@@YAHV<lambda_1>@?1??Weight@?A0x74C3D617@@YA@AEBUPrm@@M@Z@@Z"(ptr %m4)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v36, align 4
  %t13 = load i32, ptr %v36, align 4
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$Use@V<lambda_1>@?1??Two@@YA@XZ@@@YAHV<lambda_1>@?1??Two@@YA@XZ@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = call i32 @"lambda.2"(ptr %v30, i32 3)
  ret i32 %t0
}

$"??$Use@V<lambda_1>@?1??Two@@YA@XZ@@@YAHV<lambda_1>@?1??Two@@YA@XZ@@Z" = comdat any

define internal i32 @"??$Use@V<lambda_1>@?1??Weight@?A0x74C3D617@@YA@AEBUPrm@@M@Z@@@YAHV<lambda_1>@?1??Weight@?A0x74C3D617@@YA@AEBUPrm@@M@Z@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call float @"lambda.1"(ptr %t0, i32 3)
  %t2 = fptosi float %t1 to i32
  ret i32 %t2
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


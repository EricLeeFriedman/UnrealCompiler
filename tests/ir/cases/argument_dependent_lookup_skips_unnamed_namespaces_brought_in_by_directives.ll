target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Use@V1@Lib@@YAHUThing@12@@Z"(i32 %a0) {
L0:
  %v47 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = add nsw i32 %t0, 100
  ret i32 %t1
}

define dso_local i32 @"?More@V1@Lib@@YAHUThing@12@@Z"(i32 %a0) {
L0:
  %v53 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  %t1 = add nsw i32 %t0, 1000
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [1 x i8], align 1
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  %t0 = sitofp i32 0 to float
  store float %t0, ptr %v56, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  store i32 3, ptr %v58, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 4, ptr %v59, align 4
  %t1 = call i32 @"?Parse@?$P@H@N@@QEAAHAEAU?$TArr@M@@@Z"(ptr %v57, ptr %v56)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v58, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"?Touch@?A0x7FC3D3CA@@YAHULocal@?A0x7FC3D3CA@@@Z"(i32 %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v59, i64 4, i1 false)
  %t6 = load i32, ptr %m1, align 4
  %t7 = call i32 @"?Use@V1@Lib@@YAHUThing@12@@Z"(i32 %t6)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t5, %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v59, i64 4, i1 false)
  %t10 = load i32, ptr %m2, align 4
  %t11 = call i32 @"?More@V1@Lib@@YAHUThing@12@@Z"(i32 %t10)
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?Parse@?$P@H@N@@QEAAHAEAU?$TArr@M@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$Zero@M@Private@N@@YAHU?$TArr@M@@M@Z"(i32 %t1, float 0x0000000000000000)
  ret i32 %t2
}

$"?Parse@?$P@H@N@@QEAAHAEAU?$TArr@M@@@Z" = comdat any

define internal i32 @"?Touch@?A0x7FC3D3CA@@YAHULocal@?A0x7FC3D3CA@@@Z"(i32 %a0) {
L0:
  %v40 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$Zero@M@Private@N@@YAHU?$TArr@M@@M@Z"(i32 %a0, float %a1) comdat {
L0:
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca float, align 4
  store i32 %a0, ptr %v25, align 4
  store float %a1, ptr %v26, align 4
  ret i32 2
}

$"??$Zero@M@Private@N@@YAHU?$TArr@M@@M@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


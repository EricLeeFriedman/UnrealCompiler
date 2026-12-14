target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counter@@3HA" = dso_local global i32 0, align 4

@"?limit@Logger@@2HA" = dso_local global i32 7, align 4

define dso_local i32 @"?make@@YA?AULogger@@XZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?counter@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v22 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %t0 = call ptr @"?get@Logger@@SAAEAU1@XZ"()
  %t1 = call i32 @"?recording@Logger@@SAHXZ"()
  store i32 %t1, ptr %v22, align 4
  %t2 = call ptr @"?get@Logger@@SAAEAU1@XZ"()
  store ptr %t2, ptr %v23, align 8
  %t3 = load i32, ptr @"?counter@@3HA", align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr @"?counter@@3HA", align 4
  %t5 = load ptr, ptr %v23, align 8
  %t6 = call i32 @"?recording@Logger@@SAHXZ"()
  store i32 %t6, ptr %v24, align 4
  %t7 = call i32 @"?make@@YA?AULogger@@XZ"()
  store i32 %t7, ptr %m0, align 4
  %t8 = call i32 @"?recording@Logger@@SAHXZ"()
  store i32 %t8, ptr %v25, align 4
  %t9 = call ptr @"?get@Logger@@SAAEAU1@XZ"()
  %t10 = load i32, ptr @"?limit@Logger@@2HA", align 4
  %t11 = load i32, ptr @"?counter@@3HA", align 4
  %t12 = add nsw i32 %t11, 1000000
  store i32 %t12, ptr @"?counter@@3HA", align 4
  %t13 = load ptr, ptr %v23, align 8
  %t14 = load i32, ptr @"?limit@Logger@@2HA", align 4
  %t15 = add nsw i32 %t10, %t14
  store i32 %t15, ptr %v26, align 4
  %t16 = load i32, ptr %v22, align 4
  %t17 = load i32, ptr %v24, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t16, %t18
  %t20 = load i32, ptr %v25, align 4
  %t21 = mul nsw i32 %t20, 100000
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr %v26, align 4
  %t24 = mul nsw i32 %t23, 10000000
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr @"?counter@@3HA", align 4
  %t27 = add nsw i32 %t25, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"?get@Logger@@SAAEAU1@XZ"() comdat {
L0:
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?counter@@3HA", align 4
  ret ptr @"?it@?1??get@Logger@@SAAEAU2@XZ@4U2@A"
}

$"?get@Logger@@SAAEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?recording@Logger@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  ret i32 %t0
}

$"?recording@Logger@@SAHXZ" = comdat any

$"?it@?1??get@Logger@@SAAEAU2@XZ@4U2@A" = comdat any

@"?it@?1??get@Logger@@SAAEAU2@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


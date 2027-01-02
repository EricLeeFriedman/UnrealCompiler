target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?drawn@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?next@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?drawn@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?drawn@@3HA", align 4
  %t2 = load i32, ptr @"?drawn@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?object@@YA?AUObject@@XZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?next@@YAHXZ"()
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define internal i8 @"?make@@YA@XZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?next@@YAHXZ"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0, i32 %a1, i32 %a2) {
L0:
  %v14 = alloca [1 x i8], align 1
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store i8 %a0, ptr %v14, align 1
  store i8 %a0, ptr %v14, align 1
  store i32 %a1, ptr %v15, align 4
  store i32 %a2, ptr %v16, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = load i32, ptr %v16, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %t0 = call i8 @"?make@@YA@XZ"()
  store i8 %t0, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i8 @"?make@@YA@XZ"()
  store i8 %t2, ptr %m2, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m2, i64 1, i1 false)
  %t3 = load i8, ptr %m3, align 1
  %t4 = call i8 @"?make@@YA@XZ"()
  store i8 %t4, ptr %m4, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %m4, i64 1, i1 false)
  %t5 = load i8, ptr %m5, align 1
  %t6 = call i32 @"lambda.1"(ptr %m4, i8 %t5, i32 4, i32 5)
  %t7 = call i32 @"lambda.1"(ptr %m2, i8 %t3, i32 3, i32 %t6)
  %t8 = call i8 @"?make@@YA@XZ"()
  store i8 %t8, ptr %m6, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m7, ptr align 1 %m6, i64 1, i1 false)
  %t9 = load i8, ptr %m7, align 1
  %t10 = call i32 @"lambda.1"(ptr %m6, i8 %t9, i32 1, i32 2)
  %t11 = call i32 @"lambda.1"(ptr %m0, i8 %t1, i32 %t10, i32 %t7)
  store i32 %t11, ptr %v25, align 4
  %t12 = load i32, ptr @"?drawn@@3HA", align 4
  store i32 %t12, ptr %v26, align 4
  store i32 0, ptr @"?drawn@@3HA", align 4
  %t13 = call i32 @"?object@@YA?AUObject@@XZ"()
  store i32 %t13, ptr %m8, align 4
  %t14 = load i32, ptr %m8, align 4
  %t15 = call i32 @"?object@@YA?AUObject@@XZ"()
  store i32 %t15, ptr %m9, align 4
  %t16 = load i32, ptr %m9, align 4
  %t17 = call i32 @"?object@@YA?AUObject@@XZ"()
  store i32 %t17, ptr %m10, align 4
  %t18 = load i32, ptr %m10, align 4
  %t19 = call i32 @"?plus@Object@@SAH_VU1@H@Z"(i32 %t18, i32 10)
  %t20 = call i32 @"?plus@Object@@SAH_VU1@H@Z"(i32 %t16, i32 %t19)
  %t21 = call i32 @"?plus@Object@@SAH_VU1@H@Z"(i32 %t14, i32 %t20)
  store i32 %t21, ptr %v27, align 4
  %t22 = load i32, ptr %v25, align 4
  %t23 = mul nsw i32 %t22, 10000
  %t24 = load i32, ptr %v26, align 4
  %t25 = mul nsw i32 %t24, 1000
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr %v27, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = add nsw i32 %t26, %t28
  %t30 = load i32, ptr @"?drawn@@3HA", align 4
  %t31 = add nsw i32 %t29, %t30
  ret i32 %t31
}

define linkonce_odr dso_local i32 @"?plus@Object@@SAH_VU1@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v20 = alloca [4 x i8], align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = load i32, ptr %v21, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?plus@Object@@SAH_VU1@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


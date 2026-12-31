target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?none@@3UT1@@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = sub nsw i32 %t0, 7
  ret i32 %t1
}

@"?seven@@3UT1@@B" = internal constant <{ ptr }> <{ ptr @"lambda.0.invoke" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store i32 3, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"?da@@YAHH@Z"(i32 19)
  %t3 = call i32 @"?mka@@YA?AUS@@H@Z"(i32 14)
  store i32 %t3, ptr %m1, align 4
  %t4 = load i32, ptr %v34, align 4
  %t5 = call ptr @"??0L@@QEAA@H@Z"(ptr %m2, i32 %t4)
  %t6 = call i32 @"?mka@@YA?AUS@@H@Z"(i32 1)
  store i32 %t6, ptr %m3, align 4
  %t7 = load i32, ptr %m3, align 4
  %t8 = add nsw i32 %t7, 2
  %t9 = call ptr @"??$at@$2UT1@@P6AHH@Z0A@@@@YAPEBUT1@@XZ"()
  store ptr %t9, ptr %v35, align 8
  %t10 = call ptr @"??$at@$2UT1@@P6AHH@ZE?__invoke@V<lambda_1>@seven@?A0x74C3D617@@@@@@YAPEBUT1@@XZ"()
  store ptr %t10, ptr %v36, align 8
  %t11 = load ptr, ptr %v35, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = icmp ne ptr %t12, null
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = load ptr, ptr %v35, align 8
  %t17 = load ptr, ptr %v36, align 8
  %t18 = icmp eq ptr %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t15, %t20
  %t22 = load ptr, ptr %v36, align 8
  %t23 = load ptr, ptr %t22, align 8
  %t24 = call i32 %t23(i32 20)
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t21, %t25
  %t27 = load i32, ptr %v34, align 4
  %t28 = add nsw i32 %t26, %t27
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0L@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0L@@QEAA@H@Z" = comdat any

define internal i32 @"?da@@YAHH@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  ret i32 %t0
}

define internal i32 @"?mka@@YA?AUS@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v29, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??$at@$2UT1@@P6AHH@Z0A@@@@YAPEBUT1@@XZ"() comdat {
L0:
  ret ptr @"??__N2UT1@@P6AHH@Z0A@@@"
}

$"??$at@$2UT1@@P6AHH@Z0A@@@@YAPEBUT1@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$at@$2UT1@@P6AHH@ZE?__invoke@V<lambda_1>@seven@?A0x74C3D617@@@@@@YAPEBUT1@@XZ"() comdat {
L0:
  ret ptr @"??__N2UT1@@P6AHH@ZE?__invoke@V<lambda_1>@seven@?A0x74C3D617@@@@@"
}

$"??$at@$2UT1@@P6AHH@ZE?__invoke@V<lambda_1>@seven@?A0x74C3D617@@@@@@YAPEBUT1@@XZ" = comdat any

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

$"??__N2UT1@@P6AHH@Z0A@@@" = comdat any

@"??__N2UT1@@P6AHH@Z0A@@@" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\00\00", comdat, align 8

$"??__N2UT1@@P6AHH@ZE?__invoke@V<lambda_1>@seven@?A0x74C3D617@@@@@" = comdat any

@"??__N2UT1@@P6AHH@ZE?__invoke@V<lambda_1>@seven@?A0x74C3D617@@@@@" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"lambda.0.invoke" }>, comdat, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


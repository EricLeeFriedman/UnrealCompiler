target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?plain@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  %t0 = call ptr @"??$?0HHH@variadic@@QEAA@HHH@Z"(ptr %v35, i32 1, i32 2, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v35, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??$?0Uvariadic@@H@variadic@@QEAA@U0@H@Z"(ptr %v36, i32 %t1, i32 4)
  %t3 = load i32, ptr %v36, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v35, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v37, align 4
  %t8 = load i32, ptr %v37, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v37, align 4
  %t12 = load i32, ptr %v37, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v37, align 4
  %t16 = load i32, ptr %v37, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 true to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v37, align 4
  %t20 = load i32, ptr %v37, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 true to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v37, align 4
  %t24 = load i32, ptr %v37, align 4
  ret i32 %t24
}

define dso_local i32 @"?more@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 4
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?third@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 4
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?fourth@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?fifth@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??$?0HHH@variadic@@QEAA@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  store i32 %a2, ptr %v79, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 3 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0HHH@variadic@@QEAA@HHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0Uvariadic@@H@variadic@@QEAA@U0@H@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 2 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0Uvariadic@@H@variadic@@QEAA@U0@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


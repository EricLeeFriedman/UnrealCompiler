target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?grid@@3PAY02HA" = dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 16

define dso_local ptr @"?rows@@YA@AEAY112H@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %t0 = zext i1 true to i32
  store i32 %t0, ptr %v37, align 4
  %t1 = zext i1 true to i32
  store i32 %t1, ptr %v38, align 4
  %t2 = load i32, ptr %v37, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v38, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"?rows@@YA@AEAY112H@Z"(ptr @"?grid@@3PAY02HA")
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 12
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t6, %t14
  %t16 = add nsw i32 %t15, 0
  ret i32 %t16
}


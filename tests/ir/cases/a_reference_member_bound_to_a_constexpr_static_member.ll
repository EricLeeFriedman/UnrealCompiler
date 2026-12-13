target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v29 = alloca [16 x i8], align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %t0 = call ptr @"??0KeyAndIndex@@QEAA@XZ"(ptr %v29)
  store ptr @"?Max@Limits@@2JB", ptr %v30, align 8
  store ptr @"?Scale@Limits@@2NB", ptr %v31, align 8
  store i32 4294967295, ptr %m0, align 4
  store ptr %m0, ptr %v32, align 8
  %t1 = getelementptr inbounds i8, ptr %v29, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v29, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = getelementptr inbounds i8, ptr %v29, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = icmp eq ptr %t9, @"?InvalidIndex@KeyAndIndex@@2HB"
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t7, %t12
  %t14 = load ptr, ptr %v30, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  %t18 = load ptr, ptr %v31, align 8
  %t19 = icmp eq ptr %t18, @"?Scale@Limits@@2NB"
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 100000
  %t22 = add nsw i32 %t17, %t21
  %t23 = load ptr, ptr %v32, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 1000000
  %t26 = add nsw i32 %t22, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0KeyAndIndex@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"?InvalidKey@KeyAndIndex@@2UKey@@B", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"?InvalidIndex@KeyAndIndex@@2HB", ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0KeyAndIndex@@QEAA@XZ" = comdat any

$"?Max@Limits@@2JB" = comdat any

@"?Max@Limits@@2JB" = linkonce_odr dso_local constant [4 x i8] c"(\00\00\00", comdat, align 4

$"?Scale@Limits@@2NB" = comdat any

@"?Scale@Limits@@2NB" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\04@", comdat, align 8

$"?InvalidIndex@KeyAndIndex@@2HB" = comdat any

@"?InvalidIndex@KeyAndIndex@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\FF\FF\FF\FF", comdat, align 4

$"?InvalidKey@KeyAndIndex@@2UKey@@B" = comdat any

@"?InvalidKey@KeyAndIndex@@2UKey@@B" = linkonce_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca double, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca [16 x i8], align 8
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [8 x i8], align 8
  %v41 = alloca [8 x i8], align 4
  store i32 0, ptr %v33, align 4
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v34, align 8
  store i32 0, ptr %v35, align 4
  store i32 0, ptr %v36, align 4
  %t1 = call ptr @"??0?$c_s@PEAH@@QEAA@PEAH@Z"(ptr %v37, ptr %v33)
  %t2 = load double, ptr %v34, align 8
  %t3 = call ptr @"??0?$c_s@N@@QEAA@N@Z"(ptr %v38, double %t2)
  %t4 = load i32, ptr %v35, align 4
  %t5 = call ptr @"??0?$c_u@J@@QEAA@J@Z"(ptr %v39, i32 %t4)
  %t6 = load i32, ptr %v36, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = call ptr @"??0?$c_u@_J@@QEAA@_J@Z"(ptr %v40, i64 %t7)
  %t9 = sext i8 97 to i32
  %t10 = call ptr @"??0?$c_s@H@@QEAA@H@Z"(ptr %v41, i32 %t9)
  %t11 = getelementptr inbounds i8, ptr %v37, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = trunc i64 8 to i32
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v38, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t15, %t18
  %t20 = trunc i64 8 to i32
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t19, %t21
  %t23 = trunc i64 4 to i32
  %t24 = mul nsw i32 %t23, 10000
  %t25 = add nsw i32 %t22, %t24
  %t26 = trunc i64 8 to i32
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add nsw i32 %t25, %t27
  %t29 = trunc i64 4 to i32
  %t30 = mul nsw i32 %t29, 1000000
  %t31 = add nsw i32 %t28, %t30
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0?$c_s@PEAH@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$c_s@PEAH@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$c_s@N@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store double 0.0, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$c_s@N@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$c_u@J@@QEAA@J@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$c_u@J@@QEAA@J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$c_u@_J@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i64 0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$c_u@_J@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$c_s@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$c_s@H@@QEAA@H@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca i32, align 4
  %t0 = call ptr @"??0Base@@QEAA@H@Z"(ptr %v37, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v37, i64 4
  %t2 = call ptr @"??0M@@QEAA@H@Z"(ptr %t1, i32 5)
  %t3 = call ptr @"??0Base@@QEAA@H@Z"(ptr %v38, i32 2)
  %t4 = getelementptr inbounds i8, ptr %v38, i64 4
  %t5 = call ptr @"??0M@@QEAA@H@Z"(ptr %t4, i32 5)
  %t6 = call ptr @"??4M@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v37, ptr %v38)
  %t7 = getelementptr inbounds i8, ptr %v37, i64 4
  %t8 = getelementptr inbounds i8, ptr %v38, i64 4
  %t9 = call ptr @"??4M@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t7, ptr %t8)
  %t10 = load i32, ptr %v37, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load i32, ptr %v38, align 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v39, align 4
  %t14 = call ptr @"??4Base@@QEAAAEAU0@H@Z"(ptr %v38, i32 7)
  %t15 = call ptr @"??4M@@QEAAAEAU0@AEBU0@@Z"(ptr %v37, ptr %v38)
  %t16 = getelementptr inbounds i8, ptr %v37, i64 4
  %t17 = getelementptr inbounds i8, ptr %v38, i64 4
  %t18 = call ptr @"??4M@@QEAAAEAU0@AEBU0@@Z"(ptr %t16, ptr %t17)
  %t19 = load i32, ptr %v39, align 4
  %t20 = load i32, ptr %v37, align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = getelementptr inbounds i8, ptr %v37, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0Base@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  %t3 = call ptr @"??0M@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Base@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4M@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v22, align 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4M@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Base@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4Base@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4M@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4M@@QEAAAEAU0@AEBU0@@Z" = comdat any


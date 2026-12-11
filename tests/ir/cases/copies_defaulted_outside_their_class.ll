target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??4Name@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t0, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  ret ptr %t1
}

define weak_odr dso_local dllexport ptr @"??0Sound@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  %t3 = call ptr @"??0Name@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load i32, ptr %v33, align 4
  %t6 = mul nsw i32 %t5, 2
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Sound@@QEAA@H@Z" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca [8 x i8], align 4
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca [12 x i8], align 4
  %v45 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0Name@@QEAA@H@Z"(ptr %v40, i32 3)
  %t1 = call ptr @"??0Name@@QEAA@AEBU0@@Z"(ptr %v41, ptr %v40)
  %t2 = call ptr @"??0Name@@QEAA@H@Z"(ptr %v42, i32 1)
  %t3 = call ptr @"??4Name@@QEAAAEAU0@AEBU0@@Z"(ptr %v42, ptr %v41)
  %t4 = call ptr @"??0Name@@QEAA@$$QEAU0@@Z"(ptr %v43, ptr %v42)
  %t5 = call ptr @"??0Sound@@QEAA@H@Z"(ptr %v44, i32 5)
  %t6 = call ptr @"??0Sound@@QEAA@AEBU0@@Z"(ptr %v45, ptr %v44)
  %t7 = load i32, ptr %v43, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = getelementptr inbounds i8, ptr %v43, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = load i32, ptr %v45, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v45, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define weak_odr dso_local dllexport ptr @"??4Sound@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4Name@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  ret ptr %this
}

$"??4Sound@@QEAAAEAU0@AEBU0@@Z" = comdat any

define dso_local ptr @"??0Name@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  ret ptr %this
}

define dso_local ptr @"??0Name@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  ret ptr %this
}

define dso_local dllexport ptr @"??0Sound@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Name@@QEAA@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  ret ptr %this
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v15, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Name@@QEAA@H@Z" = comdat any


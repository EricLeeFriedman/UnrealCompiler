target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0N@@QEAA@W4EName@@@Z"(ptr %v40, i32 2)
  %t1 = call ptr @"??0C@@QEAA@HH@Z"(ptr %v41, i32 3, i32 4)
  %t2 = call ptr @"??0H@@QEAA@XZ"(ptr %v42)
  %t3 = load i32, ptr %v40, align 4
  %t4 = load i32, ptr %v41, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = getelementptr inbounds i8, ptr %v41, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = call ptr @"??0C@@QEAA@HH@Z"(ptr %m0, i32 1, i32 2)
  %t12 = call i32 @"?take@@YAHAEBUC@@@Z"(ptr %m0)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t10, %t13
  call void @"?make@@YA?AUC@@XZ"(ptr sret([8 x i8]) align 4 %m1)
  %t15 = getelementptr inbounds i8, ptr %m1, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t14, %t17
  %t19 = call ptr @"??0N@@QEAA@W4EName@@@Z"(ptr %m2, i32 1)
  %t20 = load i32, ptr %m2, align 4
  %t21 = mul nsw i32 %t20, 100000
  %t22 = add nsw i32 %t18, %t21
  %t23 = load i32, ptr %v42, align 4
  %t24 = mul nsw i32 %t23, 1000000
  %t25 = add nsw i32 %t22, %t24
  call void @"??1C@@QEAA@XZ"(ptr %m1)
  call void @"??1C@@QEAA@XZ"(ptr %m0)
  call void @"??1C@@QEAA@XZ"(ptr %v41)
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0N@@QEAA@W4EName@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@W4EName@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v29, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0N@@QEAA@W4EName@@@Z"(ptr %t1, i32 1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0H@@QEAA@XZ" = comdat any

define internal i32 @"?take@@YAHAEBUC@@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v32, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal void @"?make@@YA?AUC@@XZ"(ptr sret([8 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0C@@QEAA@HH@Z"(ptr %ret, i32 5, i32 6)
  ret void
}

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any


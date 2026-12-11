target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [8 x i8], align 4
  %v30 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Attribute@@QEAA@XZ"(ptr %v29)
  %t1 = call ptr @"??0Attribute@@QEAA@H@Z"(ptr %v30, i32 5)
  %t2 = getelementptr inbounds i8, ptr %v29, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = getelementptr inbounds i8, ptr %v30, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = load i32, ptr @"?ended@@3HA", align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr @"?ended@@3HA", align 4
  call void @"??1Attribute@@QEAA@XZ"(ptr %v30)
  call void @"??1Attribute@@QEAA@XZ"(ptr %v29)
  %t11 = load i32, ptr @"?ended@@3HA", align 4
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0Attribute@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Text@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Attribute@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Attribute@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Text@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v25, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Attribute@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Attribute@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??1Text@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??1Attribute@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Text@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Text@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Text@@QEAA@XZ" = comdat any


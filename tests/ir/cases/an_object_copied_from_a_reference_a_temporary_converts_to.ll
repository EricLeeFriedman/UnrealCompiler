target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?make@@YA?AUPath@@HPEAH@Z"(ptr sret([16 x i8]) align 8 %ret, i32 %a0, ptr %a1) {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  store i32 %a0, ptr %v27, align 4
  store ptr %a1, ptr %v28, align 8
  %t0 = load i32, ptr %v27, align 4
  %t1 = load ptr, ptr %v28, align 8
  %t2 = call ptr @"??0Path@@QEAA@HPEAH@Z"(ptr %ret, i32 %t0, ptr %t1)
  ret void
}

define dso_local i32 @"?keep@@YAHUStr@@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca [4 x i8], align 4
  store i32 0, ptr %v33, align 4
  call void @"?make@@YA?AUPath@@HPEAH@Z"(ptr sret([16 x i8]) align 8 %m1, i32 5, ptr %v33)
  %t0 = call ptr @"??BPath@@QEBAAEBUStr@@XZ"(ptr %m1)
  %t1 = call ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"?keep@@YAHUStr@@@Z"(ptr %m0)
  store i32 %t2, ptr %v34, align 4
  call void @"??1Path@@QEAA@XZ"(ptr %m1)
  call void @"?make@@YA?AUPath@@HPEAH@Z"(ptr sret([16 x i8]) align 8 %m2, i32 7, ptr %v33)
  %t3 = call ptr @"??BPath@@QEBAAEBUStr@@XZ"(ptr %m2)
  %t4 = call ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %v35, ptr %t3)
  call void @"??1Path@@QEAA@XZ"(ptr %m2)
  %t5 = load i32, ptr %v34, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v35, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v33, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0Path@@QEAA@HPEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  %t3 = call ptr @"??0Str@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v23, align 8
  store ptr %t5, ptr %t4, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Path@@QEAA@HPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??BPath@@QEBAAEBUStr@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BPath@@QEBAAEBUStr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Str@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Path@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Path@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0Str@@QEAA@H@Z" = comdat any


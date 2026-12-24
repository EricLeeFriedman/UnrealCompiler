target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

@"?moved@@3HA" = dso_local global i32 0, align 4

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?one@@YAHXZ"() {
L0:
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca [4 x i8], align 4
  call void @"??AR@@QEAA?AUE@@I@Z"(ptr %v27, ptr sret([4 x i8]) align 4 %v28, i32 1)
  %t0 = load i32, ptr %v28, align 4
  call void @"??1E@@QEAA@XZ"(ptr %v28)
  ret i32 %t0
}

define dso_local i32 @"?two@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca [1 x i8], align 1
  call void @"??AR@@QEAA?AUE@@I@Z"(ptr %v30, ptr sret([4 x i8]) align 4 %m0, i32 2)
  %t0 = load i32, ptr %m0, align 4
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %t0 = call i32 @"?one@@YAHXZ"()
  store i32 %t0, ptr %v32, align 4
  %t1 = call i32 @"?two@@YAHXZ"()
  store i32 %t1, ptr %v33, align 4
  %t2 = load i32, ptr %v32, align 4
  %t3 = mul nsw i32 %t2, 10000
  %t4 = load i32, ptr %v33, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr @"?made@@3HA", align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"?moved@@3HA", align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr @"?ended@@3HA", align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define linkonce_odr dso_local void @"??AR@@QEAA?AUE@@I@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = call ptr @"??0E@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

$"??AR@@QEAA?AUE@@I@Z" = comdat any

define linkonce_odr dso_local void @"??1E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0E@@QEAA@H@Z" = comdat any


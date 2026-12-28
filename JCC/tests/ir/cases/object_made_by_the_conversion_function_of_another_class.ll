target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??2@YAPEAX_KPEAX@Z"(i64 %a0, ptr %a1) {
L0:
  %v22 = alloca i64, align 8
  %v23 = alloca ptr, align 8
  store i64 %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

define dso_local i32 @"?initialised@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  call void @"??BMaker@@QEBA?AUS@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %v26)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  call void @"??BMaker@@QEBA?AUS@@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %v27)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 4, ptr %m2, align 4
  call void @"??BMaker@@QEBA?AUS@@XZ"(ptr %m2, ptr sret([4 x i8]) align 4 %v28)
  %t0 = load i32, ptr %v26, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v28, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local void @"?returned@@YA?AUS@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 5, ptr %m0, align 4
  call void @"??BMaker@@QEBA?AUS@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %ret)
  ret void
}

define dso_local i32 @"?placed@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 6, ptr %m0, align 4
  call void @"??BMaker@@QEBA?AUS@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %v31)
  store ptr %v31, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"?initialised@@YAHXZ"()
  call void @"?returned@@YA?AUS@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?placed@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = srem i32 %t4, 251
  ret i32 %t5
}

define linkonce_odr dso_local void @"??BMaker@@QEBA?AUS@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 40
  %t3 = call ptr @"??0S@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??BMaker@@QEBA?AUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0S@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


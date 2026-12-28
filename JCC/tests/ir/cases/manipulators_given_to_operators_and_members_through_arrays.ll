target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?arrays@@YAHXZ"() {
L0:
  %v41 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 3, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 4, ptr %t0, align 4
  %t1 = load i32, ptr %v41, align 4
  %t2 = call i32 @"?get@B@@QEBAHXZ"(ptr %v41)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 0, ptr %v43, align 4
  %t0 = call ptr @"??6?$OS@D@@QEAAAEAU0@H@Z"(ptr %v43, i32 1)
  %t1 = call ptr @"??6?$OS@D@@QEAAAEAU0@P6AAEAU0@AEAU0@@Z@Z"(ptr %v43, ptr @"??$endl@D@@YAAEAU?$OS@D@@AEAU0@@Z")
  %t2 = call ptr @"??6?$OS@D@@QEAAAEAU0@H@Z"(ptr %v43, i32 2)
  %t3 = call ptr @"??6?$OS@D@@QEAAAEAU0@P6AAEAU0@AEAU0@@Z@Z"(ptr %t2, ptr @"??$ends@D@@YAAEAU?$OS@D@@AEAU0@@Z")
  %t4 = call ptr @"??6?$OS@D@@QEAAAEAU0@H@Z"(ptr %t3, i32 3)
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 1, ptr %v44, align 4
  %t5 = getelementptr inbounds i8, ptr %v44, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 4, i1 false)
  store i32 2, ptr %t5, align 4
  %t6 = load i32, ptr %v43, align 4
  %t7 = call i32 @"?a@M@@QEAAHXZ"(ptr %v44)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?b@M@@QEAAHXZ"(ptr %v44)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?arrays@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"?get@B@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?get@B@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??6?$OS@D@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??6?$OS@D@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$endl@D@@YAAEAU?$OS@D@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v24, align 8
  ret ptr %t3
}

$"??$endl@D@@YAAEAU?$OS@D@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6?$OS@D@@QEAAAEAU0@P6AAEAU0@AEAU0@@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr %t0(ptr %t1)
  ret ptr %t2
}

$"??6?$OS@D@@QEAAAEAU0@P6AAEAU0@AEAU0@@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$ends@D@@YAAEAU?$OS@D@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 20
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v28, align 8
  ret ptr %t3
}

$"??$ends@D@@YAAEAU?$OS@D@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?a@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?a@M@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?b@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?get@B@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?b@M@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


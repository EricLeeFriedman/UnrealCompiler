target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  store i32 1, ptr %v36, align 4
  call void @"??$Make@N@W@@QEAA?AUArgs@@XZ"(ptr %v36, ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 1, ptr %v45, align 4
  store ptr @"??$Twice@N@W2@@QEAAHH@Z", ptr %v46, align 8
  store ptr @"??$Twice@D@W2@@QEAAHH@Z", ptr %v48, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call i32 %t0(ptr %v45, i32 2)
  %t2 = load ptr, ptr %v48, align 8
  %t3 = call i32 %t2(ptr %v45, i32 3)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run1@@YAHXZ"()
  %t1 = call i32 @"?run2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$Make@N@W@@QEAA?AUArgs@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$Bind@UW@@P81@EAAHH@Z@Args@@QEAAAEAU0@PEAUW@@P81@EAAHH@Z@Z"(ptr %v34, ptr %t0, ptr @"??$Twice@N@W@@QEAAHH@Z")
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call ptr @"??$Bind@UW@@P8Base@@EAAHH@Z@Args@@QEAAAEAU0@PEAUW@@P8Base@@EAAHH@Z@Z"(ptr %t1, ptr %t2, ptr @"?Plain@Base@@QEAAHH@Z")
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v34, i64 4, i1 false)
  ret void
}

$"??$Make@N@W@@QEAA?AUArgs@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$Twice@N@W2@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = trunc i64 8 to i32
  %t1 = load i32, ptr %v41, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$Twice@N@W2@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Twice@D@W2@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = trunc i64 1 to i32
  %t1 = load i32, ptr %v41, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$Twice@D@W2@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Twice@N@W@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = trunc i64 8 to i32
  %t1 = load i32, ptr %v28, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$Twice@N@W@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Bind@UW@@P81@EAAHH@Z@Args@@QEAAAEAU0@PEAUW@@P81@EAAHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load ptr, ptr %v17, align 8
  %t2 = call i32 %t1(ptr %t0, i32 2)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$Bind@UW@@P81@EAAHH@Z@Args@@QEAAAEAU0@PEAUW@@P81@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?Plain@Base@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?Plain@Base@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Bind@UW@@P8Base@@EAAHH@Z@Args@@QEAAAEAU0@PEAUW@@P8Base@@EAAHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load ptr, ptr %v17, align 8
  %t2 = call i32 %t1(ptr %t0, i32 2)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$Bind@UW@@P8Base@@EAAHH@Z@Args@@QEAAAEAU0@PEAUW@@P8Base@@EAAHH@Z@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


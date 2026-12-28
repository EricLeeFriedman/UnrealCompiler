target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  %t0 = call ptr @"??0W@@QEAA@H@Z"(ptr %v39, i32 1)
  %t1 = call ptr @"??0W@@QEAA@H@Z"(ptr %m0, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v39, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  %t2 = call ptr @"??0W@@QEAA@H@Z"(ptr %v40, i32 2)
  store i32 9, ptr %v41, align 4
  %t3 = call ptr @"??$?4AEBH@?$Opt@UW@@@@QEAAAEAU0@AEBH@Z"(ptr %v40, ptr %v41)
  store i32 7, ptr %m1, align 4
  %t4 = call ptr @"??$?4H@?$Opt@UW@@@@QEAAAEAU0@$$QEAH@Z"(ptr %v40, ptr %m1)
  %t5 = load i32, ptr %v39, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i32, ptr %v40, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = zext i1 true to i32
  %t10 = add nsw i32 %t8, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 false to i32
  %t15 = mul nsw i32 %t14, 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 true to i32
  %t18 = mul nsw i32 %t17, 8
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0W@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0W@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4AEBH@?$Opt@UW@@@@QEAAAEAU0@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0W@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %m0, i64 4, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?4AEBH@?$Opt@UW@@@@QEAAAEAU0@AEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4H@?$Opt@UW@@@@QEAAAEAU0@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0W@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %m0, i64 4, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?4H@?$Opt@UW@@@@QEAAAEAU0@$$QEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  store i32 0, ptr %v27, align 4
  store i32 3, ptr %m0, align 4
  %t0 = call ptr @"??$Write@H@FWriter@@QEAAAEAU0@AEBH@Z"(ptr %v27, ptr %m0)
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %m1, align 1
  %t2 = call ptr @"??$Write@_N@FWriter@@QEAAAEAU0@AEB_N@Z"(ptr %t0, ptr %m1)
  store i32 2, ptr %m2, align 4
  call void @"??$Set@H@FWriter@@QEAAX$$QEAH@Z"(ptr %v27, ptr %m2)
  %t3 = load i32, ptr %v27, align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??$Write@H@FWriter@@QEAAAEAU0@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$Write@H@FWriter@@QEAAAEAU0@AEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Write@_N@FWriter@@QEAAAEAU0@AEB_N@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$Write@_N@FWriter@@QEAAAEAU0@AEB_N@Z" = comdat any

define linkonce_odr dso_local void @"??$Set@H@FWriter@@QEAAX$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"??$Set@H@FWriter@@QEAAX$$QEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


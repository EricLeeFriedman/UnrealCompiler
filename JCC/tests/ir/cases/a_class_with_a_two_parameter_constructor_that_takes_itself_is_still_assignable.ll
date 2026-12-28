target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v54 = alloca i32, align 4
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca [8 x i8], align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v54, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v54, align 4
  store i32 0, ptr %v55, align 4
  %t4 = getelementptr inbounds i8, ptr %v55, i64 4
  store i32 0, ptr %t4, align 4
  store i32 0, ptr %v56, align 4
  %t5 = getelementptr inbounds i8, ptr %v56, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = load i32, ptr %v56, align 4
  store i32 %t6, ptr %v55, align 4
  %t7 = getelementptr inbounds i8, ptr %v55, i64 4
  %t8 = getelementptr inbounds i8, ptr %v56, i64 4
  %t9 = call ptr @"??4Store@@QEAAAEAU0@AEBU0@@Z"(ptr %t7, ptr %t8)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 0, ptr %m0, align 4
  %t10 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t10, align 4
  %t11 = load i32, ptr %m0, align 4
  store i32 %t11, ptr %v55, align 4
  %t12 = getelementptr inbounds i8, ptr %v55, i64 4
  %t13 = getelementptr inbounds i8, ptr %m0, i64 4
  %t14 = call ptr @"??4Store@@QEAAAEAU0@AEBU0@@Z"(ptr %t12, ptr %t13)
  %t15 = load i32, ptr %v54, align 4
  %t16 = load i32, ptr %v55, align 4
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??4Store@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4Store@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


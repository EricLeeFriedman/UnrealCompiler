target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca [16 x i8], align 8
  store ptr @.str.0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = sext i32 5 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load ptr, ptr %v43, align 8
  %t5 = ptrtoint ptr %t3 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = call ptr @"??$?0PEBD_J@View@@QEAA@PEBD_J@Z"(ptr %v44, ptr %t0, i64 %t7)
  %t9 = getelementptr inbounds i8, ptr %v44, i64 8
  %t10 = load i64, ptr %t9, align 8
  %t11 = trunc i64 %t10 to i32
  %t12 = zext i1 false to i32
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t11, %t13
  %t15 = zext i1 true to i32
  %t16 = mul nsw i32 %t15, 20
  %t17 = add nsw i32 %t14, %t16
  %t18 = zext i1 false to i32
  %t19 = mul nsw i32 %t18, 40
  %t20 = add nsw i32 %t17, %t19
  %t21 = zext i1 true to i32
  %t22 = mul nsw i32 %t21, 80
  %t23 = add nsw i32 %t20, %t22
  %t24 = zext i1 true to i32
  %t25 = mul nsw i32 %t24, 160
  %t26 = add nsw i32 %t23, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??$?0PEBD_J@View@@QEAA@PEBD_J@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store i64 %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = sext i32 99 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0PEBD_J@View@@QEAA@PEBD_J@Z" = comdat any

@.str.0 = private unnamed_addr constant [8 x i8] c"hello=x\00", align 1


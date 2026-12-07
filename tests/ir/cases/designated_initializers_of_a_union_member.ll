target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [16 x i8], align 8
  %v30 = alloca [16 x i8], align 8
  %v31 = alloca [8 x i8], align 8
  %t0 = call ptr @"??$?0$03@L@@QEAA@AEAY03$$CB_W@Z"(ptr %v29, ptr @.str.0)
  %t1 = call ptr @"??$?0$05@L@@QEAA@AEAY05$$CBD@Z"(ptr %v30, ptr @.str.1)
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 8, i1 false)
  store ptr @.str.2, ptr %v31, align 8
  %t2 = getelementptr inbounds i8, ptr %v29, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v29, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i16, ptr %t7, align 2
  %t9 = zext i16 %t8 to i32
  %t10 = zext i16 98 to i32
  %t11 = icmp eq i32 %t9, %t10
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t3, %t13
  %t15 = getelementptr inbounds i8, ptr %v30, i64 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr %v31, align 8
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 2
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i16, ptr %t22, align 2
  %t24 = zext i16 %t23 to i32
  %t25 = zext i16 122 to i32
  %t26 = icmp eq i32 %t24, %t25
  %t27 = zext i1 %t26 to i32
  %t28 = mul nsw i32 %t27, 10000
  %t29 = add nsw i32 %t18, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??$?0$03@L@@QEAA@AEAY03$$CB_W@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 4, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0$03@L@@QEAA@AEAY03$$CB_W@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$05@L@@QEAA@AEAY05$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  %t2 = load ptr, ptr %v25, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = sub nsw i32 0, 6
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0$05@L@@QEAA@AEAY05$$CBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i16] [i16 97, i16 98, i16 99, i16 0], align 2

@.str.1 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.2 = private unnamed_addr constant [3 x i16] [i16 122, i16 122, i16 0], align 2

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


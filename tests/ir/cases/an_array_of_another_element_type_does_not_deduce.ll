target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v51 = alloca i64, align 8
  %t0 = sext i32 3 to i64
  store i64 %t0, ptr %v51, align 8
  %t1 = call ptr @"??$?0$04@?$Checked@D_K@@QEAA@AEAY04$$CBD@Z"(ptr %m0, ptr @.str.0)
  %t2 = load i64, ptr %m0, align 8
  %t3 = load i64, ptr %v51, align 8
  %t4 = call i32 @"??$Printf@_K@S@@SAHU?$Checked@D_K@@_K@Z"(i64 %t2, i64 %t3)
  %t5 = call ptr @"??$?0$02@?$Checked@_QH@@QEAA@AEAY02$$CB_Q@Z"(ptr %m1, ptr @.str.1)
  %t6 = load i64, ptr %m1, align 8
  %t7 = call i32 @"??$Printf@H@S@@SAHU?$Checked@_QH@@H@Z"(i64 %t6, i32 1)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t4, %t8
  %t10 = call i32 (...) @"?f@@YAHZZ"(ptr @.str.2)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$f@$03@@YAHAEAY03$$CB_Q@Z"(ptr @.str.3)
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??$?0$04@?$Checked@D_K@@QEAA@AEAY04$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$04@?$Checked@D_K@@QEAA@AEAY04$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Printf@_K@S@@SAHU?$Checked@D_K@@_K@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v41 = alloca [8 x i8], align 8
  %v53 = alloca i64, align 8
  store i64 %a0, ptr %v41, align 8
  store i64 %a1, ptr %v53, align 8
  ret i32 2
}

$"??$Printf@_K@S@@SAHU?$Checked@D_K@@_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$02@?$Checked@_QH@@QEAA@AEAY02$$CB_Q@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$02@?$Checked@_QH@@QEAA@AEAY02$$CB_Q@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Printf@H@S@@SAHU?$Checked@_QH@@H@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v36 = alloca [8 x i8], align 8
  %v53 = alloca i32, align 4
  store i64 %a0, ptr %v36, align 8
  store i32 %a1, ptr %v53, align 4
  ret i32 1
}

$"??$Printf@H@S@@SAHU?$Checked@_QH@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$03@@YAHAEAY03$$CB_Q@Z"(ptr %a0) comdat {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  ret i32 1
}

$"??$f@$03@@YAHAEAY03$$CB_Q@Z" = comdat any

@.str.0 = private unnamed_addr constant [5 x i8] c"%llu\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"%d\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"abc\00", align 1


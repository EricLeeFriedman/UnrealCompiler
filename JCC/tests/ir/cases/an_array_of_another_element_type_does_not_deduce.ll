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
  %t1 = load i64, ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 @.const.0, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  %t3 = call i32 @"??$Printf@_K@S@@SAHU?$Checked@D_K@@_K@Z"(i64 %t2, i64 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 @.const.1, i64 8, i1 false)
  %t4 = load i64, ptr %m1, align 8
  %t5 = call i32 @"??$Printf@H@S@@SAHU?$Checked@_QH@@H@Z"(i64 %t4, i32 1)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = call i32 (...) @"?f@@YAHZZ"(ptr @.str.2)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$f@$03@@YAHAEAY03$$CB_Q@Z"(ptr @.str.2)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$Printf@_K@S@@SAHU?$Checked@D_K@@_K@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v41 = alloca [8 x i8], align 8
  %v53 = alloca i64, align 8
  store i64 %a0, ptr %v41, align 8
  store i64 %a1, ptr %v53, align 8
  ret i32 2
}

$"??$Printf@_K@S@@SAHU?$Checked@D_K@@_K@Z" = comdat any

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

@.const.0 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.0 }>, align 8

@.const.1 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.1 }>, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


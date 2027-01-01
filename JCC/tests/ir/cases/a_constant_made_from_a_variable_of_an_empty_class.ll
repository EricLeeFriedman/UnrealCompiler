target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?local@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$made@US@@@@YAHUS@@@Z"(i8 %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"?local@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$made@US@@@@YAHUS@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v24 = alloca [1 x i8], align 1
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  store i8 %a0, ptr %v24, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 @.const.0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = mul nsw i32 %t0, 100
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 2, ptr %m1, align 4
  %t2 = load i32, ptr %m1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 2, ptr %m2, align 4
  %t5 = load i32, ptr %m2, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$made@US@@@@YAHUS@@@Z" = comdat any

@.const.0 = private unnamed_addr constant [4 x i8] c"\02\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


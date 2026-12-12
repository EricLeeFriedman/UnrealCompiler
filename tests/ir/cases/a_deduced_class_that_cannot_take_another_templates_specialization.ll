target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v68 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @.str.0, ptr %m0, align 8
  %t0 = call ptr @"??$?6_W@U@@YAAEAU?$Base@_W@@AEAU1@AEBU?$Pas@_W@0@@Z"(ptr %v68, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  store ptr @.str.1, ptr %m1, align 8
  %t1 = call ptr @"??$?6_W@U@@YAAEAU?$Base@_W@@AEAU1@AEBU?$Pas@_W@0@@Z"(ptr %v68, ptr %m1)
  %t2 = load i32, ptr %v68, align 4
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$?6_W@U@@YAAEAU?$Base@_W@@AEAU1@AEBU?$Pas@_W@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v59, align 8
  ret ptr %t3
}

$"??$?6_W@U@@YAAEAU?$Base@_W@@AEAU1@AEBU?$Pas@_W@0@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i16] [i16 120, i16 0], align 2

@.str.1 = private unnamed_addr constant [2 x i16] [i16 121, i16 0], align 2

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


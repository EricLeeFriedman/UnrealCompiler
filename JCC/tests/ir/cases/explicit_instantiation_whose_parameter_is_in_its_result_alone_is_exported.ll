target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  ret i32 0
}

define weak_odr dso_local dllexport i64 @"??$Make@UB@@@H@@YA?AU?$P@UB@@@@AEBH@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v25 = alloca ptr, align 8
  %v28 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v25, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v28, i8 0, i64 8, i1 false)
  store ptr null, ptr %v28, align 8
  %t0 = load ptr, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v28, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??$Make@UB@@@H@@YA?AU?$P@UB@@@@AEBH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


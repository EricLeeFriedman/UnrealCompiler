target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 3, ptr %v39, align 4
  %t0 = call i32 @"??$Convert@H@QualityLevel@@YAHAEBUFData@@@Z"(ptr %v39)
  %t1 = call i32 @"??$Convert@H@QualityLevel@@YAHAEBUFData@@H@Z"(ptr %v39, i32 2)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define weak_odr dso_local dllexport i32 @"??$Convert@H@QualityLevel@@YAHAEBUFData@@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$Convert@H@QualityLevel@@YAHAEBUFData@@@Z" = comdat any

define weak_odr dso_local dllexport i32 @"??$Convert@H@QualityLevel@@YAHAEBUFData@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v30, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Convert@H@QualityLevel@@YAHAEBUFData@@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


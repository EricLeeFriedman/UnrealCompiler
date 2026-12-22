target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 24, i1 false)
  %t0 = call i32 @"??$sizes@DHUPair@@@@YAHPEAU?$Pair@DH@@@Z"(ptr %v46)
  %t1 = trunc i64 24 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$sizes@DHUPair@@@@YAHPEAU?$Pair@DH@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v35 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 8, i1 false)
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$sizes@DHUPair@@@@YAHPEAU?$Pair@DH@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


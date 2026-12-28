target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [4 x float], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 16, i1 false)
  call void @"??$prefetch@M@@YAXPEBM@Z"(ptr %v22)
  ret i32 0
}

define linkonce_odr dso_local void @"??$prefetch@M@@YAXPEBM@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  call void @llvm.prefetch.p0(ptr %t0, i32 0, i32 1, i32 1)
  ret void
}

$"??$prefetch@M@@YAXPEBM@Z" = comdat any

declare void @llvm.prefetch.p0(ptr, i32, i32, i32)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


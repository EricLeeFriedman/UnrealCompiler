target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @"??$fat@$$V@@YA?AU?$tup@$$V@@XZ"(ptr sret([1 x i8]) align 1 %m0)
  ret i32 1
}

define dso_local i32 @"?b@@YAHXZ"() {
L0:
  %v39 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v39, i8 0, i64 1, i1 false)
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?b@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$g@$$V@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local void @"??$fat@$$V@@YA?AU?$tup@$$V@@XZ"(ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 1 %ret, i8 0, i64 1, i1 false)
  ret void
}

$"??$fat@$$V@@YA?AU?$tup@$$V@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$$V@@YAHXZ"() comdat {
L0:
  %v36 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v36, i8 0, i64 1, i1 false)
  ret i32 3
}

$"??$g@$$V@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


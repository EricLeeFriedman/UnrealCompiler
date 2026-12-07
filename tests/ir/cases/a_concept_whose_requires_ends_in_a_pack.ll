target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  store i32 3, ptr %v58, align 4
  %t0 = call i32 @"??$Fixup@UWithFast@@@@YA?BUParams@@AEBU0@@Z"(ptr %v58)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$Fixup@UPlain@@@@YA?BUParams@@AEBU0@@Z"(ptr %v58)
  store i32 %t2, ptr %m1, align 4
  %t3 = load i32, ptr %m1, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$Fixup@UWithFast@@@@YA?BUParams@@AEBU0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??$Fixup@UWithFast@@@@YA?BUParams@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Fixup@UPlain@@@@YA?BUParams@@AEBU0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$Fixup@UPlain@@@@YA?BUParams@@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


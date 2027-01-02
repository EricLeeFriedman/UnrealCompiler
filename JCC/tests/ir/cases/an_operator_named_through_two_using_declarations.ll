target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??6out@@YAAEAUOs@@AEAU1@W4M@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v19, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v18, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %v18, align 8
  ret ptr %t6
}

define dso_local ptr @"??6out@@YAAEAUOs@@AEAU1@PEBW4M@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v22, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v21, align 8
  store i32 %t5, ptr %t6, align 4
  %t7 = load ptr, ptr %v21, align 8
  ret ptr %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 0, ptr %v29, align 4
  store i32 5, ptr %v31, align 4
  %t0 = call ptr @"??6out@@YAAEAUOs@@AEAU1@W4M@@@Z"(ptr %v29, i32 3)
  %t1 = call ptr @"??6out@@YAAEAUOs@@AEAU1@W4M@@@Z"(ptr %t0, i32 5)
  %t2 = call ptr @"??6out@@YAAEAUOs@@AEAU1@PEBW4M@@@Z"(ptr %t1, ptr %v31)
  %t3 = load i32, ptr %v29, align 4
  ret i32 %t3
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


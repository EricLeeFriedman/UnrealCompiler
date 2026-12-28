target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define weak_odr dso_local i32 @"?Position@@YAHAEBUReader@@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Position@@YAHAEBUReader@@@Z" = comdat any

define weak_odr dso_local i32 @"?Next@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?Next@@YAHH@Z" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 7, ptr %v25, align 4
  %t0 = call i32 @"?Position@@YAHAEBUReader@@@Z"(ptr %v25)
  %t1 = call i32 @"?Next@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


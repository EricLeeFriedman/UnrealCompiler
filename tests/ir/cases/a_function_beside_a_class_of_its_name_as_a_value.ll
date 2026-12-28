target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v32 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 14, ptr %v30, align 4
  store ptr @"?mode@@YAHH@Z", ptr %v32, align 8
  %t0 = call i64 @"?call@@YA_JP6A_JPEAXH@Z0@Z"(ptr @"?read_data@@YA_JPEAXH@Z", ptr %v30)
  %t1 = trunc i64 %t0 to i32
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call i32 %t2(i32 0)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"?mode@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i64 @"?read_data@@YA_JPEAXH@Z"(ptr %a0, i32 %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v27, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = sext i32 %t3 to i64
  ret i64 %t4
}

define internal i64 @"?call@@YA_JP6A_JPEAXH@Z0@Z"(ptr %a0, ptr %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = call i64 %t0(ptr %t1, i32 3)
  ret i64 %t2
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?count32@@YAHI@Z"(i32 8)
  %t1 = call i32 @"?count32@@YAHI@Z"(i32 0)
  %t2 = add nsw i32 %t0, %t1
  %t3 = sext i32 40 to i64
  %t4 = shl i64 1, %t3
  %t5 = call i32 @"?count64@@YAH_K@Z"(i64 %t4)
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"?count64@@YAH_K@Z"(i64 0)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal i32 @"?count32@@YAHI@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = call i32 @llvm.cttz.i32(i32 %t0, i1 false)
  ret i32 %t1
}

define internal i32 @"?count64@@YAH_K@Z"(i64 %a0) {
L0:
  %v13 = alloca i64, align 8
  store i64 %a0, ptr %v13, align 8
  %t0 = load i64, ptr %v13, align 8
  %t1 = call i64 @llvm.cttz.i64(i64 %t0, i1 false)
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

declare i32 @llvm.cttz.i32(i32, i1)

declare i64 @llvm.cttz.i64(i64, i1)


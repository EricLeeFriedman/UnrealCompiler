target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v15 = alloca i64, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca i64, align 8
  %t0 = zext i32 4294967294 to i64
  store i64 %t0, ptr %v15, align 8
  %t1 = zext i32 5 to i64
  %t2 = atomicrmw add ptr %v15, i64 %t1 seq_cst, align 8
  store i32 5, ptr %v16, align 4
  %t4 = load atomic volatile i64, ptr %v15 acquire, align 8
  store i64 %t4, ptr %v17, align 8
  %t5 = load i32, ptr %v16, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i64, ptr %v17, align 8
  %t8 = sext i32 32 to i64
  %t9 = ashr i64 %t7, %t8
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t6, %t11
  %t13 = load i64, ptr %v17, align 8
  %t14 = zext i32 4294967295 to i64
  %t15 = and i64 %t13, %t14
  %t16 = trunc i64 %t15 to i32
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}


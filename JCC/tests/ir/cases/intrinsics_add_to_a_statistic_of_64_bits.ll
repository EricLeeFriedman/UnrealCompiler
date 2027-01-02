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
  %t3 = load atomic volatile i64, ptr %v15 acquire, align 8
  store i64 %t3, ptr %v17, align 8
  %t4 = load i32, ptr %v16, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i64, ptr %v17, align 8
  %t7 = sext i32 32 to i64
  %t8 = ashr i64 %t6, %t7
  %t9 = trunc i64 %t8 to i32
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t5, %t10
  %t12 = load i64, ptr %v17, align 8
  %t13 = zext i32 4294967295 to i64
  %t14 = and i64 %t12, %t13
  %t15 = trunc i64 %t14 to i32
  %t16 = add nsw i32 %t11, %t15
  ret i32 %t16
}


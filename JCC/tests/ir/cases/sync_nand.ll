target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca i32, align 4
  %v14 = alloca i64, align 8
  %v15 = alloca i64, align 8
  store i32 3855, ptr %v12, align 4
  %t0 = atomicrmw nand ptr %v12, i32 255 seq_cst, align 4
  store i32 %t0, ptr %v13, align 4
  %t1 = sext i32 12 to i64
  store i64 %t1, ptr %v14, align 8
  %t2 = sext i32 10 to i64
  %t3 = atomicrmw nand ptr %v14, i64 %t2 seq_cst, align 8
  %t4 = and i64 %t3, %t2
  %t5 = xor i64 %t4, -1
  store i64 %t5, ptr %v15, align 8
  %t6 = load i32, ptr %v13, align 4
  %t7 = mul nsw i32 %t6, 31
  %t8 = load i32, ptr %v12, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i64, ptr %v15, align 8
  %t12 = trunc i64 %t11 to i32
  %t13 = mul nsw i32 %t12, 5
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i64, ptr %v14, align 8
  %t16 = trunc i64 %t15 to i32
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seed@@3IC" = dso_local global i32 15790095, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca i32, align 4
  %t0 = load atomic volatile i32, ptr @"?seed@@3IC" acquire, align 4
  store i32 %t0, ptr %v23, align 4
  %t1 = load i32, ptr %v23, align 4
  %t2 = call i32 @llvm.ctpop.i32(i32 %t1)
  %t3 = load i32, ptr %v23, align 4
  %t4 = zext i32 %t3 to i64
  %t5 = mul i64 %t4, 4294967297
  %t6 = call i64 @llvm.ctpop.i64(i64 %t5)
  %t7 = sext i32 100 to i64
  %t8 = mul i64 %t6, %t7
  %t9 = zext i32 %t2 to i64
  %t10 = add i64 %t9, %t8
  %t11 = load i32, ptr %v23, align 4
  %t12 = trunc i32 %t11 to i16
  %t13 = call i16 @llvm.ctlz.i16(i16 %t12, i1 false)
  %t14 = zext i16 %t13 to i32
  %t15 = mul nsw i32 %t14, 10000
  %t16 = sext i32 %t15 to i64
  %t17 = add i64 %t10, %t16
  %t18 = load i32, ptr %v23, align 4
  %t19 = call i32 @llvm.ctlz.i32(i32 %t18, i1 false)
  %t20 = mul i32 %t19, 1000000
  %t21 = zext i32 %t20 to i64
  %t22 = add i64 %t17, %t21
  %t23 = load i32, ptr %v23, align 4
  %t24 = zext i32 %t23 to i64
  %t25 = call i64 @llvm.ctlz.i64(i64 %t24, i1 false)
  %t26 = sext i32 100000000 to i64
  %t27 = mul i64 %t25, %t26
  %t28 = add i64 %t22, %t27
  %t29 = trunc i64 %t28 to i32
  ret i32 %t29
}

declare i32 @llvm.ctpop.i32(i32)

declare i64 @llvm.ctpop.i64(i64)

declare i16 @llvm.ctlz.i16(i16, i1)

declare i32 @llvm.ctlz.i32(i32, i1)

declare i64 @llvm.ctlz.i64(i64, i1)


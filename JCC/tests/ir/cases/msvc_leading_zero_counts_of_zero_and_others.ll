target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i16 @"?zeros16@@YAGG@Z"(i16 %a0) {
L0:
  %v11 = alloca i16, align 2
  store i16 %a0, ptr %v11, align 2
  %t0 = load i16, ptr %v11, align 2
  %t1 = call i16 @llvm.ctlz.i16(i16 %t0, i1 false)
  ret i16 %t1
}

define dso_local i32 @"?zeros32@@YAII@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = call i32 @llvm.ctlz.i32(i32 %t0, i1 false)
  ret i32 %t1
}

define dso_local i64 @"?zeros64@@YA_K_K@Z"(i64 %a0) {
L0:
  %v15 = alloca i64, align 8
  store i64 %a0, ptr %v15, align 8
  %t0 = load i64, ptr %v15, align 8
  %t1 = call i64 @llvm.ctlz.i64(i64 %t0, i1 false)
  ret i64 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = trunc i32 0 to i16
  %t1 = call i16 @"?zeros16@@YAGG@Z"(i16 %t0)
  %t2 = trunc i32 1 to i16
  %t3 = call i16 @"?zeros16@@YAGG@Z"(i16 %t2)
  %t4 = zext i16 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = zext i16 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call i32 @"?zeros32@@YAII@Z"(i32 0)
  %t9 = mul i32 %t8, 10000
  %t10 = add i32 %t7, %t9
  %t11 = call i32 @"?zeros32@@YAII@Z"(i32 128)
  %t12 = mul i32 %t11, 1000000
  %t13 = add i32 %t10, %t12
  %t14 = sext i32 0 to i64
  %t15 = call i64 @"?zeros64@@YA_K_K@Z"(i64 %t14)
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t15, %t16
  %t18 = zext i32 %t13 to i64
  %t19 = add i64 %t18, %t17
  %t20 = sext i32 1 to i64
  %t21 = call i64 @"?zeros64@@YA_K_K@Z"(i64 %t20)
  %t22 = sext i32 63 to i64
  %t23 = icmp eq i64 %t21, %t22
  br i1 %t23, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t24 = phi i32 [ 7, %L1 ], [ 0, %L2 ]
  %t25 = sext i32 %t24 to i64
  %t26 = add i64 %t19, %t25
  %t27 = trunc i64 %t26 to i32
  ret i32 %t27
}

declare i16 @llvm.ctlz.i16(i16, i1)

declare i32 @llvm.ctlz.i32(i32, i1)

declare i64 @llvm.ctlz.i64(i64, i1)


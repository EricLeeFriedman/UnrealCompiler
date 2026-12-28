target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?of@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = xor i1 true, true
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca i32, align 4
  %v21 = alloca [8 x i8], align 8
  %v22 = alloca [8 x i8], align 1
  %v23 = alloca ptr, align 8
  store i32 0, ptr %v20, align 4
  store ptr null, ptr %v23, align 8
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr %v22, i64 %t0
  %t2 = trunc i32 0 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = load i8, ptr %t1, align 1
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %v21, i64 %t4
  store i8 %t3, ptr %t5, align 1
  %t6 = call i32 @"?of@@YAHPEAH@Z"(ptr %v20)
  %t7 = mul nsw i32 %t6, 2
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 4
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 8
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 32
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 64
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i16 @"?Port@@YAGXZ"() {
L0:
  %t0 = trunc i32 7 to i16
  ret i16 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [6 x i8], align 2
  %t0 = shl i32 3, 8
  %t1 = sext i32 %t0 to i64
  %t2 = or i64 2, %t1
  %t3 = trunc i64 %t2 to i16
  store i16 %t3, ptr %v21, align 2
  %t4 = getelementptr inbounds i8, ptr %v21, i64 2
  %t5 = call i16 @"?Port@@YAGXZ"()
  store i16 %t5, ptr %t4, align 2
  %t6 = getelementptr inbounds i8, ptr %v21, i64 4
  %t7 = sext i32 8 to i64
  %t8 = shl i64 2, %t7
  %t9 = or i64 4, %t8
  %t10 = trunc i64 %t9 to i16
  store i16 %t10, ptr %t6, align 2
  %t11 = load i16, ptr %v21, align 2
  %t12 = getelementptr inbounds i8, ptr %v21, i64 2
  %t13 = load i16, ptr %t12, align 2
  %t14 = zext i16 %t13 to i32
  %t15 = mul nsw i32 %t14, 1000
  %t16 = zext i16 %t11 to i32
  %t17 = add nsw i32 %t16, %t15
  %t18 = getelementptr inbounds i8, ptr %v21, i64 4
  %t19 = load i16, ptr %t18, align 2
  %t20 = zext i16 %t19 to i32
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t17, %t21
  ret i32 %t22
}


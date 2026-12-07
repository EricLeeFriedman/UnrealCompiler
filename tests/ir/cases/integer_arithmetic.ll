target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?add@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v11 = alloca i32, align 4
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  store i32 %a1, ptr %v12, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = load i32, ptr %v12, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?ops@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load i32, ptr %v14, align 4
  %t4 = load i32, ptr %v15, align 4
  %t5 = sdiv i32 %t3, %t4
  %t6 = sub nsw i32 %t2, %t5
  %t7 = load i32, ptr %v14, align 4
  %t8 = load i32, ptr %v15, align 4
  %t9 = srem i32 %t7, %t8
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define dso_local i32 @"?bits@@YAIII@Z"(i32 %a0, i32 %a1) {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr %v18, align 4
  %t2 = and i32 %t0, %t1
  %t3 = load i32, ptr %v17, align 4
  %t4 = load i32, ptr %v18, align 4
  %t5 = xor i32 %t3, %t4
  %t6 = or i32 %t2, %t5
  %t7 = load i32, ptr %v17, align 4
  %t8 = xor i32 %t7, -1
  %t9 = lshr i32 %t8, 28
  %t10 = or i32 %t6, %t9
  %t11 = load i32, ptr %v18, align 4
  %t12 = shl i32 %t11, 3
  %t13 = or i32 %t10, %t12
  ret i32 %t13
}

define dso_local i64 @"?wide@@YA_J_JH@Z"(i64 %a0, i32 %a1) {
L0:
  %v20 = alloca i64, align 8
  %v21 = alloca i32, align 4
  store i64 %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  %t0 = load i64, ptr %v20, align 8
  %t1 = load i32, ptr %v21, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul nsw i64 %t0, %t2
  %t4 = load i64, ptr %v20, align 8
  %t5 = sext i32 3 to i64
  %t6 = ashr i64 %t4, %t5
  %t7 = add nsw i64 %t3, %t6
  %t8 = load i32, ptr %v21, align 4
  %t9 = shl i32 %t8, 2
  %t10 = sext i32 %t9 to i64
  %t11 = sub nsw i64 %t7, %t10
  ret i64 %t11
}

define dso_local i32 @"?neg@@YAHH@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = sub nsw i32 0, %t0
  %t2 = load i32, ptr %v23, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v23, align 4
  %t5 = xor i32 %t4, -1
  %t6 = sub nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?shifts@@YAHHE_J@Z"(i32 %a0, i8 %a1, i64 %a2) {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i8, align 1
  %v27 = alloca i64, align 8
  store i32 %a0, ptr %v25, align 4
  store i8 %a1, ptr %v26, align 1
  store i64 %a2, ptr %v27, align 8
  %t0 = load i32, ptr %v25, align 4
  %t1 = load i8, ptr %v26, align 1
  %t2 = zext i8 %t1 to i32
  %t3 = shl i32 %t0, %t2
  %t4 = load i32, ptr %v25, align 4
  %t5 = load i8, ptr %v26, align 1
  %t6 = zext i8 %t5 to i32
  %t7 = ashr i32 %t4, %t6
  %t8 = add nsw i32 %t3, %t7
  %t9 = load i64, ptr %v27, align 8
  %t10 = sext i32 33 to i64
  %t11 = ashr i64 %t9, %t10
  %t12 = trunc i64 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  %t14 = load i32, ptr %v25, align 4
  %t15 = lshr i32 %t14, 1
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define dso_local i32 @"?udiv@@YAIII@Z"(i32 %a0, i32 %a1) {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = load i32, ptr %v30, align 4
  %t2 = udiv i32 %t0, %t1
  %t3 = load i32, ptr %v29, align 4
  %t4 = load i32, ptr %v30, align 4
  %t5 = urem i32 %t3, %t4
  %t6 = add i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?add@@YAHHH@Z"(i32 3, i32 4)
  %t1 = call i32 @"?ops@@YAHHH@Z"(i32 17, i32 5)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?bits@@YAIII@Z"(i32 61680, i32 4660)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i64 @"?wide@@YA_J_JH@Z"(i64 123456789012, i32 7)
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?neg@@YAHH@Z"(i32 9)
  %t9 = add nsw i32 %t7, %t8
  %t10 = sub nsw i32 0, 64
  %t11 = trunc i32 3 to i8
  %t12 = sext i32 40 to i64
  %t13 = shl i64 1, %t12
  %t14 = call i32 @"?shifts@@YAHHE_J@Z"(i32 %t10, i8 %t11, i64 %t13)
  %t15 = add nsw i32 %t9, %t14
  %t16 = call i32 @"?udiv@@YAIII@Z"(i32 4000000000, i32 7)
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}


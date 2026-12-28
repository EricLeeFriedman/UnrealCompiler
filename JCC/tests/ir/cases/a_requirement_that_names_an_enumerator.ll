target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca i32, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v46, align 4
  %t13 = load i32, ptr %v46, align 4
  %t14 = mul nsw i32 %t13, 32
  %t15 = zext i1 true to i32
  %t16 = add nsw i32 %t14, %t15
  %t17 = zext i1 true to i32
  %t18 = mul nsw i32 2, %t17
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 false to i32
  %t21 = mul nsw i32 4, %t20
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 false to i32
  %t24 = mul nsw i32 8, %t23
  %t25 = add nsw i32 %t22, %t24
  store i32 %t25, ptr %v46, align 4
  %t26 = load i32, ptr %v46, align 4
  %t27 = mul nsw i32 %t26, 8
  %t28 = zext i1 true to i32
  %t29 = add nsw i32 %t27, %t28
  %t30 = zext i1 false to i32
  %t31 = mul nsw i32 2, %t30
  %t32 = add nsw i32 %t29, %t31
  store i32 %t32, ptr %v46, align 4
  %t33 = load i32, ptr %v46, align 4
  %t34 = mul nsw i32 %t33, 100
  %t35 = call i32 @"??$chosen@W4Scoped@@@@YAHW4Scoped@@@Z"(i32 0)
  %t36 = mul nsw i32 %t35, 10
  %t37 = add nsw i32 %t34, %t36
  %t38 = call i32 (i32, ...) @"??$chosen@W4Without@@@@YAHW4Without@@ZZ"(i32 0)
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v46, align 4
  %t40 = load i32, ptr %v46, align 4
  %t41 = mul nsw i32 %t40, 4
  %t42 = call zeroext i1 @"??$in_a_body@W4Scoped@@@@YA_NXZ"()
  %t43 = zext i1 %t42 to i32
  %t44 = add nsw i32 %t41, %t43
  %t45 = call zeroext i1 @"??$in_a_body@W4Without@@@@YA_NXZ"()
  %t46 = zext i1 %t45 to i32
  %t47 = mul nsw i32 2, %t46
  %t48 = add nsw i32 %t44, %t47
  ret i32 %t48
}

define internal i32 @"??$chosen@W4Scoped@@@@YAHW4Scoped@@@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  ret i32 1
}

define internal i32 @"??$chosen@W4Without@@@@YAHW4Without@@ZZ"(i32 %a0, ...) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  ret i32 2
}

define internal zeroext i1 @"??$in_a_body@W4Scoped@@@@YA_NXZ"() {
L0:
  ret i1 true
}

define internal zeroext i1 @"??$in_a_body@W4Without@@@@YA_NXZ"() {
L0:
  ret i1 false
}


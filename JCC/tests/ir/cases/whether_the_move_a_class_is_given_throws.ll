target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?q0@@YA_NXZ"() {
L0:
  ret i1 true
}

define dso_local zeroext i1 @"?q1@@YA_NXZ"() {
L0:
  ret i1 true
}

define dso_local zeroext i1 @"?q2@@YA_NXZ"() {
L0:
  ret i1 true
}

define dso_local zeroext i1 @"?q3@@YA_NXZ"() {
L0:
  ret i1 true
}

define dso_local zeroext i1 @"?q4@@YA_NXZ"() {
L0:
  ret i1 true
}

define dso_local zeroext i1 @"?q5@@YA_NXZ"() {
L0:
  ret i1 true
}

define dso_local zeroext i1 @"?q6@@YA_NXZ"() {
L0:
  ret i1 true
}

define dso_local zeroext i1 @"?q7@@YA_NXZ"() {
L0:
  ret i1 true
}

define dso_local zeroext i1 @"?q8@@YA_NXZ"() {
L0:
  ret i1 true
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?q0@@YA_NXZ"()
  %t1 = zext i1 %t0 to i32
  %t2 = mul nsw i32 1, %t1
  %t3 = call zeroext i1 @"?q1@@YA_NXZ"()
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = add nsw i32 %t2, %t5
  %t7 = call zeroext i1 @"?q2@@YA_NXZ"()
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 4, %t8
  %t10 = add nsw i32 %t6, %t9
  %t11 = call zeroext i1 @"?q3@@YA_NXZ"()
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 8, %t12
  %t14 = add nsw i32 %t10, %t13
  %t15 = call zeroext i1 @"?q4@@YA_NXZ"()
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 16, %t16
  %t18 = add nsw i32 %t14, %t17
  %t19 = call zeroext i1 @"?q5@@YA_NXZ"()
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 32, %t20
  %t22 = add nsw i32 %t18, %t21
  %t23 = call zeroext i1 @"?q6@@YA_NXZ"()
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 64, %t24
  %t26 = add nsw i32 %t22, %t25
  %t27 = call zeroext i1 @"?q7@@YA_NXZ"()
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 128, %t28
  %t30 = add nsw i32 %t26, %t29
  %t31 = call zeroext i1 @"?q8@@YA_NXZ"()
  %t32 = zext i1 %t31 to i32
  %t33 = mul nsw i32 256, %t32
  %t34 = add nsw i32 %t30, %t33
  ret i32 %t34
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?c_0@@YA_KXZ"() {
L0:
  %v562 = alloca i64, align 8
  store i64 16524287, ptr %v562, align 8
  %t0 = load i64, ptr %v562, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_1@@YA_KXZ"() {
L0:
  %v564 = alloca i64, align 8
  store i64 16524287, ptr %v564, align 8
  %t0 = load i64, ptr %v564, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_2@@YA_KXZ"() {
L0:
  %v566 = alloca i64, align 8
  store i64 16524283, ptr %v566, align 8
  %t0 = load i64, ptr %v566, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_3@@YA_KXZ"() {
L0:
  %v568 = alloca i64, align 8
  store i64 16524283, ptr %v568, align 8
  %t0 = load i64, ptr %v568, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_4@@YA_KXZ"() {
L0:
  %v570 = alloca i64, align 8
  store i64 0, ptr %v570, align 8
  %t0 = load i64, ptr %v570, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_5@@YA_KXZ"() {
L0:
  %v572 = alloca i64, align 8
  store i64 16777211, ptr %v572, align 8
  %t0 = load i64, ptr %v572, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_6@@YA_KXZ"() {
L0:
  %v574 = alloca i64, align 8
  store i64 16692219, ptr %v574, align 8
  %t0 = load i64, ptr %v574, align 8
  ret i64 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v576 = alloca i64, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v576, align 8
  %t1 = load i64, ptr %v576, align 8
  %t2 = sext i32 31 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = call i64 @"?c_0@@YA_KXZ"()
  %t5 = add i64 %t3, %t4
  store i64 %t5, ptr %v576, align 8
  %t6 = load i64, ptr %v576, align 8
  %t7 = sext i32 31 to i64
  %t8 = mul i64 %t6, %t7
  %t9 = call i64 @"?c_1@@YA_KXZ"()
  %t10 = add i64 %t8, %t9
  store i64 %t10, ptr %v576, align 8
  %t11 = load i64, ptr %v576, align 8
  %t12 = sext i32 31 to i64
  %t13 = mul i64 %t11, %t12
  %t14 = call i64 @"?c_2@@YA_KXZ"()
  %t15 = add i64 %t13, %t14
  store i64 %t15, ptr %v576, align 8
  %t16 = load i64, ptr %v576, align 8
  %t17 = sext i32 31 to i64
  %t18 = mul i64 %t16, %t17
  %t19 = call i64 @"?c_3@@YA_KXZ"()
  %t20 = add i64 %t18, %t19
  store i64 %t20, ptr %v576, align 8
  %t21 = load i64, ptr %v576, align 8
  %t22 = sext i32 31 to i64
  %t23 = mul i64 %t21, %t22
  %t24 = call i64 @"?c_4@@YA_KXZ"()
  %t25 = add i64 %t23, %t24
  store i64 %t25, ptr %v576, align 8
  %t26 = load i64, ptr %v576, align 8
  %t27 = sext i32 31 to i64
  %t28 = mul i64 %t26, %t27
  %t29 = call i64 @"?c_5@@YA_KXZ"()
  %t30 = add i64 %t28, %t29
  store i64 %t30, ptr %v576, align 8
  %t31 = load i64, ptr %v576, align 8
  %t32 = sext i32 31 to i64
  %t33 = mul i64 %t31, %t32
  %t34 = call i64 @"?c_6@@YA_KXZ"()
  %t35 = add i64 %t33, %t34
  store i64 %t35, ptr %v576, align 8
  %t36 = load i64, ptr %v576, align 8
  %t37 = sext i32 100003 to i64
  %t38 = urem i64 %t36, %t37
  %t39 = trunc i64 %t38 to i32
  ret i32 %t39
}


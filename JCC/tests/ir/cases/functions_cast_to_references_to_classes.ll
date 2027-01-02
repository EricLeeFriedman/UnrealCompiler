target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %v95 = alloca i32, align 4
  store i32 1101, ptr %v95, align 4
  %t0 = load i32, ptr %v95, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %v97 = alloca i32, align 4
  store i32 1111, ptr %v97, align 4
  %t0 = load i32, ptr %v97, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %v99 = alloca i32, align 4
  store i32 1101, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %v101 = alloca i32, align 4
  store i32 1111, ptr %v101, align 4
  %t0 = load i32, ptr %v101, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %v103 = alloca i32, align 4
  store i32 1111, ptr %v103, align 4
  %t0 = load i32, ptr %v103, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v105 = alloca i32, align 4
  store i32 0, ptr %v105, align 4
  %t0 = load i32, ptr %v105, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_11@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v105, align 4
  %t4 = load i32, ptr %v105, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_12@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v105, align 4
  %t8 = load i32, ptr %v105, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_13@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v105, align 4
  %t12 = load i32, ptr %v105, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_14@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v105, align 4
  %t16 = load i32, ptr %v105, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_15@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v105, align 4
  %t20 = load i32, ptr %v105, align 4
  %t21 = and i32 %t20, 2147483647
  ret i32 %t21
}


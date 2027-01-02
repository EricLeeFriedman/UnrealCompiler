target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %v150 = alloca i64, align 8
  store i64 298935913, ptr %v150, align 8
  %t0 = load i64, ptr %v150, align 8
  %t1 = sext i32 1000003 to i64
  %t2 = srem i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v152 = alloca i64, align 8
  store i64 298935913, ptr %v152, align 8
  %t0 = load i64, ptr %v152, align 8
  %t1 = sext i32 1000003 to i64
  %t2 = srem i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v154 = alloca i64, align 8
  store i64 212842120, ptr %v154, align 8
  %t0 = load i64, ptr %v154, align 8
  %t1 = sext i32 1000003 to i64
  %t2 = srem i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v156 = alloca i64, align 8
  store i64 289369435, ptr %v156, align 8
  %t0 = load i64, ptr %v156, align 8
  %t1 = sext i32 1000003 to i64
  %t2 = srem i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v158 = alloca i64, align 8
  store i64 385035916, ptr %v158, align 8
  %t0 = load i64, ptr %v158, align 8
  %t1 = sext i32 1000003 to i64
  %t2 = srem i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v160 = alloca i64, align 8
  store i64 385022065, ptr %v160, align 8
  %t0 = load i64, ptr %v160, align 8
  %t1 = sext i32 1000003 to i64
  %t2 = srem i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v162 = alloca i32, align 4
  store i32 0, ptr %v162, align 4
  %t0 = load i32, ptr %v162, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v162, align 4
  %t4 = load i32, ptr %v162, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v162, align 4
  %t8 = load i32, ptr %v162, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v162, align 4
  %t12 = load i32, ptr %v162, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v162, align 4
  %t16 = load i32, ptr %v162, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v162, align 4
  %t20 = load i32, ptr %v162, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v162, align 4
  %t24 = load i32, ptr %v162, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}


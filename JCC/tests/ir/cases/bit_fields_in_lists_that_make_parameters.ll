target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v111 = alloca i32, align 4
  store i32 77666, ptr %v111, align 4
  %t0 = load i32, ptr %v111, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v113 = alloca i32, align 4
  store i32 7000, ptr %v113, align 4
  %t0 = load i32, ptr %v113, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v115 = alloca i32, align 4
  store i32 77666, ptr %v115, align 4
  %t0 = load i32, ptr %v115, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v117 = alloca i32, align 4
  store i32 7000, ptr %v117, align 4
  %t0 = load i32, ptr %v117, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v119 = alloca i32, align 4
  store i32 0, ptr %v119, align 4
  %t0 = load i32, ptr %v119, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v119, align 4
  %t4 = load i32, ptr %v119, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v119, align 4
  %t8 = load i32, ptr %v119, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v119, align 4
  %t12 = load i32, ptr %v119, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v119, align 4
  %t16 = load i32, ptr %v119, align 4
  %t17 = and i32 %t16, 2147483647
  ret i32 %t17
}

@"?n@@3IA" = external dso_local global i32, align 4


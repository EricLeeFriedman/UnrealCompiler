target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i64 @"?Bit@@YA_KH@Z"(i32 0)
  %t1 = call i64 @"?Bit@@YA_KH@Z"(i32 1)
  %t2 = or i64 %t0, %t1
  %t3 = call i64 @"?Bit@@YA_KH@Z"(i32 2)
  %t4 = or i64 %t2, %t3
  %t5 = call i64 @"?Bit@@YA_KH@Z"(i32 3)
  %t6 = or i64 %t4, %t5
  %t7 = call i64 @"?Bit@@YA_KH@Z"(i32 4)
  %t8 = or i64 %t6, %t7
  %t9 = call i64 @"?Bit@@YA_KH@Z"(i32 5)
  %t10 = or i64 %t8, %t9
  %t11 = call i64 @"?Bit@@YA_KH@Z"(i32 6)
  %t12 = or i64 %t10, %t11
  %t13 = call i64 @"?Bit@@YA_KH@Z"(i32 7)
  %t14 = or i64 %t12, %t13
  %t15 = call i64 @"?Bit@@YA_KH@Z"(i32 8)
  %t16 = or i64 %t14, %t15
  %t17 = call i64 @"?Bit@@YA_KH@Z"(i32 9)
  %t18 = or i64 %t16, %t17
  %t19 = call i64 @"?Bit@@YA_KH@Z"(i32 10)
  %t20 = or i64 %t18, %t19
  %t21 = call i64 @"?Bit@@YA_KH@Z"(i32 11)
  %t22 = or i64 %t20, %t21
  %t23 = call i64 @"?Bit@@YA_KH@Z"(i32 12)
  %t24 = or i64 %t22, %t23
  %t25 = call i64 @"?Bit@@YA_KH@Z"(i32 13)
  %t26 = or i64 %t24, %t25
  %t27 = call i64 @"?Bit@@YA_KH@Z"(i32 14)
  %t28 = or i64 %t26, %t27
  %t29 = call i64 @"?Bit@@YA_KH@Z"(i32 15)
  %t30 = or i64 %t28, %t29
  %t31 = call i64 @"?Bit@@YA_KH@Z"(i32 16)
  %t32 = or i64 %t30, %t31
  %t33 = call i64 @"?Bit@@YA_KH@Z"(i32 17)
  %t34 = or i64 %t32, %t33
  %t35 = call i64 @"?Bit@@YA_KH@Z"(i32 18)
  %t36 = or i64 %t34, %t35
  %t37 = call i64 @"?Bit@@YA_KH@Z"(i32 19)
  %t38 = or i64 %t36, %t37
  %t39 = call i64 @"?Bit@@YA_KH@Z"(i32 20)
  %t40 = or i64 %t38, %t39
  %t41 = call i64 @"?Bit@@YA_KH@Z"(i32 21)
  %t42 = or i64 %t40, %t41
  %t43 = call i64 @"?Bit@@YA_KH@Z"(i32 22)
  %t44 = or i64 %t42, %t43
  %t45 = call i64 @"?Bit@@YA_KH@Z"(i32 23)
  %t46 = or i64 %t44, %t45
  %t47 = call i64 @"?Bit@@YA_KH@Z"(i32 24)
  %t48 = or i64 %t46, %t47
  %t49 = call i64 @"?Bit@@YA_KH@Z"(i32 25)
  %t50 = or i64 %t48, %t49
  store i64 %t50, ptr @"?Mask@@3_KB", align 8
  ret void
}

@"?Mask@@3_KB" = internal global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i64, ptr @"?Mask@@3_KB", align 8
  %t1 = sext i32 1000003 to i64
  %t2 = urem i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define internal i64 @"?Bit@@YA_KH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = shl i64 1, %t1
  ret i64 %t2
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


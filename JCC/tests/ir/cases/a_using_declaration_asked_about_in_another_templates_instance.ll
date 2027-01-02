target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  ret i32 6
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?get@?$redux@UEv@@@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v66 = alloca i32, align 4
  store i32 0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v66, align 4
  %t4 = load i32, ptr %v66, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v66, align 4
  %t8 = load i32, ptr %v66, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v66, align 4
  %t12 = load i32, ptr %v66, align 4
  %t13 = and i32 %t12, 2147483647
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?get@?$redux@UEv@@@@SAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 100
  %t1 = add nsw i32 8, %t0
  %t2 = mul nsw i32 1, 1000
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?get@?$redux@UEv@@@@SAHXZ" = comdat any


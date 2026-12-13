target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$v@$00@@YAHXZ"()
  %t1 = call i32 @"??$v@$00@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$v@$0A@@@YAHXZ"()
  %t1 = call i32 @"??$v@$0A@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$v@$00@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$v@$00@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$v@$0A@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$v@$00@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$v@$00@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$v@$0A@@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"??$v@$0A@@@YAHXZ"()
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  %t25 = call i32 @"??$v@$00@@YAHXZ"()
  %t26 = mul nsw i32 %t25, 512
  %t27 = add nsw i32 %t24, %t26
  %t28 = call i32 @"??$v@$0A@@@YAHXZ"()
  %t29 = mul nsw i32 %t28, 1024
  %t30 = add nsw i32 %t27, %t29
  %t31 = call i32 @"?run2@@YAHXZ"()
  %t32 = mul nsw i32 %t31, 2048
  %t33 = add nsw i32 %t30, %t32
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"??$v@$00@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$v@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$v@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$v@$0A@@@YAHXZ" = comdat any


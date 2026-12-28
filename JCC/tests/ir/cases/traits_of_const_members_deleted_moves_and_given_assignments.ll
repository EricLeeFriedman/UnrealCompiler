target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g0@@YAHXZ"()
  %t1 = call i32 @"?g1@@YAHXZ"()
  %t2 = xor i32 %t0, %t1
  %t3 = call i32 @"?g2@@YAHXZ"()
  %t4 = xor i32 %t2, %t3
  %t5 = call i32 @"?g3@@YAHXZ"()
  %t6 = xor i32 %t4, %t5
  %t7 = call i32 @"?g4@@YAHXZ"()
  %t8 = xor i32 %t6, %t7
  %t9 = call i32 @"?g5@@YAHXZ"()
  %t10 = xor i32 %t8, %t9
  %t11 = call i32 @"?g6@@YAHXZ"()
  %t12 = xor i32 %t10, %t11
  %t13 = call i32 @"?g7@@YAHXZ"()
  %t14 = xor i32 %t12, %t13
  %t15 = call i32 @"?g8@@YAHXZ"()
  %t16 = xor i32 %t14, %t15
  %t17 = call i32 @"?g9@@YAHXZ"()
  %t18 = xor i32 %t16, %t17
  %t19 = call i32 @"?g10@@YAHXZ"()
  %t20 = xor i32 %t18, %t19
  %t21 = call i32 @"?g11@@YAHXZ"()
  %t22 = xor i32 %t20, %t21
  %t23 = call i32 @"?g12@@YAHXZ"()
  %t24 = xor i32 %t22, %t23
  %t25 = call i32 @"?g13@@YAHXZ"()
  %t26 = xor i32 %t24, %t25
  %t27 = call i32 @"?g14@@YAHXZ"()
  %t28 = xor i32 %t26, %t27
  %t29 = call i32 @"?g15@@YAHXZ"()
  %t30 = xor i32 %t28, %t29
  %t31 = call i32 @"?g16@@YAHXZ"()
  %t32 = xor i32 %t30, %t31
  ret i32 %t32
}

define internal i32 @"?g0@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 11, 1024
  %t1 = add nsw i32 8, %t0
  %t2 = mul nsw i32 8, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g1@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 515, 1024
  %t1 = add nsw i32 531, %t0
  %t2 = mul nsw i32 531, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g2@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 531, 1024
  %t1 = add nsw i32 513, %t0
  %t2 = mul nsw i32 18, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g3@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 1024
  %t1 = add nsw i32 531, %t0
  %t2 = mul nsw i32 0, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g4@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 0, 1024
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 543, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g5@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 4, 1024
  %t1 = add nsw i32 12, %t0
  %t2 = mul nsw i32 12, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g6@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 0, 1024
  %t1 = add nsw i32 12, %t0
  %t2 = mul nsw i32 0, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g7@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 492, 1024
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 0, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g8@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 0, 1024
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 0, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g9@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 0, 1024
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 527, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g10@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 8, 1024
  %t1 = add nsw i32 136, %t0
  %t2 = mul nsw i32 8, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g11@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 543, 1024
  %t1 = add nsw i32 136, %t0
  %t2 = mul nsw i32 8, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g12@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 8, 1024
  %t1 = add nsw i32 136, %t0
  %t2 = mul nsw i32 531, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g13@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 531, 1024
  %t1 = add nsw i32 531, %t0
  %t2 = mul nsw i32 531, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g14@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 531, 1024
  %t1 = add nsw i32 531, %t0
  %t2 = mul nsw i32 531, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g15@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 531, 1024
  %t1 = add nsw i32 531, %t0
  %t2 = mul nsw i32 531, 1048576
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?g16@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 531, 1024
  %t1 = add nsw i32 531, %t0
  ret i32 %t1
}


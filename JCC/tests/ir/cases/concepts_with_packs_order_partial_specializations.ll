target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_40@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 1000
  %t1 = mul nsw i32 2, 100
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 2, 10
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

define dso_local i32 @"?u_0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k0@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k1@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k2@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k3@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k4@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k5@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k6@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k7@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k8@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k9@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_10@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k10@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_11@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k11@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_12@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k12@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_13@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k13@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_14@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k14@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_15@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k15@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_16@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k16@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_17@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k17@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_18@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k18@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_19@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k19@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_20@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k20@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_21@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k21@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_22@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k22@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_23@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k23@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_24@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k24@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_25@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k25@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v414 = alloca i32, align 4
  store i32 0, ptr %v414, align 4
  %t0 = load i32, ptr %v414, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_40@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v414, align 4
  %t4 = load i32, ptr %v414, align 4
  %t5 = and i32 %t4, 2147483647
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$k0@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k1@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k2@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k3@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k3@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k4@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k4@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k5@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k5@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k6@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k6@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k7@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"??$k7@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k8@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k8@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k9@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k9@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k10@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k10@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k11@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k11@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k12@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k12@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k13@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k13@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k14@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k14@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k15@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k15@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k16@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k16@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k17@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k17@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k18@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k18@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k19@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k19@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k20@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k20@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k21@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k21@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k22@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k22@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k23@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k23@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k24@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k24@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k25@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k25@H@@YAHXZ" = comdat any


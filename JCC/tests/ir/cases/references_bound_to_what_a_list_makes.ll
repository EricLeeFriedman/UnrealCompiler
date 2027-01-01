target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?u_0@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_1@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_2@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_3@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_4@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_5@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_6@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_7@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_8@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_9@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_10@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_11@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_12@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_13@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_14@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_15@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_16@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_17@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_18@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_19@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_20@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_21@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_22@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_23@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_24@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_25@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_26@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u_27@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?u_28@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?c_29@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$w@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v179 = alloca i32, align 4
  store i32 0, ptr %v179, align 4
  %t0 = load i32, ptr %v179, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_29@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v179, align 4
  %t4 = load i32, ptr %v179, align 4
  %t5 = and i32 %t4, 2147483647
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$w@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 7, %t0
  %t2 = add i64 %t1, 7
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$w@UZ@@@@YAHXZ" = comdat any


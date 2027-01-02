target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$a@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$e@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?f@Z@@SAHH@Z"(i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@?$H@H@@QEAAHXZ"(ptr %m0)
  %t1 = call i32 @"?k@?$H@H@@QEAAHXZ"(ptr %m1)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca i32, align 4
  store i32 0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v64, align 4
  %t4 = load i32, ptr %v64, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v64, align 4
  %t8 = load i32, ptr %v64, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v64, align 4
  %t12 = load i32, ptr %v64, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v64, align 4
  %t16 = load i32, ptr %v64, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v64, align 4
  %t20 = load i32, ptr %v64, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v64, align 4
  %t24 = load i32, ptr %v64, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v64, align 4
  %t28 = load i32, ptr %v64, align 4
  %t29 = and i32 %t28, 2147483647
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"??$a@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = add i64 4, 1
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??$a@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = add i64 8, 8
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??$c@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 0, 0
  %t1 = zext i1 true to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$d@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = add i64 1, 8
  %t1 = add i64 %t0, 1
  %t2 = sext i32 5 to i64
  %t3 = add i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$e@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UZ@@@@YAHXZ"() comdat {
L0:
  %v47 = alloca i32, align 4
  %t0 = add nsw i32 0, 3
  store i32 %t0, ptr %v47, align 4
  %t1 = load i32, ptr %v47, align 4
  %t2 = call i32 @"?f@Z@@SAHH@Z"(i32 3)
  %t3 = add nsw i32 %t1, 4
  ret i32 %t3
}

$"??$f@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = add i64 4, 4
  %t1 = add i64 %t0, 4
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$g@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@?$H@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = add i64 1, 1
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"?m@?$H@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?k@?$H@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"?k@?$H@H@@QEAAHXZ" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?t0@ka@@YAHXZ"() {
L0:
  ret i32 8
}

define dso_local i32 @"?t1@ka@@YAHXZ"() {
L0:
  ret i32 8
}

define dso_local i32 @"?t2@ka@@YAHXZ"() {
L0:
  ret i32 8
}

define dso_local i32 @"?t3@ka@@YAHXZ"() {
L0:
  ret i32 31
}

define dso_local i32 @"?t4@ka@@YAHXZ"() {
L0:
  ret i32 31
}

define dso_local i32 @"?t5@ka@@YAHXZ"() {
L0:
  ret i32 31
}

define dso_local i32 @"?t6@ka@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?t0@kb@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?t1@kb@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?t2@kb@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?t3@kb@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?t4@kb@@YAHXZ"() {
L0:
  ret i32 1965047
}

define dso_local i32 @"?t5@kb@@YAHXZ"() {
L0:
  ret i32 2097151
}

define dso_local i32 @"?t6@kb@@YAHXZ"() {
L0:
  ret i32 2097151
}

define dso_local i32 @"?t7@kb@@YAHXZ"() {
L0:
  ret i32 2097151
}

define dso_local i32 @"?t0@kc@@YAHXZ"() {
L0:
  ret i32 59
}

define dso_local i32 @"?t1@kc@@YAHXZ"() {
L0:
  ret i32 59
}

define dso_local i32 @"?t2@kc@@YAHXZ"() {
L0:
  ret i32 63
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@ka@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 8
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t1@ka@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 8
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t2@ka@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 8
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t3@ka@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 31
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t4@ka@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 31
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t5@ka@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 31
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"?t6@ka@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 0
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"?t0@kb@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 0
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"?t1@kb@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 0
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"?t2@kb@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 0
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"?t3@kb@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 0
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"?t4@kb@@YAHXZ"()
  %t23 = icmp ne i32 %t22, 1965047
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = call i32 @"?t5@kb@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 2097151
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t26 = call i32 @"?t6@kb@@YAHXZ"()
  %t27 = icmp ne i32 %t26, 2097151
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 14
L28:
  %t28 = call i32 @"?t7@kb@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 2097151
  br i1 %t29, label %L29, label %L30
L29:
  ret i32 15
L30:
  %t30 = call i32 @"?t0@kc@@YAHXZ"()
  %t31 = icmp ne i32 %t30, 59
  br i1 %t31, label %L31, label %L32
L31:
  ret i32 16
L32:
  %t32 = call i32 @"?t1@kc@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 59
  br i1 %t33, label %L33, label %L34
L33:
  ret i32 17
L34:
  %t34 = call i32 @"?t2@kc@@YAHXZ"()
  %t35 = icmp ne i32 %t34, 63
  br i1 %t35, label %L35, label %L36
L35:
  ret i32 18
L36:
  ret i32 0
}


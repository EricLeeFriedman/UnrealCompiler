target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?V@@3HB" = comdat any

@"?V@@3HB" = linkonce_odr dso_local constant i32 16, comdat, align 4

$"?B@@3_NB" = comdat any

@"?B@@3_NB" = linkonce_odr dso_local constant i8 1, comdat, align 1

define dso_local ptr @"?WhereV@@YAPEBHXZ"() {
L0:
  ret ptr @"?V@@3HB"
}

define dso_local ptr @"?ReferV@@YAAEBHXZ"() {
L0:
  ret ptr @"?V@@3HB"
}

define dso_local i64 @"?AsNumber@@YA_JXZ"() {
L0:
  %t0 = ptrtoint ptr @"?V@@3HB" to i64
  ret i64 %t0
}

define dso_local ptr @"?WhereB@@YAPEB_NXZ"() {
L0:
  ret ptr @"?B@@3_NB"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?WhereV@@YAPEBHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 16, %t1
  %t3 = call ptr @"?ReferV@@YAAEBHXZ"()
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = call ptr @"?WhereV@@YAPEBHXZ"()
  %t7 = icmp eq ptr %t6, @"?V@@3HB"
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = call i64 @"?AsNumber@@YA_JXZ"()
  %t11 = ptrtoint ptr @"?V@@3HB" to i64
  %t12 = icmp eq i64 %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t9, %t13
  %t15 = call ptr @"?WhereB@@YAPEB_NXZ"()
  %t16 = load i8, ptr %t15, align 1
  %t17 = trunc i8 %t16 to i1
  %t18 = zext i1 %t17 to i32
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}


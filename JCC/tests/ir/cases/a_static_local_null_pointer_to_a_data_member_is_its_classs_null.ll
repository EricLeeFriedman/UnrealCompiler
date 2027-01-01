target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.20.0", align 4
  %t1 = icmp eq i32 %t0, -1
  %t2 = load i32, ptr @"static.21.1", align 4
  %t3 = icmp eq i32 %t2, -1
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = load i32, ptr @"static.22.2", align 4
  %t9 = icmp ne i32 %t8, -1
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = load i32, ptr @"static.23.3", align 4
  %t14 = icmp eq i32 %t13, 0
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  %t18 = load i32, ptr @"static.24.4", align 4
  %t19 = icmp eq i32 %t18, 0
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 16, %t20
  %t22 = add nsw i32 %t17, %t21
  %t23 = load i32, ptr @"static.25.5", align 4
  %t24 = icmp eq i32 %t23, 0
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 32, %t25
  %t27 = add nsw i32 %t22, %t26
  %t28 = load i32, ptr @"static.26.6", align 4
  %t29 = icmp eq i32 %t28, -1
  %t30 = zext i1 %t29 to i32
  %t31 = mul nsw i32 64, %t30
  %t32 = add nsw i32 %t27, %t31
  ret i32 %t32
}

@"static.20.0" = internal global i32 4294967295, align 4

@"static.21.1" = internal global i32 4294967295, align 4

@"static.22.2" = internal global i32 4, align 4

@"static.23.3" = internal global i32 0, align 4

@"static.24.4" = internal constant i32 0, align 4

@"static.25.5" = internal global i32 0, align 4

@"static.26.6" = internal constant i32 4294967295, align 4


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3UA@@A" = dso_local global [16 x i8] zeroinitializer, align 16

@"?b1@@3UB1@@A" = dso_local global [16 x i8] zeroinitializer, align 16

@"?b2@@3UB2@@A" = dso_local global [16 x i8] zeroinitializer, align 16

@"?b3@@3UB3@@A" = dso_local global [32 x i8] zeroinitializer, align 32

@"?s1@@3US1@@A" = dso_local global [1 x i8] zeroinitializer, align 8

@"?t1@@3US1@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s3@@3US3@@A" = dso_local global [4 x i8] zeroinitializer, align 8

@"?t3@@3US3@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 16 to i64
  %t1 = icmp eq i64 16, %t0
  %t2 = sext i32 16 to i64
  %t3 = icmp eq i64 16, %t2
  %t4 = zext i1 %t1 to i32
  %t5 = zext i1 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = sext i32 16 to i64
  %t8 = icmp eq i64 16, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  %t11 = sext i32 32 to i64
  %t12 = icmp eq i64 32, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  %t15 = sext i32 16 to i64
  %t16 = icmp eq i64 16, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  %t19 = sext i32 8 to i64
  %t20 = icmp eq i64 8, %t19
  %t21 = zext i1 %t20 to i32
  %t22 = add nsw i32 %t18, %t21
  %t23 = sext i32 1 to i64
  %t24 = icmp eq i64 1, %t23
  %t25 = zext i1 %t24 to i32
  %t26 = add nsw i32 %t22, %t25
  %t27 = sext i32 8 to i64
  %t28 = icmp eq i64 8, %t27
  %t29 = zext i1 %t28 to i32
  %t30 = add nsw i32 %t26, %t29
  %t31 = sext i32 4 to i64
  %t32 = icmp eq i64 4, %t31
  %t33 = zext i1 %t32 to i32
  %t34 = add nsw i32 %t30, %t33
  %t35 = sext i32 4 to i64
  %t36 = icmp eq i64 4, %t35
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t34, %t37
  %t39 = sext i32 1 to i64
  %t40 = icmp eq i64 1, %t39
  %t41 = zext i1 %t40 to i32
  %t42 = add nsw i32 %t38, %t41
  ret i32 %t42
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"target_value" = dso_local global i32 7, align 4

@"empty_items" = dso_local global [0 x i8] zeroinitializer, align 1

@"pairs" = dso_local global [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 16

@"numbers" = dso_local global [16 x i8] c"\00\00\80?\00\00\00\00\00\00\00@\00\00\00\00", align 16

define dso_local i32 @"run"() {
L0:
  %v25 = alloca i32, align 4
  store i32 0, ptr %v25, align 4
  store i32 9, ptr @"alias_value", align 4
  %t0 = load i32, ptr @"target_value", align 4
  %t1 = icmp eq i32 %t0, 9
  %t2 = load i32, ptr %v25, align 4
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v25, align 4
  %t5 = call i32 @"helper"(i32 1)
  %t6 = icmp eq i32 %t5, 2
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = load i32, ptr %v25, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v25, align 4
  %t11 = sext i32 0 to i64
  %t12 = icmp eq i64 0, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 4
  %t15 = load i32, ptr %v25, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v25, align 4
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr @"pairs", i64 %t18
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = icmp eq i32 %t23, 3
  br i1 %t24, label %L1, label %L2
L1:
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr @"pairs", i64 %t26
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = icmp eq i32 %t31, 2
  br label %L2
L2:
  %t33 = phi i1 [ false, %L0 ], [ %t32, %L1 ]
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 8
  %t36 = load i32, ptr %v25, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v25, align 4
  %t38 = sext i32 2 to i64
  %t39 = mul i64 %t38, 8
  %t40 = icmp eq i64 16, %t39
  %t41 = zext i1 %t40 to i32
  %t42 = mul nsw i32 %t41, 16
  %t43 = load i32, ptr %v25, align 4
  %t44 = add nsw i32 %t43, %t42
  store i32 %t44, ptr %v25, align 4
  %t45 = call ptr @"next_slot"()
  %t46 = call ptr @"next_slot"()
  %t47 = call ptr @"next_slot"()
  %t48 = ptrtoint ptr %t46 to i64
  %t49 = ptrtoint ptr %t47 to i64
  %t50 = sub i64 %t48, %t49
  %t51 = sdiv exact i64 %t50, 4
  %t52 = sub nsw i32 0, 1
  %t53 = sext i32 %t52 to i64
  %t54 = icmp eq i64 %t51, %t53
  %t55 = zext i1 %t54 to i32
  %t56 = mul nsw i32 %t55, 32
  %t57 = load i32, ptr %v25, align 4
  %t58 = add nsw i32 %t57, %t56
  store i32 %t58, ptr %v25, align 4
  %t59 = load i32, ptr %v25, align 4
  ret i32 %t59
}

define internal i32 @"helper"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal ptr @"next_slot"() {
L0:
  %t0 = load ptr, ptr @"static.22.1", align 8
  %t1 = load ptr, ptr @"static.23.2", align 8
  %t2 = icmp eq ptr %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr @"static.22.1", align 8
  br label %L3
L2:
  %t4 = load ptr, ptr @"static.22.1", align 8
  %t5 = mul i64 1, 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  store ptr %t6, ptr @"static.22.1", align 8
  br label %L3
L3:
  %t7 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  ret ptr %t7
}

@"static.21.0" = internal global [16 x i8] zeroinitializer, align 16

@"static.22.1" = internal global <{ ptr }> <{ ptr @"static.21.0" }>, align 8

@"static.23.2" = internal global <{ ptr }> <{ ptr getelementptr (i8, ptr @"static.21.0", i64 12) }>, align 8

@"alias_value" = alias i32, ptr @"target_value"


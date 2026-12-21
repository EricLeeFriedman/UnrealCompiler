target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca i32, align 4
  store i32 0, ptr %v36, align 4
  %t0 = icmp eq i64 4, 4
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v36, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v36, align 4
  br label %L2
L2:
  %t3 = icmp eq i64 4, 4
  br i1 %t3, label %L3, label %L4
L3:
  %t4 = load i32, ptr %v36, align 4
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v36, align 4
  br label %L4
L4:
  %t6 = icmp eq i64 4, 4
  br i1 %t6, label %L5, label %L6
L5:
  %t7 = load i32, ptr %v36, align 4
  %t8 = add nsw i32 %t7, 4
  store i32 %t8, ptr %v36, align 4
  br label %L6
L6:
  %t9 = icmp eq i64 4, 4
  br i1 %t9, label %L7, label %L8
L7:
  %t10 = load i32, ptr %v36, align 4
  %t11 = add nsw i32 %t10, 8
  store i32 %t11, ptr %v36, align 4
  br label %L8
L8:
  %t12 = icmp eq i64 4, 4
  br i1 %t12, label %L9, label %L10
L9:
  %t13 = load i32, ptr %v36, align 4
  %t14 = add nsw i32 %t13, 16
  store i32 %t14, ptr %v36, align 4
  br label %L10
L10:
  %t15 = icmp ne i32 0, 0
  %t16 = xor i1 %t15, true
  br i1 %t16, label %L11, label %L12
L11:
  %t17 = load i32, ptr %v36, align 4
  %t18 = add nsw i32 %t17, 32
  store i32 %t18, ptr %v36, align 4
  br label %L12
L12:
  %t19 = icmp ne i32 1, 0
  br i1 %t19, label %L13, label %L14
L13:
  %t20 = load i32, ptr %v36, align 4
  %t21 = add nsw i32 %t20, 64
  store i32 %t21, ptr %v36, align 4
  br label %L14
L14:
  %t22 = load i32, ptr %v36, align 4
  ret i32 %t22
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %v16 = alloca i32, align 4
  %t0 = sext i32 5 to i64
  %t1 = call i32 @"digits"(i64 %t0)
  %t2 = icmp eq i32 %t1, 1
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v16, align 4
  %t4 = sext i32 50 to i64
  %t5 = call i32 @"digits"(i64 %t4)
  %t6 = icmp eq i32 %t5, 2
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = load i32, ptr %v16, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v16, align 4
  %t11 = sext i32 500 to i64
  %t12 = call i32 @"digits"(i64 %t11)
  %t13 = icmp eq i32 %t12, 0
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 4
  %t16 = load i32, ptr %v16, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v16, align 4
  %t18 = call i32 @"digits"(i64 1234567890123456789)
  %t19 = icmp eq i32 %t18, 19
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 8
  %t22 = load i32, ptr %v16, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v16, align 4
  %t24 = sub nsw i32 0, 500
  %t25 = call i32 @"sign"(i32 %t24)
  %t26 = sub nsw i32 0, 1
  %t27 = icmp eq i32 %t25, %t26
  br i1 %t27, label %L1, label %L2
L1:
  %t28 = call i32 @"sign"(i32 0)
  %t29 = icmp eq i32 %t28, 0
  br label %L2
L2:
  %t30 = phi i1 [ false, %L0 ], [ %t29, %L1 ]
  br i1 %t30, label %L3, label %L4
L3:
  %t31 = call i32 @"sign"(i32 4)
  %t32 = icmp eq i32 %t31, 1
  br label %L4
L4:
  %t33 = phi i1 [ false, %L2 ], [ %t32, %L3 ]
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 16
  %t36 = load i32, ptr %v16, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v16, align 4
  %t38 = call i32 @"sign"(i32 2000)
  %t39 = icmp eq i32 %t38, 7
  br i1 %t39, label %L5, label %L6
L5:
  %t40 = sub nsw i32 0, 2000
  %t41 = call i32 @"sign"(i32 %t40)
  %t42 = icmp eq i32 %t41, 7
  br label %L6
L6:
  %t43 = phi i1 [ false, %L4 ], [ %t42, %L5 ]
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 %t44, 32
  %t46 = load i32, ptr %v16, align 4
  %t47 = add nsw i32 %t46, %t45
  store i32 %t47, ptr %v16, align 4
  %t48 = load i32, ptr %v16, align 4
  ret i32 %t48
}

define internal i32 @"digits"(i64 %a0) {
L0:
  %v11 = alloca i64, align 8
  store i64 %a0, ptr %v11, align 8
  %t0 = load i64, ptr %v11, align 8
  switch i64 %t0, label %L6 [
    i64 0, label %L2
    i64 1, label %L2
    i64 2, label %L2
    i64 3, label %L2
    i64 4, label %L2
    i64 5, label %L2
    i64 6, label %L2
    i64 7, label %L2
    i64 8, label %L2
    i64 9, label %L2
  ]
L6:
  %t1 = sub i64 %t0, 10
  %t2 = icmp ule i64 %t1, 89
  br i1 %t2, label %L3, label %L7
L7:
  %t3 = sub i64 %t0, 1000000000000000000
  %t4 = icmp ule i64 %t3, 8999999999999999999
  br i1 %t4, label %L4, label %L5
L2:
  ret i32 1
L3:
  ret i32 2
L4:
  ret i32 19
L5:
  ret i32 0
L1:
  ret i32 undef
}

define internal i32 @"sign"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  switch i32 %t0, label %L6 [
    i32 0, label %L3
  ]
L6:
  %t1 = sub i32 %t0, 4294966296
  %t2 = icmp ule i32 %t1, 999
  br i1 %t2, label %L2, label %L7
L7:
  %t3 = sub i32 %t0, 1
  %t4 = icmp ule i32 %t3, 999
  br i1 %t4, label %L5, label %L1
L2:
  %t5 = sub nsw i32 0, 1
  ret i32 %t5
L3:
  ret i32 0
L4:
  ret i32 99
L5:
  ret i32 1
L1:
  ret i32 7
}


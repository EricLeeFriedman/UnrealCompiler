target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?simple@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  switch i32 %t0, label %L6 [
    i32 1, label %L2
    i32 2, label %L3
    i32 3, label %L4
    i32 4294967292, label %L5
  ]
L2:
  ret i32 10
L3:
  br label %L4
L4:
  ret i32 20
L5:
  ret i32 30
L6:
  ret i32 40
L1:
  unreachable
}

define dso_local i32 @"?fall@@YAHH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  store i32 0, ptr %v19, align 4
  %t0 = load i32, ptr %v17, align 4
  switch i32 %t0, label %L5 [
    i32 0, label %L2
    i32 1, label %L3
    i32 2, label %L4
    i32 9, label %L6
  ]
L2:
  %t1 = load i32, ptr %v19, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v19, align 4
  br label %L3
L3:
  %t3 = load i32, ptr %v19, align 4
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %v19, align 4
  br label %L1
L4:
  %t5 = load i32, ptr %v19, align 4
  %t6 = add nsw i32 %t5, 4
  store i32 %t6, ptr %v19, align 4
  br label %L5
L5:
  %t7 = load i32, ptr %v19, align 4
  %t8 = add nsw i32 %t7, 8
  store i32 %t8, ptr %v19, align 4
  br label %L1
L6:
  store i32 100, ptr %v19, align 4
  br label %L1
L1:
  %t9 = load i32, ptr %v19, align 4
  ret i32 %t9
}

define dso_local i32 @"?in_loop@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  store i32 0, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = load i32, ptr %v20, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v23, align 4
  %t4 = srem i32 %t3, 4
  switch i32 %t4, label %L9 [
    i32 0, label %L6
    i32 1, label %L7
    i32 2, label %L8
  ]
L6:
  br label %L3
L7:
  %t5 = load i32, ptr %v22, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v22, align 4
  br label %L5
L8:
  %t7 = load i32, ptr %v23, align 4
  %t8 = icmp sgt i32 %t7, 5
  br i1 %t8, label %L10, label %L11
L10:
  br label %L5
L11:
  %t9 = load i32, ptr %v22, align 4
  %t10 = add nsw i32 %t9, 10
  store i32 %t10, ptr %v22, align 4
  br label %L5
L9:
  %t11 = load i32, ptr %v22, align 4
  %t12 = add nsw i32 %t11, 100
  store i32 %t12, ptr %v22, align 4
  br label %L5
L5:
  %t13 = load i32, ptr %v22, align 4
  %t14 = add nsw i32 %t13, 1000
  store i32 %t14, ptr %v22, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v23, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v23, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v22, align 4
  ret i32 %t17
}

define dso_local i32 @"?kinds@@YAHW4Kind@@_JD@Z"(i8 %a0, i64 %a1, i8 %a2) {
L0:
  %v24 = alloca i8, align 1
  %v25 = alloca i64, align 8
  %v26 = alloca i8, align 1
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store i8 %a0, ptr %v24, align 1
  store i64 %a1, ptr %v25, align 8
  store i8 %a2, ptr %v26, align 1
  store i32 0, ptr %v28, align 4
  %t0 = load i8, ptr %v24, align 1
  %t1 = zext i8 %t0 to i32
  switch i32 %t1, label %L1 [
    i32 1, label %L2
    i32 200, label %L3
    i32 0, label %L4
  ]
L2:
  store i32 1, ptr %v28, align 4
  br label %L1
L3:
  store i32 2, ptr %v28, align 4
  br label %L1
L4:
  br label %L1
L1:
  %t2 = load i64, ptr %v25, align 8
  switch i64 %t2, label %L5 [
    i64 1099511627776, label %L6
    i64 5, label %L7
  ]
L6:
  %t3 = load i32, ptr %v28, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %v28, align 4
  br label %L5
L7:
  %t5 = load i32, ptr %v28, align 4
  %t6 = add nsw i32 %t5, 20
  store i32 %t6, ptr %v28, align 4
  br label %L5
L5:
  %t7 = load i8, ptr %v26, align 1
  %t8 = sext i8 %t7 to i32
  switch i32 %t8, label %L8 [
    i32 97, label %L9
    i32 98, label %L10
  ]
L9:
  %t9 = load i32, ptr %v28, align 4
  %t10 = add nsw i32 %t9, 100
  store i32 %t10, ptr %v28, align 4
  br label %L8
L10:
  %t11 = load i32, ptr %v28, align 4
  %t12 = add nsw i32 %t11, 200
  store i32 %t12, ptr %v28, align 4
  br label %L8
L8:
  %t13 = load i32, ptr %v28, align 4
  switch i32 %t13, label %L11 [
  ]
L11:
  %t14 = load i32, ptr %v28, align 4
  %t15 = mul nsw i32 %t14, 2
  store i32 %t15, ptr %v29, align 4
  %t16 = load i32, ptr %v29, align 4
  switch i32 %t16, label %L12 [
    i32 222, label %L13
  ]
L13:
  %t17 = load i32, ptr %v28, align 4
  %t18 = add nsw i32 %t17, 1000
  store i32 %t18, ptr %v28, align 4
  br label %L12
L12:
  %t19 = load i32, ptr %v28, align 4
  ret i32 %t19
}

define dso_local i32 @"?nested@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  store i32 %a1, ptr %v31, align 4
  %t0 = load i32, ptr %v30, align 4
  switch i32 %t0, label %L3 [
    i32 1, label %L2
  ]
L2:
  %t1 = load i32, ptr %v31, align 4
  switch i32 %t1, label %L6 [
    i32 1, label %L5
  ]
L5:
  ret i32 11
L6:
  br label %L4
L4:
  ret i32 10
L3:
  br label %L7
L7:
  %t2 = load i32, ptr %v31, align 4
  %t3 = add nsw i32 %t2, -1
  store i32 %t3, ptr %v31, align 4
  %t4 = icmp sgt i32 %t2, 0
  br i1 %t4, label %L8, label %L9
L8:
  %t5 = load i32, ptr %v31, align 4
  switch i32 %t5, label %L13 [
    i32 2, label %L11
    i32 0, label %L12
  ]
L11:
  br label %L7
L12:
  br label %L10
L13:
  %t6 = load i32, ptr %v31, align 4
  %t7 = load i32, ptr %v30, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v30, align 4
  br label %L10
L10:
  br label %L7
L9:
  %t9 = load i32, ptr %v30, align 4
  ret i32 %t9
L1:
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?simple@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?simple@@YAHH@Z"(i32 3)
  %t2 = add nsw i32 %t0, %t1
  %t3 = sub nsw i32 0, 4
  %t4 = call i32 @"?simple@@YAHH@Z"(i32 %t3)
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?simple@@YAHH@Z"(i32 7)
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"?fall@@YAHH@Z"(i32 0)
  %t9 = mul nsw i32 %t8, 3
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?fall@@YAHH@Z"(i32 1)
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?fall@@YAHH@Z"(i32 2)
  %t15 = mul nsw i32 %t14, 7
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?fall@@YAHH@Z"(i32 5)
  %t18 = mul nsw i32 %t17, 11
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?fall@@YAHH@Z"(i32 9)
  %t21 = add nsw i32 %t19, %t20
  %t22 = call i32 @"?in_loop@@YAHH@Z"(i32 11)
  %t23 = add nsw i32 %t21, %t22
  %t24 = sext i32 40 to i64
  %t25 = shl i64 1, %t24
  %t26 = call i32 @"?kinds@@YAHW4Kind@@_JD@Z"(i8 1, i64 %t25, i8 97)
  %t27 = add nsw i32 %t23, %t26
  %t28 = sext i32 5 to i64
  %t29 = call i32 @"?kinds@@YAHW4Kind@@_JD@Z"(i8 200, i64 %t28, i8 98)
  %t30 = add nsw i32 %t27, %t29
  %t31 = sext i32 0 to i64
  %t32 = call i32 @"?kinds@@YAHW4Kind@@_JD@Z"(i8 0, i64 %t31, i8 122)
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"?nested@@YAHHH@Z"(i32 1, i32 1)
  %t35 = add nsw i32 %t33, %t34
  %t36 = call i32 @"?nested@@YAHHH@Z"(i32 1, i32 2)
  %t37 = add nsw i32 %t35, %t36
  %t38 = call i32 @"?nested@@YAHHH@Z"(i32 3, i32 5)
  %t39 = add nsw i32 %t37, %t38
  ret i32 %t39
}


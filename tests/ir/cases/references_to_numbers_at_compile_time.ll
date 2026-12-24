target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@n0@@3PAHA" = dso_local global [15 x i32] zeroinitializer, align 4

@"?a@n1@@3PAHA" = dso_local global [12 x i32] zeroinitializer, align 4

@"?a@n2@@3PAHA" = dso_local global [19764 x i8] zeroinitializer, align 4

@"?a@n3@@3PAHA" = dso_local global [10 x i32] zeroinitializer, align 4

@"?a@n4@@3PAHA" = dso_local global [51 x i32] zeroinitializer, align 4

@"?a@n5@@3PAHA" = dso_local global [223 x i32] zeroinitializer, align 4

@"?a@n6@@3PAHA" = dso_local global [11 x i32] zeroinitializer, align 4

@"?a@n7@@3PAHA" = dso_local global [66 x i32] zeroinitializer, align 4

@"?a@n8@@3PAHA" = dso_local global [12 x i32] zeroinitializer, align 4

@"?a@n9@@3PAHA" = dso_local global [357 x i32] zeroinitializer, align 4

@"?a@n10@@3PAHA" = dso_local global [22 x i32] zeroinitializer, align 4

@"?a@n11@@3PAHA" = dso_local global [1234 x i32] zeroinitializer, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = trunc i64 60 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = trunc i64 48 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = trunc i64 19764 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = trunc i64 40 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = trunc i64 204 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = trunc i64 892 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = trunc i64 44 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = trunc i64 264 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = trunc i64 48 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %t0 = trunc i64 1428 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %t0 = trunc i64 88 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %t0 = trunc i64 4936 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v137 = alloca i32, align 4
  store i32 0, ptr %v137, align 4
  %t0 = load i32, ptr %v137, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = srem i32 %t3, 1000003
  store i32 %t4, ptr %v137, align 4
  %t5 = load i32, ptr %v137, align 4
  %t6 = mul nsw i32 %t5, 31
  %t7 = call i32 @"?run@n1@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = srem i32 %t8, 1000003
  store i32 %t9, ptr %v137, align 4
  %t10 = load i32, ptr %v137, align 4
  %t11 = mul nsw i32 %t10, 31
  %t12 = call i32 @"?run@n2@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  %t14 = srem i32 %t13, 1000003
  store i32 %t14, ptr %v137, align 4
  %t15 = load i32, ptr %v137, align 4
  %t16 = mul nsw i32 %t15, 31
  %t17 = call i32 @"?run@n3@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  %t19 = srem i32 %t18, 1000003
  store i32 %t19, ptr %v137, align 4
  %t20 = load i32, ptr %v137, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"?run@n4@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  %t24 = srem i32 %t23, 1000003
  store i32 %t24, ptr %v137, align 4
  %t25 = load i32, ptr %v137, align 4
  %t26 = mul nsw i32 %t25, 31
  %t27 = call i32 @"?run@n5@@YAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  %t29 = srem i32 %t28, 1000003
  store i32 %t29, ptr %v137, align 4
  %t30 = load i32, ptr %v137, align 4
  %t31 = mul nsw i32 %t30, 31
  %t32 = call i32 @"?run@n6@@YAHXZ"()
  %t33 = add nsw i32 %t31, %t32
  %t34 = srem i32 %t33, 1000003
  store i32 %t34, ptr %v137, align 4
  %t35 = load i32, ptr %v137, align 4
  %t36 = mul nsw i32 %t35, 31
  %t37 = call i32 @"?run@n7@@YAHXZ"()
  %t38 = add nsw i32 %t36, %t37
  %t39 = srem i32 %t38, 1000003
  store i32 %t39, ptr %v137, align 4
  %t40 = load i32, ptr %v137, align 4
  %t41 = mul nsw i32 %t40, 31
  %t42 = call i32 @"?run@n8@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  %t44 = srem i32 %t43, 1000003
  store i32 %t44, ptr %v137, align 4
  %t45 = load i32, ptr %v137, align 4
  %t46 = mul nsw i32 %t45, 31
  %t47 = call i32 @"?run@n9@@YAHXZ"()
  %t48 = add nsw i32 %t46, %t47
  %t49 = srem i32 %t48, 1000003
  store i32 %t49, ptr %v137, align 4
  %t50 = load i32, ptr %v137, align 4
  %t51 = mul nsw i32 %t50, 31
  %t52 = call i32 @"?run@n10@@YAHXZ"()
  %t53 = add nsw i32 %t51, %t52
  %t54 = srem i32 %t53, 1000003
  store i32 %t54, ptr %v137, align 4
  %t55 = load i32, ptr %v137, align 4
  %t56 = mul nsw i32 %t55, 31
  %t57 = call i32 @"?run@n11@@YAHXZ"()
  %t58 = add nsw i32 %t56, %t57
  %t59 = srem i32 %t58, 1000003
  store i32 %t59, ptr %v137, align 4
  %t60 = load i32, ptr %v137, align 4
  ret i32 %t60
}


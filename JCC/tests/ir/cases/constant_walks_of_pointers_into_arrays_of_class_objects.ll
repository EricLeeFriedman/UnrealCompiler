target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?t@@3QBUV@@B" = internal constant [48 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00\0A\00\00\00\0B\00\00\00\0C\00\00\00", align 16

@"?ws@@3QBUW@@B" = internal constant [72 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00d\00\00\00\09\00\00\00\0A\00\00\00\0B\00\00\00\0C\00\00\00\0D\00\00\00\0E\00\00\00\0F\00\00\00\10\00\00\00\C8\00\00\00", align 16

@"?k1@@3HA" = dso_local global i32 18, align 4

@"?k3@@3HA" = dso_local global i32 3, align 4

@"?k4@@3HA" = dso_local global i32 18, align 4

@"?k5@@3HA" = dso_local global i32 601, align 4

@"?k6@@3HA" = dso_local global i32 26, align 4

@"?k7@@3HA" = dso_local global i32 13, align 4

@"?k8@@3HA" = dso_local global i32 218, align 4

@"?k9@@3HA" = dso_local global i32 27, align 4

@"?k10@@3HA" = dso_local global i32 23, align 4

@"?k11@@3HA" = dso_local global i32 6, align 4

@"?k12@@3HA" = dso_local global i32 5, align 4

@"?k13@@3HA" = dso_local global i32 211, align 4

@"?k14@@3HA" = dso_local global i32 18, align 4

@"?k15@@3HA" = dso_local global i32 21, align 4

@"?k16@@3HA" = dso_local global i32 18, align 4

@"?k18@@3HA" = dso_local global i32 1, align 4

define dso_local i32 @"?q1@@YAHXZ"() {
L0:
  ret i32 18
}

define dso_local i32 @"?q3@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?q4@@YAHXZ"() {
L0:
  ret i32 18
}

define dso_local i32 @"?q5@@YAHXZ"() {
L0:
  ret i32 601
}

define dso_local i32 @"?q6@@YAHXZ"() {
L0:
  ret i32 26
}

define dso_local i32 @"?q7@@YAHXZ"() {
L0:
  ret i32 13
}

define dso_local i32 @"?q8@@YAHXZ"() {
L0:
  ret i32 218
}

define dso_local i32 @"?q9@@YAHXZ"() {
L0:
  ret i32 27
}

define dso_local i32 @"?q10@@YAHXZ"() {
L0:
  ret i32 23
}

define dso_local i32 @"?q11@@YAHXZ"() {
L0:
  ret i32 6
}

define dso_local i32 @"?q12@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?q13@@YAHXZ"() {
L0:
  ret i32 211
}

define dso_local i32 @"?q14@@YAHXZ"() {
L0:
  ret i32 18
}

define dso_local i32 @"?q15@@YAHXZ"() {
L0:
  ret i32 21
}

define dso_local i32 @"?q16@@YAHXZ"() {
L0:
  ret i32 18
}

define dso_local i32 @"?q18@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v103 = alloca i32, align 4
  store i32 0, ptr %v103, align 4
  %t0 = load i32, ptr %v103, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"?q1@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v103, align 4
  %t4 = load i32, ptr %v103, align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = call i32 @"?q3@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v103, align 4
  %t8 = load i32, ptr %v103, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = call i32 @"?q4@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v103, align 4
  %t12 = load i32, ptr %v103, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = call i32 @"?q5@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v103, align 4
  %t16 = load i32, ptr %v103, align 4
  %t17 = mul nsw i32 %t16, 31
  %t18 = call i32 @"?q6@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v103, align 4
  %t20 = load i32, ptr %v103, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"?q7@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v103, align 4
  %t24 = load i32, ptr %v103, align 4
  %t25 = mul nsw i32 %t24, 31
  %t26 = call i32 @"?q8@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v103, align 4
  %t28 = load i32, ptr %v103, align 4
  %t29 = mul nsw i32 %t28, 31
  %t30 = call i32 @"?q9@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v103, align 4
  %t32 = load i32, ptr %v103, align 4
  %t33 = mul nsw i32 %t32, 31
  %t34 = call i32 @"?q10@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v103, align 4
  %t36 = load i32, ptr %v103, align 4
  %t37 = mul nsw i32 %t36, 31
  %t38 = call i32 @"?q11@@YAHXZ"()
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v103, align 4
  %t40 = load i32, ptr %v103, align 4
  %t41 = mul nsw i32 %t40, 31
  %t42 = call i32 @"?q12@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v103, align 4
  %t44 = load i32, ptr %v103, align 4
  %t45 = mul nsw i32 %t44, 31
  %t46 = call i32 @"?q13@@YAHXZ"()
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v103, align 4
  %t48 = load i32, ptr %v103, align 4
  %t49 = mul nsw i32 %t48, 31
  %t50 = call i32 @"?q14@@YAHXZ"()
  %t51 = add nsw i32 %t49, %t50
  store i32 %t51, ptr %v103, align 4
  %t52 = load i32, ptr %v103, align 4
  %t53 = mul nsw i32 %t52, 31
  %t54 = call i32 @"?q15@@YAHXZ"()
  %t55 = add nsw i32 %t53, %t54
  store i32 %t55, ptr %v103, align 4
  %t56 = load i32, ptr %v103, align 4
  %t57 = mul nsw i32 %t56, 31
  %t58 = call i32 @"?q16@@YAHXZ"()
  %t59 = add nsw i32 %t57, %t58
  store i32 %t59, ptr %v103, align 4
  %t60 = load i32, ptr %v103, align 4
  %t61 = mul nsw i32 %t60, 31
  %t62 = call i32 @"?q18@@YAHXZ"()
  %t63 = add nsw i32 %t61, %t62
  store i32 %t63, ptr %v103, align 4
  %t64 = load i32, ptr %v103, align 4
  ret i32 %t64
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a_@n7@@3PAHA" = dso_local global [349 x i32] zeroinitializer, align 16

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %v21 = alloca i32, align 4
  store i32 91, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  store i32 91, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v45 = alloca i32, align 4
  store i32 71, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v58 = alloca i32, align 4
  store i32 91, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %v70 = alloca i32, align 4
  store i32 753, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %v89 = alloca i32, align 4
  store i32 66, ptr %v89, align 4
  %t0 = load i32, ptr %v89, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %v103 = alloca i32, align 4
  store i32 1191, ptr %v103, align 4
  %t0 = load i32, ptr %v103, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = udiv i64 1396, 4
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v122 = alloca i32, align 4
  store i32 0, ptr %v122, align 4
  %t0 = load i32, ptr %v122, align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v122, align 4
  %t4 = load i32, ptr %v122, align 4
  %t5 = mul nsw i32 %t4, 7
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v122, align 4
  %t8 = load i32, ptr %v122, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v122, align 4
  %t12 = load i32, ptr %v122, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v122, align 4
  %t16 = load i32, ptr %v122, align 4
  %t17 = mul nsw i32 %t16, 7
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v122, align 4
  %t20 = load i32, ptr %v122, align 4
  %t21 = mul nsw i32 %t20, 7
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v122, align 4
  %t24 = load i32, ptr %v122, align 4
  %t25 = mul nsw i32 %t24, 7
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v122, align 4
  %t28 = load i32, ptr %v122, align 4
  %t29 = mul nsw i32 %t28, 7
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v122, align 4
  %t32 = load i32, ptr %v122, align 4
  ret i32 %t32
}


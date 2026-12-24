target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %t0 = call i32 @"??$digits@$01$00$00$02$00$00@@YAHXZ"()
  store i32 %t0, ptr %v41, align 4
  %t1 = call i32 @"??$digits@$01$02$00$01$00$01@@YAHXZ"()
  store i32 %t1, ptr %v42, align 4
  %t2 = call i32 @"??$digits@$00$0A@$0A@$00$00$0A@$00$00@@YAHXZ"()
  store i32 %t2, ptr %v43, align 4
  %t3 = load i32, ptr %v41, align 4
  %t4 = add nsw i32 %t3, 1000000
  store i32 %t4, ptr %v41, align 4
  %t5 = load i32, ptr %v41, align 4
  %t6 = load i32, ptr %v42, align 4
  %t7 = srem i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v42, align 4
  %t10 = sdiv i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v43, align 4
  %t13 = srem i32 %t12, 9973
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"??$digits@$01$00$00$02$00$00@@YAHXZ"() comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %v39, align 4
  %t3 = load i32, ptr %v39, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v39, align 4
  %t6 = load i32, ptr %v39, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v39, align 4
  %t9 = load i32, ptr %v39, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t10, 3
  store i32 %t11, ptr %v39, align 4
  %t12 = load i32, ptr %v39, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v39, align 4
  %t15 = load i32, ptr %v39, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v39, align 4
  %t18 = load i32, ptr %v39, align 4
  ret i32 %t18
}

$"??$digits@$01$00$00$02$00$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$digits@$01$02$00$01$00$01@@YAHXZ"() comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %v39, align 4
  %t3 = load i32, ptr %v39, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 3
  store i32 %t5, ptr %v39, align 4
  %t6 = load i32, ptr %v39, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v39, align 4
  %t9 = load i32, ptr %v39, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t10, 2
  store i32 %t11, ptr %v39, align 4
  %t12 = load i32, ptr %v39, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v39, align 4
  %t15 = load i32, ptr %v39, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t16, 2
  store i32 %t17, ptr %v39, align 4
  %t18 = load i32, ptr %v39, align 4
  ret i32 %t18
}

$"??$digits@$01$02$00$01$00$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$digits@$00$0A@$0A@$00$00$0A@$00$00@@YAHXZ"() comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v39, align 4
  %t4 = load i32, ptr %v39, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = zext i1 false to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v39, align 4
  %t8 = load i32, ptr %v39, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v39, align 4
  %t12 = load i32, ptr %v39, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v39, align 4
  %t16 = load i32, ptr %v39, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = zext i1 true to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v39, align 4
  %t20 = load i32, ptr %v39, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = zext i1 false to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v39, align 4
  %t24 = load i32, ptr %v39, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = zext i1 true to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v39, align 4
  %t28 = load i32, ptr %v39, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = zext i1 true to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v39, align 4
  %t32 = load i32, ptr %v39, align 4
  ret i32 %t32
}

$"??$digits@$00$0A@$0A@$00$00$0A@$00$00@@YAHXZ" = comdat any


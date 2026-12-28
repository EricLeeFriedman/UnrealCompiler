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
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v39, align 4
  %t3 = load i32, ptr %v39, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 0
  store i32 %t5, ptr %v39, align 4
  %t6 = load i32, ptr %v39, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 0
  store i32 %t8, ptr %v39, align 4
  %t9 = load i32, ptr %v39, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v39, align 4
  %t12 = load i32, ptr %v39, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v39, align 4
  %t15 = load i32, ptr %v39, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t16, 0
  store i32 %t17, ptr %v39, align 4
  %t18 = load i32, ptr %v39, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %v39, align 4
  %t21 = load i32, ptr %v39, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v39, align 4
  %t24 = load i32, ptr %v39, align 4
  ret i32 %t24
}

$"??$digits@$00$0A@$0A@$00$00$0A@$00$00@@YAHXZ" = comdat any


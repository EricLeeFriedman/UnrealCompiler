target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 5, align 4

@"?gp@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?g@@3HA" }>, align 8

define dso_local ptr @"?G@@YAPEAPEAHXZ"() {
L0:
  ret ptr @"?gp@@3PEAHEA"
}

define dso_local ptr @"?H@@YAPEBQEAHXZ"() {
L0:
  ret ptr @"?gp@@3PEAHEA"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %t0 = call ptr @"?G@@YAPEAPEAHXZ"()
  store ptr %t0, ptr %v16, align 8
  %t1 = call ptr @"?G@@YAPEAPEAHXZ"()
  store ptr %t1, ptr %v17, align 8
  %t2 = call ptr @"?H@@YAPEBQEAHXZ"()
  store ptr %t2, ptr %v18, align 8
  store ptr @"?g@@3HA", ptr %v19, align 8
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %v16, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = load ptr, ptr %v17, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t10, %t14
  %t16 = load ptr, ptr %v18, align 8
  %t17 = load ptr, ptr %t16, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t15, %t18
  %t20 = load ptr, ptr %v19, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHP6AHXZ@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v11, align 8
  %t3 = call i32 %t2()
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 1, %L2 ]
  ret i32 %t4
}

define dso_local i32 @"?g@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = add nsw i32 %t1, 10
  ret i32 %t2
}

define dso_local i32 @"?f@@YA@XZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@@YAHP6AHXZ@Z"(ptr @"?f@@YA@XZ")
  ret i32 %t0
}

define dso_local i32 @"?h@N@@YA@XZ"() {
L0:
  ret i32 4
}

define dso_local i32 @"?one@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?one@@YAHP6AHH@Z@Z"(ptr @"??$h@H@N@@YA?A_PH@Z")
  %t1 = call i32 @"?one@@YAHP6AHH@Z@Z"(ptr @"??$h@H@N@@YA?A_PH@Z")
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?one@@YAHP6AHH@Z@Z"(ptr @"??$k@H@@YA?A_PH@Z")
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"?one@@YAHP6AHH@Z@Z"(ptr @"??$f@H@@YA?A_PH@Z")
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$w@H@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?m@@YA@XZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"?one@@YAHP6AHH@Z@Z"(ptr @"??$m@H@@YAHH@Z")
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca i32, align 4
  store i32 0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v68, align 4
  %t4 = load i32, ptr %v68, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v68, align 4
  %t8 = load i32, ptr %v68, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v68, align 4
  %t12 = load i32, ptr %v68, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v68, align 4
  %t16 = load i32, ptr %v68, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v68, align 4
  %t20 = load i32, ptr %v68, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v68, align 4
  %t24 = load i32, ptr %v68, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define linkonce_odr dso_local i32 @"??$h@H@N@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

$"??$h@H@N@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  ret i32 %t0
}

$"??$k@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  ret i32 0
}

$"??$f@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$w@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = call i32 @"?one@@YAHP6AHH@Z@Z"(ptr @"??$f@H@@YA?A_PH@Z")
  ret i32 %t0
}

$"??$w@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  ret i32 %t0
}

$"??$m@H@@YAHH@Z" = comdat any


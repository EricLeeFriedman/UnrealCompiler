target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  %v127 = alloca ptr, align 8
  %v129 = alloca ptr, align 8
  %v131 = alloca ptr, align 8
  %t0 = mul nsw i32 2, 100000
  %t1 = mul nsw i32 1, 10000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 1, 1000
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 1, 100
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 2, 10
  %t8 = add nsw i32 %t6, %t7
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v121, align 4
  %t10 = load i32, ptr %v121, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t11, 2
  store i32 %t12, ptr %v121, align 4
  %t13 = mul nsw i32 2, 1000
  %t14 = mul nsw i32 1, 100
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 1, 10
  %t17 = add nsw i32 %t15, %t16
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v122, align 4
  %t19 = mul nsw i32 1, 100
  %t20 = mul nsw i32 0, 10
  %t21 = add nsw i32 %t19, %t20
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v123, align 4
  store ptr @"??$f@D@I@@SAHD@Z", ptr %v127, align 8
  store ptr @"??$g@J@I@@SAHJ@Z", ptr %v129, align 8
  store ptr @"??$r@US@@@@YAHAEBUS@@@Z", ptr %v131, align 8
  %t23 = load i32, ptr %v121, align 4
  %t24 = srem i32 %t23, 9973
  %t25 = load i32, ptr %v122, align 4
  %t26 = add nsw i32 %t24, %t25
  %t27 = load i32, ptr %v123, align 4
  %t28 = add nsw i32 %t26, %t27
  %t29 = load ptr, ptr %v127, align 8
  %t30 = call i32 %t29(i8 97)
  %t31 = mul nsw i32 %t30, 1000
  %t32 = add nsw i32 %t28, %t31
  %t33 = load ptr, ptr %v129, align 8
  %t34 = call i32 %t33(i32 1)
  %t35 = mul nsw i32 %t34, 100
  %t36 = add nsw i32 %t32, %t35
  %t37 = load ptr, ptr %v131, align 8
  %t38 = call i32 %t37(ptr %m0)
  %t39 = mul nsw i32 %t38, 10
  %t40 = add nsw i32 %t36, %t39
  %t41 = call i32 @"??$call@H$$QEAJ@@YAHA6AH$$QEAJ@Z@Z"(ptr @"??$k@J@J@@SAH$$QEAJ@Z")
  %t42 = add nsw i32 %t40, %t41
  ret i32 %t42
}

define linkonce_odr dso_local i32 @"??$f@D@I@@SAHD@Z"(i8 %a0) comdat {
L0:
  %v83 = alloca i8, align 1
  store i8 %a0, ptr %v83, align 1
  ret i32 3
}

$"??$f@D@I@@SAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@J@I@@SAHJ@Z"(i32 %a0) comdat {
L0:
  %v90 = alloca i32, align 4
  store i32 %a0, ptr %v90, align 4
  ret i32 5
}

$"??$g@J@I@@SAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$r@US@@@@YAHAEBUS@@@Z"(ptr %a0) comdat {
L0:
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v97, align 8
  ret i32 6
}

$"??$r@US@@@@YAHAEBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@J@J@@SAH$$QEAJ@Z"(ptr %a0) comdat {
L0:
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  ret i32 9
}

$"??$k@J@J@@SAH$$QEAJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@H$$QEAJ@@YAHA6AH$$QEAJ@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v117 = alloca ptr, align 8
  store ptr %a0, ptr %v117, align 8
  %t0 = load ptr, ptr %v117, align 8
  store i32 1, ptr %m0, align 4
  %t1 = call i32 %t0(ptr %m0)
  ret i32 %t1
}

$"??$call@H$$QEAJ@@YAHA6AH$$QEAJ@Z@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?before@@YAHXZ"() {
L0:
  %v72 = alloca ptr, align 8
  store ptr @"??$later@H@@YAHH@Z", ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = call i32 @"??$call_with@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr @"??$later@H@@YAHH@Z")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca i32, align 4
  %v80 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store i32 0, ptr %v78, align 4
  call void @"??$?4P6AHXZ@Taker@@QEAAXP6AHXZ@Z"(ptr %v78, ptr @"??$one@H@@YAHXZ")
  %t0 = load i32, ptr %v78, align 4
  store i32 %t0, ptr %v79, align 4
  %t1 = load i32, ptr %v79, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"??$call@P6AHXZ@@YAHP6AHXZ@Z"(ptr @"??$one@H@@YAHXZ")
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v79, align 4
  %t5 = load i32, ptr %v79, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call i32 @"??$call@P6AHXZ@@YAHP6AHXZ@Z"(ptr @"??$one@H@@YAHXZ")
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v79, align 4
  store ptr @"??$one@H@@YAHXZ", ptr %v80, align 8
  %t9 = load i32, ptr %v79, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load ptr, ptr %v80, align 8
  %t12 = call i32 %t11()
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v79, align 4
  %t14 = load i32, ptr %v79, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = call i32 @"??$call@P6AHXZ@@YAHP6AHXZ@Z"(ptr @"??$of@H@@YAHXZ")
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v79, align 4
  %t18 = load i32, ptr %v79, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = call i32 @"??$call@P6AHXZ@@YAHP6AHXZ@Z"(ptr @"??$of@D@@YAHXZ")
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v79, align 4
  store ptr @"??$sized@H@@YAHH@Z", ptr %v82, align 8
  store ptr @"??$sized@D@@YAHD@Z", ptr %v84, align 8
  %t22 = load i32, ptr %v79, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = load ptr, ptr %v82, align 8
  %t25 = call i32 %t24(i32 1)
  %t26 = add nsw i32 %t23, %t25
  store i32 %t26, ptr %v79, align 4
  %t27 = load i32, ptr %v79, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = load ptr, ptr %v84, align 8
  %t30 = call i32 %t29(i8 97)
  %t31 = add nsw i32 %t28, %t30
  store i32 %t31, ptr %v79, align 4
  %t32 = load i32, ptr %v79, align 4
  %t33 = mul nsw i32 %t32, 10
  %t34 = call i32 @"??$call_with@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr @"??$sized@H@@YAHH@Z")
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v79, align 4
  %t36 = load i32, ptr %v79, align 4
  %t37 = srem i32 %t36, 1000003
  %t38 = mul nsw i32 %t37, 100
  %t39 = call i32 @"?before@@YAHXZ"()
  %t40 = add nsw i32 %t38, %t39
  ret i32 %t40
}

define internal i32 @"??$later@H@@YAHH@Z"(i32 %a0) {
L0:
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  ret i32 6
}

define linkonce_odr dso_local i32 @"??$call_with@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

$"??$call_with@P6AHH@Z@@YAHP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$one@H@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$one@H@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$?4P6AHXZ@Taker@@QEAAXP6AHXZ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call i32 %t0()
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"??$?4P6AHXZ@Taker@@QEAAXP6AHXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@P6AHXZ@@YAHP6AHXZ@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 %t0()
  ret i32 %t1
}

$"??$call@P6AHXZ@@YAHP6AHXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of@H@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$of@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@D@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$of@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sized@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  ret i32 5
}

$"??$sized@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sized@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v59 = alloca i8, align 1
  store i8 %a0, ptr %v59, align 1
  ret i32 4
}

$"??$sized@D@@YAHD@Z" = comdat any


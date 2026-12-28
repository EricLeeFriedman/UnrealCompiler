target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?takes@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?takes@@YAHZZ"(...) {
L0:
  ret i32 12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v80 = alloca [1 x i8], align 1
  %v82 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca i32, align 4
  %v88 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  store ptr @"?k@A@@QEAAHH@Z", ptr %v82, align 8
  store ptr null, ptr %v84, align 8
  store ptr @"?k@A@@QEAAHH@Z", ptr %v84, align 8
  %t0 = load ptr, ptr %v82, align 8
  %t1 = call i32 %t0(ptr %v80, i32 1)
  %t2 = load ptr, ptr %v84, align 8
  %t3 = call i32 %t2(ptr %v80, i32 1)
  %t4 = mul nsw i32 %t3, 5
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i32 @"?k@A@@QEAAHH@Z"(ptr %v80, i32 1)
  %t7 = mul nsw i32 %t6, 25
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$call@UA@@HHPEBUS@@@@YAHAEAUA@@P80@EAAHHPEBUS@@@Z@Z"(ptr %v80, ptr @"?m@A@@QEAAHHPEBUS@@@Z")
  %t10 = mul nsw i32 %t9, 125
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v85, align 4
  store ptr @"??$m@N@M@@SAHN@Z", ptr %v88, align 8
  store ptr @"??$f@D$03@n@@YAHD@Z", ptr %v90, align 8
  %t12 = load i32, ptr %v85, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = load ptr, ptr %v88, align 8
  %t15 = sitofp i32 1 to double
  %t16 = call i32 %t14(double %t15)
  %t17 = add nsw i32 %t13, %t16
  %t18 = load ptr, ptr %v90, align 8
  %t19 = call i32 %t18(i8 97)
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t17, %t20
  %t22 = call i32 @"??$in_a_template@J@@YAHJ@Z"(i32 1)
  %t23 = mul nsw i32 %t22, 100
  %t24 = add nsw i32 %t21, %t23
  %t25 = call i32 @"?takes@@YAHP6AHH@Z@Z"(ptr @"??$g@H@n@@YAHH@Z")
  %t26 = mul nsw i32 %t25, 1000
  %t27 = add nsw i32 %t24, %t26
  %t28 = call i32 @"?takes@@YAHP6AHH@Z@Z"(ptr @"??$g@H@n@@YAHH@Z")
  %t29 = mul nsw i32 %t28, 5000
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

define linkonce_odr dso_local i32 @"?k@A@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  ret i32 4
}

$"?k@A@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@A@@QEAAHHPEBUS@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  store ptr %a1, ptr %v17, align 8
  ret i32 1
}

$"?m@A@@QEAAHHPEBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@UA@@HHPEBUS@@@@YAHAEAUA@@P80@EAAHHPEBUS@@@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v64 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  store ptr %a1, ptr %v66, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load ptr, ptr %v66, align 8
  %t2 = call i32 %t1(ptr %t0, i32 0, ptr null)
  ret i32 %t2
}

$"??$call@UA@@HHPEBUS@@@@YAHAEAUA@@P80@EAAHHPEBUS@@@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@N@M@@SAHN@Z"(double %a0) comdat {
L0:
  %v28 = alloca double, align 8
  store double %a0, ptr %v28, align 8
  ret i32 5
}

$"??$m@N@M@@SAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D$03@n@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v58 = alloca i8, align 1
  store i8 %a0, ptr %v58, align 1
  ret i32 9
}

$"??$f@D$03@n@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_a_template@J@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v70 = alloca i32, align 4
  %v74 = alloca ptr, align 8
  store i32 %a0, ptr %v70, align 4
  store ptr @"??$f@J$03@n@@YAHJ@Z", ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i32, ptr %v70, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

$"??$in_a_template@J@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@n@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  ret i32 11
}

$"??$g@H@n@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@J$03@n@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  ret i32 9
}

$"??$f@J$03@n@@YAHJ@Z" = comdat any


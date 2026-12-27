target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?d@?$C@J@v@N@@2HA" = dso_local global [4 x i8] c"\09\00\00\00", align 4

define dso_local i32 @"??$f@F@v@N@@YAHF@Z"(i16 %a0) {
L0:
  %v21 = alloca i16, align 2
  store i16 %a0, ptr %v21, align 2
  ret i32 3
}

define dso_local i32 @"?h@v@N@@YAHH@Z"(i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 5
}

define dso_local i32 @"?h@v@N@@YAHJ@Z"(i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  ret i32 6
}

define dso_local i32 @"?m@?$C@J@v@N@@QEAAHJ@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  ret i32 8
}

define dso_local i32 @"?k@In@?$C@J@v@N@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 10
}

define dso_local i32 @"?m@?$C@D@v@N@@QEAAHD@Z"(ptr %this, i8 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v60, align 1
  ret i32 11
}

define dso_local i32 @"?f@M@@YAHD@Z"(i8 %a0) {
L0:
  %v72 = alloca i8, align 1
  store i8 %a0, ptr %v72, align 1
  ret i32 13
}

define dso_local i32 @"?call@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?through_namespace@@YAHXZ"() {
L0:
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca i32, align 4
  store ptr @"??$f@F@v@N@@YAHF@Z", ptr %v85, align 8
  store ptr @"??$g@H@v@N@@YAHH@Z", ptr %v86, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = trunc i32 1 to i16
  %t2 = call i32 %t0(i16 %t1)
  %t3 = load ptr, ptr %v86, align 8
  %t4 = call i32 %t3(i32 1)
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?call@@YAHP6AHH@Z@Z"(ptr @"??$g@H@v@N@@YAHH@Z")
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr @"??$var@H@v@N@@3HA", align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v87, align 4
  %t10 = load i32, ptr %v87, align 4
  %t11 = mul nsw i32 %t10, 31
  %t12 = call i32 @"??$f@H@v@N@@YAHPEAH@Z"(ptr null)
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v87, align 4
  %t14 = load i32, ptr %v87, align 4
  %t15 = mul nsw i32 %t14, 31
  %t16 = trunc i32 1 to i16
  %t17 = call i32 @"??$targ@F$1??$f@F@v@N@@YAHF@Z@@YAHF@Z"(i16 %t16)
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$targ@H$1??$f@H@v@N@@YAHH@Z@@YAHH@Z"(i32 1)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"??$targ@D$1?f@M@@YAHD@Z@@YAHD@Z"(i8 99)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"??$targ@PEAH$1??$f@H@v@N@@YAHPEAH@Z@@YAHPEAH@Z"(ptr null)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"??$targ@J$1?h@v@N@@YAHJ@Z@@YAHJ@Z"(i32 1)
  %t26 = add nsw i32 %t24, %t25
  store i32 %t26, ptr %v87, align 4
  %t27 = load i32, ptr %v87, align 4
  ret i32 %t27
}

define dso_local i32 @"?through_block@@YAHXZ"() {
L0:
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v97 = alloca i32, align 4
  store ptr @"?h@v@N@@YAHJ@Z", ptr %v95, align 8
  store ptr @"??$g@J@v@N@@YAHJ@Z", ptr %v96, align 8
  %t0 = load ptr, ptr %v95, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr %v96, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?call@@YAHP6AHH@Z@Z"(ptr @"??$g@H@v@N@@YAHH@Z")
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?call@@YAHP6AHH@Z@Z"(ptr @"?h@v@N@@YAHH@Z")
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr @"??$var@H@v@N@@3HA", align 4
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v97, align 4
  %t11 = load i32, ptr %v97, align 4
  %t12 = mul nsw i32 %t11, 31
  %t13 = call i32 @"??$f@H@v@N@@YAHPEAH@Z"(ptr null)
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v97, align 4
  %t15 = load i32, ptr %v97, align 4
  %t16 = mul nsw i32 %t15, 31
  %t17 = trunc i32 1 to i16
  %t18 = call i32 @"??$targ@F$1??$f@F@v@N@@YAHF@Z@@YAHF@Z"(i16 %t17)
  %t19 = add nsw i32 %t16, %t18
  %t20 = trunc i32 1 to i16
  %t21 = call i32 @"??$targ@F$1??$f@F@v@N@@YAHF@Z@@YAHF@Z"(i16 %t20)
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??$targ@H$1??$g@H@v@N@@YAHH@Z@@YAHH@Z"(i32 1)
  %t24 = add nsw i32 %t22, %t23
  ret i32 %t24
}

define dso_local i32 @"?members@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@?$C@J@v@N@@QEAAHJ@Z"(ptr %m0, i32 1)
  %t1 = load i32, ptr @"?d@?$C@J@v@N@@2HA", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?k@In@?$C@J@v@N@@QEAAHXZ"(ptr %m1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?m@?$C@D@v@N@@QEAAHD@Z"(ptr %m2, i8 99)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?written_out@@YAHXZ"() {
L0:
  %v109 = alloca ptr, align 8
  store ptr @"??$f@PEAH@v@N@@YAHPEAH@Z", ptr %v109, align 8
  %t0 = load ptr, ptr %v109, align 8
  %t1 = call i32 %t0(ptr null)
  %t2 = mul nsw i32 %t1, 31
  %t3 = call i32 @"??$f@PEAH@v@N@@YAHPEAPEAH@Z"(ptr null)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?written_out@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 13
  %t2 = call i32 @"?through_namespace@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?through_block@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$in_template@H@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 5
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$in_template@F@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?members@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 11
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$g@H@v@N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret i32 4
}

$"??$g@H@v@N@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@v@N@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret i32 2
}

$"??$f@H@v@N@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$targ@F$1??$f@F@v@N@@YAHF@Z@@YAHF@Z"(i16 %a0) comdat {
L0:
  %v80 = alloca i16, align 2
  store i16 %a0, ptr %v80, align 2
  %t0 = load i16, ptr %v80, align 2
  %t1 = call i32 @"??$f@F@v@N@@YAHF@Z"(i16 %t0)
  ret i32 %t1
}

$"??$targ@F$1??$f@F@v@N@@YAHF@Z@@YAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$targ@H$1??$f@H@v@N@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = call i32 @"??$f@H@v@N@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$targ@H$1??$f@H@v@N@@YAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$targ@D$1?f@M@@YAHD@Z@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v80 = alloca i8, align 1
  store i8 %a0, ptr %v80, align 1
  %t0 = load i8, ptr %v80, align 1
  %t1 = call i32 @"?f@M@@YAHD@Z"(i8 %t0)
  ret i32 %t1
}

$"??$targ@D$1?f@M@@YAHD@Z@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$targ@PEAH$1??$f@H@v@N@@YAHPEAH@Z@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = call i32 @"??$f@H@v@N@@YAHPEAH@Z"(ptr %t0)
  ret i32 %t1
}

$"??$targ@PEAH$1??$f@H@v@N@@YAHPEAH@Z@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$targ@J$1?h@v@N@@YAHJ@Z@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = call i32 @"?h@v@N@@YAHJ@Z"(i32 %t0)
  ret i32 %t1
}

$"??$targ@J$1?h@v@N@@YAHJ@Z@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@J@v@N@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret i32 4
}

$"??$g@J@v@N@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$targ@H$1??$g@H@v@N@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = call i32 @"??$g@H@v@N@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$targ@H$1??$g@H@v@N@@YAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@PEAH@v@N@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i32 1
}

$"??$f@PEAH@v@N@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@PEAH@v@N@@YAHPEAPEAH@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret i32 2
}

$"??$f@PEAH@v@N@@YAHPEAPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_template@H@@YAHXZ"() comdat {
L0:
  %v104 = alloca ptr, align 8
  store ptr @"??$f@H@v@N@@YAHH@Z", ptr %v104, align 8
  %t0 = load ptr, ptr %v104, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = call i32 @"??$f@H@v@N@@YAHPEAH@Z"(ptr null)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$in_template@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$in_template@F@@YAHXZ"() comdat {
L0:
  %v104 = alloca ptr, align 8
  store ptr @"??$f@F@v@N@@YAHF@Z", ptr %v104, align 8
  %t0 = load ptr, ptr %v104, align 8
  %t1 = trunc i32 1 to i16
  %t2 = call i32 %t0(i16 %t1)
  %t3 = call i32 @"??$f@F@v@N@@YAHPEAF@Z"(ptr null)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$in_template@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@v@N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  ret i32 1
}

$"??$f@H@v@N@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@F@v@N@@YAHPEAF@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret i32 2
}

$"??$f@F@v@N@@YAHPEAF@Z" = comdat any

$"??$var@H@v@N@@3HA" = comdat any

@"??$var@H@v@N@@3HA" = linkonce_odr dso_local global [4 x i8] c"\07\00\00\00", comdat, align 4


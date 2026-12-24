target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v115 = alloca i32, align 4
  store i32 7, ptr %v115, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v115, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v115, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v115, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v115, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v115, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v115, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v115, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v115, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v115, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v115, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v115, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v115, align 4
  %t18 = call i32 @"?t7@n0@@YAHXZ"()
  %t19 = load i32, ptr %v115, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v115, align 4
  %t21 = call i32 @"?t8@n0@@YAHXZ"()
  %t22 = load i32, ptr %v115, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v115, align 4
  %t24 = call i32 @"?t9@n0@@YAHXZ"()
  %t25 = load i32, ptr %v115, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v115, align 4
  %t27 = load i32, ptr %v115, align 4
  %t28 = and i32 %t27, 2147483647
  ret i32 %t28
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@A2@n0@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v111 = alloca i32, align 4
  %v112 = alloca i32, align 4
  store i32 %a0, ptr %v111, align 4
  store i32 %a1, ptr %v112, align 4
  %t0 = load i32, ptr %v111, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v112, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  ret i32 12
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@?$C@H@n0@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?r@?$C@H@n0@@QEAAHXZ"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@?$C@PEAH@n0@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?r@?$C@PEAH@n0@@QEAAHXZ"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?r@?$C@D@n0@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??Un0@@YA?AW4F@?$B@H@0@W4120@0@Z"(i32 1, i32 2)
  ret i32 %t0
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??Un0@@YA?AW4F@In@?$N@H@0@W41230@0@Z"(i32 6, i32 4)
  ret i32 %t0
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??Hn0@@YAHW4G@?$N@H@0@0@Z"(i32 9, i32 9)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?use@n0@@YAHW4G@?$N@D@1@@Z"(i32 9)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?r@?$C@U?$B@H@n0@@@n0@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?m@A2@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??Un0@@YA?AW4F@A2@0@W4120@0@Z"(i32 1, i32 2)
  store i32 %t0, ptr %v21, align 4
  %t1 = load i32, ptr %v21, align 4
  ret i32 %t1
}

$"?m@A2@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@?$C@H@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??Un0@@YA?AW4F@?$C@H@0@W4120@0@Z"(i32 1, i32 2)
  store i32 %t0, ptr %v44, align 4
  %t1 = load i32, ptr %v44, align 4
  ret i32 %t1
}

$"?m@?$C@H@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?r@?$C@H@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??Un0@@YA?AW4F@?$C@H@0@W4120@0@Z"(i32 1, i32 2)
  ret i32 %t0
}

$"?r@?$C@H@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@?$C@PEAH@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??Un0@@YA?AW4F@?$C@PEAH@0@W4120@0@Z"(i32 3, i32 4)
  store i32 %t0, ptr %v56, align 4
  %t1 = load i32, ptr %v56, align 4
  ret i32 %t1
}

$"?m@?$C@PEAH@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?r@?$C@PEAH@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??Un0@@YA?AW4F@?$C@PEAH@0@W4120@0@Z"(i32 3, i32 4)
  ret i32 %t0
}

$"?r@?$C@PEAH@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?r@?$C@D@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??Un0@@YA?AW4F@?$C@D@0@W4120@0@Z"(i32 5, i32 4)
  ret i32 %t0
}

$"?r@?$C@D@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??Un0@@YA?AW4F@?$B@H@0@W4120@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v30, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??Un0@@YA?AW4F@?$B@H@0@W4120@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??Un0@@YA?AW4F@In@?$N@H@0@W41230@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  store i32 %a1, ptr %v76, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v76, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??Un0@@YA?AW4F@In@?$N@H@0@W41230@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??Hn0@@YAHW4G@?$N@H@0@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v80 = alloca i32, align 4
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  store i32 %a1, ptr %v81, align 4
  ret i32 77
}

$"??Hn0@@YAHW4G@?$N@H@0@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?use@n0@@YAHW4G@?$N@D@1@@Z"(i32 %a0) comdat {
L0:
  %v83 = alloca i32, align 4
  store i32 %a0, ptr %v83, align 4
  ret i32 5
}

$"?use@n0@@YAHW4G@?$N@D@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?r@?$C@U?$B@H@n0@@@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??Un0@@YA?AW4F@?$C@U?$B@H@n0@@@0@W4120@0@Z"(i32 1, i32 2)
  ret i32 %t0
}

$"?r@?$C@U?$B@H@n0@@@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??Un0@@YA?AW4F@A2@0@W4120@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v18, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??Un0@@YA?AW4F@A2@0@W4120@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??Un0@@YA?AW4F@?$C@H@0@W4120@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v40, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??Un0@@YA?AW4F@?$C@H@0@W4120@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??Un0@@YA?AW4F@?$C@PEAH@0@W4120@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  store i32 %a1, ptr %v52, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v52, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??Un0@@YA?AW4F@?$C@PEAH@0@W4120@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??Un0@@YA?AW4F@?$C@D@0@W4120@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  store i32 %a1, ptr %v63, align 4
  %t0 = load i32, ptr %v62, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v63, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??Un0@@YA?AW4F@?$C@D@0@W4120@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??Un0@@YA?AW4F@?$C@U?$B@H@n0@@@0@W4120@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v40, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??Un0@@YA?AW4F@?$C@U?$B@H@n0@@@0@W4120@0@Z" = comdat any


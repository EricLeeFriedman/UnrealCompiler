target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v137 = alloca i32, align 4
  store i32 7, ptr %v137, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v137, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v137, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v137, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v137, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v137, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v137, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v137, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v137, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v137, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v137, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v137, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v137, align 4
  %t18 = call i32 @"?t7@n0@@YAHXZ"()
  %t19 = load i32, ptr %v137, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v137, align 4
  %t21 = call i32 @"?t8@n0@@YAHXZ"()
  %t22 = load i32, ptr %v137, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v137, align 4
  %t24 = call i32 @"?t9@n0@@YAHXZ"()
  %t25 = load i32, ptr %v137, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v137, align 4
  %t27 = call i32 @"?t10@n0@@YAHXZ"()
  %t28 = load i32, ptr %v137, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v137, align 4
  %t30 = call i32 @"?t11@n0@@YAHXZ"()
  %t31 = load i32, ptr %v137, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v137, align 4
  %t33 = load i32, ptr %v137, align 4
  %t34 = and i32 %t33, 2147483647
  ret i32 %t34
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@A2@n0@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v133 = alloca i32, align 4
  %v134 = alloca i32, align 4
  store i32 %a0, ptr %v133, align 4
  store i32 %a1, ptr %v134, align 4
  %t0 = load i32, ptr %v133, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v134, align 4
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

define internal i32 @"?t10@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Ab@n0@@QEAA@H@Z"(ptr %m0, i32 4)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0Bb@n0@@QEAA@XZ"(ptr %m2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 4, i1 false)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 @"??Jn0@@YAHUAb@0@0@Z"(i32 %t1, i32 %t3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = call ptr @"??0Bb@n0@@QEAA@XZ"(ptr %m4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %m4, i64 4, i1 false)
  %t7 = load i32, ptr %m3, align 4
  %t8 = call ptr @"??0Ab@n0@@QEAA@H@Z"(ptr %m5, i32 4)
  %t9 = load i32, ptr %m5, align 4
  %t10 = call i32 @"??Jn0@@YAHUAb@0@0@Z"(i32 %t7, i32 %t9)
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

define internal i32 @"?t11@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Ab@n0@@QEAA@H@Z"(ptr %m0, i32 6)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0?$Bt@H@n0@@QEAA@XZ"(ptr %m2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 4, i1 false)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 @"??Jn0@@YAHUAb@0@0@Z"(i32 %t1, i32 %t3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = call ptr @"??0?$Bt@H@n0@@QEAA@XZ"(ptr %m4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %m4, i64 4, i1 false)
  %t7 = load i32, ptr %m3, align 4
  %t8 = call ptr @"??0Ab@n0@@QEAA@H@Z"(ptr %m5, i32 6)
  %t9 = load i32, ptr %m5, align 4
  %t10 = call i32 @"??Jn0@@YAHUAb@0@0@Z"(i32 %t7, i32 %t9)
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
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

define linkonce_odr dso_local ptr @"??0Ab@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v114 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v114, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v114, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ab@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Bb@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Ab@n0@@QEAA@H@Z"(ptr %t0, i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Bb@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??Jn0@@YAHUAb@0@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v116 = alloca [4 x i8], align 4
  %v117 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v116, align 4
  store i32 %a1, ptr %v117, align 4
  %t0 = load i32, ptr %v116, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v117, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??Jn0@@YAHUAb@0@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Bt@H@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Ab@n0@@QEAA@H@Z"(ptr %t0, i32 5)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Bt@H@n0@@QEAA@XZ" = comdat any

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

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


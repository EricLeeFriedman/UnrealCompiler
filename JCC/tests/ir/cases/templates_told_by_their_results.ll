target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@N@n3@@YAHN@Z"(double 0x4004000000000000)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$g@H@n3@@YAHH@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$h@H@n3@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$h@N@n3@@YAHN@Z"(double 0x4004000000000000)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$f@H@M@n3@@QEAAHH@Z"(ptr %m0, i32 1)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@N@M@n3@@QEAAHN@Z"(ptr %m0, double 0x4004000000000000)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v298 = alloca i32, align 4
  store i32 0, ptr %v298, align 4
  %t0 = load i32, ptr %v298, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v298, align 4
  %t4 = load i32, ptr %v298, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v298, align 4
  %t8 = load i32, ptr %v298, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v298, align 4
  %t12 = load i32, ptr %v298, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v298, align 4
  %t16 = load i32, ptr %v298, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v298, align 4
  %t20 = load i32, ptr %v298, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v298, align 4
  %t24 = load i32, ptr %v298, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v298, align 4
  %t28 = load i32, ptr %v298, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_h@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v298, align 4
  %t32 = load i32, ptr %v298, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"??$f@N@n3@@YAHN@Z"(double %a0) comdat {
L0:
  %v252 = alloca double, align 8
  store double %a0, ptr %v252, align 8
  ret i32 2
}

$"??$f@N@n3@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@n3@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v260 = alloca i32, align 4
  store i32 %a0, ptr %v260, align 4
  ret i32 3
}

$"??$g@H@n3@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@n3@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v272 = alloca i32, align 4
  store i32 %a0, ptr %v272, align 4
  ret i32 5
}

$"??$h@H@n3@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@N@n3@@YAHN@Z"(double %a0) comdat {
L0:
  %v268 = alloca double, align 8
  store double %a0, ptr %v268, align 8
  ret i32 2
}

$"??$h@N@n3@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@M@n3@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v290 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v290, align 4
  ret i32 6
}

$"??$f@H@M@n3@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@N@M@n3@@QEAAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v286 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v286, align 8
  ret i32 4
}

$"??$f@N@M@n3@@QEAAHN@Z" = comdat any


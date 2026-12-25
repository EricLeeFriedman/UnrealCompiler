target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?V@U@@3HA" = dso_local global i32 2, align 4

@"?Z@B1@@2HA" = dso_local global i32 11, align 4

@"?T@M6@@3HA" = dso_local global i32 5, align 4

define dso_local i32 @"?F@U@@YAHXZ"() {
L0:
  ret i32 4
}

define dso_local i32 @"?t1@M@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?t2@M@@YAHXZ"() {
L0:
  %v27 = alloca [4 x i8], align 4
  store i32 7, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  ret i32 %t0
}

define dso_local i32 @"?t3@M2@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?t4@M2@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  store i32 7, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  ret i32 %t0
}

define dso_local i32 @"?t5@M3@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?V@U@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?t6@M3@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  store i32 8, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  ret i32 %t0
}

define dso_local i32 @"?t7@M4@@YAHXZ"() {
L0:
  %t0 = call i32 @"?F@U@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?t8@M4@@YAHXZ"() {
L0:
  %v51 = alloca [4 x i8], align 4
  store i32 9, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  ret i32 %t0
}

define dso_local i32 @"?t9@M5@@YAHXZ"() {
L0:
  %t0 = call i32 @"?F@U@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?t10@@YAHXZ"() {
L0:
  %v77 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@D1@@QEAAHXZ"(ptr %v77)
  ret i32 %t0
}

define dso_local i32 @"?t11@@YAHXZ"() {
L0:
  %v79 = alloca [1 x i8], align 1
  %t0 = call i32 @"?h@D1@@QEAAHXZ"(ptr %v79)
  %t1 = call i32 @"?W@B1@@QEAAHXZ"(ptr %v79)
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"?Z@B1@@2HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t12@M6@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?T@M6@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?t13@M6@@YAHXZ"() {
L0:
  %v85 = alloca [4 x i8], align 4
  store i32 6, ptr %v85, align 4
  %t0 = load i32, ptr %v85, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v87 = alloca i32, align 4
  store i32 0, ptr %v87, align 4
  %t0 = load i32, ptr %v87, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"?t1@M@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v87, align 4
  %t4 = load i32, ptr %v87, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = call i32 @"?t2@M@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v87, align 4
  %t8 = load i32, ptr %v87, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = call i32 @"?t3@M2@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v87, align 4
  %t12 = load i32, ptr %v87, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = call i32 @"?t4@M2@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v87, align 4
  %t16 = load i32, ptr %v87, align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = call i32 @"?t5@M3@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v87, align 4
  %t20 = load i32, ptr %v87, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = call i32 @"?t6@M3@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v87, align 4
  %t24 = load i32, ptr %v87, align 4
  %t25 = mul nsw i32 %t24, 3
  %t26 = call i32 @"?t7@M4@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v87, align 4
  %t28 = load i32, ptr %v87, align 4
  %t29 = mul nsw i32 %t28, 3
  %t30 = call i32 @"?t8@M4@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v87, align 4
  %t32 = load i32, ptr %v87, align 4
  %t33 = mul nsw i32 %t32, 3
  %t34 = call i32 @"?t9@M5@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v87, align 4
  %t36 = load i32, ptr %v87, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = call i32 @"?t10@@YAHXZ"()
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v87, align 4
  %t40 = load i32, ptr %v87, align 4
  %t41 = mul nsw i32 %t40, 3
  %t42 = call i32 @"?t11@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v87, align 4
  %t44 = load i32, ptr %v87, align 4
  %t45 = mul nsw i32 %t44, 3
  %t46 = call i32 @"?t12@M6@@YAHXZ"()
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v87, align 4
  %t48 = load i32, ptr %v87, align 4
  %t49 = mul nsw i32 %t48, 3
  %t50 = call i32 @"?t13@M6@@YAHXZ"()
  %t51 = add nsw i32 %t49, %t50
  store i32 %t51, ptr %v87, align 4
  %t52 = load i32, ptr %v87, align 4
  ret i32 %t52
}

define linkonce_odr dso_local i32 @"?g@D1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?Z@B1@@2HA", align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?W@B1@@QEAAHXZ"(ptr %t1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?g@D1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@D1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 12, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  ret i32 %t0
}

$"?h@D1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?W@B1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?W@B1@@QEAAHXZ" = comdat any


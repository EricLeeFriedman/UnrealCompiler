target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@c_surr_conv_arg@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  ret i32 %t0
}

define dso_local i32 @"?f2@c_surr_conv_arg@@YAHAEBUX@1@@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 9
}

define dso_local i32 @"?run@c_surr_conv_arg@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BF@c_surr_conv_arg@@QEAAA6AHH@ZXZ"(ptr %v31)
  %t1 = call i32 %t0(i32 2)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call ptr @"??BF@c_surr_conv_arg@@QEBA$$Q6AHAEBUX@1@@ZXZ"(ptr %v31)
  %t4 = call i32 %t3(ptr %m0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = call ptr @"??BL@c_surr_conv_arg@@QEAAA6AHH@ZXZ"(ptr %v32)
  %t8 = call i32 @"??BX@c_surr_conv_arg@@QEBAHXZ"(ptr %m1)
  %t9 = call i32 %t7(i32 %t8)
  %t10 = add nsw i32 %t6, %t9
  %t11 = call ptr @"??BL@c_surr_conv_arg@@QEAAA6AHH@ZXZ"(ptr %v32)
  %t12 = sext i8 97 to i32
  %t13 = call i32 %t11(i32 %t12)
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@c_enum_classes@@YAHXZ"() {
L0:
  %t0 = sext i16 3 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = sext i16 8 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i16 2 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = mul nsw i32 2, 3
  %t9 = add nsw i32 %t7, %t8
  %t10 = add nsw i32 %t9, 1
  %t11 = trunc i64 16 to i32
  %t12 = add nsw i32 %t10, %t11
  %t13 = trunc i64 4 to i32
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@c_member_template_class_partial@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 3, 100
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 4, 1000
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 5, 10000
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@c_en_a@@YAHXZ"() {
L0:
  %t0 = sext i16 3 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@c_en_b@@YAHXZ"() {
L0:
  %t0 = sext i16 8 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@c_en_c@@YAHXZ"() {
L0:
  %t0 = sext i16 2 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@c_en_sizes@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 3
  %t1 = add nsw i32 %t0, 1
  %t2 = trunc i64 16 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 4 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v171 = alloca i32, align 4
  store i32 0, ptr %v171, align 4
  %t0 = load i32, ptr %v171, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@c_surr_conv_arg@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v171, align 4
  %t4 = load i32, ptr %v171, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@c_enum_classes@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v171, align 4
  %t8 = load i32, ptr %v171, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@c_member_template_class_partial@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v171, align 4
  %t12 = load i32, ptr %v171, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@c_en_a@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v171, align 4
  %t16 = load i32, ptr %v171, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@c_en_b@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v171, align 4
  %t20 = load i32, ptr %v171, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@c_en_c@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v171, align 4
  %t24 = load i32, ptr %v171, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@c_en_sizes@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v171, align 4
  %t28 = load i32, ptr %v171, align 4
  %t29 = urem i32 %t28, 1000000007
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??BF@c_surr_conv_arg@@QEAAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f1@c_surr_conv_arg@@YAHH@Z"
}

$"??BF@c_surr_conv_arg@@QEAAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BF@c_surr_conv_arg@@QEBA$$Q6AHAEBUX@1@@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f2@c_surr_conv_arg@@YAHAEBUX@1@@Z"
}

$"??BF@c_surr_conv_arg@@QEBA$$Q6AHAEBUX@1@@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BL@c_surr_conv_arg@@QEAAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f1@c_surr_conv_arg@@YAHH@Z"
}

$"??BL@c_surr_conv_arg@@QEAAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??BX@c_surr_conv_arg@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"??BX@c_surr_conv_arg@@QEBAHXZ" = comdat any


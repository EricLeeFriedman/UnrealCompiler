target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  ret i32 0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = call ptr (ptr, ...) @"??0H@@QEAA@ZZ"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t3 = load i32, ptr %m0, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = call ptr (ptr, ...) @"??0H@@QEAA@ZZ"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t3 = load i32, ptr %m0, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = call ptr (ptr, ...) @"??0H@@QEAA@ZZ"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t3 = load i32, ptr %m0, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = call ptr @"??0H@@QEAA@PEAX@Z"(ptr %m0, ptr @"?f1@@YAHH@Z")
  %t3 = load i32, ptr %m0, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$y@HUH@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  store i32 0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v37, align 4
  %t4 = load i32, ptr %v37, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v37, align 4
  %t8 = load i32, ptr %v37, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v37, align 4
  %t12 = load i32, ptr %v37, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v37, align 4
  %t16 = load i32, ptr %v37, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v37, align 4
  %t20 = load i32, ptr %v37, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v37, align 4
  %t24 = load i32, ptr %v37, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v37, align 4
  %t28 = load i32, ptr %v37, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v37, align 4
  %t32 = load i32, ptr %v37, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"??$ft@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  ret i32 0
}

$"??$ft@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0H@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0H@@QEAA@PEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"??$y@HUH@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = call ptr (ptr, ...) @"??0H@@QEAA@ZZ"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t3 = load i32, ptr %m0, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$y@HUH@@@@YAHXZ" = comdat any


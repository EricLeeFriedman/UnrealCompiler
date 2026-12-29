target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?bits@@3UBits@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?quiet@@YAHH@Z"(i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  ret i32 1
}

define dso_local i32 @"?two@@YAHH@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  ret i32 1
}

define dso_local i32 @"?two@@YAHD@Z"(i8 %a0) {
L0:
  %v25 = alloca i8, align 1
  store i8 %a0, ptr %v25, align 1
  ret i32 2
}

define dso_local i32 @"??Y@YAHAEBCAEAUAdded@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  ret i32 3
}

define dso_local i32 @"??E@YAHAEBW4Level@@@Z"(ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  ret i32 4
}

define dso_local i32 @"?both@@YAHXZ"() {
L0:
  %v80 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BBoth@@QEGBAAEAHXZ"(ptr %v80)
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  %t3 = call ptr @"??BBoth@@QEGBAAEAHXZ"(ptr %v80)
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = add nsw i32 %t2, %t5
  %t7 = call ptr @"??BBoth@@QEGBAAEAHXZ"(ptr %v80)
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp slt i32 %t8, 5
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t6, %t11
  %t13 = call i32 @"??BBoth@@QEAAPEQHeld@@HXZ"(ptr %v80)
  %t14 = icmp eq i32 %t13, 0
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v113 = alloca i32, align 4
  %t0 = mul nsw i32 1, 3
  %t1 = mul nsw i32 2, 5
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 16, 7
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 8, 11
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v113, align 4
  %t7 = load i32, ptr %v113, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = call i32 @"??$assigned@UFromFunction@@@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$assigned@UFromArray@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v113, align 4
  %t13 = load i32, ptr %v113, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = call i32 @"??$added@UAdded@@W4Level@@@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"?both@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  store i32 %t18, ptr %v113, align 4
  %t19 = load i32, ptr %v113, align 4
  %t20 = mul nsw i32 %t19, 20
  %t21 = add nsw i32 %t20, 10
  %t22 = add nsw i32 %t21, 15
  %t23 = call i32 @"??$kept@UKept@@@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v113, align 4
  %t25 = load i32, ptr %v113, align 4
  %t26 = mul nsw i32 %t25, 5
  %t27 = add nsw i32 %t26, 1
  %t28 = mul nsw i32 3, 4
  %t29 = add nsw i32 %t27, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??BBoth@@QEGBAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?i@?1???BBoth@@QEGBAAEAHXZ@4HA"
}

$"??BBoth@@QEGBAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BBoth@@QEAAPEQHeld@@HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BBoth@@QEAAPEQHeld@@HXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@UFromFunction@@@@YAHXZ"() comdat {
L0:
  %v51 = alloca [1 x i8], align 1
  %t0 = call i32 @"??4FromFunction@@QEBAHA6AHH@Z@Z"(ptr %v51, ptr @"?quiet@@YAHH@Z")
  %t1 = add nsw i32 2, %t0
  ret i32 %t1
}

$"??$assigned@UFromFunction@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@UFromArray@@@@YAHXZ"() comdat {
L0:
  %v51 = alloca [1 x i8], align 1
  ret i32 0
}

$"??$assigned@UFromArray@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$added@UAdded@@W4Level@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v67 = alloca [1 x i8], align 1
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  store i32 0, ptr %v68, align 4
  store i32 0, ptr %v69, align 4
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"??Y@YAHAEBCAEAUAdded@@@Z"(ptr %m0, ptr %v67)
  %t2 = load i32, ptr %v69, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v69, align 4
  %t4 = call i32 @"??E@YAHAEBW4Level@@@Z"(ptr %v68)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v69, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v69, align 4
  %t8 = load i32, ptr %v69, align 4
  ret i32 %t8
}

$"??$added@UAdded@@W4Level@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kept@UKept@@@@YAHXZ"() comdat {
L0:
  %v103 = alloca [4 x i8], align 4
  store i32 0, ptr %v103, align 4
  %t0 = call ptr @"??4Kept@@QEAAAEAU0@P6AHD@Z@Z"(ptr %v103, ptr @"?two@@YAHD@Z")
  %t1 = load i32, ptr %v103, align 4
  ret i32 %t1
}

$"??$kept@UKept@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??4FromFunction@@QEBAHA6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 1
}

$"??4FromFunction@@QEBAHA6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Kept@@QEAAAEAU0@P6AHD@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v98, align 8
  %t0 = load ptr, ptr %v98, align 8
  %t1 = call i32 %t0(i8 97)
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4Kept@@QEAAAEAU0@P6AHD@Z@Z" = comdat any

$"?i@?1???BBoth@@QEGBAAEAHXZ@4HA" = comdat any

@"?i@?1???BBoth@@QEGBAAEAHXZ@4HA" = linkonce_odr dso_local global i32 4, comdat, align 4


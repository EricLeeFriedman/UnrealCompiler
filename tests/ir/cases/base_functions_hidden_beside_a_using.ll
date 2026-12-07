target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [1 x i8], align 1
  %t0 = sext i32 1 to i64
  %t1 = call i32 @"?cmp@M@@SAHPEB_W0_K@Z"(ptr @.str.0, ptr @.str.1, i64 %t0)
  %t2 = sext i32 1 to i64
  %t3 = call i32 @"?cmp@M@@SAHPEBD0_K@Z"(ptr @.str.2, ptr @.str.3, i64 %t2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  %t6 = sext i32 1 to i64
  %t7 = call i32 @"?cmp@G@@SAHPEB_WPEBD_K@Z"(ptr @.str.4, ptr @.str.5, i64 %t6)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t5, %t8
  %t10 = call i32 @"?get@M@@QEBAHH@Z"(ptr %v44, i32 1)
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?get@G@@QEBAH_J@Z"(ptr %v44, i64 1)
  %t14 = mul nsw i32 %t13, 100000000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"?cmp@M@@SAHPEB_W0_K@Z"(ptr %a0, ptr %a1, i64 %a2) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca i64, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  store i64 %a2, ptr %v35, align 8
  ret i32 30
}

$"?cmp@M@@SAHPEB_W0_K@Z" = comdat any

define linkonce_odr dso_local i32 @"?cmp@M@@SAHPEBD0_K@Z"(ptr %a0, ptr %a1, i64 %a2) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i64, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  store i64 %a2, ptr %v39, align 8
  ret i32 10
}

$"?cmp@M@@SAHPEBD0_K@Z" = comdat any

define linkonce_odr dso_local i32 @"?cmp@G@@SAHPEB_WPEBD_K@Z"(ptr %a0, ptr %a1, i64 %a2) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca i64, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  store i64 %a2, ptr %v19, align 8
  ret i32 2
}

$"?cmp@G@@SAHPEB_WPEBD_K@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@M@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  ret i32 100
}

$"?get@M@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@G@@QEBAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v27, align 8
  ret i32 5
}

$"?get@G@@QEBAH_J@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i16] [i16 97, i16 0], align 2

@.str.1 = private unnamed_addr constant [2 x i16] [i16 98, i16 0], align 2

@.str.2 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.4 = private unnamed_addr constant [2 x i16] [i16 97, i16 0], align 2

@.str.5 = private unnamed_addr constant [2 x i8] c"b\00", align 1


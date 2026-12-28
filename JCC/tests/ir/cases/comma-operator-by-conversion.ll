target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?got@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"??Q@YAAEAUY@@AEAU0@AEBUM@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load i32, ptr @"?got@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?got@@3HA", align 4
  %t5 = load ptr, ptr %v23, align 8
  ret ptr %t5
}

define dso_local ptr @"??Q@YAAEAUZ@@AEAU0@UM@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load i32, ptr @"?got@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v30, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?got@@3HA", align 4
  %t4 = load ptr, ptr %v29, align 8
  ret ptr %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0M@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = call ptr @"??QX@@QEAAAEAU0@AEBUM@@@Z"(ptr %v33, ptr %m0)
  %t2 = call ptr @"??0M@@QEAA@H@Z"(ptr %m1, i32 2)
  %t3 = call ptr @"??QX@@QEAAAEAU0@AEBUM@@@Z"(ptr %t1, ptr %m1)
  %t4 = call ptr @"??0M@@QEAA@H@Z"(ptr %m2, i32 3)
  %t5 = call ptr @"??Q@YAAEAUY@@AEAU0@AEBUM@@@Z"(ptr %v34, ptr %m2)
  %t6 = call ptr @"??0M@@QEAA@H@Z"(ptr %m3, i32 4)
  %t7 = call ptr @"??Q@YAAEAUY@@AEAU0@AEBUM@@@Z"(ptr %t5, ptr %m3)
  %t8 = call ptr @"??0M@@QEAA@H@Z"(ptr %m4, i32 5)
  %t9 = load i32, ptr %m4, align 4
  %t10 = call ptr @"??Q@YAAEAUZ@@AEAU0@UM@@@Z"(ptr %v35, i32 %t9)
  %t11 = call ptr @"??0M@@QEAA@H@Z"(ptr %m5, i32 6)
  %t12 = load i32, ptr %m5, align 4
  %t13 = call ptr @"??Q@YAAEAUZ@@AEAU0@UM@@@Z"(ptr %t10, i32 %t12)
  %t14 = call ptr @"??0M@@QEAA@H@Z"(ptr %m6, i32 9)
  %t15 = call ptr @"??QX@@QEAAAEAU0@AEBUM@@@Z"(ptr %v33, ptr %m6)
  %t16 = call ptr @"??0M@@QEAA@H@Z"(ptr %m7, i32 1)
  %t17 = call ptr @"??QX@@QEAAAEAU0@AEBUM@@@Z"(ptr %t15, ptr %m7)
  %t18 = load i32, ptr @"?got@@3HA", align 4
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??QX@@QEAAAEAU0@AEBUM@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load i32, ptr @"?got@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?got@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??QX@@QEAAAEAU0@AEBUM@@@Z" = comdat any


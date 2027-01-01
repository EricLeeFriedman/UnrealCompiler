target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?s@?$C@J@v0@N@@2HA" = comdat any

@"?s@?$C@J@v0@N@@2HA" = weak_odr dso_local global [4 x i8] c"\03\00\00\00", comdat, align 4

define dso_local i32 @"??$f@H@v0@N@@YAHH@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  ret i32 1
}

define dso_local i32 @"?m@?$C@D@v0@N@@QEAAHD@Z"(ptr %this, i8 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v33, align 1
  ret i32 2
}

define dso_local i32 @"?k@Plain@v0@N@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@H@v0@N@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$f@D@v0@N@@YAHD@Z"(i8 97)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?m@?$C@D@v0@N@@QEAAHD@Z"(ptr %m0, i8 97)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?m@?$C@H@v0@N@@QEAAHH@Z"(ptr %m1, i32 1)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"?s@?$C@J@v0@N@@2HA", align 4
  %t11 = mul nsw i32 %t10, 1000000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?k@Plain@v0@N@@QEAAHXZ"(ptr %m2)
  %t14 = mul nsw i32 %t13, 10000000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$f@D@v0@N@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v14 = alloca i8, align 1
  store i8 %a0, ptr %v14, align 1
  ret i32 10
}

$"??$f@D@v0@N@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$C@H@v0@N@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  ret i32 20
}

$"?m@?$C@H@v0@N@@QEAAHH@Z" = comdat any


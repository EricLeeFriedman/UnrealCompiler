target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %t0 = call i32 @"?make@?$C@H@@SAHXZ"()
  %t1 = call ptr @"??0?$C@H@@QEAA@HH@Z"(ptr %v30, i32 10, i32 %t0)
  %t2 = load i32, ptr %v30, align 4
  %t3 = mul nsw i32 %t2, 100000
  %t4 = add nsw i32 7, 1
  %t5 = call i32 @"?member@?$C@H@@QEAAHH@Z"(ptr %v30, i32 %t4)
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t3, %t6
  %t8 = call i32 @"?make@?$C@H@@SAHXZ"()
  %t9 = call i32 @"?calls@?$C@H@@QEAAHH@Z"(ptr %v30, i32 %t8)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t7, %t10
  %t12 = call i32 @"?make@?$C@H@@SAHXZ"()
  %t13 = add nsw i32 %t12, 1
  %t14 = call i32 @"?fixed@?$C@H@@SAHH@Z"(i32 %t13)
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t11, %t15
  %t17 = call i32 @"?number@?$C@J@@SAHH@Z"(i32 7)
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"?make@?$C@H@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?make@?$C@H@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$C@H@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  %t3 = load i32, ptr %v17, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$C@H@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"?member@?$C@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  ret i32 %t0
}

$"?member@?$C@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?calls@?$C@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  ret i32 %t0
}

$"?calls@?$C@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?fixed@?$C@H@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  ret i32 %t0
}

$"?fixed@?$C@H@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?number@?$C@J@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  ret i32 %t0
}

$"?number@?$C@J@@SAHH@Z" = comdat any


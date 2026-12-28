target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?more@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 17, 100
  %t1 = add nsw i32 8, %t0
  %t2 = mul nsw i32 1, 10000
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 4294967295, 100000
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %t0 = call i32 @"?mark@?$Prop@H$00@@QEBAHH@Z"(ptr %v41, i32 8)
  %t1 = call i32 @"?mark@?$Prop@D$01@@QEBAHH@Z"(ptr %v42, i32 16)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?width@@YAHH@Z"(i32 3)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?more@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?mark@?$Prop@H$00@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = or i32 %t0, 2
  ret i32 %t1
}

$"?mark@?$Prop@H$00@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?mark@?$Prop@D$01@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = or i32 %t0, 4
  ret i32 %t1
}

$"?mark@?$Prop@D$01@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?width@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  store i32 0, ptr %v25, align 4
  %t0 = load i32, ptr %v23, align 4
  switch i32 %t0, label %L6 [
    i32 1, label %L2
    i32 2, label %L3
    i32 3, label %L4
    i32 4, label %L5
  ]
L2:
  store i32 8, ptr %v25, align 4
  br label %L1
L3:
  br label %L4
L4:
  store i32 16, ptr %v25, align 4
  br label %L5
L5:
  %t1 = load i32, ptr %v25, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v25, align 4
  br label %L1
L6:
  %t3 = sub nsw i32 0, 1
  store i32 %t3, ptr %v25, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %v25, align 4
  ret i32 %t4
}

$"?width@@YAHH@Z" = comdat any


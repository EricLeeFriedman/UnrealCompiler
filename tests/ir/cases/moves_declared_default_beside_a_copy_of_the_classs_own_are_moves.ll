target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  store i32 4, ptr %v34, align 4
  store i32 0, ptr %v35, align 4
  %t0 = call ptr @"??4?$Box@H@@QEAAAEAU0@AEBU0@@Z"(ptr %v35, ptr %v34)
  store i32 3, ptr %v36, align 4
  store i32 0, ptr %v37, align 4
  %t1 = load i32, ptr %v36, align 4
  store i32 %t1, ptr %v37, align 4
  %t2 = load i32, ptr @"?copies@@3HA", align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr %v35, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v37, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??4?$Box@H@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v25 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load i32, ptr @"?copies@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?copies@@3HA", align 4
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v25, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call ptr @"??4Base@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t5, ptr %v25)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??4?$Box@H@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Base@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v15, align 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Base@@QEAAAEAU0@$$QEAU0@@Z" = comdat any


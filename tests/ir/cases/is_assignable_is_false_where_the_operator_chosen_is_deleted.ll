target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  store i32 0, ptr %v31, align 4
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 0
  %t2 = load i32, ptr %v31, align 4
  %t3 = or i32 %t2, %t1
  store i32 %t3, ptr %v31, align 4
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 1
  %t6 = load i32, ptr %v31, align 4
  %t7 = or i32 %t6, %t5
  store i32 %t7, ptr %v31, align 4
  %t8 = zext i1 true to i32
  %t9 = shl i32 %t8, 2
  %t10 = load i32, ptr %v31, align 4
  %t11 = or i32 %t10, %t9
  store i32 %t11, ptr %v31, align 4
  %t12 = zext i1 true to i32
  %t13 = shl i32 %t12, 3
  %t14 = load i32, ptr %v31, align 4
  %t15 = or i32 %t14, %t13
  store i32 %t15, ptr %v31, align 4
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 4
  %t18 = load i32, ptr %v31, align 4
  %t19 = or i32 %t18, %t17
  store i32 %t19, ptr %v31, align 4
  %t20 = zext i1 true to i32
  %t21 = shl i32 %t20, 5
  %t22 = load i32, ptr %v31, align 4
  %t23 = or i32 %t22, %t21
  store i32 %t23, ptr %v31, align 4
  %t24 = call ptr @"??4Meow@@QEAAAEAU0@AEBU0@@Z"(ptr %v32, ptr %v34)
  %t25 = call ptr @"??4Meow@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v32, ptr %v33)
  %t26 = load i32, ptr %v31, align 4
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??4Meow@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??4Meow@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Meow@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??4Meow@@QEAAAEAU0@$$QEAU0@@Z" = comdat any


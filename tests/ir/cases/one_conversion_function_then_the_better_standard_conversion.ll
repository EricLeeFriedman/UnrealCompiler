target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHJ@Z"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  ret i32 10
}

define dso_local i32 @"?pick@@YAHH@Z"(i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 20, %t0
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca [8 x i8], align 8
  %v45 = alloca [1 x i8], align 1
  store i32 7, ptr %v43, align 4
  %t0 = call ptr @"??0?$NN@PEAX@@QEAA@PEAX@Z"(ptr %v44, ptr %v43)
  %t1 = call ptr @"??B?$Base@PEAX@@QEBAPEAXXZ"(ptr %v44)
  %t2 = call i32 @"?get@F@@SAHPEAX@Z"(ptr %t1)
  %t3 = call i32 @"??BNum@@QEBAHXZ"(ptr %v45)
  %t4 = call i32 @"?pick@@YAHH@Z"(i32 %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0?$NN@PEAX@@QEAA@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$NN@PEAX@@QEAA@PEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Base@PEAX@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Base@PEAX@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@F@@SAHPEAX@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 2, %t1
  ret i32 %t2
}

$"?get@F@@SAHPEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"??BNum@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"??BNum@@QEBAHXZ" = comdat any


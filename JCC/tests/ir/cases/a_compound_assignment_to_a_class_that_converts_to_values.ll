target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f@@YAXAEAUJ@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = call ptr @"??0J@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = load ptr, ptr %v33, align 8
  %t2 = call ptr @"??YJ@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t1, ptr %m0)
  %t3 = load ptr, ptr %v33, align 8
  %t4 = call ptr @"??EJ@@QEAAAEAU0@H@Z"(ptr %t3, i32 0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0J@@QEAA@H@Z"(ptr %v36, i32 1)
  call void @"?f@@YAXAEAUJ@@@Z"(ptr %v36)
  %t1 = load i32, ptr %v36, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0J@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0J@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??YJ@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??YJ@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??EJ@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??EJ@@QEAAAEAU0@H@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  store i32 0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v41, align 4
  %t2 = load i32, ptr %v41, align 4
  %t3 = add nsw i32 %t2, 8
  store i32 %t3, ptr %v41, align 4
  %t4 = load i32, ptr %v41, align 4
  %t5 = call i32 @"??$pick@H$0A@@@YAHH@Z"(i32 3)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$pick@H$01@@YAHH@Z"(i32 3)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$pick@H$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  ret i32 1
}

$"??$pick@H$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@H$01@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = call ptr @"??0?$Window@H$01@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

$"??$pick@H$01@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Window@H$01@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Window@H$01@@QEAA@H@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?nothing@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?square@@YAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$test@UFn@@@@YAHXZ"()
  %t1 = call i32 @"??$test2@UFn@@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$test@UFn@@@@YAHXZ"() comdat {
L0:
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0P6AXXZ@?$Fn@$$A6AXXZ@@QEAA@P6AXXZ@Z"(ptr %v38, ptr @"?nothing@@YAXXZ")
  %t1 = call ptr @"??$?0P6AHH@Z@?$Fn@$$A6AHH@Z@@QEAA@P6AHH@Z@Z"(ptr %v39, ptr @"?square@@YAHH@Z")
  %t2 = call ptr @"??$?0P6AHH@Z@?$Fn@$$A6AHH@Z@@QEAA@P6AHH@Z@Z"(ptr %v40, ptr @"?square@@YAHH@Z")
  %t3 = add i64 1, 1
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$test@UFn@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test2@UFn@@@@YAHXZ"() comdat {
L0:
  %v55 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0P6AHH@Z@?$Fn@$$A6AHH@Z@@QEAA@P6AHH@Z@Z"(ptr %v55, ptr @"?square@@YAHH@Z")
  %t1 = zext i1 true to i32
  ret i32 %t1
}

$"??$test2@UFn@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0P6AXXZ@?$Fn@$$A6AXXZ@@QEAA@P6AXXZ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0P6AXXZ@?$Fn@$$A6AXXZ@@QEAA@P6AXXZ@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0P6AHH@Z@?$Fn@$$A6AHH@Z@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0P6AHH@Z@?$Fn@$$A6AHH@Z@@QEAA@P6AHH@Z@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [1 x i8], align 1
  %v29 = alloca i32, align 4
  %t0 = call i32 @"??$f@H@rf@@QEBAHAEAH@Z"(ptr %v28, ptr %v29)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$f@H@rf@@QEBAHAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i32 7
}

$"??$f@H@rf@@QEBAHAEAH@Z" = comdat any


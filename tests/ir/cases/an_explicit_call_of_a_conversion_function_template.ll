target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$get@$02@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$get@$02@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$?BH@A@@QEAAHXZ"(ptr %v19)
  %t1 = add nsw i32 %t0, 3
  %t2 = call i32 @"??$?BJ@A@@QEAAJXZ"(ptr %m0)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$get@$02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??$?BH@A@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BJ@A@@QEAAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??$?BJ@A@@QEAAJXZ" = comdat any


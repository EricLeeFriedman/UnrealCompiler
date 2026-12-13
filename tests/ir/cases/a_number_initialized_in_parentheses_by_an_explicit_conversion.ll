target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v34 = alloca [8 x i8], align 8
  %v35 = alloca [8 x i8], align 8
  %v36 = alloca i64, align 8
  store i64 5, ptr %m0, align 8
  %t0 = call ptr @"??$?0_K@NodeID@@QEAA@$$QEA_K@Z"(ptr %v34, ptr %m0)
  %t1 = call ptr @"??$?0AEAUNodeID@@@NodeID@@QEAA@AEAU0@@Z"(ptr %v35, ptr %v34)
  %t2 = call i64 @"??BNodeID@@QEBA_KXZ"(ptr %v35)
  store i64 %t2, ptr %v36, align 8
  %t3 = load i64, ptr %v35, align 8
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i64, ptr %v36, align 8
  %t7 = trunc i64 %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??$?0_K@NodeID@@QEAA@$$QEA_K@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call ptr @"??$Fwd@_K@@YA$$QEA_KAEA_K@Z"(ptr %t2)
  %t4 = load i64, ptr %t3, align 8
  store i64 %t4, ptr %t1, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0_K@NodeID@@QEAA@$$QEA_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUNodeID@@@NodeID@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call ptr @"??$Fwd@AEAUNodeID@@@@YAAEAUNodeID@@AEAU0@@Z"(ptr %t2)
  %t4 = call i64 @"??BNodeID@@QEBA_KXZ"(ptr %t3)
  store i64 %t4, ptr %t1, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAUNodeID@@@NodeID@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i64 @"??BNodeID@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

$"??BNodeID@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Fwd@_K@@YA$$QEA_KAEA_K@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$Fwd@_K@@YA$$QEA_KAEA_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Fwd@AEAUNodeID@@@@YAAEAUNodeID@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$Fwd@AEAUNodeID@@@@YAAEAUNodeID@@AEAU0@@Z" = comdat any


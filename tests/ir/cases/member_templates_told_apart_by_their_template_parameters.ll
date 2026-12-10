target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$All@UA@@UB@@@Q@@QEAAHXZ"(ptr %v52)
  %t1 = call i32 @"??$All@UA@@@Q@@QEAAHXZ"(ptr %v52)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$All@W4EE@@@Q@@QEAAHXZ"(ptr %v52)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$All@H@Q@@QEAAHXZ"(ptr %v52)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$All@UA@@$04@Q@@QEAAHXZ"(ptr %v52)
  %t10 = mul nsw i32 %t9, 1000000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$All@UA@@UB@@@Q@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 2 to i32
  %t1 = add nsw i32 1, %t0
  ret i32 %t1
}

$"??$All@UA@@UB@@@Q@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$All@UA@@@Q@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 1 to i32
  %t1 = add nsw i32 1, %t0
  ret i32 %t1
}

$"??$All@UA@@@Q@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$All@W4EE@@@Q@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 100
}

$"??$All@W4EE@@@Q@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$All@H@Q@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7000
}

$"??$All@H@Q@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$All@UA@@$04@Q@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"??$All@UA@@$04@Q@@QEAAHXZ" = comdat any


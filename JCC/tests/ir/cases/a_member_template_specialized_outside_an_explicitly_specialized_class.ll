target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??$f@H@?$A@D@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 300
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@D@?$A@H@@QEAAHXZ"(ptr %v38)
  %t1 = call i32 @"??$f@D@?$A@PEAH@@QEAAHXZ"(ptr %v39)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$f@D@?$A@D@@QEAAHXZ"(ptr %v40)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$f@H@?$A@D@@QEAAHXZ"(ptr %v40)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$f@D@?$A@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??$f@D@?$A@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@?$A@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4000
}

$"??$f@D@?$A@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@?$A@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 20
}

$"??$f@D@?$A@D@@QEAAHXZ" = comdat any


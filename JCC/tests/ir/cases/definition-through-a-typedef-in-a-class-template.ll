target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@H@L@K@@SAHH@Z"(i32 3)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$g@N@K@@QEAAHN@Z"(ptr %v37, double 0x4035800000000000)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@H@L@K@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$f@H@L@K@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@N@K@@QEAAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v33, align 8
  %t0 = load double, ptr %v33, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$g@N@K@@QEAAHN@Z" = comdat any


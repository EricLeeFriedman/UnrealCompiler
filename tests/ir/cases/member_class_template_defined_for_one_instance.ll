target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$B@D@?$A@H@@QEAAHXZ"(ptr %v30)
  %t1 = call i32 @"??$g@H@?$B@D@?$A@H@@QEAAHH@Z"(ptr %v30, i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?f@?$B@J@?$A@H@@QEAAHXZ"(ptr %v31)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$g@H@?$B@J@?$A@H@@QEAAHH@Z"(ptr %v31, i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?f@?$B@D@?$A@J@@QEAAHXZ"(ptr %v32)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?f@?$B@D@?$A@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 20
}

$"?f@?$B@D@?$A@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$B@D@?$A@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = trunc i64 1 to i32
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v26, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$g@H@?$B@D@?$A@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@J@?$A@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 20
}

$"?f@?$B@J@?$A@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$B@J@?$A@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = trunc i64 4 to i32
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v26, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$g@H@?$B@J@?$A@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@D@?$A@J@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@?$B@D@?$A@J@@QEAAHXZ" = comdat any


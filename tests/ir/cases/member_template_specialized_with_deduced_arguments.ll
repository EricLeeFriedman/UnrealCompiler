target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??$func@H@?$bar@N@@QEAAHPEAH@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
}

define dso_local i32 @"??$func@D@?$bar@N@@QEAAHPEAD@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = add nsw i32 %t2, 9
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [1 x i8], align 1
  %v27 = alloca i32, align 4
  %v28 = alloca i8, align 1
  store i32 1, ptr %v27, align 4
  %t0 = trunc i32 2 to i8
  store i8 %t0, ptr %v28, align 1
  %t1 = call i32 @"??$func@H@?$bar@N@@QEAAHPEAH@Z"(ptr %v26, ptr %v27)
  %t2 = call i32 @"??$func@D@?$bar@N@@QEAAHPEAD@Z"(ptr %v26, ptr %v28)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?plain@?$bar@N@@QEAAHH@Z"(ptr %v26, i32 3)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?plain@?$bar@N@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  ret i32 %t0
}

$"?plain@?$bar@N@@QEAAHH@Z" = comdat any


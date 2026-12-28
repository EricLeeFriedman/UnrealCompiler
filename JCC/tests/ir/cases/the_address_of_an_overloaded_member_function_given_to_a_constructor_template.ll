target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [4 x i8], align 4
  store i32 7, ptr %v38, align 4
  %t0 = call i32 @"?make@Sel@@QEAAHXZ"(ptr %v38)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?make@Sel@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v36 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$?0USel@@@?$TAttribute@H@@QEAA@PEAUSel@@P81@EBAHXZ@Z"(ptr %v36, ptr %t0, ptr @"?Tip@Sel@@QEBAHXZ")
  %t2 = load i32, ptr %v36, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call ptr @"??$?0USel@@@?$TAttribute@H@@QEAA@PEAUSel@@P81@EBAHXZ@Z"(ptr %m0, ptr %t3, ptr @"?Tip@Sel@@QEBAHXZ")
  %t5 = load i32, ptr %m0, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

$"?make@Sel@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Tip@Sel@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Tip@Sel@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0USel@@@?$TAttribute@H@@QEAA@PEAUSel@@P81@EBAHXZ@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load ptr, ptr %v26, align 8
  %t4 = call i32 %t3(ptr %t2)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0USel@@@?$TAttribute@H@@QEAA@PEAUSel@@P81@EBAHXZ@Z" = comdat any


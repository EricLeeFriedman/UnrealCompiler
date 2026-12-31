target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca i32, align 4
  %v31 = alloca [12 x i8], align 4
  store i32 123, ptr %v30, align 4
  store i32 0, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v31, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 0, ptr %t1, align 4
  %t2 = call ptr @"??$sel@$00@?$C@HHH@@QEAAAEAHXZ"(ptr %v31)
  store i32 4, ptr %t2, align 4
  %t3 = load i32, ptr %v30, align 4
  %t4 = call ptr @"??$sel@$0A@@?$C@HHH@@QEAAAEAHXZ"(ptr %v31)
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t3, %t6
  %t8 = call ptr @"??$sel@$00@?$C@HHH@@QEAAAEAHXZ"(ptr %v31)
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10000
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??$sel@$00@?$C@HHH@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$sel@$0A@@?$C@HH@@QEAAAEAHXZ"(ptr %t0)
  ret ptr %t1
}

$"??$sel@$00@?$C@HHH@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$sel@$0A@@?$C@HHH@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"??$sel@$0A@@?$C@HHH@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$sel@$0A@@?$C@HH@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"??$sel@$0A@@?$C@HH@@QEAAAEAHXZ" = comdat any


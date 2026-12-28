target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3PAHA" = dso_local global [3 x i32] zeroinitializer, align 4

@"?ptrs@@3PAPEAHA" = dso_local global [2 x ptr] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0H@?$view@$$CBH@@QEAA@PEAHH@Z"(ptr %v33, ptr @"?arr@@3PAHA", i32 3)
  %t1 = call ptr @"??$?0PEAH@?$view@QEBH@@QEAA@PEAPEAHH@Z"(ptr %v34, ptr @"?ptrs@@3PAPEAHA", i32 2)
  %t2 = call ptr @"??$?0PEAH@?$view@QEAH@@QEAA@PEAPEAHH@Z"(ptr %v35, ptr @"?ptrs@@3PAPEAHA", i32 5)
  %t3 = load i32, ptr %v33, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v34, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v35, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??$?0H@?$view@$$CBH@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0H@?$view@$$CBH@@QEAA@PEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAH@?$view@QEBH@@QEAA@PEAPEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0PEAH@?$view@QEBH@@QEAA@PEAPEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAH@?$view@QEAH@@QEAA@PEAPEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0PEAH@?$view@QEAH@@QEAA@PEAPEAHH@Z" = comdat any


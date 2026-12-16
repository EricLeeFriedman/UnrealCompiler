target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?swap@@YAHAEAUCat@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  store i32 3, ptr %v28, align 4
  store i32 4, ptr %v29, align 4
  %t0 = call ptr @"??0Cat@@QEAA@H@Z"(ptr %v30, i32 1)
  %t1 = call ptr @"??0Cat@@QEAA@H@Z"(ptr %v31, i32 2)
  %t2 = call i32 @"??$swap@K@lib@@YAHAEAK0@Z"(ptr %v28, ptr %v29)
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"?swap@@YAHAEAUCat@@0@Z"(ptr %v30, ptr %v31)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v28, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0Cat@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Cat@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$swap@K@lib@@YAHAEAK0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v14, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v17, align 4
  %t2 = load ptr, ptr %v14, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v13, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v17, align 4
  %t6 = load ptr, ptr %v14, align 8
  store i32 %t5, ptr %t6, align 4
  ret i32 1
}

$"??$swap@K@lib@@YAHAEAK0@Z" = comdat any


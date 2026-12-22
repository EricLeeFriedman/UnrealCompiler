target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca [8 x i8], align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 3, ptr %v19, align 4
  %t0 = getelementptr inbounds i8, ptr %v19, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = call i32 @"?first@Counter@@QEBA@XZ"(ptr %v19)
  store i32 %t1, ptr %v20, align 4
  %t2 = call i32 @"?second@Counter@@QEAA@XZ"(ptr %v19)
  store i32 %t2, ptr %v21, align 4
  %t3 = call ptr @"?both@Counter@@QEAA@XZ"(ptr %v19)
  store i32 9, ptr %t3, align 4
  %t4 = load i32, ptr %v20, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v21, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v19, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?first@Counter@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?first@Counter@@QEBA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?second@Counter@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?second@Counter@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?both@Counter@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?both@Counter@@QEAA@XZ" = comdat any


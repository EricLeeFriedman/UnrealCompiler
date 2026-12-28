target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@@3HA" = dso_local global i32 0, align 4

@"?buf@@3PADA" = dso_local global [16 x i8] zeroinitializer, align 16

@"?buf2@@3PADA" = dso_local global [16 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %t0 = call ptr @"??2P@@SAPEAX_KPEAX@Z"(i64 4, ptr @"?buf@@3PADA")
  %t1 = call ptr @"??0P@@QEAA@XZ"(ptr %t0)
  store ptr %t0, ptr %v29, align 8
  %t2 = call ptr @"??2P@@SAPEAX_KPEAX@Z"(i64 4, ptr @"?buf2@@3PADA")
  %t3 = call ptr @"??0D@@QEAA@XZ"(ptr %t2)
  store ptr %t2, ptr %v30, align 8
  %t4 = load i32, ptr @"?calls@@3HA", align 4
  %t5 = load ptr, ptr %v29, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %v30, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??2P@@SAPEAX_KPEAX@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v17 = alloca i64, align 8
  %v18 = alloca ptr, align 8
  store i64 %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?calls@@3HA", align 4
  %t2 = load ptr, ptr %v18, align 8
  ret ptr %t2
}

$"??2P@@SAPEAX_KPEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0P@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@@QEAA@XZ" = comdat any


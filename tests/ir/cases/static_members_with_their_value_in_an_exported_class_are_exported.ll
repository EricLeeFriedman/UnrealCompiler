target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Bits@Handle@@2IB" = comdat any

@"?Bits@Handle@@2IB" = weak_odr dso_local dllexport constant i32 14, comdat, align 4

$"?Other@Handle@@2HB" = comdat any

@"?Other@Handle@@2HB" = weak_odr dso_local dllexport constant i32 3, comdat, align 4

$"?Counter@Handle@@2HA" = comdat any

@"?Counter@Handle@@2HA" = weak_odr dso_local dllexport global i32 4, comdat, align 4

define dso_local dllexport i32 @"?Get@Handle@@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 1
  %t2 = trunc i16 %t1 to i14
  %t3 = zext i14 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr @"?Z@Plain@@2HB", ptr %v25, align 8
  store ptr @"?Other@Handle@@2HB", ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v26, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i32, ptr @"?Counter@Handle@@2HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define weak_odr dso_local dllexport ptr @"??4Handle@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %this, ptr align 2 %other, i64 2, i1 false)
  ret ptr %this
}

$"??4Handle@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Handle@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %this, ptr align 2 %other, i64 2, i1 false)
  ret ptr %this
}

$"??4Handle@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

$"?Z@Plain@@2HB" = comdat any

@"?Z@Plain@@2HB" = linkonce_odr dso_local constant i32 7, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


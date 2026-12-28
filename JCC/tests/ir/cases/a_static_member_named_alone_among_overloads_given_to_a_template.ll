target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v51 = alloca [8 x i8], align 8
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v51, i8 0, i64 8, i1 false)
  %t0 = call i64 @"?Register@Layout@@SA?AUEntry@@AEAU2@@Z"(ptr %v51)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 3, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  store i32 0, ptr %v53, align 4
  %t1 = load ptr, ptr %v51, align 8
  call void %t1(ptr %v52, ptr %v53)
  %t2 = load i32, ptr %v53, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i64 @"?Register@Layout@@SA?AUEntry@@AEAU2@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call ptr @"??$OnChanged@$$V@Entry@@QEAAAEAU0@P6AXAEAUWidget@@AEAULayout@@@Z@Z"(ptr %t0, ptr @"?OnBoundTextChanged@Layout@@SAXAEAUWidget@@AEAU1@@Z")
  %t2 = load ptr, ptr %v48, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t2, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 8
  ret i64 %t3
}

$"?Register@Layout@@SA?AUEntry@@AEAU2@@Z" = comdat any

define linkonce_odr dso_local void @"?OnBoundTextChanged@Layout@@SAXAEAUWidget@@AEAU1@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @"?OnBoundTextChanged@Layout@@QEAAXXZ"(ptr %t0)
  %t1 = load ptr, ptr %v44, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v45, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"?OnBoundTextChanged@Layout@@SAXAEAUWidget@@AEAU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$OnChanged@$$V@Entry@@QEAAAEAU0@P6AXAEAUWidget@@AEAULayout@@@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$OnChanged@$$V@Entry@@QEAAAEAU0@P6AXAEAUWidget@@AEAULayout@@@Z@Z" = comdat any

define linkonce_odr dso_local void @"?OnBoundTextChanged@Layout@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?OnBoundTextChanged@Layout@@QEAAXXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g1@@3HA" = dso_local global i32 0, align 4

@"?g2@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v40 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0Holder@@QEAA@PEAH@Z"(ptr %v40, ptr @"?g1@@3HA")
  %t1 = call ptr @"??0Holder@@QEAA@PEAH@Z"(ptr %m0, ptr @"?g2@@3HA")
  %t2 = call ptr @"??$?4H$0A@@Handle@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v40, ptr %m0)
  %t3 = load ptr, ptr %v40, align 8
  %t4 = icmp eq ptr %t3, @"?g2@@3HA"
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = call ptr @"??0Handle@@QEAA@PEAH@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Holder@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4H$0A@@Handle@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %v29, align 8
  store ptr null, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?4H$0A@@Handle@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Handle@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Handle@@QEAA@PEAH@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v87 = alloca [8 x i8], align 8
  %v88 = alloca [8 x i8], align 8
  %v89 = alloca ptr, align 8
  %t0 = call ptr @"??0?$W@$$CBUP@@@@QEAA@XZ"(ptr %v87)
  %t1 = call ptr @"??0?$W@$$CBUP@@@@QEAA@XZ"(ptr %v88)
  store ptr null, ptr %v89, align 8
  %t2 = call zeroext i1 @"??$?8$$CBUP@@$$CBU0@@@YA_NAEBU?$W@$$CBUP@@@@0@Z"(ptr %v87, ptr %v88)
  %t3 = load ptr, ptr %v89, align 8
  %t4 = call zeroext i1 @"??$?8$$CBUP@@U0@@@YA_NAEBU?$W@$$CBUP@@@@PEBUP@@@Z"(ptr %v87, ptr %t3)
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 %t2 to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = call zeroext i1 @"??$?8$$CBUP@@$$CBU0@@@YA_NAEBU?$W@$$CBUP@@@@0@Z"(ptr %v87, ptr %v88)
  %t10 = xor i1 %t9, true
  %t11 = xor i1 %t10, true
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 4
  %t14 = add nsw i32 %t8, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0?$W@$$CBUP@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$W@$$CBUP@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8$$CBUP@@$$CBU0@@@YA_NAEBU?$W@$$CBUP@@@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v68, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t1, %t3
  ret i1 %t4
}

$"??$?8$$CBUP@@$$CBU0@@@YA_NAEBU?$W@$$CBUP@@@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8$$CBUP@@U0@@@YA_NAEBU?$W@$$CBUP@@@@PEBUP@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  store ptr %a1, ptr %v74, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v74, align 8
  %t3 = icmp eq ptr %t1, %t2
  ret i1 %t3
}

$"??$?8$$CBUP@@U0@@@YA_NAEBU?$W@$$CBUP@@@@PEBUP@@@Z" = comdat any


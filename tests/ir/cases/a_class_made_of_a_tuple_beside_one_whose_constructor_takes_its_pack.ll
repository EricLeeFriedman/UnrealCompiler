target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Zf@@YAHU?$ZData@UZA@@UZB@@UZC@@@@@Z"(i32 %a0) {
L0:
  %v47 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  ret i32 %t0
}

define dso_local i32 @"?Zf@@YAHU?$ZData@UZB@@UZC@@@@@Z"(i32 %a0) {
L0:
  %v49 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = add nsw i32 100, %t0
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v52 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 2, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 3, ptr %m2, align 4
  %t0 = call ptr @"??$?0UZA@@UZB@@UZC@@@?$Tup@UZA@@UZB@@UZC@@@@QEAA@$$QEAUZA@@$$QEAUZB@@$$QEAUZC@@@Z"(ptr %v52, ptr %m0, ptr %m1, ptr %m2)
  %t1 = call ptr @"??0?$ZData@UZA@@UZB@@UZC@@@@QEAA@AEBU?$Tup@UZA@@UZB@@UZC@@@@@Z"(ptr %m3, ptr %v52)
  %t2 = load i32, ptr %m3, align 4
  %t3 = call i32 @"?Zf@@YAHU?$ZData@UZA@@UZB@@UZC@@@@@Z"(i32 %t2)
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??$?0UZA@@UZB@@UZC@@@?$Tup@UZA@@UZB@@UZC@@@@QEAA@$$QEAUZA@@$$QEAUZB@@$$QEAUZC@@@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  store ptr %a2, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 3 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0UZA@@UZB@@UZC@@@?$Tup@UZA@@UZB@@UZC@@@@QEAA@$$QEAUZA@@$$QEAUZB@@$$QEAUZC@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$ZData@UZA@@UZB@@UZC@@@@QEAA@AEBU?$Tup@UZA@@UZB@@UZC@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$ZData@UZA@@UZB@@UZC@@@@QEAA@AEBU?$Tup@UZA@@UZB@@UZC@@@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


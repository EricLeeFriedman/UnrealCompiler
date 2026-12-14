target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [16 x i8], align 8
  store i32 5, ptr %v52, align 4
  store i32 5, ptr %v53, align 4
  store i32 5, ptr %v54, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 16, i1 false)
  %t0 = call i32 @"??$Wrap@UTBase@@D@@YAHAEBU?$TBase@D@@@Z"(ptr %v52)
  %t1 = call i32 @"??$Wrap@UTDer@@D@@YAHAEBU?$TDer@D@@@Z"(ptr %v53)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$Twice@UTDer@@D@@YAHAEAU?$TDer@D@@@Z"(ptr %v53)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$Wrap@UTBase@@N@@YAHAEBU?$TBase@N@@@Z"(ptr %v54)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$Pair@UTMap2@@F_J@@YAHAEAU?$TMap2@F_J@@@Z"(ptr %v55)
  %t11 = mul nsw i32 %t10, 100000000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$Wrap@UTBase@@D@@YAHAEBU?$TBase@D@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call i32 @"?Get@?$TBase@D@@QEBAHXZ"(ptr %t0)
  %t2 = trunc i64 1 to i32
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$Wrap@UTBase@@D@@YAHAEBU?$TBase@D@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Wrap@UTDer@@D@@YAHAEBU?$TDer@D@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call i32 @"?Get@?$TBase@D@@QEBAHXZ"(ptr %t0)
  %t2 = trunc i64 1 to i32
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$Wrap@UTDer@@D@@YAHAEBU?$TDer@D@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Twice@UTDer@@D@@YAHAEAU?$TDer@D@@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = call i32 @"?Twice@?$TDer@D@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$Twice@UTDer@@D@@YAHAEAU?$TDer@D@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Wrap@UTBase@@N@@YAHAEBU?$TBase@N@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call i32 @"?Get@?$TBase@N@@QEBAHXZ"(ptr %t0)
  %t2 = trunc i64 8 to i32
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$Wrap@UTBase@@N@@YAHAEBU?$TBase@N@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Pair@UTMap2@@F_J@@YAHAEAU?$TMap2@F_J@@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = trunc i64 2 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Pair@UTMap2@@F_J@@YAHAEAU?$TMap2@F_J@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$TBase@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?Get@?$TBase@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Twice@?$TDer@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?Get@?$TBase@D@@QEBAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?Twice@?$TDer@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$TBase@N@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?Get@?$TBase@N@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


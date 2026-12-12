target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 1, ptr %v39, align 4
  %t0 = call i32 @"?f@V@@QEAAHAEBU1@@Z"(ptr %v39, ptr %v39)
  %t1 = call i32 @"??HV@@QEAAHAEBU0@@Z"(ptr %v39, ptr %v39)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??GV@@QEAAHAEBU0@@Z"(ptr %v39, ptr %v39)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??RV@@QEAAHAEBU0@@Z"(ptr %v39, ptr %v39)
  %t8 = mul nsw i32 %t7, 1000000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?f@V@@QEAAHAEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v18, align 8
  %t2 = call i32 @"??$f@UV@@@V@@QEAAHAEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = add nsw i32 %t2, 10
  ret i32 %t3
}

$"?f@V@@QEAAHAEBU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??HV@@QEAAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = call i32 @"??$?HUV@@@V@@QEAAHAEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = add nsw i32 %t2, 20
  ret i32 %t3
}

$"??HV@@QEAAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??GV@@QEAAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = call i32 @"??$?GUV@@@V@@QEAAHAEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = add nsw i32 %t2, 30
  ret i32 %t3
}

$"??GV@@QEAAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??RV@@QEAAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v36, align 8
  %t2 = call i32 @"??$?RUV@@@V@@QEAAHAEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = add nsw i32 %t2, 40
  ret i32 %t3
}

$"??RV@@QEAAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UV@@@V@@QEAAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  ret i32 1
}

$"??$f@UV@@@V@@QEAAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HUV@@@V@@QEAAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 2
}

$"??$?HUV@@@V@@QEAAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?GUV@@@V@@QEAAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 3
}

$"??$?GUV@@@V@@QEAAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RUV@@@V@@QEAAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  ret i32 4
}

$"??$?RUV@@@V@@QEAAHAEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


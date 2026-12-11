target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v66 = alloca [4 x i8], align 4
  store i32 0, ptr %v66, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = call ptr @"??$?4UNeg@@@?$Block@H@@QEAAAEAU0@AEBU?$DenseBase@UNeg@@@@@Z"(ptr %v66, ptr %m0)
  %t1 = load i32, ptr %v66, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??$?4UNeg@@@?$Block@H@@QEAAAEAU0@AEBU?$DenseBase@UNeg@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v59, align 8
  %t2 = call ptr @"?derived@?$EigenBase@UNeg@@@@QEBAAEBUNeg@@XZ"(ptr %t1)
  %t3 = call ptr @"??$?4UNeg@@@?$BlockImpl@HUDense@@@@QEAAAEAU0@AEBU?$DenseBase@UNeg@@@@@Z"(ptr %t0, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?4UNeg@@@?$Block@H@@QEAAAEAU0@AEBU?$DenseBase@UNeg@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?derived@?$EigenBase@UNeg@@@@QEBAAEBUNeg@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?derived@?$EigenBase@UNeg@@@@QEBAAEBUNeg@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?4UNeg@@@?$BlockImpl@HUDense@@@@QEAAAEAU0@AEBU?$DenseBase@UNeg@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v47, align 8
  %t2 = call ptr @"?derived@?$EigenBase@UNeg@@@@QEBAAEBUNeg@@XZ"(ptr %t1)
  %t3 = call ptr @"??$?4UNeg@@@?$DenseBase@U?$Block@H@@@@QEAAAEAU?$Block@H@@AEBU?$DenseBase@UNeg@@@@@Z"(ptr %t0, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = call ptr @"?derived@?$EigenBase@U?$Block@H@@@@QEAAAEAU?$Block@H@@XZ"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?4UNeg@@@?$BlockImpl@HUDense@@@@QEAAAEAU0@AEBU?$DenseBase@UNeg@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4UNeg@@@?$DenseBase@U?$Block@H@@@@QEAAAEAU?$Block@H@@AEBU?$DenseBase@UNeg@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call ptr @"?derived@?$EigenBase@UNeg@@@@QEBAAEBUNeg@@XZ"(ptr %t0)
  %t2 = call i32 @"?get@Neg@@QEBAHXZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call ptr @"?derived@?$EigenBase@U?$Block@H@@@@QEAAAEAU?$Block@H@@XZ"(ptr %t3)
  store i32 %t2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call ptr @"?derived@?$EigenBase@U?$Block@H@@@@QEAAAEAU?$Block@H@@XZ"(ptr %t5)
  ret ptr %t6
}

$"??$?4UNeg@@@?$DenseBase@U?$Block@H@@@@QEAAAEAU?$Block@H@@AEBU?$DenseBase@UNeg@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?derived@?$EigenBase@U?$Block@H@@@@QEAAAEAU?$Block@H@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?derived@?$EigenBase@U?$Block@H@@@@QEAAAEAU?$Block@H@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Neg@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 7
  ret i32 %t0
}

$"?get@Neg@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


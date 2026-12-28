target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  store i32 3, ptr %v75, align 4
  store ptr %v75, ptr %v76, align 8
  %t0 = call ptr @"??$?0AEAPEBUA1@@@?$NN@PEBUA1@@@@QEAA@AEAPEBUA1@@@Z"(ptr %m0, ptr %v76)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"?R@@YAHU?$NN@PEBUA1@@@@@Z"(i64 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$?0AEAPEBUA1@@@?$NN@PEBUA1@@@@QEAA@AEAPEBUA1@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0AEAPEBUA1@@@?$NN@PEBUA1@@@@QEAA@AEAPEBUA1@@@Z" = comdat any

define internal i32 @"?R@@YAHU?$NN@PEBUA1@@@@@Z"(i64 %a0) {
L0:
  %v70 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v70, align 8
  ret i32 1
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


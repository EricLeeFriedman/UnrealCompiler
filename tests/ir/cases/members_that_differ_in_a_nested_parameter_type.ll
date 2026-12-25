target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca [4 x i8], align 4
  store i32 0, ptr %v36, align 4
  %t0 = call i32 @"?tb@?$X@H@@QEAAHAEAUL@@@Z"(ptr %v35, ptr %v36)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?tb@?$X@H@@QEAAHAEAUL@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$in@U?$X@H@@@?$X@H@@SAHUQ0@0@AEAU0@@Z"(i8 %t1, ptr %t0)
  ret i32 %t2
}

$"?tb@?$X@H@@QEAAHAEAUL@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in@U?$X@H@@@?$X@H@@SAHUQ0@0@AEAU0@@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v23 = alloca [1 x i8], align 1
  %v24 = alloca ptr, align 8
  store i8 %a0, ptr %v23, align 1
  store ptr %a1, ptr %v24, align 8
  ret i32 1
}

$"??$in@U?$X@H@@@?$X@H@@SAHUQ0@0@AEAU0@@Z" = comdat any


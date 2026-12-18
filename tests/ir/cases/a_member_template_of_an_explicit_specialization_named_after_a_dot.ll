target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  store i32 5, ptr %v33, align 4
  %t0 = call i32 @"??$f@H@@YAHAEAV?$M@UA@@@@@Z"(ptr %v33)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHAEAV?$M@UA@@@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call ptr @"??$GetData@H@?$M@UA@@@@QEAAPEAHXZ"(ptr %t0)
  store ptr %t1, ptr %v31, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$f@H@@YAHAEAV?$M@UA@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$GetData@H@?$M@UA@@@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$GetData@H@?$M@UA@@@@QEAAPEAHXZ" = comdat any


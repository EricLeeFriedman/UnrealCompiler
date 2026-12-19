target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$Pair@HH@@QEAA@HH@Z"(ptr %v58, i32 3, i32 4)
  %t1 = call i32 @"??$sum@AEAU?$Pair@HH@@@@YAHAEAU?$Pair@HH@@@Z"(ptr %v58)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0?$Pair@HH@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  store i32 %a1, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v50, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v51, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Pair@HH@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@AEAU?$Pair@HH@@@@YAHAEAU?$Pair@HH@@@Z"(ptr %a0) comdat {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v54, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$sum@AEAU?$Pair@HH@@@@YAHAEAU?$Pair@HH@@@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 7, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 16, i1 false)
  store ptr %v55, ptr %v56, align 8
  %t1 = getelementptr inbounds i8, ptr %v56, i64 8
  store ptr %v54, ptr %t1, align 8
  %t2 = call ptr @"??$GetPtr@UDer@@@?$Inst@UBase@@@@QEBAPEBUDer@@XZ"(ptr %v56)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??$GetPtr@UDer@@@?$Inst@UBase@@@@QEBAPEBUDer@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?GetScript@?$Inst@UBase@@@@QEBAPEBUS@@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call ptr @"?GetMemory@?$Inst@UBase@@@@QEBAPEBEXZ"(ptr %t2)
  %t4 = call ptr @"??$Ptr@UDer@@UBase@@@@YAPEBUDer@@PEBUS@@PEBX@Z"(ptr %t1, ptr %t3)
  ret ptr %t4
}

$"??$GetPtr@UDer@@@?$Inst@UBase@@@@QEBAPEBUDer@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?GetScript@?$Inst@UBase@@@@QEBAPEBUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?GetScript@?$Inst@UBase@@@@QEBAPEBUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?GetMemory@?$Inst@UBase@@@@QEBAPEBEXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?GetMemory@?$Inst@UBase@@@@QEBAPEBEXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Ptr@UDer@@UBase@@@@YAPEBUDer@@PEBUS@@PEBX@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = call ptr @"??$Ptr@UDer@@UBase@@@@YAPEAUDer@@PEBUS@@PEAX@Z"(ptr %t0, ptr %t1)
  ret ptr %t2
}

$"??$Ptr@UDer@@UBase@@@@YAPEBUDer@@PEBUS@@PEBX@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Ptr@UDer@@UBase@@@@YAPEAUDer@@PEBUS@@PEAX@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret ptr %t0
}

$"??$Ptr@UDer@@UBase@@@@YAPEAUDer@@PEBUS@@PEAX@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


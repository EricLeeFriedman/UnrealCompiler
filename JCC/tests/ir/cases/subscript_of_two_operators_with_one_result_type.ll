target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Slot@@YA?AUFSlotArguments@@XZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v39, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [8 x i8], align 8
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 4, ptr %v41, align 4
  %t0 = call ptr @"??0?$TRef@USWidget@@@@QEAA@PEAUSWidget@@@Z"(ptr %v42, ptr %v41)
  %t1 = call i32 @"?Slot@@YA?AUFSlotArguments@@XZ"()
  store i32 %t1, ptr %v43, align 4
  %t2 = call ptr @"?Padding@FSlotArguments@@QEAAAEAU1@H@Z"(ptr %v43, i32 1)
  %t3 = call ptr @"??AFSlotArguments@@QEAAAEAU0@AEBU?$TRef@USWidget@@@@@Z"(ptr %t2, ptr %v42)
  %t4 = load i32, ptr %v43, align 4
  store i32 %t4, ptr %v44, align 4
  %t5 = load i32, ptr %v44, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = call i32 @"?Slot@@YA?AUFSlotArguments@@XZ"()
  store i32 %t7, ptr %m0, align 4
  %t8 = call ptr @"??0?$TRef@USWidget@@@@QEAA@PEAUSWidget@@@Z"(ptr %m1, ptr %v41)
  %t9 = call ptr @"??AFSlotArguments@@QEAAAEAU0@$$QEAU?$TRef@USWidget@@@@@Z"(ptr %m0, ptr %m1)
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0?$TRef@USWidget@@@@QEAA@PEAUSWidget@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TRef@USWidget@@@@QEAA@PEAUSWidget@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Padding@FSlotArguments@@QEAAAEAU1@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"?Padding@FSlotArguments@@QEAAAEAU1@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??AFSlotArguments@@QEAAAEAU0@AEBU?$TRef@USWidget@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??AFSlotArguments@@QEAAAEAU0@AEBU?$TRef@USWidget@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??AFSlotArguments@@QEAAAEAU0@$$QEAU?$TRef@USWidget@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??AFSlotArguments@@QEAAAEAU0@$$QEAU?$TRef@USWidget@@@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


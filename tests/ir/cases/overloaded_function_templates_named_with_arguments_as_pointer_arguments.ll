target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??$?0$04@Action@@QEAA@P6AHAEBUInfo@@@Z1AEAY04$$CBD@Z"(ptr @"?Registered@@3UAction@@A", ptr @"??$Reg@UNode@@X@@YAHAEBUInfo@@@Z", ptr @"??$Unreg@UNode@@@@YAHAEBUInfo@@@Z", ptr @.str.0)
  ret void
}

@"?Registered@@3UAction@@A" = internal global [24 x i8] zeroinitializer, align 8

define dso_local i32 @"?pick@@YAHP6AHAEBUInfo@@@ZH@Z"(ptr %a0, i32 %a1) {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %v64 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v61, align 8
  store i32 %a1, ptr %v62, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v62, align 4
  store i32 %t0, ptr %v64, align 4
  %t1 = load ptr, ptr %v61, align 8
  %t2 = call i32 %t1(ptr %v64)
  ret i32 %t2
}

define dso_local i32 @"?pick@@YAHP6AHAEBUInfo@@@ZPEBD@Z"(ptr %a0, ptr %a1) {
L0:
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v68 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v65, align 8
  store ptr %a1, ptr %v66, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  store i32 7, ptr %v68, align 4
  %t0 = load ptr, ptr %v65, align 8
  %t1 = call i32 %t0(ptr %v68)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v74 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 4, i1 false)
  store i32 5, ptr %v74, align 4
  %t0 = load ptr, ptr @"?Registered@@3UAction@@A", align 8
  %t1 = call i32 %t0(ptr %v74)
  %t2 = getelementptr inbounds i8, ptr @"?Registered@@3UAction@@A", i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %v74)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  %t7 = getelementptr inbounds i8, ptr @"?Registered@@3UAction@@A", i64 16
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t6, %t9
  %t11 = call i32 @"?pick@@YAHP6AHAEBUInfo@@@ZH@Z"(ptr @"??$Reg@UNode@@X@@YAHAEBUInfo@@@Z", i32 3)
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?pick@@YAHP6AHAEBUInfo@@@ZPEBD@Z"(ptr @"??$Unreg@UNode@@@@YAHAEBUInfo@@@Z", ptr @.str.1)
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$Unreg@UNode@@@@YAHAEBUInfo@@@Z"(ptr %a0) comdat {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

$"??$Unreg@UNode@@@@YAHAEBUInfo@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Reg@UNode@@X@@YAHAEBUInfo@@@Z"(ptr %a0) comdat {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t3, 12
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$Reg@UNode@@X@@YAHAEBUInfo@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$04@Action@@QEAA@P6AHAEBUInfo@@@Z1AEAY04$$CBD@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  store ptr %a2, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = call ptr @"??0Action@@QEAA@P6AHAEBUInfo@@@Z1@Z"(ptr %t0, ptr %t2, ptr %t1)
  %t4 = trunc i64 5 to i32
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  store i32 %t4, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0$04@Action@@QEAA@P6AHAEBUInfo@@@Z1AEAY04$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Action@@QEAA@P6AHAEBUInfo@@@Z1@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v25, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Action@@QEAA@P6AHAEBUInfo@@@Z1@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [5 x i8] c"Node\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


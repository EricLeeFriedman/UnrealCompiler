target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHAEAY02$$CB_W@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  call void @"??$mk@_W@@YA?AU?$View@_W@@PEB_WH@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %t0, i32 2)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@@YAHAEAY02$$CB_W@Z"(ptr @.str.0)
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$mk@_W@@YA?AU?$View@_W@@PEB_WH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i32 %a1) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %a0, ptr %v34, align 8
  store i32 %a1, ptr %v35, align 4
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %v35, align 4
  %t2 = call ptr @"??0?$View@_W@@QEAA@PEB_WH@Z"(ptr %ret, ptr %t0, i32 %t1)
  ret void
}

$"??$mk@_W@@YA?AU?$View@_W@@PEB_WH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@_W@@QEAA@PEB_WH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v18, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$View@_W@@QEAA@PEB_WH@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i16] [i16 97, i16 98, i16 0], align 2


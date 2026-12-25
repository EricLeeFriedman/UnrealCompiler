target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?h@@YA?AUS@@PEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?h@@YA?AUS@@PEAD@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0SR@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.0)
  %t1 = call i32 @"??$f@US@@PEAH@@YAHP6A?AUS@@PEAH@ZUSR@@@Z"(ptr @"?h@@YA?AUS@@PEAH@Z", ptr %m0)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0SR@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0SR@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@US@@PEAH@@YAHP6A?AUS@@PEAH@ZUSR@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 2, %t2
  ret i32 %t3
}

$"??$f@US@@PEAH@@YAHP6A?AUS@@PEAH@ZUSR@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


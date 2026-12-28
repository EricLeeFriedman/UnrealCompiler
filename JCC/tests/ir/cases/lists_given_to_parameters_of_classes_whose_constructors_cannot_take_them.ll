target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 0, ptr %v59, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store ptr null, ptr %v61, align 8
  %t0 = call ptr @"??$?0AEBUStr@@AEAPEAVFArchive@@@?$Tup@UStr@@PEAVFArchive@@@@QEAA@AEBUStr@@AEAPEAVFArchive@@@Z"(ptr %m0, ptr %v60, ptr %v61)
  call void @"?Add@Map@@QEAAX$$QEAU?$Tup@UStr@@PEAVFArchive@@@@@Z"(ptr %v59, ptr %m0)
  %t1 = load i32, ptr %v59, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??$?0AEBUStr@@AEAPEAVFArchive@@@?$Tup@UStr@@PEAVFArchive@@@@QEAA@AEBUStr@@AEAPEAVFArchive@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load ptr, ptr %t5, align 8
  store ptr %t6, ptr %t4, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0AEBUStr@@AEAPEAVFArchive@@@?$Tup@UStr@@PEAVFArchive@@@@QEAA@AEBUStr@@AEAPEAVFArchive@@@Z" = comdat any

define linkonce_odr dso_local void @"?Add@Map@@QEAAX$$QEAU?$Tup@UStr@@PEAVFArchive@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t0, align 4
  ret void
}

$"?Add@Map@@QEAAX$$QEAU?$Tup@UStr@@PEAVFArchive@@@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


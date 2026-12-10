target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v34 = alloca [64 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v34, i8 0, i64 64, i1 false)
  call void @"??$Alloc@_J$00@Buf@@QEAA?AU?$View@_J@@H@Z"(ptr %v34, ptr sret([16 x i8]) align 8 %m0, i32 3)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$Alloc@_J$00@Buf@@QEAA?AU?$View@_J@@H@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  ret void
}

$"??$Alloc@_J$00@Buf@@QEAA?AU?$View@_J@@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


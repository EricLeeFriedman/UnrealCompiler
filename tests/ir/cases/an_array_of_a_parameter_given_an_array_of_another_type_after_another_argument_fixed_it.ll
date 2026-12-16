target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca [3 x i8], align 1
  %v45 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v44, i8 0, i64 3, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v45, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??5?$Sstream@DUTraits@@@@QEAAAEAU0@PEAE@Z"(ptr %v43, ptr %v44)
  %t1 = call ptr @"??$?5DUTraits@@$03@@YAAEAU?$Basic@DUTraits@@@@AEAU0@AEAY03D@Z"(ptr %t0, ptr %v45)
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %v44, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = zext i8 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %v45, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??5?$Sstream@DUTraits@@@@QEAAAEAU0@PEAE@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = trunc i32 7 to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??5?$Sstream@DUTraits@@@@QEAAAEAU0@PEAE@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?5DUTraits@@$03@@YAAEAU?$Basic@DUTraits@@@@AEAU0@AEAY03D@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = trunc i32 4 to i8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store i8 %t0, ptr %t3, align 1
  %t4 = load ptr, ptr %v38, align 8
  ret ptr %t4
}

$"??$?5DUTraits@@$03@@YAAEAU?$Basic@DUTraits@@@@AEAU0@AEAY03D@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


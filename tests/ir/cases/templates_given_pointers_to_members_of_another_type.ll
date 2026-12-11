target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 4, i1 false)
  store i32 0, ptr %v67, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %m2, align 4
  %t3 = call ptr @"??$Arg@ULabelColumn@@@Fmt@@QEAAAEAU0@UFString@@PEQLabelColumn@@U1@UFArgValue@@UFName@@@Z"(ptr %v67, i32 %t0, i32 0, i32 %t1, i32 %t2)
  %t4 = load i32, ptr %v67, align 4
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??$Arg@ULabelColumn@@@Fmt@@QEAAAEAU0@UFString@@PEQLabelColumn@@U1@UFArgValue@@UFName@@@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca i32, align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  store i32 %a1, ptr %v54, align 4
  store i32 %a2, ptr %v55, align 4
  store i32 %a3, ptr %v56, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$Arg@ULabelColumn@@@Fmt@@QEAAAEAU0@UFString@@PEQLabelColumn@@U1@UFArgValue@@UFName@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


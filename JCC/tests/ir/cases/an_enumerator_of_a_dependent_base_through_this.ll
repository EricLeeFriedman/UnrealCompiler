target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$NetChunked@N$03@@QEAA@H@Z"(ptr %v29, i32 9)
  %t1 = getelementptr inbounds i8, ptr %v29, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0?$NetChunked@N$03@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 4
  %t7 = sub nsw i32 %t6, 1
  %t8 = sdiv i32 %t7, 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  store i32 %t8, ptr %t10, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0?$NetChunked@N$03@@QEAA@H@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$g@HDH@?$W@H@@QEAAHPEAU?$Fn@$$A6AHDH@Z@@@Z"(ptr %m0, ptr null)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$g@HDH@?$W@H@@QEAAHPEAU?$Fn@$$A6AHDH@Z@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = trunc i32 1 to i8
  %t1 = call i32 @"??RL@?1???$g@HDH@?$W@H@@QEAAHPEAU?$Fn@$$A6AHDH@Z@@@Z@QEAAHDH@Z"(ptr %m0, i8 %t0, i32 2)
  ret i32 %t1
}

$"??$g@HDH@?$W@H@@QEAAHPEAU?$Fn@$$A6AHDH@Z@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??RL@?1???$g@HDH@?$W@H@@QEAAHPEAU?$Fn@$$A6AHDH@Z@@@Z@QEAAHDH@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i8, align 1
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v36, align 1
  store i32 %a1, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 4, %t2
  %t4 = add i64 %t3, 2
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??RL@?1???$g@HDH@?$W@H@@QEAAHPEAU?$Fn@$$A6AHDH@Z@@@Z@QEAAHDH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


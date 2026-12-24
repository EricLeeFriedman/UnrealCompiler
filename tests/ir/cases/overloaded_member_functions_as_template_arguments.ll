target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v50 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 5, ptr %v50, align 4
  %t0 = call i32 @"?go@?$Walk@UN@@$1?items@Mod@@QEAAPEAU1@XZ@@QEAAHAEAUMod@@@Z"(ptr %m0, ptr %v50)
  %t1 = call i32 @"?go@?$Call@H$1?count@Mod@@QEAAHH@Z@@QEAAHAEAUMod@@H@Z"(ptr %m1, ptr %v50, i32 7)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$of_const@$1?count@Mod@@QEBAHXZ@@YAHAEBUMod@@@Z"(ptr %v50)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$of_plain@$1?count@Mod@@QEAAHXZ@@YAHAEAUMod@@@Z"(ptr %v50)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?go@?$Walk@UN@@$1?items@Mod@@QEAAPEAU1@XZ@@QEAAHAEAUMod@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"?items@Mod@@QEAAPEAUN@@XZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?go@?$Walk@UN@@$1?items@Mod@@QEAAPEAU1@XZ@@QEAAHAEAUMod@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Call@H$1?count@Mod@@QEAAHH@Z@@QEAAHAEAUMod@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store i32 %a1, ptr %v39, align 4
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %v39, align 4
  %t2 = call i32 @"?count@Mod@@QEAAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?go@?$Call@H$1?count@Mod@@QEAAHH@Z@@QEAAHAEAUMod@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of_const@$1?count@Mod@@QEBAHXZ@@YAHAEBUMod@@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = call i32 @"?count@Mod@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$of_const@$1?count@Mod@@QEBAHXZ@@YAHAEBUMod@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of_plain@$1?count@Mod@@QEAAHXZ@@YAHAEAUMod@@@Z"(ptr %a0) comdat {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call i32 @"?count@Mod@@QEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$of_plain@$1?count@Mod@@QEAAHXZ@@YAHAEAUMod@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?items@Mod@@QEAAPEAUN@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?items@Mod@@QEAAPEAUN@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?count@Mod@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?count@Mod@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?count@Mod@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?count@Mod@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@Mod@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?count@Mod@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Other@Test@@YAHAEAUBP@@@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret i32 10
}

define dso_local i32 @"?Get@Inner@Scope@@YAHAEAUBP@@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call i32 @"?PrintOf@?A0x74C3D617@Scope@@YAHAEAUBP@@PEBD@Z"(ptr %t0, ptr @.str.0)
  %t2 = mul nsw i32 %t1, 100
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 0, ptr %v35, align 4
  %t0 = call i32 @"?Define@Spec@Scope@@QEAAHAEAUBP@@@Z"(ptr %v36, ptr %v35)
  %t1 = call i32 @"?Get@Inner@Scope@@YAHAEAUBP@@@Z"(ptr %v35)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"?PrintOf@?A0x74C3D617@Scope@@YAHAEAUBP@@PEBD@Z"(ptr %a0, ptr %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  ret i32 2
}

define linkonce_odr dso_local i32 @"?Define@Spec@Scope@@QEAAHAEAUBP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call i32 @"?PrintOf@?A0x74C3D617@Scope@@YAHAEAUBP@@PEBD@Z"(ptr %t0, ptr @.str.1)
  %t2 = load ptr, ptr %v28, align 8
  %t3 = call i32 @"?Other@Test@@YAHAEAUBP@@@Z"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?Define@Spec@Scope@@QEAAHAEAUBP@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


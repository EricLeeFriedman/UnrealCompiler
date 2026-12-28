target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?Get@Data@@QEBAXPEAH@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load ptr, ptr %v17, align 8
  store i32 %t2, ptr %t3, align 4
  ret void
}

define dso_local ptr @"?pick@@YAP6AXPEAH@ZXZ"() {
L0:
  ret ptr null
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 4, i1 false)
  store i32 4, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  call void @"?Get@Data@@QEBAXPEAH@Z"(ptr %v22, ptr %v23)
  %t0 = load i32, ptr %v23, align 4
  %t1 = call i32 @"?Count@Data@@QEBA?BHXZ"(ptr %v22)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call ptr @"?pick@@YAP6AXPEAH@ZXZ"()
  %t4 = icmp eq ptr %t3, null
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?Count@Data@@QEBA?BHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Count@Data@@QEBA?BHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


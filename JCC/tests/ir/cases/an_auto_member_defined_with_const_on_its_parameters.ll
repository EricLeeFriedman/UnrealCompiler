target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@B@@QEAA@US@@H@Z"(ptr %this, i32 %a0, i32 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [4 x i8], align 4
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v21, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?g@B@@QEAAHXZ"(ptr %this) {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?f@B@@QEAA@US@@H@Z"(ptr %t0, i32 %t1, i32 4)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@B@@QEAAHXZ"(ptr %v25)
  ret i32 %t0
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


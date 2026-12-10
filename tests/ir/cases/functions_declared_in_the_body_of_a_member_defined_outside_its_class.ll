target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Shared@N@@3HA" = dso_local global i32 5, align 4

define dso_local i32 @"?Init@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?Deep@N@@YAHXZ"() {
L0:
  ret i32 4
}

define dso_local i32 @"?g@L@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?Init@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?k@M@N@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?Deep@N@@YAHXZ"()
  %t1 = load i32, ptr @"?Shared@N@@3HA", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = call i32 @"?g@L@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t2 = call i32 @"?k@M@N@@QEAAHXZ"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


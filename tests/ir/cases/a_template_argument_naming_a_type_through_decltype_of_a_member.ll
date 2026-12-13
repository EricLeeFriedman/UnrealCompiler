target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [8 x i8], align 8
  %t0 = call i32 @"?Max@RF@@QEAAHXZ"(ptr %v31)
  %t1 = call i32 @"?Local@RF@@QEAAHXZ"(ptr %v31)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?Size@RF@@QEAAHXZ"(ptr %v31)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?Max@RF@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i16 @"?max@?$Lim@G@@SAGXZ"()
  %t1 = zext i16 %t0 to i32
  ret i32 %t1
}

$"?Max@RF@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Local@RF@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [2 x i8], align 2
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 2 %v29, i8 0, i64 2, i1 false)
  %t0 = trunc i32 7 to i16
  store i16 %t0, ptr %v29, align 2
  %t1 = load i16, ptr %v29, align 2
  %t2 = zext i16 %t1 to i32
  ret i32 %t2
}

$"?Local@RF@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Size@RF@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"?Size@RF@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i16 @"?max@?$Lim@G@@SAGXZ"() comdat {
L0:
  %t0 = trunc i32 0 to i16
  %t1 = zext i16 %t0 to i32
  %t2 = xor i32 %t1, -1
  %t3 = trunc i32 %t2 to i16
  ret i16 %t3
}

$"?max@?$Lim@G@@SAGXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


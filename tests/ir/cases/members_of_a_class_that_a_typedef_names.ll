target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f@F@@QEAAXXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

define dso_local void @"?f@0@QEAAXXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v39 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  call void @"?f@F@@QEAAXXZ"(ptr %v39)
  call void @"?f@0@QEAAXXZ"(ptr %v40)
  %t0 = call i32 @"?g@F@@QEAAHXZ"(ptr %v39)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t1 = call i32 @"?foo@?$y@Ux@@@@QEAAHXZ"(ptr %m0)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?g@F@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?g@F@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?foo@?$y@Ux@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?bar@?$vector@Us@?$y@Ux@@@@@@QEAAAEAUs@?$y@Ux@@@@XZ"(ptr %t0)
  %t2 = call i32 @"?foo@x@@QEAAHXZ"(ptr %t1)
  ret i32 %t2
}

$"?foo@?$y@Ux@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?bar@?$vector@Us@?$y@Ux@@@@@@QEAAAEAUs@?$y@Ux@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?a@?1??bar@?$vector@Us@?$y@Ux@@@@@@QEAAAEAUs@?$y@Ux@@@@XZ@4U34@A"
}

$"?bar@?$vector@Us@?$y@Ux@@@@@@QEAAAEAUs@?$y@Ux@@@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?foo@x@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?foo@x@@QEAAHXZ" = comdat any

$"?a@?1??bar@?$vector@Us@?$y@Ux@@@@@@QEAAAEAUs@?$y@Ux@@@@XZ@4U34@A" = comdat any

@"?a@?1??bar@?$vector@Us@?$y@Ux@@@@@@QEAAAEAUs@?$y@Ux@@@@XZ@4U34@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


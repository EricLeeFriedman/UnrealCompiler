target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?u1@n0@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?u2@n0@@YAHXZ"() {
L0:
  %v31 = alloca [1 x i8], align 1
  ret i32 2
}

define dso_local i32 @"?u3@n0@@YAHPEAUR1@1@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = icmp eq i32 0, 0
  %t1 = zext i1 %t0 to i32
  %t2 = add nsw i32 1, %t1
  ret i32 %t2
}

define dso_local i32 @"?u6@n0@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?u7@n0@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?g@?$Tm@H@n0@@QEAAHXZ"(ptr %v43)
  %t1 = add nsw i32 %t0, 1
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?u8@n0@@YAHXZ"() {
L0:
  %v54 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@?$Td@H@n0@@QEAAHXZ"(ptr %v54)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca i32, align 4
  store i32 7, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = and i32 %t0, 2147483647
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?g@?$Tm@H@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = add nsw i32 2, 2
  ret i32 %t0
}

$"?g@?$Tm@H@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$Td@H@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?g@?$Td@H@n0@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


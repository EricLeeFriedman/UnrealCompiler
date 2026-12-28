target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca [4 x i8], align 4
  %v21 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 4, i1 false)
  store i32 7, ptr %v20, align 4
  call void @"??CIt@@QEBA@XZ"(ptr %v20, ptr sret([4 x i8]) align 4 %v21)
  %t0 = call ptr @"??CProxy@?1???CIt@@QEBA@XZ@QEBAPEBHXZ"(ptr %v21)
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 4
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

define linkonce_odr dso_local void @"??CIt@@QEBA@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"??CIt@@QEBA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??CProxy@?1???CIt@@QEBA@XZ@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??CProxy@?1???CIt@@QEBA@XZ@QEBAPEBHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


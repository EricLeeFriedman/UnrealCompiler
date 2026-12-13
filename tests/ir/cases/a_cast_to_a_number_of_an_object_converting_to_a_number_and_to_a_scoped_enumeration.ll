target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v23 = alloca [1 x i8], align 1
  %v24 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v23, i8 0, i64 1, i1 false)
  store ptr %v23, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  call void @"?Get@S@@QEBA?AUId@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  %t1 = call i32 @"??BId@@QEBAIXZ"(ptr %m0)
  ret i32 %t1
}

define linkonce_odr dso_local void @"?Get@S@@QEBA?AUId@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 5, ptr %ret, align 4
  ret void
}

$"?Get@S@@QEBA?AUId@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BId@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add i32 %t1, 10
  ret i32 %t2
}

$"??BId@@QEBAIXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


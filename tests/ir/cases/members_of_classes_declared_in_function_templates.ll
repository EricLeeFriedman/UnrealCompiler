target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@@YAHH@Z"(i32 5)
  %t1 = sext i32 7 to i64
  %t2 = call i32 @"??$f@_J@@YAH_J@Z"(i64 %t1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  %v20 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v12, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v12, align 4
  store i32 %t0, ptr %v20, align 4
  %t1 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = call i32 @"?sum@Local@?1???$f@H@@YAHH@Z@QEBAHXZ"(ptr %v20)
  ret i32 %t2
}

$"??$f@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@_J@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca i64, align 8
  %v20 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v20, i8 0, i64 16, i1 false)
  %t0 = load i64, ptr %v12, align 8
  store i64 %t0, ptr %v20, align 8
  %t1 = getelementptr inbounds i8, ptr %v20, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = call i32 @"?sum@Local@?1???$f@_J@@YAH_J@Z@QEBAHXZ"(ptr %v20)
  ret i32 %t2
}

$"??$f@_J@@YAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@Local@?1???$f@H@@YAHH@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?sum@Local@?1???$f@H@@YAHH@Z@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@Local@?1???$f@_J@@YAH_J@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?sum@Local@?1???$f@_J@@YAH_J@Z@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


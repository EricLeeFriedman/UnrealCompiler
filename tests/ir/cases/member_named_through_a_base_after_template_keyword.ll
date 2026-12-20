target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v34, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$fn@H@@YAHU?$D@H@@@Z"(i32 %t0)
  %t2 = call i32 @"?xfn@?$X@H@@QEAAHXZ"(ptr %v35)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$fn@H@@YAHU?$D@H@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v22 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  store i32 4, ptr %v22, align 4
  %t0 = call i32 @"?foo@?$B@H@@QEAAHXZ"(ptr %v22)
  store i32 %t0, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t1 = call i32 @"?foo@?$B@H@@QEAAHXZ"(ptr %m0)
  store i32 %t1, ptr %v26, align 4
  %t2 = call i32 @"?foo@?$B@H@@QEAAHXZ"(ptr %v22)
  store i32 %t2, ptr %v27, align 4
  %t3 = load i32, ptr %v25, align 4
  %t4 = load i32, ptr %v26, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v27, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$fn@H@@YAHU?$D@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?xfn@?$X@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?foo@?$B@H@@QEAAHXZ"(ptr %t1)
  ret i32 %t2
}

$"?xfn@?$X@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?foo@?$B@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?foo@?$B@H@@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


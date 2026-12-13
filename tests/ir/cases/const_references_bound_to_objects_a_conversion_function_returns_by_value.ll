target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca ptr, align 8
  call void @"??BLazy@@QEBA?AUName@@XZ"(ptr @"?Event@Consts@@2ULazy@@B", ptr sret([4 x i8]) align 4 %m0)
  store ptr %m0, ptr %v23, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 4, i1 false)
  store i32 4, ptr %v24, align 4
  call void @"??BLazy@@QEBA?AUName@@XZ"(ptr %v24, ptr sret([4 x i8]) align 4 %m1)
  store ptr %m1, ptr %v25, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v25, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??BLazy@@QEBA?AUName@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  store i32 %t2, ptr %v18, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v18, i64 4, i1 false)
  ret void
}

$"??BLazy@@QEBA?AUName@@XZ" = comdat any

$"?Event@Consts@@2ULazy@@B" = comdat any

@"?Event@Consts@@2ULazy@@B" = linkonce_odr dso_local constant [4 x i8] c"\15\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


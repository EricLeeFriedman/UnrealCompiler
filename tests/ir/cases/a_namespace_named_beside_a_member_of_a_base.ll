target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Var@Inputs@E@@3HA" = dso_local global i32 5, align 4

define dso_local i32 @"?fn@Inputs@E@@YAHXZ"() {
L0:
  ret i32 6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 4, i1 false)
  store i32 1000, ptr %v23, align 4
  %t0 = call i32 @"?get@D@E@@QEAAHXZ"(ptr %v23)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?get@D@E@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?Var@Inputs@E@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 4, %t1
  %t3 = call i32 @"?fn@Inputs@E@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

$"?get@D@E@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


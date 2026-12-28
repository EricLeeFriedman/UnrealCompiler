target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca [8 x i8], align 8
  store i32 0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v37, align 4
  %t2 = load i32, ptr %v37, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %v37, align 4
  %t4 = load i32, ptr %v37, align 4
  %t5 = add nsw i32 %t4, 8
  store i32 %t5, ptr %v37, align 4
  %t6 = load i32, ptr %v37, align 4
  %t7 = add nsw i32 %t6, 16
  store i32 %t7, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 8, i1 false)
  store ptr null, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v39, ptr align 8 %v38, i64 8, i1 false)
  %t8 = load i32, ptr %v37, align 4
  %t9 = load ptr, ptr %v39, align 8
  %t10 = icmp eq ptr %t9, null
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 32
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


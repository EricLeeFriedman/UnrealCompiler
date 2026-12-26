target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"wait"(i64 %a0) {
L0:
  %v16 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca [8 x i8], align 8
  store i32 4, ptr %v19, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v19, ptr %m0, align 8
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"wait"(i64 %t0)
  store i32 %t1, ptr %v20, align 4
  store ptr %v19, ptr %v21, align 8
  %t2 = load i32, ptr %v20, align 4
  %t3 = mul nsw i32 %t2, 100
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v21, i64 8, i1 false)
  %t4 = load i64, ptr %m1, align 8
  %t5 = call i32 @"wait"(i64 %t4)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


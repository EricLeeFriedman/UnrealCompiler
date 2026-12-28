target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?M@@3PAJA" = dso_local global [2 x i32] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 5, ptr %v13, align 4
  store i32 0, ptr %v14, align 4
  %t0 = load i32, ptr %v13, align 4
  store atomic i32 %t0, ptr @"?M@@3PAJA" seq_cst, align 4
  %t1 = atomicrmw xchg ptr @"?M@@3PAJA", i32 9 seq_cst, align 4
  store i32 %t1, ptr %v15, align 4
  store i32 3, ptr %v16, align 4
  %t2 = load i32, ptr %v16, align 4
  %t3 = atomicrmw xchg ptr @"?M@@3PAJA", i32 %t2 seq_cst, align 4
  store i32 %t3, ptr %v14, align 4
  store i32 0, ptr %v17, align 4
  %t4 = load atomic i32, ptr @"?M@@3PAJA" seq_cst, align 4
  store i32 %t4, ptr %v17, align 4
  %t5 = load i32, ptr %v15, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load i32, ptr %v14, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v17, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}


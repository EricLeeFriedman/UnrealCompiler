target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@UA@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000000
  %t2 = call i32 @"??$f@UB@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$f@UA@@@@YAHXZ"() comdat {
L0:
  %v20 = alloca i32, align 4
  %v21 = alloca [4 x i8], align 4
  store i32 0, ptr %v20, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 4, i1 false)
  store i32 3, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v20, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v20, align 4
  %t3 = load i32, ptr %v20, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %v20, align 4
  %t5 = load i32, ptr %v20, align 4
  ret i32 %t5
}

$"??$f@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UB@@@@YAHXZ"() comdat {
L0:
  %v20 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 0, ptr %v20, align 4
  store i32 50, ptr %v20, align 4
  store i32 4, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = load i32, ptr %v20, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v20, align 4
  %t3 = load i32, ptr %v20, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %v20, align 4
  %t5 = load i32, ptr %v20, align 4
  ret i32 %t5
}

$"??$f@UB@@@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


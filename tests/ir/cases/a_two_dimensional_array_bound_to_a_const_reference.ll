target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [3 x [2 x i32]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 24, i1 false)
  %t0 = call i64 @"??$impl2@$$BY121H@@YA_KAEAY121$$CBH@Z"(ptr %v45)
  %t1 = trunc i64 %t0 to i32
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i64 @"??$impl@$$BY121H$0A@@@YA_KAEAY121$$CBH@Z"(ptr %v45)
  %t5 = trunc i64 %t4 to i32
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i64 @"??$impl2@$$BY121H@@YA_KAEAY121$$CBH@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = udiv i64 24, 8
  ret i64 %t0
}

$"??$impl2@$$BY121H@@YA_KAEAY121$$CBH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$impl@$$BY121H$0A@@@YA_KAEAY121$$CBH@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = udiv i64 24, 8
  ret i64 %t0
}

$"??$impl@$$BY121H$0A@@@YA_KAEAY121$$CBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


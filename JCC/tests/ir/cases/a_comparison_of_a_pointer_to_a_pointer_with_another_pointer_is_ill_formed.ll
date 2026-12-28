target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?by_value@@YA_NPEAUS@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  ret i1 true
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [1 x ptr], align 8
  %v37 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 8, i1 false)
  %t0 = call i32 @"??$g@$$BY00PEAUS@@P6A_NPEAU1@0@Z@@YAHAEAY00PEAUS@@P6A_NPEAU0@1@Z@Z"(ptr %v36, ptr @"?by_value@@YA_NPEAUS@@0@Z")
  %t1 = mul nsw i32 %t0, 100
  store i32 %t1, ptr %v37, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  %t3 = load i32, ptr %v37, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v37, align 4
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 3, %L4 ], [ 4, %L5 ]
  %t6 = load i32, ptr %v37, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v37, align 4
  %t8 = load i32, ptr %v37, align 4
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$g@$$BY00PEAUS@@P6A_NPEAU1@0@Z@@YAHAEAY00PEAUS@@P6A_NPEAU0@1@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  ret i32 2
}

$"??$g@$$BY00PEAUS@@P6A_NPEAU1@0@Z@@YAHAEAY00PEAUS@@P6A_NPEAU0@1@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


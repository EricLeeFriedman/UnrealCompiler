target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [3 x i32], align 4
  %v33 = alloca [2 x i32], align 4
  %v34 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  store i32 0, ptr %v34, align 4
  %t0 = icmp eq i64 4, 4
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t2 = load i32, ptr %v34, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v34, align 4
  %t4 = icmp eq i64 1, 1
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 4, %L4 ], [ 8, %L5 ]
  %t6 = load i32, ptr %v34, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v34, align 4
  %t8 = load i32, ptr %v34, align 4
  ret i32 %t8
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


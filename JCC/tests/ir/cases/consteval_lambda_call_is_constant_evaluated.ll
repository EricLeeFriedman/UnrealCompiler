target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = add nsw i32 %t0, 5
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = zext i1 false to i32
  %t1 = add nsw i32 5, %t0
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v12 = alloca i32, align 4
  %v13 = alloca [1 x i8], align 1
  %v15 = alloca i32, align 4
  %v16 = alloca [1 x i8], align 1
  %v17 = alloca i32, align 4
  store i32 5, ptr %v12, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v13, ptr align 1 %m0, i64 1, i1 false)
  store i32 10, ptr %v15, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v16, ptr align 1 %m1, i64 1, i1 false)
  store i32 6, ptr %v17, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = icmp eq i32 %t0, 10
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v17, align 4
  %t3 = icmp eq i32 %t2, 6
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t5 = phi i32 [ 7, %L3 ], [ 0, %L4 ]
  ret i32 %t5
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


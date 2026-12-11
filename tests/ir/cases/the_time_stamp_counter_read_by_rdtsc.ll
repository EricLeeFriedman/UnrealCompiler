target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i64 @"lambda.0"(ptr %closure) {
L0:
  %t0 = call i64 @llvm.x86.rdtsc()
  ret i64 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v12 = alloca [1 x i8], align 1
  %v13 = alloca i64, align 8
  %v14 = alloca i64, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v12, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i64 @"lambda.0"(ptr %v12)
  store i64 %t0, ptr %v13, align 8
  %t1 = call i64 @llvm.x86.rdtsc()
  store i64 %t1, ptr %v14, align 8
  %t2 = load i64, ptr %v14, align 8
  %t3 = load i64, ptr %v13, align 8
  %t4 = icmp uge i64 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 3, %L1 ], [ 1, %L2 ]
  ret i32 %t5
}

declare i64 @llvm.x86.rdtsc()

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


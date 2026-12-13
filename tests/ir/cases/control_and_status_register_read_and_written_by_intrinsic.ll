target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  call void @llvm.x86.sse.stmxcsr(ptr %m0)
  %t0 = load i32, ptr %m0, align 4
  store i32 %t0, ptr %v15, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = or i32 %t1, 32832
  store i32 %t2, ptr %m1, align 4
  call void @llvm.x86.sse.ldmxcsr(ptr %m1)
  call void @llvm.x86.sse.stmxcsr(ptr %m2)
  %t3 = load i32, ptr %m2, align 4
  store i32 %t3, ptr %v16, align 4
  %t4 = load i32, ptr %v15, align 4
  store i32 %t4, ptr %m3, align 4
  call void @llvm.x86.sse.ldmxcsr(ptr %m3)
  %t5 = load i32, ptr %v16, align 4
  %t6 = and i32 %t5, 32832
  %t7 = icmp eq i32 %t6, 32832
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load i32, ptr %v15, align 4
  %t9 = and i32 %t8, 8064
  %t10 = icmp eq i32 %t9, 8064
  br label %L2
L2:
  %t11 = phi i1 [ false, %L0 ], [ %t10, %L1 ]
  br i1 %t11, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t12 = phi i32 [ 0, %L3 ], [ 1, %L4 ]
  ret i32 %t12
}


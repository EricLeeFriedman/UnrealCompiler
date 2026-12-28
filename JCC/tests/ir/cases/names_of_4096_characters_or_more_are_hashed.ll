target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v17 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v17, i8 0, i64 4, i1 false)
  store i32 21, ptr %v17, align 4
  %t0 = call i32 @"??@01308a45c0cdf5d352b3820fee3ad3a6@"(ptr %v17)
  %t1 = icmp eq i32 %t0, 42
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??@01308a45c0cdf5d352b3820fee3ad3a6@"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??@01308a45c0cdf5d352b3820fee3ad3a6@" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


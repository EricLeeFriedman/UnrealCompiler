target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 4, i1 false)
  store i32 2, ptr %v20, align 4
  %t0 = call zeroext i1 @"?IsDone@Utils@@YA_NAEBUR@1@@Z"(ptr %v20)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t1
}

define internal zeroext i1 @"?IsDone@Utils@@YA_NAEBUR@1@@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 2
  ret i1 %t2
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


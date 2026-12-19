target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %v28 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v28, i8 0, i64 1, i1 false)
  %t0 = trunc i32 9 to i8
  store i8 %t0, ptr %v28, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t1 = sext i32 5 to i64
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 %t1, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  store i32 6, ptr %t3, align 4
  %t4 = call i32 @"?sum@@YAHUU@@@Z"(ptr %m0)
  %t5 = mul nsw i32 %t4, 100
  %t6 = sext i32 0 to i64
  %t7 = getelementptr inbounds i8, ptr %v28, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = zext i8 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define internal i32 @"?sum@@YAHUU@@@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v25, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = trunc i64 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  %t7 = load ptr, ptr %v25, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


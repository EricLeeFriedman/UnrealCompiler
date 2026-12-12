target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.2"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca ptr, align 8
  store i32 %a0, ptr %v17, align 4
  store ptr %a1, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v17, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 4 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0, ptr %a1) {
L0:
  %v21 = alloca i8, align 1
  %v22 = alloca ptr, align 8
  store i8 %a0, ptr %v21, align 1
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i8, ptr %v21, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca ptr, align 8
  store i32 %a0, ptr %v17, align 4
  store ptr %a1, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v17, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 2 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v15 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  %v23 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v15, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v19, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 4, i1 false)
  store i32 1, ptr %v23, align 4
  %t0 = call i32 @"lambda.2"(ptr %v15, i32 0, ptr %v23)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.3"(ptr %v19, i8 0, ptr %v23)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"lambda.4"(ptr %v15, i32 5, ptr %v23)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v29, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = load ptr, ptr %v26, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v26 = alloca i32, align 4
  %v27 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  store i32 40, ptr %v26, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v26, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %v26, align 4
  store i32 %t1, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m2, i64 4, i1 false)
  %t2 = call i32 @"lambda.3"(ptr %v27, ptr %v27, i32 2)
  %t3 = call i32 @"lambda.1"(ptr %v30, i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"lambda.4"(ptr %v30, ptr %v30, i32 2)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


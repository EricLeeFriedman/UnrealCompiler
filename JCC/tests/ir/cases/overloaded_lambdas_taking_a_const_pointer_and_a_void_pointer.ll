target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 2
}

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 3
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret i32 4
}

define internal i32 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v26 = alloca [1 x i8], align 1
  %v27 = alloca i32, align 4
  %v28 = alloca [16 x i8], align 8
  %v32 = alloca [1 x i8], align 1
  %v35 = alloca i8, align 1
  store i32 0, ptr %v25, align 4
  store i32 10, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v28, i8 0, i64 16, i1 false)
  store ptr %v27, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m0, i64 8, i1 false)
  %t0 = trunc i32 0 to i8
  store i8 %t0, ptr %v35, align 1
  %t1 = call i32 @"lambda.0"(ptr %v28, ptr %v25)
  %t2 = mul nsw i32 %t1, 100
  %t3 = getelementptr inbounds i8, ptr %v28, i64 9
  %t4 = call i32 @"lambda.2"(ptr %t3, ptr %v35)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"lambda.3"(ptr %v32, ptr %v26)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


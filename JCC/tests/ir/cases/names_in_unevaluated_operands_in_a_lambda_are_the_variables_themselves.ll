target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v31, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v32, align 8
  %t0 = mul nsw i32 111, 3
  %t1 = add nsw i32 401, %t0
  %t2 = mul nsw i32 111, 5
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 101, 7
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 101, 11
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 101, 13
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?copied@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %v30 = alloca i32, align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [2 x i32], align 4
  store i32 1, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 2, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  store i32 1, ptr %v32, align 4
  %t0 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load i32, ptr %v30, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %v31, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t3, ptr align 1 %v32, i64 8, i1 false)
  %t4 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = mul nsw i32 111, 3
  %t1 = add nsw i32 401, %t0
  %t2 = mul nsw i32 101, 5
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 1 to i32
  %t5 = mul nsw i32 %t4, 7
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 11
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?by_default@@YAHHUQ@@@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v33, align 4
  store i32 %a1, ptr %v34, align 4
  %t0 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v40, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = mul nsw i32 111, 3
  %t1 = add nsw i32 401, %t0
  %t2 = mul nsw i32 101, 5
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 1 to i32
  %t5 = mul nsw i32 %t4, 7
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 11
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?made@@YAHHUQ@@@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v36 = alloca i32, align 4
  %v37 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v37, i64 4, i1 false)
  %t2 = call i32 @"lambda.3"(ptr %m0, i32 1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %t0 = call i32 @"?copied@@YAHXZ"()
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?by_default@@YAHHUQ@@@Z"(i32 1, i32 %t1)
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t0, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 2, ptr %m1, align 4
  %t5 = load i32, ptr %m1, align 4
  %t6 = call i32 @"?made@@YAHHUQ@@@Z"(i32 1, i32 %t5)
  %t7 = mul nsw i32 %t6, 5
  %t8 = add nsw i32 %t4, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  %t9 = call i32 @"?f@M@@QEAAHXZ"(ptr %m2)
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 111, 3
  %t1 = add nsw i32 411, %t0
  %t2 = mul nsw i32 111, 5
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?f@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  %t1 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t1
}

$"?f@M@@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


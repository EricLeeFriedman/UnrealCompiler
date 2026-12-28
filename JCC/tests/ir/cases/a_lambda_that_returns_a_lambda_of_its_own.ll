target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v12 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v12, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v14, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load ptr, ptr %v14, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  ret i32 %t7
}

define internal void @"lambda.0"(ptr %closure, ptr sret([16 x i8]) align 8 %ret, i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v12 = alloca ptr, align 8
  %v14 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v12, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %v12, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v17, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v18, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal void @"lambda.2"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v12 = alloca [4 x i32], align 4
  %v13 = alloca [8 x i8], align 8
  %v15 = alloca [16 x i8], align 8
  %v16 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v12, i8 0, i64 16, i1 false)
  store i32 1, ptr %v12, align 4
  %t0 = getelementptr inbounds i8, ptr %v12, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v12, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v12, i64 12
  store i32 4, ptr %t2, align 4
  store ptr %v12, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v13, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.0"(ptr %v13, ptr sret([16 x i8]) align 8 %m1, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v15, ptr align 8 %m1, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v16, ptr align 1 %m2, i64 1, i1 false)
  %t3 = call i32 @"lambda.1"(ptr %v15)
  call void @"lambda.2"(ptr %v16, ptr sret([4 x i8]) align 4 %m3, i32 5)
  %t4 = call i32 @"lambda.3"(ptr %m3, i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  call void @"lambda.0"(ptr %v13, ptr sret([16 x i8]) align 8 %m4, i32 1)
  %t7 = call i32 @"lambda.1"(ptr %m4)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


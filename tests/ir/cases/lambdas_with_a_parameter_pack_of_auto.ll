target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?add3@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  store i32 %a1, ptr %v17, align 4
  store i32 %a2, ptr %v18, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load i32, ptr %v17, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v18, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = trunc i64 0 to i32
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?r1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %m0, ptr %m1)
  store i32 %t0, ptr %m2, align 4
  %t1 = load i32, ptr %m2, align 4
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v24, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v31, align 8
  store ptr %a2, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = trunc i64 2 to i32
  %t1 = load ptr, ptr %v24, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr %m0, align 4
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?r2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %v24 = alloca i32, align 4
  store i32 3, ptr %v24, align 4
  store ptr %v24, ptr %m0, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  store i32 1, ptr %m2, align 4
  store i32 2, ptr %m3, align 4
  %t0 = call i32 @"lambda.3"(ptr %m0, ptr %m1, ptr %m2, ptr %m3)
  store i32 %t0, ptr %m4, align 4
  %t1 = load i32, ptr %m4, align 4
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  store ptr %a2, ptr %v33, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v33, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"?add3@@YAHHHH@Z"(i32 %t1, i32 %t3, i32 %t5)
  ret i32 %t6
}

define dso_local i32 @"?r3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  store i32 2, ptr %m2, align 4
  store i32 3, ptr %m3, align 4
  %t0 = call i32 @"lambda.5"(ptr %m0, ptr %m1, ptr %m2, ptr %m3)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?r1@@YAHXZ"()
  %t1 = call i32 @"?r2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?r3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


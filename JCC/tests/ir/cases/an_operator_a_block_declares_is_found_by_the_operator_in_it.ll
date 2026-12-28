target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@@3HA" = internal global i32 0, align 4

define dso_local i32 @"??H@YAHUA@@J@Z"(i32 %a0, i32 %a1) {
L0:
  %v19 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = add nsw i32 1000, %t0
  ret i32 %t1
}

define dso_local i32 @"??7@YAHUB@N@@@Z"(i32 %a0) {
L0:
  %v22 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = add nsw i32 %t0, 500
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v31, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v31, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??H@YAHUA@@H@Z"(i32 %t0, i32 2)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca i32, align 4
  %v30 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 3, ptr %v25, align 4
  store i32 0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = mul nsw i32 %t0, 10000
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v25, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??H@YAHUA@@H@Z"(i32 %t2, i32 1)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v26, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m1, i64 1, i1 false)
  %t5 = load i32, ptr %v26, align 4
  %t6 = mul nsw i32 %t5, 100
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v25, i64 4, i1 false)
  %t7 = load i32, ptr %m2, align 4
  %t8 = call i32 @"lambda.1"(ptr %v30, i32 %t7)
  %t9 = srem i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr %v26, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 7, ptr %m3, align 4
  %t11 = load i32, ptr %m3, align 4
  %t12 = call i32 @"??7@YAHUB@N@@@Z"(i32 %t11)
  %t13 = load i32, ptr %v26, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v26, align 4
  %t15 = load i32, ptr %v26, align 4
  ret i32 %t15
}

define dso_local i32 @"??H@YAHUA@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  store i32 %a1, ptr %v35, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v35, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gflag@@3UFlag@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  ret i32 1
}

define internal i32 @"lambda.2"(ptr %closure, i8 %a0) {
L0:
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  ret i32 2
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  ret i32 1
}

define internal i32 @"lambda.4"(ptr %closure, i8 %a0) {
L0:
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v26 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  store i32 0, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.1"(ptr %v26, i8 %t0)
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v25, align 4
  %t4 = load i8, ptr %m2, align 1
  %t5 = call i32 @"lambda.2"(ptr %v26, i8 %t4)
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i32, ptr %v25, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v25, align 4
  %t9 = load i8, ptr %m3, align 1
  %t10 = call i32 @"lambda.3"(ptr %v26, i8 %t9)
  %t11 = mul nsw i32 %t10, 100
  %t12 = load i32, ptr %v25, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v25, align 4
  %t14 = load i8, ptr %m4, align 1
  %t15 = call i32 @"lambda.4"(ptr %v26, i8 %t14)
  %t16 = mul nsw i32 %t15, 1000
  %t17 = load i32, ptr %v25, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v25, align 4
  %t19 = load i32, ptr %v25, align 4
  %t20 = add nsw i32 %t19, 10000
  store i32 %t20, ptr %v25, align 4
  %t21 = load i32, ptr %v25, align 4
  ret i32 %t21
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 1
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  ret i32 2
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  %t0 = trunc i64 2 to i32
  %t1 = add nsw i32 3, %t0
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = trunc i64 1 to i32
  %t1 = add nsw i32 50, %t0
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  store i32 %a1, ptr %v27, align 4
  ret i32 60
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v21 = alloca [2 x i8], align 1
  %v24 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.0"(ptr %v21)
  %t1 = getelementptr inbounds i8, ptr %v21, i64 1
  %t2 = call i32 @"lambda.5"(ptr %t1, i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = getelementptr inbounds i8, ptr %v21, i64 2
  %t6 = call i32 @"lambda.6"(ptr %t5, i32 1, i32 2)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"lambda.7"(ptr %v24, i32 1)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = getelementptr inbounds i8, ptr %v24, i64 1
  %t13 = call i32 @"lambda.8"(ptr %t12, i32 1, i32 2)
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}


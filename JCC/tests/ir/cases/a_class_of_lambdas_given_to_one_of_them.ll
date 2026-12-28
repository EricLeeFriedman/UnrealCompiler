target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure, i8 %a0) {
L0:
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  %t0 = trunc i64 1 to i32
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = trunc i64 8 to i32
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  %t0 = getelementptr inbounds i8, ptr %v25, i64 1
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.2"(ptr %t0, i8 %t1)
  %t3 = getelementptr inbounds i8, ptr %v25, i64 1
  %t4 = call i32 @"lambda.3"(ptr %t3, ptr @.str.0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"lambda.0"(ptr %v25, i32 4)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1


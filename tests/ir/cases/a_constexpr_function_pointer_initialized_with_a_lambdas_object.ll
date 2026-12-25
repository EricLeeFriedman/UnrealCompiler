target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ints@@3QBHB" = internal constant [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?lambda@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr @"?ints@@3QBHB", i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v21 = alloca ptr, align 8
  store ptr @"lambda.0.invoke", ptr %v21, align 8
  %t0 = call i32 @"lambda.0.invoke"(i32 3)
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"lambda.1.invoke"(i32 3)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v21, align 8
  %t6 = call i32 %t5(i32 2)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}


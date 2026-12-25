target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.2"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  store i32 %a1, ptr %v14, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = load i32, ptr %v14, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 4 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.3"(ptr %closure, double %a0, double %a1) {
L0:
  %v13 = alloca double, align 8
  %v14 = alloca double, align 8
  store double %a0, ptr %v13, align 8
  store double %a1, ptr %v14, align 8
  %t0 = load double, ptr %v13, align 8
  %t1 = load double, ptr %v14, align 8
  %t2 = fadd double %t0, %t1
  %t3 = fptosi double %t2 to i32
  %t4 = trunc i64 8 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.4"(ptr %closure, i8 %a0, i32 %a1) {
L0:
  %v16 = alloca i8, align 1
  %v17 = alloca i32, align 4
  store i8 %a0, ptr %v16, align 1
  store i32 %a1, ptr %v17, align 4
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i8, ptr %v16, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v17, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v12 = alloca [1 x i8], align 1
  %v15 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v12, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v15, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.2"(ptr %v12, i32 1, i32 0)
  %t1 = mul nsw i32 %t0, 1000000
  %t2 = call i32 @"lambda.2"(ptr %v12, i32 2, i32 3)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.3"(ptr %v12, double 0x4012000000000000, double 0.0)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"lambda.4"(ptr %v15, i8 97, i32 2)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


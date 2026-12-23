target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f@@YAXH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  ret void
}

define dso_local void @"?f@@YAXN@Z"(double %a0) {
L0:
  %v13 = alloca double, align 8
  store double %a0, ptr %v13, align 8
  ret void
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure, double %a0) {
L0:
  %v17 = alloca double, align 8
  store double %a0, ptr %v17, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  ret i32 4
}

define internal i32 @"lambda.6"(ptr %closure, double %a0) {
L0:
  %v19 = alloca double, align 8
  store double %a0, ptr %v19, align 8
  ret i32 3
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca i8, align 1
  store i32 %a0, ptr %v21, align 4
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v22, align 1
  %t1 = load i8, ptr %v22, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  ret i32 %t3
}

define internal i32 @"lambda.8"(ptr %closure, double %a0) {
L0:
  %v21 = alloca double, align 8
  %v22 = alloca i8, align 1
  store double %a0, ptr %v21, align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v22, align 1
  %t1 = load i8, ptr %v22, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v16 = alloca [1 x i8], align 1
  %v18 = alloca [1 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v16, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v18, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v20, ptr align 1 %m2, i64 1, i1 false)
  %t0 = call i32 @"lambda.3"(ptr %v16, i32 1)
  %t1 = call i32 @"lambda.4"(ptr %v16, double 0x3FF0000000000000)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.5"(ptr %v18, i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"lambda.6"(ptr %v18, double 0x3FF0000000000000)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"lambda.7"(ptr %v20, i32 1)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"lambda.8"(ptr %v20, double 0x3FF0000000000000)
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?twice@@YAHJ@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = sub nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v18 = alloca [1 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  %v22 = alloca [2 x [2 x ptr]], align 8
  %v23 = alloca [3 x ptr], align 8
  %v24 = alloca [2 x ptr], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v18, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v20, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v22, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v22, i8 0, i64 16, i1 false)
  store ptr @"lambda.0.invoke", ptr %v22, align 8
  %t0 = getelementptr inbounds i8, ptr %v22, i64 8
  store ptr @"lambda.1.invoke", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v22, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  store ptr @"lambda.1.invoke", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"lambda.0.invoke", ptr %t2, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v23, i8 0, i64 24, i1 false)
  store ptr @"lambda.0.invoke", ptr %v23, align 8
  %t3 = getelementptr inbounds i8, ptr %v23, i64 8
  store ptr @"?twice@@YAHH@Z", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v23, i64 16
  store ptr @"lambda.1.invoke", ptr %t4, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 16, i1 false)
  store ptr @"lambda.1.invoke", ptr %v24, align 8
  %t5 = getelementptr inbounds i8, ptr %v24, i64 8
  store ptr @"lambda.0.invoke", ptr %t5, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %v22, i64 %t7
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(i32 10)
  %t14 = mul nsw i32 %t13, 1000
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 16
  %t17 = getelementptr inbounds i8, ptr %v22, i64 %t16
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load ptr, ptr %t20, align 8
  %t22 = call i32 %t21(i32 10)
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t14, %t23
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %v23, i64 %t26
  %t28 = load ptr, ptr %t27, align 8
  %t29 = call i32 %t28(i32 4)
  %t30 = add nsw i32 %t24, %t29
  %t31 = sext i32 2 to i64
  %t32 = mul i64 %t31, 8
  %t33 = getelementptr inbounds i8, ptr %v23, i64 %t32
  %t34 = load ptr, ptr %t33, align 8
  %t35 = call i32 %t34(i32 1)
  %t36 = add nsw i32 %t30, %t35
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 8
  %t39 = getelementptr inbounds i8, ptr %v24, i64 %t38
  %t40 = load ptr, ptr %t39, align 8
  %t41 = call i32 %t40(i32 0)
  %t42 = add nsw i32 %t36, %t41
  ret i32 %t42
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

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


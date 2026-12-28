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
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v22, ptr align 8 @.const.2, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v23, i8 0, i64 24, i1 false)
  store ptr @"lambda.0.invoke", ptr %v23, align 8
  %t0 = getelementptr inbounds i8, ptr %v23, i64 8
  store ptr @"?twice@@YAHH@Z", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v23, i64 16
  store ptr @"lambda.1.invoke", ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 16, i1 false)
  store ptr @"lambda.1.invoke", ptr %v24, align 8
  %t2 = getelementptr inbounds i8, ptr %v24, i64 8
  store ptr @"lambda.0.invoke", ptr %t2, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 16
  %t5 = getelementptr inbounds i8, ptr %v22, i64 %t4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 %t9(i32 10)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 16
  %t14 = getelementptr inbounds i8, ptr %v22, i64 %t13
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call i32 %t18(i32 10)
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t11, %t20
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 8
  %t24 = getelementptr inbounds i8, ptr %v23, i64 %t23
  %t25 = load ptr, ptr %t24, align 8
  %t26 = call i32 %t25(i32 4)
  %t27 = add nsw i32 %t21, %t26
  %t28 = sext i32 2 to i64
  %t29 = mul i64 %t28, 8
  %t30 = getelementptr inbounds i8, ptr %v23, i64 %t29
  %t31 = load ptr, ptr %t30, align 8
  %t32 = call i32 %t31(i32 1)
  %t33 = add nsw i32 %t27, %t32
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %v24, i64 %t35
  %t37 = load ptr, ptr %t36, align 8
  %t38 = call i32 %t37(i32 0)
  %t39 = add nsw i32 %t33, %t38
  ret i32 %t39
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

@.const.2 = private unnamed_addr constant <{ ptr, ptr, ptr, ptr }> <{ ptr @"lambda.0.invoke", ptr @"lambda.1.invoke", ptr @"lambda.1.invoke", ptr @"lambda.0.invoke" }>, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


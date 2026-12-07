target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?apply@@YAHP6AHH@ZH@Z"(ptr %a0, i32 %a1) {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = icmp slt i32 %t0, 0
  ret i1 %t1
}

define internal zeroext i1 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp sgt i32 %t0, 0
  ret i1 %t1
}

define dso_local ptr @"?pick@@YAP6A_NH@Z_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v21 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v21, align 1
  %t1 = load i8, ptr %v21, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  ret ptr @"lambda.0.invoke"
L2:
  ret ptr @"lambda.1.invoke"
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = sub nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  store i32 %a1, ptr %v35, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = load i32, ptr %v35, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define internal void @"lambda.5"(ptr %closure, ptr sret([16 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v38, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %ret, i64 8
  %t5 = load i32, ptr %v38, align 4
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr %t4, align 4
  %t7 = getelementptr inbounds i8, ptr %ret, i64 12
  %t8 = load i32, ptr %v38, align 4
  %t9 = add nsw i32 %t8, 3
  store i32 %t9, ptr %t7, align 4
  ret void
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [16 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %v27 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v39 = alloca [16 x i8], align 4
  store ptr @"lambda.2.invoke", ptr %v27, align 8
  store ptr @"lambda.3.invoke", ptr %v31, align 8
  store ptr @"lambda.4.invoke", ptr %v33, align 8
  store ptr @"lambda.5.invoke", ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  call void %t0(ptr sret([16 x i8]) align 4 %m4, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v39, ptr align 4 %m4, i64 16, i1 false)
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call i32 %t1(i32 4)
  %t3 = load ptr, ptr %v31, align 8
  %t4 = call i32 %t3(i32 10)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v33, align 8
  %t8 = call i32 %t7(i32 3, i32 4)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = call i32 @"?apply@@YAHP6AHH@ZH@Z"(ptr @"lambda.6.invoke", i32 21)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call ptr @"?pick@@YAP6A_NH@Z_N@Z"(i1 zeroext true)
  %t15 = sub nsw i32 0, 3
  %t16 = call zeroext i1 %t14(i32 %t15)
  br i1 %t16, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t17 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t18 = mul nsw i32 %t17, 100000
  %t19 = add nsw i32 %t13, %t18
  %t20 = getelementptr inbounds i8, ptr %v39, i64 12
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

define internal zeroext i1 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call zeroext i1 @"lambda.0"(ptr null, i32 %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call zeroext i1 @"lambda.1"(ptr null, i32 %a0)
  ret i1 %r
}

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.3.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.4.invoke"(i32 %a0, i32 %a1) {
L0:
  %r = call i32 @"lambda.4"(ptr null, i32 %a0, i32 %a1)
  ret i32 %r
}

define internal void @"lambda.5.invoke"(ptr sret([16 x i8]) align 4 %ret, i32 %a0) {
L0:
  call void @"lambda.5"(ptr null, ptr sret([16 x i8]) align 4 %ret, i32 %a0)
  ret void
}

define internal i32 @"lambda.6.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.6"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


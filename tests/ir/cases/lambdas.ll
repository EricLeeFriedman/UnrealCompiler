target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 7
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v20, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?immediately@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = call i32 @"lambda.0"(ptr %m0)
  %t1 = load i32, ptr %v20, align 4
  store i32 %t1, ptr %m1, align 4
  %t2 = call i32 @"lambda.1"(ptr %m1)
  %t3 = add nsw i32 %t0, %t2
  store ptr %v20, ptr %m2, align 8
  %t4 = call i32 @"lambda.2"(ptr %m2)
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v20, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v23, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v22, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = load ptr, ptr %v23, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v22, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?through_variable@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v25 = alloca [4 x i8], align 4
  %v27 = alloca [16 x i8], align 8
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  %t0 = load i32, ptr %v22, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v25, ptr align 4 %m0, i64 4, i1 false)
  store ptr %v23, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v22, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v27, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call i32 @"lambda.3"(ptr %v25, i32 1)
  %t3 = call i32 @"lambda.3"(ptr %v25, i32 10)
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"lambda.4"(ptr %v27, i32 3)
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v29, align 4
  store i32 100, ptr %v23, align 4
  %t8 = load i32, ptr %v29, align 4
  %t9 = call i32 @"lambda.4"(ptr %v27, i32 1)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define internal void @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v32, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v33, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = load ptr, ptr %v32, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v33, align 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = sext i32 2 to i64
  %t7 = mul nsw i64 %t5, %t6
  store i64 %t7, ptr %t4, align 8
  ret void
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?writes@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i64, align 8
  %v34 = alloca [16 x i8], align 8
  %v36 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  store i32 %t0, ptr %v32, align 4
  %t1 = sext i32 5 to i64
  store i64 %t1, ptr %v33, align 8
  store ptr %v32, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v33, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v34, ptr align 8 %m0, i64 16, i1 false)
  call void @"lambda.5"(ptr %v34, i32 1)
  call void @"lambda.5"(ptr %v34, i32 10)
  %t3 = load i32, ptr %v30, align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v36, ptr align 4 %m1, i64 4, i1 false)
  %t5 = call i32 @"lambda.6"(ptr %v36)
  store i32 %t5, ptr %v38, align 4
  %t6 = call i32 @"lambda.6"(ptr %v36)
  store i32 %t6, ptr %v39, align 4
  %t7 = load i32, ptr %v32, align 4
  %t8 = load i64, ptr %v33, align 8
  %t9 = trunc i64 %t8 to i32
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v38, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr %v39, align 4
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v42, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v44, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v40, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v42, align 8
  %t9 = load i64, ptr %t8, align 8
  %t10 = load ptr, ptr %v42, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i64, ptr %t11, align 8
  %t13 = add nsw i64 %t9, %t12
  %t14 = load ptr, ptr %v42, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 16
  %t16 = load i64, ptr %t15, align 8
  %t17 = add nsw i64 %t13, %t16
  %t18 = trunc i64 %t17 to i32
  %t19 = add nsw i32 %t7, %t18
  ret i32 %t19
}

define internal i64 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v40 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = load ptr, ptr %v40, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t4 = load ptr, ptr %v40, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %m0, align 4
  %t7 = getelementptr inbounds i8, ptr %m0, i64 4
  %t8 = load ptr, ptr %v40, align 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  %t10 = load i64, ptr %m0, align 4
  ret i64 %t10
}

define internal void @"lambda.9"(ptr %closure, ptr sret([24 x i8]) align 8 %ret) {
L0:
  %v42 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v42, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v40, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 10 to i64
  %t3 = add nsw i64 %t1, %t2
  store i64 %t3, ptr %ret, align 8
  %t4 = getelementptr inbounds i8, ptr %ret, i64 8
  %t5 = load ptr, ptr %v42, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i64, ptr %t6, align 8
  %t8 = sext i32 20 to i64
  %t9 = add nsw i64 %t7, %t8
  store i64 %t9, ptr %t4, align 8
  %t10 = getelementptr inbounds i8, ptr %ret, i64 16
  %t11 = load ptr, ptr %v40, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  store i64 %t13, ptr %t10, align 8
  ret void
}

define dso_local i32 @"?objects@@YAHUPoint@@@Z"(i64 %a0) {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [24 x i8], align 8
  %v40 = alloca [8 x i8], align 4
  %v42 = alloca [24 x i8], align 8
  %v43 = alloca [32 x i8], align 8
  %v45 = alloca [8 x i8], align 8
  %v47 = alloca [8 x i8], align 4
  %v48 = alloca [16 x i8], align 8
  %v49 = alloca [24 x i8], align 8
  store i64 %a0, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 24, i1 false)
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v42, align 8
  %t1 = getelementptr inbounds i8, ptr %v42, i64 8
  %t2 = sext i32 2 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v42, i64 16
  %t4 = sext i32 3 to i64
  store i64 %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v40, i64 8, i1 false)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t5, ptr align 1 %v42, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v43, ptr align 8 %m0, i64 32, i1 false)
  store ptr %v40, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v45, ptr align 8 %m1, i64 8, i1 false)
  %t6 = call i64 @"lambda.8"(ptr %v45, i32 5)
  store i64 %t6, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v47, ptr align 4 %m2, i64 8, i1 false)
  store ptr %v42, ptr %m3, align 8
  %t7 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %v40, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v48, ptr align 8 %m3, i64 16, i1 false)
  call void @"lambda.9"(ptr %v48, ptr sret([24 x i8]) align 8 %m4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v49, ptr align 8 %m4, i64 24, i1 false)
  %t8 = call i32 @"lambda.7"(ptr %v43, i32 3)
  %t9 = load i32, ptr %v47, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = getelementptr inbounds i8, ptr %v47, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t11, %t14
  %t16 = load i32, ptr %v40, align 4
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i64, ptr %v49, align 8
  %t20 = getelementptr inbounds i8, ptr %v49, i64 8
  %t21 = load i64, ptr %t20, align 8
  %t22 = add nsw i64 %t19, %t21
  %t23 = getelementptr inbounds i8, ptr %v49, i64 16
  %t24 = load i64, ptr %t23, align 8
  %t25 = add nsw i64 %t22, %t24
  %t26 = trunc i64 %t25 to i32
  %t27 = add nsw i32 %t18, %t26
  ret i32 %t27
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v66 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v66, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v64, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v62, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = load ptr, ptr %v64, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v62, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v64, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr %v66, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v68, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v64 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %v67 = alloca [24 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v62, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v64, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load ptr, ptr %v62, align 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v67, ptr align 8 %m0, i64 24, i1 false)
  %t5 = call i32 @"lambda.11"(ptr %v67, i32 1)
  %t6 = call i32 @"lambda.11"(ptr %v67, i32 2)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?nested@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v62 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
  %t1 = mul nsw i32 %t0, 2
  store i32 %t1, ptr %v64, align 4
  store ptr %v64, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v62, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v65, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call i32 @"lambda.10"(ptr %v65, i32 10)
  %t4 = load i32, ptr %v64, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal void @"lambda.12"(ptr %closure) {
L0:
  %v71 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v71, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v71, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define internal void @"lambda.13"(ptr %closure) {
L0:
  %v71 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000
  store i32 %t2, ptr %t0, align 4
  ret void
}

define dso_local i32 @"?in_a_loop@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v69 = alloca i32, align 4
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %v73 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v69, align 4
  store i32 0, ptr %v71, align 4
  store i32 0, ptr %v72, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v72, align 4
  %t1 = load i32, ptr %v69, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  store ptr %v71, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v72, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v73, ptr align 8 %m0, i64 16, i1 false)
  call void @"lambda.12"(ptr %v73)
  %t5 = load i32, ptr %v72, align 4
  %t6 = icmp eq i32 %t5, 2
  br i1 %t6, label %L5, label %L6
L5:
  store ptr %v71, ptr %m1, align 8
  call void @"lambda.13"(ptr %m1)
  br label %L6
L6:
  br label %L3
L3:
  %t7 = load i32, ptr %v72, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v72, align 4
  br label %L1
L4:
  %t9 = load i32, ptr %v71, align 4
  ret i32 %t9
}

define internal ptr @"lambda.14"(ptr %closure) {
L0:
  ret ptr @.str.0
}

define dso_local ptr @"?text_or_empty@@YAPEB_WPEB_WH@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v74 = alloca ptr, align 8
  %v75 = alloca i32, align 4
  store ptr %a0, ptr %v74, align 8
  store i32 %a1, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v74, align 8
  br label %L3
L2:
  %t3 = call ptr @"lambda.14"(ptr %m0)
  br label %L3
L3:
  %t4 = phi ptr [ %t2, %L1 ], [ %t3, %L2 ]
  ret ptr %t4
}

define internal double @"lambda.15"(ptr %closure, double %a0) {
L0:
  %v77 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v79, align 8
  store double %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load double, ptr %v80, align 8
  %t3 = fmul double %t1, %t2
  %t4 = load ptr, ptr %v79, align 8
  %t5 = load float, ptr %t4, align 4
  %t6 = fpext float %t5 to double
  %t7 = fadd double %t3, %t6
  ret double %t7
}

define dso_local double @"?floats@@YANN@Z"(double %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v77 = alloca double, align 8
  %v79 = alloca float, align 4
  store double %a0, ptr %v77, align 8
  store float 0x3FF8000000000000, ptr %v79, align 4
  %t0 = load double, ptr %v77, align 8
  store double %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load float, ptr %v79, align 4
  store float %t2, ptr %t1, align 4
  %t3 = call double @"lambda.15"(ptr %m0, double 0x4010000000000000)
  ret double %t3
}

define internal ptr @"lambda.16"(ptr %closure) {
L0:
  ret ptr @.str.2
}

define dso_local ptr @"?wide_text@@YAPEB_WH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v91 = alloca i32, align 4
  store i32 %a0, ptr %v91, align 4
  %t0 = load i32, ptr %v91, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call ptr @"lambda.16"(ptr %m0)
  br label %L3
L3:
  %t3 = phi ptr [ @.str.1, %L1 ], [ %t2, %L2 ]
  ret ptr %t3
}

define internal ptr @"lambda.17"(ptr %closure) {
L0:
  ret ptr @.str.4
}

define dso_local ptr @"?narrow_text@@YAPEBDH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  %t0 = load i32, ptr %v93, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call ptr @"lambda.17"(ptr %m0)
  br label %L3
L3:
  %t3 = phi ptr [ @.str.3, %L1 ], [ %t2, %L2 ]
  ret ptr %t3
}

define dso_local i32 @"?sizes@@YAHXZ"() {
L0:
  %t0 = trunc i64 10 to i32
  %t1 = trunc i64 5 to i32
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  ret i32 40
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %v96 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?by_auto@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v96, align 4
  %t0 = call i32 @"lambda.18"(ptr %m0)
  store ptr %v96, ptr %m1, align 8
  %t1 = call i32 @"lambda.19"(ptr %m1)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal zeroext i1 @"lambda.20"(ptr %closure, i1 zeroext %a0) {
L0:
  %v98 = alloca ptr, align 8
  %v100 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v98, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v100, align 1
  %t1 = load ptr, ptr %v98, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i8, ptr %v100, align 1
  %t5 = trunc i8 %t4 to i1
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  ret i1 %t6
}

define dso_local zeroext i1 @"?flags@@YA_N_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v98 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v98, align 1
  %t1 = load i8, ptr %v98, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %m0, align 1
  %t4 = call zeroext i1 @"lambda.20"(ptr %m0, i1 zeroext true)
  ret i1 %t4
}

define internal void @"lambda.21"(ptr %closure) {
L0:
  %v103 = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v103, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v101, align 8
  %t0 = load ptr, ptr %v101, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v103, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define dso_local i32 @"?never_called@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v101 = alloca i32, align 4
  %v103 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v101, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v103, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v101, align 4
  store i32 %t0, ptr %v103, align 4
  %t1 = getelementptr inbounds i8, ptr %v103, i64 4
  store i32 2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v103, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load i32, ptr %v101, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load i32, ptr %v101, align 4
  %t5 = add nsw i32 %t4, 1
  %t6 = load i32, ptr %v103, align 4
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v105 = alloca [8 x i8], align 4
  %v106 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v105, i8 0, i64 8, i1 false)
  store i32 1, ptr %v105, align 4
  %t0 = getelementptr inbounds i8, ptr %v105, i64 4
  store i32 3, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v106, i8 0, i64 8, i1 false)
  store i32 2, ptr %v106, align 4
  %t1 = getelementptr inbounds i8, ptr %v106, i64 4
  store i32 9, ptr %t1, align 4
  %t2 = call i32 @"?immediately@@YAHH@Z"(i32 5)
  %t3 = call i32 @"?through_variable@@YAHHH@Z"(i32 2, i32 3)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?writes@@YAHH@Z"(i32 4)
  %t6 = add nsw i32 %t4, %t5
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v106, i64 8, i1 false)
  %t7 = load i64, ptr %m0, align 4
  %t8 = call i32 @"?objects@@YAHUPoint@@@Z"(i64 %t7)
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?run@Counter@@QEAAHH@Z"(ptr %v105, i32 3)
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?plain@Counter@@QEBAHXZ"(ptr %v105)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"?nested@@YAHH@Z"(i32 1)
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"?in_a_loop@@YAHH@Z"(i32 4)
  %t18 = add nsw i32 %t16, %t17
  %t19 = call ptr @"?text_or_empty@@YAPEB_WPEB_WH@Z"(ptr @.str.5, i32 0)
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 2
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i16, ptr %t22, align 2
  %t24 = zext i16 %t23 to i32
  %t25 = icmp eq i32 %t24, 0
  br i1 %t25, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t26 = phi i32 [ 50000, %L1 ], [ 0, %L2 ]
  %t27 = add nsw i32 %t18, %t26
  %t28 = call double @"?floats@@YANN@Z"(double 0x4000000000000000)
  %t29 = fptosi double %t28 to i32
  %t30 = add nsw i32 %t27, %t29
  %t31 = call zeroext i1 @"?flags@@YA_N_N@Z"(i1 zeroext true)
  br i1 %t31, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t32 = phi i32 [ 100000, %L4 ], [ 0, %L5 ]
  %t33 = add nsw i32 %t30, %t32
  %t34 = call ptr @"?wide_text@@YAPEB_WH@Z"(i32 0)
  %t35 = sext i32 1 to i64
  %t36 = mul i64 %t35, 2
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i16, ptr %t37, align 2
  %t39 = zext i16 %t38 to i32
  %t40 = add nsw i32 %t33, %t39
  %t41 = call ptr @"?narrow_text@@YAPEBDH@Z"(i32 0)
  %t42 = sext i32 2 to i64
  %t43 = getelementptr inbounds i8, ptr %t41, i64 %t42
  %t44 = load i8, ptr %t43, align 1
  %t45 = sext i8 %t44 to i32
  %t46 = mul nsw i32 %t45, 3
  %t47 = add nsw i32 %t40, %t46
  %t48 = call i32 @"?sizes@@YAHXZ"()
  %t49 = add nsw i32 %t47, %t48
  %t50 = call i32 @"?by_auto@@YAHH@Z"(i32 1)
  %t51 = add nsw i32 %t49, %t50
  %t52 = call i32 @"?never_called@@YAHH@Z"(i32 6)
  %t53 = add nsw i32 %t51, %t52
  ret i32 %t53
}

define internal i32 @"lambda.22"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v58, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  ret i32 %t9
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v54, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v57, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 16
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v60, align 4
  store i32 0, ptr %v61, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v61, align 4
  %t1 = load ptr, ptr %v54, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp slt i32 %t0, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v57, align 8
  %t5 = load i32, ptr %v61, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = call i32 @"lambda.22"(ptr %t4, i32 %t6)
  store i32 %t7, ptr %v60, align 4
  br label %L3
L3:
  %t8 = load i32, ptr %v61, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v61, align 4
  br label %L1
L4:
  %t10 = load i32, ptr %v60, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"?run@Counter@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %v57 = alloca [8 x i8], align 8
  %v59 = alloca [24 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v57, ptr align 8 %m0, i64 8, i1 false)
  store ptr %v54, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v57, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %t2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v59, ptr align 8 %m1, i64 24, i1 false)
  %t4 = call i32 @"lambda.23"(ptr %v59)
  ret i32 %t4
}

$"?run@Counter@@QEAAHH@Z" = comdat any

define internal i32 @"lambda.24"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?plain@Counter@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.24"(ptr %m0)
  ret i32 %t1
}

$"?plain@Counter@@QEBAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [1 x i16] [i16 0], align 2

@.str.1 = private unnamed_addr constant [5 x i16] [i16 115, i16 111, i16 109, i16 101, i16 0], align 2

@.str.2 = private unnamed_addr constant [5 x i16] [i16 119, i16 105, i16 100, i16 101, i16 0], align 2

@.str.3 = private unnamed_addr constant [5 x i8] c"some\00", align 1

@.str.4 = private unnamed_addr constant [7 x i8] c"narrow\00", align 1

@.str.5 = private unnamed_addr constant [4 x i16] [i16 97, i16 98, i16 99, i16 0], align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


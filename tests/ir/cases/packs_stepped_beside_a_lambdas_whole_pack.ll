target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@b1_case@@YAHXZ"()
  %t1 = call i32 @"?go@b2_case@@YAHXZ"()
  %t2 = call i32 @"?go@b3_case@@YAHXZ"()
  %t3 = call i32 @"?go@b4_case@@YAHXZ"()
  %t4 = call i32 @"?go@b5_case@@YAHXZ"()
  %t5 = call i32 @"?go@c1_case@@YAHXZ"()
  %t6 = call i32 @"?go@c2_case@@YAHXZ"()
  %t7 = call i32 @"?go@c3_case@@YAHXZ"()
  ret i32 0
}

define internal i32 @"?go@b1_case@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$outer@HH@b1_case@@YAHHH@Z"(i32 4, i32 5)
  %t1 = call i32 @"??$outer@$$V@b1_case@@YAHXZ"()
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t1, i32 %t0)
  ret i32 0
}

define internal i8 @"lambda.1"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  store i32 %a2, ptr %v96, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal void @"lambda.3"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  %t0 = load i32, ptr %v94, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v95, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v190 = alloca i32, align 4
  %v45 = alloca [4 x i32], align 4
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v95, align 8
  store i32 %a0, ptr %v190, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v190, align 4
  %t1 = trunc i64 2 to i32
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v45, align 4
  %t3 = getelementptr inbounds i8, ptr %v45, i64 4
  %t4 = load ptr, ptr %v94, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = trunc i64 1 to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %t3, align 4
  %t8 = getelementptr inbounds i8, ptr %v45, i64 8
  %t9 = load ptr, ptr %v95, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = trunc i64 1 to i32
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %t8, align 4
  %t13 = getelementptr inbounds i8, ptr %v45, i64 12
  store i32 0, ptr %t13, align 4
  store i32 0, ptr %v46, align 4
  store ptr %v45, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %v45, i64 16
  store ptr %t14, ptr %m1, align 8
  br label %L1
L1:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load ptr, ptr %m1, align 8
  %t17 = icmp ne ptr %t15, %t16
  br i1 %t17, label %L2, label %L4
L2:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %v47, align 4
  %t20 = load i32, ptr %v46, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = load i32, ptr %v47, align 4
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v46, align 4
  br label %L3
L3:
  %t24 = load ptr, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  store ptr %t25, ptr %m0, align 8
  br label %L1
L4:
  %t26 = load i32, ptr %v46, align 4
  ret i32 %t26
}

define internal i32 @"?go@b2_case@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %v41 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.1"(ptr %v41, i32 1, i32 2, i32 3)
  store i8 %t0, ptr %m1, align 1
  call void @"lambda.3"(ptr %m1, ptr sret([8 x i8]) align 4 %m2, i32 1, i32 2)
  %t1 = call i32 @"lambda.5"(ptr %m2, i32 5)
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t1)
  ret i32 0
}

define internal void @"lambda.7"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  store i32 %a2, ptr %v96, align 4
  %t0 = load i32, ptr %v94, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v95, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v96, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v190 = alloca i32, align 4
  %v191 = alloca i32, align 4
  %v53 = alloca [7 x i32], align 4
  %v54 = alloca [5 x i8], align 1
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v95, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v96, align 8
  store i32 %a0, ptr %v190, align 4
  store i32 %a1, ptr %v191, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 28, i1 false)
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v53, align 4
  %t2 = getelementptr inbounds i8, ptr %v53, i64 4
  %t3 = load ptr, ptr %v95, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v53, i64 8
  %t6 = load ptr, ptr %v96, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %v53, i64 12
  %t9 = load i32, ptr %v190, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v53, i64 16
  %t11 = load i32, ptr %v191, align 4
  store i32 %t11, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %v53, i64 20
  %t13 = trunc i64 3 to i32
  store i32 %t13, ptr %t12, align 4
  %t14 = getelementptr inbounds i8, ptr %v53, i64 24
  %t15 = trunc i64 2 to i32
  store i32 %t15, ptr %t14, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v54, i8 0, i64 5, i1 false)
  %t16 = load ptr, ptr %v94, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = trunc i32 %t17 to i8
  store i8 %t18, ptr %v54, align 1
  %t19 = getelementptr inbounds i8, ptr %v54, i64 1
  %t20 = load ptr, ptr %v95, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = trunc i32 %t21 to i8
  store i8 %t22, ptr %t19, align 1
  %t23 = getelementptr inbounds i8, ptr %v54, i64 2
  %t24 = load ptr, ptr %v96, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = trunc i32 %t25 to i8
  store i8 %t26, ptr %t23, align 1
  %t27 = getelementptr inbounds i8, ptr %v54, i64 3
  %t28 = load i32, ptr %v190, align 4
  %t29 = trunc i32 %t28 to i8
  store i8 %t29, ptr %t27, align 1
  %t30 = getelementptr inbounds i8, ptr %v54, i64 4
  %t31 = load i32, ptr %v191, align 4
  %t32 = trunc i32 %t31 to i8
  store i8 %t32, ptr %t30, align 1
  store i32 0, ptr %v55, align 4
  store ptr %v53, ptr %m0, align 8
  %t33 = getelementptr inbounds i8, ptr %v53, i64 28
  store ptr %t33, ptr %m1, align 8
  br label %L1
L1:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = load ptr, ptr %m1, align 8
  %t36 = icmp ne ptr %t34, %t35
  br i1 %t36, label %L2, label %L4
L2:
  %t37 = load ptr, ptr %m0, align 8
  %t38 = load i32, ptr %t37, align 4
  store i32 %t38, ptr %v56, align 4
  %t39 = load i32, ptr %v55, align 4
  %t40 = mul nsw i32 %t39, 10
  %t41 = load i32, ptr %v56, align 4
  %t42 = add nsw i32 %t40, %t41
  store i32 %t42, ptr %v55, align 4
  br label %L3
L3:
  %t43 = load ptr, ptr %m0, align 8
  %t44 = getelementptr inbounds i8, ptr %t43, i64 4
  store ptr %t44, ptr %m0, align 8
  br label %L1
L4:
  %t45 = load i32, ptr %v55, align 4
  %t46 = trunc i64 5 to i32
  %t47 = add nsw i32 %t45, %t46
  ret i32 %t47
}

define internal i32 @"?go@b3_case@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [12 x i8], align 4
  %v50 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v50, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.7"(ptr %v50, ptr sret([12 x i8]) align 4 %m1, i32 1, i32 2, i32 3)
  %t0 = call i32 @"lambda.9"(ptr %m1, i32 4, i32 5)
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t0)
  ret i32 0
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  %v61 = alloca [3 x [8 x i8]], align 4
  %v62 = alloca [2 x [2 x i32]], align 4
  %v63 = alloca i32, align 4
  %v64 = alloca ptr, align 8
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v94, align 4
  store i32 %t0, ptr %v61, align 4
  %t1 = getelementptr inbounds i8, ptr %v61, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v61, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  %t3 = load i32, ptr %v95, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v61, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 7, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 8, ptr %t6, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 8, i1 false)
  %t7 = load i32, ptr %v94, align 4
  store i32 %t7, ptr %v62, align 4
  %t8 = getelementptr inbounds i8, ptr %v62, i64 4
  %t9 = load i32, ptr %v94, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v62, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 8, i1 false)
  %t11 = load i32, ptr %v95, align 4
  store i32 %t11, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %t10, i64 4
  %t13 = load i32, ptr %v95, align 4
  store i32 %t13, ptr %t12, align 4
  store i32 0, ptr %v63, align 4
  store ptr %v61, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %v61, i64 24
  store ptr %t14, ptr %m1, align 8
  br label %L1
L1:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load ptr, ptr %m1, align 8
  %t17 = icmp ne ptr %t15, %t16
  br i1 %t17, label %L2, label %L4
L2:
  %t18 = load ptr, ptr %m0, align 8
  store ptr %t18, ptr %v64, align 8
  %t19 = load i32, ptr %v63, align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = load ptr, ptr %v64, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  %t24 = load ptr, ptr %v64, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t23, %t26
  store i32 %t27, ptr %v63, align 4
  br label %L3
L3:
  %t28 = load ptr, ptr %m0, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 8
  store ptr %t29, ptr %m0, align 8
  br label %L1
L4:
  %t30 = load i32, ptr %v63, align 4
  %t31 = trunc i64 16 to i32
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define internal i32 @"?go@b4_case@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v59 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v59, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.11"(ptr %v59, i32 1, i32 2)
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t0)
  ret i32 0
}

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v70 = alloca [3 x i32], align 4
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v95, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v96, align 8
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v69, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v70, align 4
  %t4 = getelementptr inbounds i8, ptr %v70, i64 4
  %t5 = load ptr, ptr %v95, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v69, align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %t4, align 4
  %t9 = getelementptr inbounds i8, ptr %v70, i64 8
  %t10 = load ptr, ptr %v96, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v69, align 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %t9, align 4
  store i32 0, ptr %v71, align 4
  store ptr %v70, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %v70, i64 12
  store ptr %t14, ptr %m1, align 8
  br label %L1
L1:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load ptr, ptr %m1, align 8
  %t17 = icmp ne ptr %t15, %t16
  br i1 %t17, label %L2, label %L4
L2:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %v72, align 4
  %t20 = load i32, ptr %v71, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = load i32, ptr %v72, align 4
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v71, align 4
  br label %L3
L3:
  %t24 = load ptr, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  store ptr %t25, ptr %m0, align 8
  br label %L1
L4:
  %t26 = load i32, ptr %v71, align 4
  ret i32 %t26
}

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v70 = alloca [3 x i32], align 4
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v95, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v96, align 8
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v69, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v70, align 4
  %t4 = getelementptr inbounds i8, ptr %v70, i64 4
  %t5 = load ptr, ptr %v95, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v69, align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %t4, align 4
  %t9 = getelementptr inbounds i8, ptr %v70, i64 8
  %t10 = load ptr, ptr %v96, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v69, align 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %t9, align 4
  store i32 0, ptr %v71, align 4
  store ptr %v70, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %v70, i64 12
  store ptr %t14, ptr %m1, align 8
  br label %L1
L1:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load ptr, ptr %m1, align 8
  %t17 = icmp ne ptr %t15, %t16
  br i1 %t17, label %L2, label %L4
L2:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %v72, align 4
  %t20 = load i32, ptr %v71, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = load i32, ptr %v72, align 4
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v71, align 4
  br label %L3
L3:
  %t24 = load ptr, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  store ptr %t25, ptr %m0, align 8
  br label %L1
L4:
  %t26 = load i32, ptr %v71, align 4
  ret i32 %t26
}

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v70 = alloca [3 x i32], align 4
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v95, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v96, align 8
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v69, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v70, align 4
  %t4 = getelementptr inbounds i8, ptr %v70, i64 4
  %t5 = load ptr, ptr %v95, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v69, align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %t4, align 4
  %t9 = getelementptr inbounds i8, ptr %v70, i64 8
  %t10 = load ptr, ptr %v96, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v69, align 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %t9, align 4
  store i32 0, ptr %v71, align 4
  store ptr %v70, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %v70, i64 12
  store ptr %t14, ptr %m1, align 8
  br label %L1
L1:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load ptr, ptr %m1, align 8
  %t17 = icmp ne ptr %t15, %t16
  br i1 %t17, label %L2, label %L4
L2:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %v72, align 4
  %t20 = load i32, ptr %v71, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = load i32, ptr %v72, align 4
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v71, align 4
  br label %L3
L3:
  %t24 = load ptr, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  store ptr %t25, ptr %m0, align 8
  br label %L1
L4:
  %t26 = load i32, ptr %v71, align 4
  ret i32 %t26
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  store i32 %a2, ptr %v96, align 4
  %t0 = load i32, ptr %v94, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v95, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v96, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load i32, ptr %v94, align 4
  %t6 = call i32 @"lambda.15"(ptr %m0, i32 %t5)
  %t7 = load i32, ptr %v94, align 4
  store i32 %t7, ptr %m1, align 4
  %t8 = getelementptr inbounds i8, ptr %m1, i64 4
  %t9 = load i32, ptr %v95, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %m1, i64 8
  %t11 = load i32, ptr %v96, align 4
  store i32 %t11, ptr %t10, align 4
  %t12 = load i32, ptr %v95, align 4
  %t13 = call i32 @"lambda.17"(ptr %m1, i32 %t12)
  %t14 = load i32, ptr %v94, align 4
  store i32 %t14, ptr %m2, align 4
  %t15 = getelementptr inbounds i8, ptr %m2, i64 4
  %t16 = load i32, ptr %v95, align 4
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %m2, i64 8
  %t18 = load i32, ptr %v96, align 4
  store i32 %t18, ptr %t17, align 4
  %t19 = load i32, ptr %v96, align 4
  %t20 = call i32 @"lambda.19"(ptr %m2, i32 %t19)
  %t21 = add nsw i32 %t13, %t20
  %t22 = add nsw i32 %t6, %t21
  ret i32 %t22
}

define internal i32 @"?go@b5_case@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v67 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v67, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.13"(ptr %v67, i32 1, i32 2, i32 3)
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t0)
  ret i32 0
}

define internal void @"lambda.21"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  store i32 %a2, ptr %v96, align 4
  %t0 = load i32, ptr %v94, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v95, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v96, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

define internal i32 @"lambda.23"(ptr %closure, i32 %a0) {
L0:
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v190 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v95, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v96, align 8
  store i32 %a0, ptr %v190, align 4
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load ptr, ptr %v95, align 8
  %t2 = load ptr, ptr %v96, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 0
  %t5 = load i32, ptr %t1, align 4
  %t6 = add nsw i32 %t5, %t4
  %t7 = load i32, ptr %t0, align 4
  %t8 = add nsw i32 %t7, %t6
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v190, align 4
  %t11 = add nsw i32 %t10, 0
  %t12 = add nsw i32 %t9, %t11
  %t13 = trunc i64 3 to i32
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define internal i32 @"?go@c1_case@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [12 x i8], align 4
  %v75 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v75, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.21"(ptr %v75, ptr sret([12 x i8]) align 4 %m1, i32 1, i32 2, i32 3)
  %t0 = call i32 @"lambda.23"(ptr %m1, i32 4)
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t0)
  ret i32 0
}

define internal i32 @"?go@c2_case@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@$$V@c2_case@@YAHXZ"()
  %t1 = call i32 @"??$g@H@c2_case@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t2)
  ret i32 0
}

define internal i32 @"lambda.27"(ptr %closure, i32 %a0) {
L0:
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v91 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v95, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v96, align 8
  store i32 %a0, ptr %v91, align 4
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v91, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v95, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v91, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v96, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load i32, ptr %v91, align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = add nsw i32 %t3, %t12
  ret i32 %t13
}

define internal i32 @"lambda.29"(ptr %closure, i32 %a0) {
L0:
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v91 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v95, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v96, align 8
  store i32 %a0, ptr %v91, align 4
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v91, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v95, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v91, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v96, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load i32, ptr %v91, align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = add nsw i32 %t3, %t12
  ret i32 %t13
}

define internal i32 @"lambda.31"(ptr %closure, i32 %a0) {
L0:
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v91 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v95, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v96, align 8
  store i32 %a0, ptr %v91, align 4
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v91, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v95, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v91, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v96, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load i32, ptr %v91, align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = add nsw i32 %t3, %t12
  ret i32 %t13
}

define internal i32 @"lambda.25"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  store i32 %a2, ptr %v96, align 4
  %t0 = load i32, ptr %v94, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v95, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v96, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load i32, ptr %v94, align 4
  %t6 = call i32 @"lambda.27"(ptr %m0, i32 %t5)
  %t7 = load i32, ptr %v94, align 4
  store i32 %t7, ptr %m1, align 4
  %t8 = getelementptr inbounds i8, ptr %m1, i64 4
  %t9 = load i32, ptr %v95, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %m1, i64 8
  %t11 = load i32, ptr %v96, align 4
  store i32 %t11, ptr %t10, align 4
  %t12 = load i32, ptr %v95, align 4
  %t13 = call i32 @"lambda.29"(ptr %m1, i32 %t12)
  %t14 = load i32, ptr %v94, align 4
  store i32 %t14, ptr %m2, align 4
  %t15 = getelementptr inbounds i8, ptr %m2, i64 4
  %t16 = load i32, ptr %v95, align 4
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %m2, i64 8
  %t18 = load i32, ptr %v96, align 4
  store i32 %t18, ptr %t17, align 4
  %t19 = load i32, ptr %v96, align 4
  %t20 = call i32 @"lambda.31"(ptr %m2, i32 %t19)
  %t21 = add nsw i32 %t13, %t20
  %t22 = add nsw i32 %t6, %t21
  ret i32 %t22
}

define internal i32 @"?go@c3_case@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v89 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v89, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.25"(ptr %v89, i32 1, i32 2, i32 3)
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t0)
  ret i32 0
}

define internal i32 @"lambda.33"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v190 = alloca i32, align 4
  %v191 = alloca i32, align 4
  %v192 = alloca i32, align 4
  %v33 = alloca [6 x i32], align 4
  %v34 = alloca [4 x i32], align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v95, align 8
  store i32 %a0, ptr %v190, align 4
  store i32 %a1, ptr %v191, align 4
  store i32 %a2, ptr %v192, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 24, i1 false)
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 3 to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v33, align 4
  %t4 = getelementptr inbounds i8, ptr %v33, i64 4
  %t5 = load ptr, ptr %v95, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = trunc i64 3 to i32
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %t4, align 4
  %t9 = getelementptr inbounds i8, ptr %v33, i64 8
  %t10 = load i32, ptr %v190, align 4
  %t11 = trunc i64 2 to i32
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %t9, align 4
  %t13 = getelementptr inbounds i8, ptr %v33, i64 12
  %t14 = load i32, ptr %v191, align 4
  %t15 = trunc i64 2 to i32
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %t13, align 4
  %t17 = getelementptr inbounds i8, ptr %v33, i64 16
  %t18 = load i32, ptr %v192, align 4
  %t19 = trunc i64 2 to i32
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %t17, align 4
  %t21 = getelementptr inbounds i8, ptr %v33, i64 20
  store i32 9, ptr %t21, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 16, i1 false)
  %t22 = load i32, ptr %v190, align 4
  %t23 = trunc i64 3 to i32
  %t24 = mul nsw i32 %t22, %t23
  store i32 %t24, ptr %v34, align 4
  %t25 = getelementptr inbounds i8, ptr %v34, i64 4
  %t26 = load i32, ptr %v191, align 4
  %t27 = trunc i64 3 to i32
  %t28 = mul nsw i32 %t26, %t27
  store i32 %t28, ptr %t25, align 4
  %t29 = getelementptr inbounds i8, ptr %v34, i64 8
  %t30 = load i32, ptr %v192, align 4
  %t31 = trunc i64 3 to i32
  %t32 = mul nsw i32 %t30, %t31
  store i32 %t32, ptr %t29, align 4
  %t33 = getelementptr inbounds i8, ptr %v34, i64 12
  store i32 1, ptr %t33, align 4
  store i32 0, ptr %v35, align 4
  store ptr %v33, ptr %m0, align 8
  %t34 = getelementptr inbounds i8, ptr %v33, i64 24
  store ptr %t34, ptr %m1, align 8
  br label %L1
L1:
  %t35 = load ptr, ptr %m0, align 8
  %t36 = load ptr, ptr %m1, align 8
  %t37 = icmp ne ptr %t35, %t36
  br i1 %t37, label %L2, label %L4
L2:
  %t38 = load ptr, ptr %m0, align 8
  %t39 = load i32, ptr %t38, align 4
  store i32 %t39, ptr %v36, align 4
  %t40 = load i32, ptr %v35, align 4
  %t41 = mul nsw i32 %t40, 11
  %t42 = load i32, ptr %v36, align 4
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v35, align 4
  br label %L3
L3:
  %t44 = load ptr, ptr %m0, align 8
  %t45 = getelementptr inbounds i8, ptr %t44, i64 4
  store ptr %t45, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v34, ptr %m2, align 8
  %t46 = getelementptr inbounds i8, ptr %v34, i64 16
  store ptr %t46, ptr %m3, align 8
  br label %L5
L5:
  %t47 = load ptr, ptr %m2, align 8
  %t48 = load ptr, ptr %m3, align 8
  %t49 = icmp ne ptr %t47, %t48
  br i1 %t49, label %L6, label %L8
L6:
  %t50 = load ptr, ptr %m2, align 8
  %t51 = load i32, ptr %t50, align 4
  store i32 %t51, ptr %v37, align 4
  %t52 = load i32, ptr %v35, align 4
  %t53 = mul nsw i32 %t52, 5
  %t54 = load i32, ptr %v37, align 4
  %t55 = add nsw i32 %t53, %t54
  store i32 %t55, ptr %v35, align 4
  br label %L7
L7:
  %t56 = load ptr, ptr %m2, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 4
  store ptr %t57, ptr %m2, align 8
  br label %L5
L8:
  %t58 = load i32, ptr %v35, align 4
  %t59 = add i64 24, 16
  %t60 = trunc i64 %t59 to i32
  %t61 = add nsw i32 %t58, %t60
  ret i32 %t61
}

define internal i32 @"??$outer@HH@b1_case@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  %t0 = load i32, ptr %v94, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v95, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = call i32 @"lambda.33"(ptr %m0, i32 1, i32 2, i32 3)
  ret i32 %t3
}

define internal i32 @"lambda.35"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  %v33 = alloca [4 x i32], align 4
  %v34 = alloca [4 x i32], align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  store i32 %a2, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v94, align 4
  %t1 = trunc i64 0 to i32
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v33, align 4
  %t3 = getelementptr inbounds i8, ptr %v33, i64 4
  %t4 = load i32, ptr %v95, align 4
  %t5 = trunc i64 0 to i32
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %t3, align 4
  %t7 = getelementptr inbounds i8, ptr %v33, i64 8
  %t8 = load i32, ptr %v96, align 4
  %t9 = trunc i64 0 to i32
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %t7, align 4
  %t11 = getelementptr inbounds i8, ptr %v33, i64 12
  store i32 9, ptr %t11, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 16, i1 false)
  %t12 = load i32, ptr %v94, align 4
  %t13 = trunc i64 3 to i32
  %t14 = mul nsw i32 %t12, %t13
  store i32 %t14, ptr %v34, align 4
  %t15 = getelementptr inbounds i8, ptr %v34, i64 4
  %t16 = load i32, ptr %v95, align 4
  %t17 = trunc i64 3 to i32
  %t18 = mul nsw i32 %t16, %t17
  store i32 %t18, ptr %t15, align 4
  %t19 = getelementptr inbounds i8, ptr %v34, i64 8
  %t20 = load i32, ptr %v96, align 4
  %t21 = trunc i64 3 to i32
  %t22 = mul nsw i32 %t20, %t21
  store i32 %t22, ptr %t19, align 4
  %t23 = getelementptr inbounds i8, ptr %v34, i64 12
  store i32 1, ptr %t23, align 4
  store i32 0, ptr %v35, align 4
  store ptr %v33, ptr %m0, align 8
  %t24 = getelementptr inbounds i8, ptr %v33, i64 16
  store ptr %t24, ptr %m1, align 8
  br label %L1
L1:
  %t25 = load ptr, ptr %m0, align 8
  %t26 = load ptr, ptr %m1, align 8
  %t27 = icmp ne ptr %t25, %t26
  br i1 %t27, label %L2, label %L4
L2:
  %t28 = load ptr, ptr %m0, align 8
  %t29 = load i32, ptr %t28, align 4
  store i32 %t29, ptr %v36, align 4
  %t30 = load i32, ptr %v35, align 4
  %t31 = mul nsw i32 %t30, 11
  %t32 = load i32, ptr %v36, align 4
  %t33 = add nsw i32 %t31, %t32
  store i32 %t33, ptr %v35, align 4
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 4
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v34, ptr %m2, align 8
  %t36 = getelementptr inbounds i8, ptr %v34, i64 16
  store ptr %t36, ptr %m3, align 8
  br label %L5
L5:
  %t37 = load ptr, ptr %m2, align 8
  %t38 = load ptr, ptr %m3, align 8
  %t39 = icmp ne ptr %t37, %t38
  br i1 %t39, label %L6, label %L8
L6:
  %t40 = load ptr, ptr %m2, align 8
  %t41 = load i32, ptr %t40, align 4
  store i32 %t41, ptr %v37, align 4
  %t42 = load i32, ptr %v35, align 4
  %t43 = mul nsw i32 %t42, 5
  %t44 = load i32, ptr %v37, align 4
  %t45 = add nsw i32 %t43, %t44
  store i32 %t45, ptr %v35, align 4
  br label %L7
L7:
  %t46 = load ptr, ptr %m2, align 8
  %t47 = getelementptr inbounds i8, ptr %t46, i64 4
  store ptr %t47, ptr %m2, align 8
  br label %L5
L8:
  %t48 = load i32, ptr %v35, align 4
  %t49 = add i64 16, 16
  %t50 = trunc i64 %t49 to i32
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

define internal i32 @"??$outer@$$V@b1_case@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.35"(ptr %m0, i32 1, i32 2, i32 3)
  ret i32 %t0
}

define internal i32 @"lambda.39"(ptr %closure, i32 %a0) {
L0:
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  %t0 = mul nsw i32 0, 100
  ret i32 %t0
}

define internal i32 @"lambda.37"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  %t0 = call i32 @"lambda.39"(ptr %m0, i32 5)
  ret i32 %t0
}

define internal i32 @"??$g@$$V@c2_case@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.37"(ptr %m0, i32 1, i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.43"(ptr %closure, i32 %a0) {
L0:
  %v94 = alloca ptr, align 8
  %v85 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  store i32 %a0, ptr %v85, align 4
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 0
  %t3 = mul nsw i32 %t2, 100
  ret i32 %t3
}

define internal i32 @"lambda.41"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v94 = alloca ptr, align 8
  %v190 = alloca i32, align 4
  %v191 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v94, align 8
  store i32 %a0, ptr %v190, align 4
  store i32 %a1, ptr %v191, align 4
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.43"(ptr %m0, i32 5)
  ret i32 %t2
}

define internal i32 @"??$g@H@c2_case@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  %t0 = load i32, ptr %v94, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.41"(ptr %m0, i32 1, i32 2)
  ret i32 %t1
}

@.str.0 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.6 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.7 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)


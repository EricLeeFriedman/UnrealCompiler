target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v31 = alloca [3 x i32], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v31, align 4
  %t2 = getelementptr inbounds i8, ptr %v31, i64 4
  %t3 = load ptr, ptr %v34, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 7, ptr %t5, align 4
  %t6 = sext i32 4 to i64
  %t7 = udiv i64 12, %t6
  %t8 = sext i32 1 to i64
  %t9 = sub i64 %t7, %t8
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v31, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = trunc i64 12 to i32
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define internal void @"lambda.5"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  store i32 %a1, ptr %v34, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v34, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v20 = alloca [4 x i32], align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  store i32 %a1, ptr %v34, align 4
  store i32 %a2, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 16, i1 false)
  store i32 0, ptr %v20, align 4
  %t0 = getelementptr inbounds i8, ptr %v20, i64 4
  %t1 = load i32, ptr %v33, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %v20, i64 8
  %t3 = load i32, ptr %v34, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %v20, i64 12
  %t5 = load i32, ptr %v35, align 4
  store i32 %t5, ptr %t4, align 4
  store i32 0, ptr %v21, align 4
  store ptr %v20, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %v20, i64 16
  store ptr %t6, ptr %m1, align 8
  br label %L1
L1:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %m1, align 8
  %t9 = icmp ne ptr %t7, %t8
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %v22, align 4
  %t12 = load i32, ptr %v21, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = load i32, ptr %v22, align 4
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v21, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  store ptr %t17, ptr %m0, align 8
  br label %L1
L4:
  %t18 = load i32, ptr %v21, align 4
  %t19 = trunc i64 16 to i32
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v25 = alloca [2 x [8 x i8]], align 4
  store i32 %a0, ptr %v33, align 4
  store i32 %a1, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %v25, align 4
  %t1 = getelementptr inbounds i8, ptr %v25, i64 4
  %t2 = load i32, ptr %v33, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %v25, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = load i32, ptr %v34, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  %t7 = load i32, ptr %v34, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  %t9 = udiv i64 16, 8
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 100
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %v25, i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

define internal i32 @"lambda.8"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v28 = alloca [2 x ptr], align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v28, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %v28, align 8
  %t1 = getelementptr inbounds i8, ptr %v28, i64 8
  %t2 = load ptr, ptr %v34, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = trunc i64 16 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 4
  %v18 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  %v26 = alloca [1 x i8], align 1
  %v29 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v18, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m2, i64 1, i1 false)
  call void @"lambda.5"(ptr %m3, ptr sret([8 x i8]) align 4 %m4, i32 1, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %m4, i64 8, i1 false)
  %t0 = call i32 @"lambda.6"(ptr %v18, i32 1, i32 2, i32 3)
  %t1 = call i32 @"lambda.7"(ptr %v23, i32 1, i32 2)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.8"(ptr %v26, ptr @.str.1, ptr @.str.0)
  %t5 = mul nsw i32 %t4, 100000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"lambda.3"(ptr %v29)
  %t8 = mul nsw i32 %t7, 10000000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

@.str.0 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"a\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


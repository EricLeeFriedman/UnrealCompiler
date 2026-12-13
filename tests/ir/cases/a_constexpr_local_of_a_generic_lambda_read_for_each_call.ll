target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  ret i32 4
}

define internal i32 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %a0, ptr %v47, align 8
  ret i32 204
}

define internal i32 @"lambda.5"(ptr %closure, i8 %a0) {
L0:
  %v50 = alloca i8, align 1
  %v51 = alloca i32, align 4
  store i8 %a0, ptr %v50, align 1
  ret i32 1
}

define internal i32 @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %a0, ptr %v50, align 8
  ret i32 204
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [204 x i8], align 4
  %m5 = alloca [204 x i8], align 4
  %v37 = alloca i32, align 4
  %v38 = alloca [8 x i8], align 8
  %v45 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  store i32 0, ptr %v37, align 4
  store ptr %v37, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v45, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v49, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v38, i64 8, i1 false)
  %t0 = load i64, ptr %m3, align 8
  %t1 = call i32 @"??$Call@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i64 %t0)
  %t2 = load i32, ptr %v37, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.3"(ptr %v45, i32 1)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 204, i1 false)
  %t8 = call i32 @"lambda.4"(ptr %v45, ptr %m4)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"lambda.5"(ptr %v49, i8 97)
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t10, %t12
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 204, i1 false)
  %t14 = call i32 @"lambda.6"(ptr %v49, ptr %m5)
  %t15 = mul nsw i32 %t14, 1000000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i8, align 1
  %v43 = alloca [2 x i32], align 4
  %v44 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v37, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = sext i32 100 to i64
  %t1 = icmp ugt i64 4, %t0
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v41, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 8, i1 false)
  store i32 0, ptr %v44, align 4
  %t3 = load i32, ptr %v40, align 4
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v43, i64 %t5
  store i32 %t3, ptr %t6, align 4
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v43, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %v44, align 4
  %t11 = load i32, ptr %v44, align 4
  %t12 = load ptr, ptr %v37, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, %t11
  store i32 %t14, ptr %t12, align 4
  %t15 = load i32, ptr %v44, align 4
  ret i32 %t15
}

define internal i32 @"lambda.8"(ptr %closure, ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i8, align 1
  %v43 = alloca [2 x ptr], align 8
  %v44 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v37, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = sext i32 100 to i64
  %t1 = icmp ugt i64 204, %t0
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v41, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v43, i8 0, i64 16, i1 false)
  store i32 0, ptr %v44, align 4
  %t3 = load ptr, ptr %v40, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %v43, i64 %t5
  store ptr %t3, ptr %t6, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v43, i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 200
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %v44, align 4
  %t13 = load i32, ptr %v44, align 4
  %t14 = load ptr, ptr %v37, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, %t13
  store i32 %t16, ptr %t14, align 4
  %t17 = load i32, ptr %v44, align 4
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$Call@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [204 x i8], align 4
  %v33 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v33, align 8
  %t0 = call i32 @"lambda.7"(ptr %v33, i32 3)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 204, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 200, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 200
  store i32 5, ptr %t1, align 4
  %t2 = call i32 @"lambda.8"(ptr %v33, ptr %m0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"??$Call@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


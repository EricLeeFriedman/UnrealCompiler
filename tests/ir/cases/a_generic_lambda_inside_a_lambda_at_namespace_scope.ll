target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?foo@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?bar@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?baz@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v14 = alloca i32, align 4
  %v15 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v14, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v15, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v14, align 4
  %t1 = call i32 @"lambda.2"(ptr %v15, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v18 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v18, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v18 = alloca ptr, align 8
  %v19 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v19, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.7"(ptr %v19, i32 1)
  ret i32 %t2
}

define internal void @"lambda.4"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v22, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v26 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v22, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr @"static.29.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.29.0", align 4
  %t2 = load i32, ptr @"static.29.0", align 4
  %t3 = load i32, ptr %v28, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v26, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v22, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define internal double @"lambda.15"(ptr %closure, double %a0) {
L0:
  %v26 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v28 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v22, align 8
  store double %a0, ptr %v28, align 8
  %t0 = load i32, ptr @"static.29.1", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.29.1", align 4
  %t2 = load i32, ptr @"static.29.1", align 4
  %t3 = load double, ptr %v28, align 8
  %t4 = sitofp i32 %t2 to double
  %t5 = fadd double %t4, %t3
  %t6 = load ptr, ptr %v26, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sitofp i32 %t7 to double
  %t9 = fadd double %t5, %t8
  %t10 = load ptr, ptr %v22, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = sitofp i32 %t11 to double
  %t13 = fadd double %t9, %t12
  ret double %t13
}

define internal double @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v22 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %m0, i64 8, i1 false)
  %t4 = call i32 @"lambda.14"(ptr %v27, i32 1)
  %t5 = call double @"lambda.15"(ptr %v27, double 0x4004000000000000)
  %t6 = sitofp i32 %t4 to double
  %t7 = fadd double %t6, %t5
  ret double %t7
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v22 = alloca i32, align 4
  %v23 = alloca [8 x i8], align 8
  %v25 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v22, align 4
  store ptr %v22, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v23, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i32, ptr %v22, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v25, ptr align 4 %m1, i64 4, i1 false)
  %t1 = call i32 @"lambda.11"(ptr %v23, i32 1)
  %t2 = call double @"lambda.12"(ptr %v25, i32 3)
  %t3 = fptosi double %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.19"(ptr %v34, i32 1)
  ret i32 %t2
}

define internal void @"lambda.16"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal i32 @"lambda.22"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = load ptr, ptr %v39, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.20"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v40, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"lambda.22"(ptr %v40, i32 2)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call i32 @"lambda.0"(ptr @"?foo@@3V<lambda_1>@0?A0x74C3D617@@A", i32 3)
  call void @"lambda.4"(ptr @"?bar@@3V<lambda_1>@0?A0x74C3D617@@A", ptr sret([4 x i8]) align 4 %m0, i32 4)
  %t1 = call i32 @"lambda.5"(ptr %m0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.8"(ptr @"?baz@@3V<lambda_1>@0?A0x74C3D617@@A", i32 2)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"lambda.8"(ptr @"?baz@@3V<lambda_1>@0?A0x74C3D617@@A", i32 3)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  call void @"lambda.16"(ptr @"??$tv@H@@3V<lambda_1>@?$tv@H@@A", ptr sret([4 x i8]) align 4 %m1, i32 5)
  %t10 = call i32 @"lambda.17"(ptr %m1)
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"lambda.20"(ptr @"?m@S@@2V<lambda_1>@01@A", i32 6)
  %t14 = mul nsw i32 %t13, 1000000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

@"static.29.0" = internal global i32 0, align 4

@"static.29.1" = internal global i32 0, align 4

@"??$tv@H@@3V<lambda_1>@?$tv@H@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$tv@H@@3V<lambda_1>@?$tv@H@@A" = comdat any

@"?m@S@@2V<lambda_1>@01@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?m@S@@2V<lambda_1>@01@A" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


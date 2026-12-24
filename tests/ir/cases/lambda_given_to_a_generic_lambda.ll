target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v28 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v23, align 8
  store i8 %a0, ptr %v28, align 1
  %t0 = load i8, ptr %v28, align 1
  %t1 = load ptr, ptr %v23, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i8 %t0 to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  ret void
}

define internal i32 @"lambda.2"(ptr %closure, i8 %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v29 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v23, align 8
  store i8 %a0, ptr %v29, align 1
  %t0 = load i8, ptr %v29, align 1
  %t1 = load ptr, ptr %v23, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i8 %t0 to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  ret i32 2
}

define internal void @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v30 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v23, align 8
  store i8 %a0, ptr %v30, align 1
  %t0 = load i8, ptr %v30, align 1
  %t1 = load ptr, ptr %v23, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i8 %t0 to i32
  %t4 = sub nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  ret void
}

define internal void @"lambda.4"(ptr %closure, i8 %a0) {
L0:
  %v31 = alloca ptr, align 8
  %v34 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  store i8 %a0, ptr %v34, align 1
  %t0 = load i8, ptr %v34, align 1
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = zext i8 %t0 to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  ret void
}

define internal void @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = trunc i32 1 to i8
  call void @"lambda.4"(ptr %t0, i8 %t1)
  %t2 = load ptr, ptr %v39, align 8
  %t3 = trunc i32 9 to i8
  call void @"lambda.4"(ptr %t2, i8 %t3)
  %t4 = load ptr, ptr %v31, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  ret void
}

define internal void @"lambda.8"(ptr %closure, i8 %a0) {
L0:
  %v31 = alloca ptr, align 8
  %v40 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  store i8 %a0, ptr %v40, align 1
  %t0 = load i8, ptr %v40, align 1
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i8 %t0 to i32
  %t4 = mul nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  ret void
}

define internal void @"lambda.11"(ptr %closure, i8 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v36, align 8
  store i8 %a0, ptr %v37, align 1
  %t0 = load i8, ptr %v37, align 1
  %t1 = zext i8 %t0 to i32
  %t2 = icmp sgt i32 %t1, 3
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v36, align 8
  %t4 = load i8, ptr %v37, align 1
  call void @"lambda.8"(ptr %t3, i8 %t4)
  ret void
L2:
  %t5 = load ptr, ptr %v33, align 8
  %t6 = load i8, ptr %v37, align 1
  call void @"lambda.4"(ptr %t5, i8 %t6)
  ret void
}

define internal void @"lambda.9"(ptr %closure, ptr sret([16 x i8]) align 8 %ret, i64 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v33 = alloca ptr, align 8
  %v36 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  store i64 %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v33, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v36, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

define internal void @"lambda.12"(ptr %closure, ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = trunc i32 1 to i8
  call void @"lambda.11"(ptr %t0, i8 %t1)
  %t2 = load ptr, ptr %v39, align 8
  %t3 = trunc i32 9 to i8
  call void @"lambda.11"(ptr %t2, i8 %t3)
  %t4 = load ptr, ptr %v31, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  ret void
}

define dso_local i32 @"?second@@YAHAEAUOut@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 8
  %v35 = alloca [8 x i8], align 8
  %v38 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v33, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v33, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v35, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load ptr, ptr %v31, align 8
  store ptr %t1, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 %m2, i64 8, i1 false)
  call void @"lambda.7"(ptr %v38, ptr %v33)
  %t2 = load ptr, ptr %v31, align 8
  store ptr %t2, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m4, i64 8, i1 false)
  %t3 = load i64, ptr %m3, align 8
  call void @"lambda.9"(ptr %v35, ptr sret([16 x i8]) align 8 %m5, i64 %t3)
  call void @"lambda.12"(ptr %v38, ptr %m5)
  %t4 = load ptr, ptr %v31, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca i32, align 4
  store i32 1, ptr %v42, align 4
  store i32 1, ptr %v43, align 4
  %t0 = call i32 @"?first@@YAHAEAUOut@@@Z"(ptr %v42)
  store i32 %t0, ptr %v44, align 4
  %t1 = load i32, ptr %v44, align 4
  %t2 = load i32, ptr %v42, align 4
  %t3 = mul nsw i32 10, %t2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?second@@YAHAEAUOut@@@Z"(ptr %v43)
  %t6 = mul nsw i32 100000, %t5
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"lambda.13"(ptr %closure, i8 %a0) {
L0:
  %v15 = alloca ptr, align 8
  %v18 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v15, align 8
  store i8 %a0, ptr %v18, align 1
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i8, ptr %v18, align 1
  call void @"lambda.1"(ptr %t0, i8 %t1)
  ret i32 1
}

define linkonce_odr dso_local void @"??$wrapped@V<lambda_2>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_2>@?1??first@@YAHAEAUOut@@@Z@@Z"(ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v15 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v15, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"??$wrapped@V<lambda_2>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_2>@?1??first@@YAHAEAUOut@@@Z@@Z" = comdat any

define internal i32 @"lambda.14"(ptr %closure, i64 %a0) {
L0:
  %v26 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = call i32 @"lambda.13"(ptr %v26, i8 98)
  ret i32 %t0
}

define internal i32 @"lambda.15"(ptr %closure, i64 %a0) {
L0:
  %v26 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = call i32 @"lambda.2"(ptr %v26, i8 98)
  ret i32 %t0
}

define internal i32 @"lambda.16"(ptr %closure, i8 %a0) {
L0:
  %v15 = alloca ptr, align 8
  %v18 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v15, align 8
  store i8 %a0, ptr %v18, align 1
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i8, ptr %v18, align 1
  call void @"lambda.3"(ptr %t0, i8 %t1)
  ret i32 1
}

define linkonce_odr dso_local void @"??$wrapped@V<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@Z"(ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v15 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v15, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"??$wrapped@V<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@Z" = comdat any

define dso_local i32 @"?first@@YAHAEAUOut@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %v23 = alloca ptr, align 8
  %v25 = alloca [1 x i8], align 1
  %v27 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load ptr, ptr %v23, align 8
  store ptr %t0, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"??$wrapped@V<lambda_2>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_2>@?1??first@@YAHAEAUOut@@@Z@@Z"(ptr sret([8 x i8]) align 8 %m3, i64 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v27, ptr align 8 %m3, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %v27, i64 8, i1 false)
  %t2 = load i64, ptr %m4, align 8
  %t3 = call i32 @"lambda.14"(ptr %v25, i64 %t2)
  %t4 = load ptr, ptr %v23, align 8
  store ptr %t4, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m6, i64 8, i1 false)
  %t5 = load i64, ptr %m5, align 8
  %t6 = call i32 @"lambda.15"(ptr %v25, i64 %t5)
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v23, align 8
  store ptr %t8, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m9, i64 8, i1 false)
  %t9 = load i64, ptr %m8, align 8
  call void @"??$wrapped@V<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@Z"(ptr sret([8 x i8]) align 8 %m10, i64 %t9)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m10, i64 8, i1 false)
  %t10 = load i64, ptr %m7, align 8
  %t11 = call i32 @"??$called@V<lambda_1>@?1???$wrapped@V<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@Z@@@YAHV<lambda_1>@?1???$wrapped@V<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@Z@@Z"(i64 %t10)
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$called@V<lambda_1>@?1???$wrapped@V<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@Z@@@YAHV<lambda_1>@?1???$wrapped@V<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@Z@@Z"(i64 %a0) comdat {
L0:
  %v20 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v20, align 8
  %t0 = call i32 @"lambda.16"(ptr %v20, i8 97)
  ret i32 %t0
}

$"??$called@V<lambda_1>@?1???$wrapped@V<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@Z@@@YAHV<lambda_1>@?1???$wrapped@V<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@@YA?A_PV<lambda_4>@?1??first@@YAHAEAUOut@@@Z@@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v11 = alloca i32, align 4
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  store i32 %a1, ptr %v12, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?one@@YAHH@Z"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?sum@@YAHHH@Z"(i32 %t3, i32 %t1)
  ret i32 %t4
}

define internal void @"lambda.6"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) {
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

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?one@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$call@V<lambda_5_9b2428ef397a00c3>@?1??run@@YAHXZ@@@YAHV<lambda_5_9b2428ef397a00c3>@?1??run@@YAHXZ@@Z"(i32 %t2)
  ret i32 %t3
}

define internal void @"lambda.7"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$call@V<lambda_8_9b2428ef397a00c3>@?1??run@@YAHXZ@@@YAHV<lambda_8_9b2428ef397a00c3>@?1??run@@YAHXZ@@Z"(i32 %t2)
  ret i32 %t3
}

define internal void @"lambda.9"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v21 = alloca [1 x i8], align 1
  %v23 = alloca [8 x i8], align 4
  %v24 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v21, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.6"(ptr %v21, ptr sret([8 x i8]) align 4 %m1, i32 4, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v23, ptr align 4 %m1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v24, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m3, i64 1, i1 false)
  call void @"lambda.7"(ptr %v24, ptr sret([4 x i8]) align 4 %m4, i32 7)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v30, ptr align 4 %m4, i64 4, i1 false)
  call void @"lambda.9"(ptr %v27, ptr sret([4 x i8]) align 4 %m5, i32 9)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v31, ptr align 4 %m5, i64 4, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v23)
  %t1 = call i32 @"lambda.4"(ptr %v30)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.5"(ptr %v31)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = trunc i64 8 to i32
  %t8 = mul nsw i32 %t7, 1000000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_5_9b2428ef397a00c3>@?1??run@@YAHXZ@@@YAHV<lambda_5_9b2428ef397a00c3>@?1??run@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = call i32 @"lambda.8"(ptr %v17, i32 0)
  ret i32 %t0
}

$"??$call@V<lambda_5_9b2428ef397a00c3>@?1??run@@YAHXZ@@@YAHV<lambda_5_9b2428ef397a00c3>@?1??run@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?one@@YAHH@Z"(i32 %t1)
  %t3 = load i32, ptr %v29, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_8_9b2428ef397a00c3>@?1??run@@YAHXZ@@@YAHV<lambda_8_9b2428ef397a00c3>@?1??run@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = call i32 @"lambda.11"(ptr %v17, i32 0)
  ret i32 %t0
}

$"??$call@V<lambda_8_9b2428ef397a00c3>@?1??run@@YAHXZ@@@YAHV<lambda_8_9b2428ef397a00c3>@?1??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


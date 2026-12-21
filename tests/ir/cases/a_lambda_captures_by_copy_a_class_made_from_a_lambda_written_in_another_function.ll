target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

define linkonce_odr dso_local void @"?all@@YA@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  store i32 %t0, ptr %m0, align 4
  call void @"??$make@V<lambda_1>@?1??all@@YA@H@Z@@@YA?A_P$$QEAV<lambda_1>@?1??all@@YA@H@Z@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %m0)
  ret void
}

$"?all@@YA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$make@V<lambda_1>@?1??all@@YA@H@Z@@@YA?A_P$$QEAV<lambda_1>@?1??all@@YA@H@Z@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t0, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 1, ptr %t1, align 4
  ret void
}

$"??$make@V<lambda_1>@?1??all@@YA@H@Z@@@YA?A_P$$QEAV<lambda_1>@?1??all@@YA@H@Z@@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v21, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load ptr, ptr %v21, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 %t0(i32 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v29, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0, ptr @"?twice@@YAHH@Z")
  %t2 = load ptr, ptr %v27, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v29, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %v27 = alloca [8 x i8], align 4
  %v28 = alloca [12 x i8], align 4
  call void @"?all@@YA@H@Z"(ptr sret([8 x i8]) align 4 %v27, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v27, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v28, ptr align 4 %m0, i64 12, i1 false)
  %t1 = call i32 @"lambda.1"(ptr %v28)
  ret i32 %t1
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


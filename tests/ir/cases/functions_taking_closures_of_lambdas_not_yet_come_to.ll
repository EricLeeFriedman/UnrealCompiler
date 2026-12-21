target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = call i32 @"??R?$Wrap@P6AHH@Z@@QEBAHH@Z"(ptr %t0, i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$Make@P6AHH@Z@@YA?A_PP6AHH@Z@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v19, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"??$Make@P6AHH@Z@@YA?A_PP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Wrap@P6AHH@Z@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v16, align 4
  %t3 = call i32 %t1(i32 %t2)
  ret i32 %t3
}

$"??R?$Wrap@P6AHH@Z@@QEBAHH@Z" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v32 = alloca ptr, align 8
  store ptr @"??$Apply@V<lambda_1>@?1???$Make@P6AHH@Z@@YA?A_PP6AHH@Z@Z@@@YAHV<lambda_1>@?1???$Make@P6AHH@Z@@YA?A_PP6AHH@Z@Z@H@Z", ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  call void @"??$Make@P6AHH@Z@@YA?A_PP6AHH@Z@Z"(ptr sret([8 x i8]) align 8 %m1, ptr @"?Twice@@YAHH@Z")
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 %t0(i64 %t1, i32 20)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$Apply@V<lambda_1>@?1???$Make@P6AHH@Z@@YA?A_PP6AHH@Z@Z@@@YAHV<lambda_1>@?1???$Make@P6AHH@Z@@YA?A_PP6AHH@Z@Z@H@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v27 = alloca [8 x i8], align 8
  %v28 = alloca i32, align 4
  store i64 %a0, ptr %v27, align 8
  store i32 %a1, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = call i32 @"lambda.0"(ptr %v27, i32 %t0)
  ret i32 %t1
}

$"??$Apply@V<lambda_1>@?1???$Make@P6AHH@Z@@YA?A_PP6AHH@Z@Z@@@YAHV<lambda_1>@?1???$Make@P6AHH@Z@@YA?A_PP6AHH@Z@Z@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?Twice@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?Twice@@YAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


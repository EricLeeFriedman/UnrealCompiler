target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?twice@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?more@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v20 = alloca i32, align 4
  %v22 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?twice@@3V<lambda_1>@0?A0x74C3D617@@A", i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@twice@?A0x74C3D617@@@@YAHV<lambda_1>@twice@?A0x74C3D617@@@Z"(i8 %t0)
  store i32 %t1, ptr %v20, align 4
  store ptr @"lambda.1.invoke", ptr %v22, align 8
  %t2 = load i32, ptr %v20, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"??$call@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr @"lambda.0.invoke")
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %v22, align 8
  %t7 = call i32 %t6(i32 3)
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@twice@?A0x74C3D617@@@@YAHV<lambda_1>@twice@?A0x74C3D617@@@Z"(i8 %a0) comdat {
L0:
  %v16 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v16, align 1
  %t0 = call i32 @"lambda.0"(ptr %v16, i32 5)
  ret i32 %t0
}

$"??$call@V<lambda_1>@twice@?A0x74C3D617@@@@YAHV<lambda_1>@twice@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 %t0(i32 5)
  ret i32 %t1
}

$"??$call@P6AHH@Z@@YAHP6AHH@Z@Z" = comdat any

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


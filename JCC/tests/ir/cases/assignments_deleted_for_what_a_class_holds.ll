target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?g1@@3HA" = comdat any

@"?g1@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v64, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__El1@@3V<lambda_1>@0@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l1@@3V<lambda_1>@0@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

$"??__El1@@3V<lambda_1>@0@A@@YAXXZ" = comdat any

$"?l1@@3V<lambda_1>@0@A" = comdat any

@"?l1@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"?l3@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?l3@@3V<lambda_1>@0@A" = comdat any

define dso_local i64 @"?c_0@@YA_KXZ"() {
L0:
  %v1004 = alloca i64, align 8
  store i64 6223092210139643785, ptr %v1004, align 8
  %t0 = load i64, ptr %v1004, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_1@@YA_KXZ"() {
L0:
  %v1008 = alloca i64, align 8
  store i64 8034048071497517640, ptr %v1008, align 8
  %t0 = load i64, ptr %v1008, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_2@@YA_KXZ"() {
L0:
  %v1012 = alloca i64, align 8
  store i64 2048591449368050012, ptr %v1012, align 8
  %t0 = load i64, ptr %v1012, align 8
  ret i64 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v1014 = alloca i64, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v1014, align 8
  %t1 = load i64, ptr %v1014, align 8
  %t2 = sext i32 31 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = call i64 @"?c_0@@YA_KXZ"()
  %t5 = add i64 %t3, %t4
  store i64 %t5, ptr %v1014, align 8
  %t6 = load i64, ptr %v1014, align 8
  %t7 = sext i32 31 to i64
  %t8 = mul i64 %t6, %t7
  %t9 = call i64 @"?c_1@@YA_KXZ"()
  %t10 = add i64 %t8, %t9
  store i64 %t10, ptr %v1014, align 8
  %t11 = load i64, ptr %v1014, align 8
  %t12 = sext i32 31 to i64
  %t13 = mul i64 %t11, %t12
  %t14 = call i64 @"?c_2@@YA_KXZ"()
  %t15 = add i64 %t13, %t14
  store i64 %t15, ptr %v1014, align 8
  %t16 = load i64, ptr %v1014, align 8
  %t17 = sext i32 100003 to i64
  %t18 = urem i64 %t16, %t17
  %t19 = trunc i64 %t18 to i32
  ret i32 %t19
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__El1@@3V<lambda_1>@0@A@@YAXXZ", ptr @"?l1@@3V<lambda_1>@0@A" }]

@llvm.used = appending global [1 x ptr] [ptr @"?l1@@3V<lambda_1>@0@A"], section "llvm.metadata"

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


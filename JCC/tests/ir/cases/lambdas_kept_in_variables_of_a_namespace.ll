target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?DefaultOp@@3V<lambda_1>@0@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?DefaultOp@@3V<lambda_1>@0@B" = comdat any

@"?Twice@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?AddOne@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?Plus@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?Plus@@3V<lambda_1>@0@A" = comdat any

@"?Count@@3HA" = dso_local global i32 5, align 4

$"?Limit@@3HB" = comdat any

@"?Limit@@3HB" = linkonce_odr dso_local constant i32 40, comdat, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = load i32, ptr %v19, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal ptr @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [3 x i32], align 4
  %v38 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 12, i1 false)
  store i32 1, ptr %v36, align 4
  %t0 = getelementptr inbounds i8, ptr %v36, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v36, i64 8
  store i32 3, ptr %t1, align 4
  store ptr @"lambda.0.invoke", ptr %v38, align 8
  store ptr @"lambda.2.invoke", ptr %v41, align 8
  %t2 = sext i32 3 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v36, i64 %t3
  %t5 = call i32 @"??$Range@PEAHP6AAEAHAEAPEAH@Z@?$Compat@H@@SAHPEAH0P6AAEAHAEAPEAH@Z@Z"(ptr %v36, ptr %t4, ptr @"lambda.4.invoke")
  %t6 = load ptr, ptr %v38, align 8
  %t7 = call i32 %t6(i32 5)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = call i32 @"lambda.5"(ptr @"?AddOne@@3V<lambda_1>@0?A0x74C3D617@@A", i32 99)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"lambda.0"(ptr @"?Twice@@3V<lambda_1>@0?A0x74C3D617@@B", i32 3)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"lambda.2"(ptr @"?Plus@@3V<lambda_1>@0@A", i32 1, i32 2)
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t14, %t16
  %t18 = load ptr, ptr %v41, align 8
  %t19 = call i32 %t18(i32 2, i32 2)
  %t20 = mul nsw i32 %t19, 10000
  %t21 = add nsw i32 %t17, %t20
  %t22 = load i32, ptr @"?Count@@3HA", align 4
  %t23 = add nsw i32 %t21, %t22
  %t24 = add nsw i32 %t23, 40
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$Range@PEAHP6AAEAHAEAPEAH@Z@?$Compat@H@@SAHPEAH0P6AAEAHAEAPEAH@Z@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  store ptr %a2, ptr %v31, align 8
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %v31, align 8
  %t4 = call ptr %t3(ptr %v29)
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v34, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v34, align 4
  %t8 = load ptr, ptr %v29, align 8
  %t9 = mul i64 1, 4
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  store ptr %t10, ptr %v29, align 8
  br label %L1
L3:
  %t11 = load i32, ptr %v34, align 4
  ret i32 %t11
}

$"??$Range@PEAHP6AAEAHAEAPEAH@Z@?$Compat@H@@SAHPEAH0P6AAEAHAEAPEAH@Z@Z" = comdat any

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.2.invoke"(i32 %a0, i32 %a1) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0, i32 %a1)
  ret i32 %r
}

define internal ptr @"lambda.4.invoke"(ptr %a0) {
L0:
  %r = call ptr @"lambda.4"(ptr null, ptr %a0)
  ret ptr %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


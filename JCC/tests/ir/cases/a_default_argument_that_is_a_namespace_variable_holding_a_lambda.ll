target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?DefaultIndexGetter@Private@Helpers@@3V<lambda_1>@012@A" = internal global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v25 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 12, i1 false)
  store i32 1, ptr %v25, align 4
  %t0 = getelementptr inbounds i8, ptr %v25, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v25, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?DefaultIndexGetter@Private@Helpers@@3V<lambda_1>@012@A", i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"??$Sum@HV<lambda_1>@DefaultIndexGetter@Private@Helpers@@@Helpers@@YAHPEBHHV<lambda_1>@DefaultIndexGetter@Private@0@@Z"(ptr %v25, i32 3, i8 %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t4 = load i8, ptr %m1, align 1
  %t5 = call i32 @"??$Sum@HV<lambda_1>@?1??run@@YAHXZ@@Helpers@@YAHPEBHHV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v25, i32 3, i8 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal i32 @"??$Sum@HV<lambda_1>@DefaultIndexGetter@Private@Helpers@@@Helpers@@YAHPEBHHV<lambda_1>@DefaultIndexGetter@Private@0@@Z"(ptr %a0, i32 %a1, i8 %a2) {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca [1 x i8], align 1
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  store i8 %a2, ptr %v19, align 1
  store i32 0, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = load i32, ptr %v18, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v17, align 8
  %t4 = load i32, ptr %v23, align 4
  %t5 = call i32 @"lambda.0"(ptr %v19, i32 %t4)
  %t6 = load i32, ptr %v18, align 4
  %t7 = srem i32 %t5, %t6
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t3, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v22, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v22, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v23, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v23, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v22, align 4
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$Sum@HV<lambda_1>@?1??run@@YAHXZ@@Helpers@@YAHPEBHHV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca [1 x i8], align 1
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  store i8 %a2, ptr %v19, align 1
  store i32 0, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = load i32, ptr %v18, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v17, align 8
  %t4 = load i32, ptr %v23, align 4
  %t5 = call i32 @"lambda.1"(ptr %v19, i32 %t4)
  %t6 = load i32, ptr %v18, align 4
  %t7 = srem i32 %t5, %t6
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t3, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v22, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v22, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v23, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v23, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v22, align 4
  ret i32 %t16
}

$"??$Sum@HV<lambda_1>@?1??run@@YAHXZ@@Helpers@@YAHPEBHHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?DefaultIndexGetter@Private@@3V<lambda_1>@01@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v34 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?DefaultIndexGetter@Private@@3V<lambda_1>@01@A", i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$Hold@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHV<lambda_1>@DefaultIndexGetter@Private@@@Z"(i8 %t0)
  store i32 %t1, ptr %v34, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 @"?DefaultIndexGetter@Private@@3V<lambda_1>@01@A", i64 1, i1 false)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i32 @"??$Sort@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHHV<lambda_1>@DefaultIndexGetter@Private@@@Z"(i32 0, i8 %t2)
  %t4 = mul nsw i32 %t3, 100
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 @"?DefaultIndexGetter@Private@@3V<lambda_1>@01@A", i64 1, i1 false)
  %t5 = load i8, ptr %m2, align 1
  %t6 = call i32 @"??$Sort@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHHV<lambda_1>@DefaultIndexGetter@Private@@@Z"(i32 1, i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v34, align 4
  %t9 = mul nsw i32 %t8, 0
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define internal i32 @"??$Hold@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHV<lambda_1>@DefaultIndexGetter@Private@@@Z"(i8 %a0) {
L0:
  %v29 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v29, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %v29, i64 1, i1 false)
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define internal i32 @"??$Sort@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHHV<lambda_1>@DefaultIndexGetter@Private@@@Z"(i32 %a0, i8 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v20 = alloca i32, align 4
  %v21 = alloca [1 x i8], align 1
  %v24 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v20, align 4
  store i8 %a1, ptr %v21, align 1
  store ptr %v21, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v24, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v24, i64 8, i1 false)
  %t0 = load i64, ptr %m1, align 8
  %t1 = load i32, ptr %v20, align 4
  %t2 = call i32 @"??$CallbackWithRightType@V<lambda_1>@?1???$Sort@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHHV1DefaultIndexGetter@Private@@@Z@@@YAHHV<lambda_1>@?1???$Sort@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHHV0DefaultIndexGetter@Private@@@Z@@Z"(i32 %t1, i64 %t0)
  ret i32 %t2
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v21 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v21, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %v27, align 4
  %t2 = call i32 @"lambda.0"(ptr %t0, i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v21 = alloca ptr, align 8
  %v25 = alloca double, align 8
  %v26 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v21, align 8
  store double %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v21, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v26, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load double, ptr %v25, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = add nsw i32 %t2, 10
  %t4 = call i32 @"lambda.3"(ptr %v26, i32 %t3)
  ret i32 %t4
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v21 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v21, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %v27, align 4
  %t2 = call i32 @"lambda.0"(ptr %t0, i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v21 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v26 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v21, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %v21, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v26, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i32, ptr %v25, align 4
  %t2 = add nsw i32 %t1, 10
  %t3 = call i32 @"lambda.5"(ptr %v26, i32 %t2)
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$CallbackWithRightType@V<lambda_1>@?1???$Sort@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHHV1DefaultIndexGetter@Private@@@Z@@@YAHHV<lambda_1>@?1???$Sort@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHHV0DefaultIndexGetter@Private@@@Z@@Z"(i32 %a0, i64 %a1) comdat {
L0:
  %v15 = alloca i32, align 4
  %v16 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v15, align 4
  store i64 %a1, ptr %v16, align 8
  %t0 = load i32, ptr %v15, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"lambda.2"(ptr %v16, double 0x3FF8000000000000)
  ret i32 %t2
L2:
  %t3 = call i32 @"lambda.4"(ptr %v16, i32 3)
  ret i32 %t3
}

$"??$CallbackWithRightType@V<lambda_1>@?1???$Sort@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHHV1DefaultIndexGetter@Private@@@Z@@@YAHHV<lambda_1>@?1???$Sort@V<lambda_1>@DefaultIndexGetter@Private@@@@YAHHV0DefaultIndexGetter@Private@@@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


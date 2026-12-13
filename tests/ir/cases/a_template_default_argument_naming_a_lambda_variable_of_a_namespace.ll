target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?DefaultIndex@Priv@@3V<lambda_1>@01@A" = internal global [1 x i8] zeroinitializer, align 1

@"?DefaultLess@Priv@@3V<lambda_1>@01@A" = internal global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?DefaultIndex@Priv@@3V<lambda_1>@01@A", i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 @"?DefaultLess@Priv@@3V<lambda_1>@01@A", i64 1, i1 false)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i32 @"??$pick@HV<lambda_1>@DefaultIndex@Priv@@V1DefaultLess@3@@@YAHPEBHHV<lambda_1>@DefaultIndex@Priv@@V0DefaultLess@2@@Z"(ptr %t0, i32 4, i8 %t1, i8 %t2)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v29 = alloca [4 x i32], align 4
  %v30 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 16, i1 false)
  store i32 5, ptr %v29, align 4
  %t0 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v29, i64 8
  store i32 9, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v29, i64 12
  store i32 1, ptr %t2, align 4
  store ptr %v29, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v30, ptr align 8 %m0, i64 8, i1 false)
  %t3 = call i32 @"lambda.0"(ptr %v30)
  %t4 = mul nsw i32 %t3, 10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 @"?DefaultIndex@Priv@@3V<lambda_1>@01@A", i64 1, i1 false)
  %t5 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 @"?DefaultLess@Priv@@3V<lambda_1>@01@A", i64 1, i1 false)
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 @"??$pick@HV<lambda_1>@DefaultIndex@Priv@@V1DefaultLess@3@@@YAHPEBHHV<lambda_1>@DefaultIndex@Priv@@V0DefaultLess@2@@Z"(ptr %v29, i32 3, i8 %t5, i8 %t6)
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define internal zeroext i1 @"lambda.3"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

define internal i32 @"??$pick@HV<lambda_1>@DefaultIndex@Priv@@V1DefaultLess@3@@@YAHPEBHHV<lambda_1>@DefaultIndex@Priv@@V0DefaultLess@2@@Z"(ptr %a0, i32 %a1, i8 %a2, i8 %a3) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  store i8 %a2, ptr %v22, align 1
  store i8 %a3, ptr %v23, align 1
  store i32 0, ptr %v26, align 4
  store i32 1, ptr %v27, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v27, align 4
  %t1 = load i32, ptr %v21, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v20, align 8
  %t4 = load i32, ptr %v27, align 4
  %t5 = call i32 @"lambda.1"(ptr %v22, i32 %t4)
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  %t9 = load ptr, ptr %v20, align 8
  %t10 = load i32, ptr %v26, align 4
  %t11 = call i32 @"lambda.1"(ptr %v22, i32 %t10)
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t9, i64 %t13
  %t15 = call zeroext i1 @"lambda.3"(ptr %v23, ptr %t8, ptr %t14)
  br i1 %t15, label %L5, label %L6
L5:
  %t16 = load i32, ptr %v27, align 4
  store i32 %t16, ptr %v26, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t17 = load i32, ptr %v27, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v27, align 4
  br label %L1
L4:
  %t19 = load i32, ptr %v26, align 4
  ret i32 %t19
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


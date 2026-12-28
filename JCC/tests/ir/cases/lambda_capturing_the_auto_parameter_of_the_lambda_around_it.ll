target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?equals@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v12, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = load ptr, ptr %v12, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp eq i32 %t0, %t2
  ret i1 %t3
}

define internal void @"lambda.2"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v29 = alloca [5 x i32], align 4
  %v30 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 20, i1 false)
  store i32 1, ptr %v29, align 4
  %t0 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v29, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v29, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v29, i64 16
  store i32 2, ptr %t3, align 4
  store i32 2, ptr %v30, align 4
  %t4 = load i32, ptr %v30, align 4
  call void @"lambda.2"(ptr @"?equals@@3V<lambda_1>@0?A0x74C3D617@@B", ptr sret([4 x i8]) align 4 %m1, i32 %t4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t5 = load i32, ptr %m0, align 4
  %t6 = sext i32 5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v29, i64 %t7
  %t9 = call i32 @"??$count@V<lambda_2_8d2e32824d274ce3>@equals@?A0x74C3D617@@@@YAHPEBH0V<lambda_2_8d2e32824d274ce3>@equals@?A0x74C3D617@@@Z"(ptr %v29, ptr %t8, i32 %t5)
  %t10 = mul nsw i32 %t9, 10
  %t11 = sext i32 5 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v29, i64 %t12
  %t14 = call i32 @"??$call@H@inst@@YAHPEBH0H@Z"(ptr %v29, ptr %t13, i32 4)
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$count@V<lambda_2_8d2e32824d274ce3>@equals@?A0x74C3D617@@@@YAHPEBH0V<lambda_2_8d2e32824d274ce3>@equals@?A0x74C3D617@@@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  store i32 %a2, ptr %v17, align 4
  store i32 0, ptr %v20, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load ptr, ptr %v16, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v15, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call zeroext i1 @"lambda.0"(ptr %v17, i32 %t4)
  br i1 %t5, label %L5, label %L6
L5:
  %t6 = load i32, ptr %v20, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v20, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t8 = load ptr, ptr %v15, align 8
  %t9 = mul i64 1, 4
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  store ptr %t10, ptr %v15, align 8
  br label %L1
L4:
  %t11 = load i32, ptr %v20, align 4
  ret i32 %t11
}

$"??$count@V<lambda_2_8d2e32824d274ce3>@equals@?A0x74C3D617@@@@YAHPEBH0V<lambda_2_8d2e32824d274ce3>@equals@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@H@inst@@YAHPEBH0H@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  store i32 %a2, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  call void @"lambda.2"(ptr @"?equals@@3V<lambda_1>@0?A0x74C3D617@@B", ptr sret([4 x i8]) align 4 %m1, i32 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load ptr, ptr %v23, align 8
  %t4 = call i32 @"??$count@V<lambda_2_8d2e32824d274ce3>@equals@?A0x74C3D617@@@@YAHPEBH0V<lambda_2_8d2e32824d274ce3>@equals@?A0x74C3D617@@@Z"(ptr %t3, ptr %t2, i32 %t1)
  ret i32 %t4
}

$"??$call@H@inst@@YAHPEBH0H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


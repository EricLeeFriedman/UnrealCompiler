target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp slt i32 %t1, 2
  ret i1 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v23 = alloca [5 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 20, i1 false)
  store i32 1, ptr %v23, align 4
  %t0 = getelementptr inbounds i8, ptr %v23, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v23, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v23, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v23, i64 16
  store i32 5, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"??$less_than@$02@@3V<lambda_1>@?$less_than@$02@@B", i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  %t5 = sext i32 5 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v23, i64 %t6
  %t8 = call i32 @"??$count@V<lambda_1>@?$less_than@$02@@@@YAHPEBH0V<lambda_1>@?$less_than@$02@@@Z"(ptr %v23, ptr %t7, i8 %t4)
  %t9 = mul nsw i32 %t8, 10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 @"??$less_than@$04@@3V<lambda_1>@?$less_than@$04@@B", i64 1, i1 false)
  %t10 = load i8, ptr %m1, align 1
  %t11 = sext i32 5 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v23, i64 %t12
  %t14 = call i32 @"??$count@V<lambda_1>@?$less_than@$04@@@@YAHPEBH0V<lambda_1>@?$less_than@$04@@@Z"(ptr %v23, ptr %t13, i8 %t10)
  %t15 = add nsw i32 %t9, %t14
  store i32 1, ptr %m2, align 4
  %t16 = call zeroext i1 @"lambda.3"(ptr @"??$less_than@$01@@3V<lambda_1>@?$less_than@$01@@B", ptr %m2)
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

define internal zeroext i1 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp slt i32 %t1, 3
  ret i1 %t2
}

define linkonce_odr dso_local i32 @"??$count@V<lambda_1>@?$less_than@$02@@@@YAHPEBH0V<lambda_1>@?$less_than@$02@@@Z"(ptr %a0, ptr %a1, i8 %a2) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca [1 x i8], align 1
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v17, align 8
  store i8 %a2, ptr %v18, align 1
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load ptr, ptr %v17, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v16, align 8
  %t4 = call zeroext i1 @"lambda.4"(ptr %v18, ptr %t3)
  br i1 %t4, label %L5, label %L6
L5:
  %t5 = load i32, ptr %v21, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v21, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t7 = load ptr, ptr %v16, align 8
  %t8 = mul i64 1, 4
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  store ptr %t9, ptr %v16, align 8
  br label %L1
L4:
  %t10 = load i32, ptr %v21, align 4
  ret i32 %t10
}

$"??$count@V<lambda_1>@?$less_than@$02@@@@YAHPEBH0V<lambda_1>@?$less_than@$02@@@Z" = comdat any

define internal zeroext i1 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp slt i32 %t1, 5
  ret i1 %t2
}

define linkonce_odr dso_local i32 @"??$count@V<lambda_1>@?$less_than@$04@@@@YAHPEBH0V<lambda_1>@?$less_than@$04@@@Z"(ptr %a0, ptr %a1, i8 %a2) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca [1 x i8], align 1
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v17, align 8
  store i8 %a2, ptr %v18, align 1
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load ptr, ptr %v17, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v16, align 8
  %t4 = call zeroext i1 @"lambda.5"(ptr %v18, ptr %t3)
  br i1 %t4, label %L5, label %L6
L5:
  %t5 = load i32, ptr %v21, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v21, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t7 = load ptr, ptr %v16, align 8
  %t8 = mul i64 1, 4
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  store ptr %t9, ptr %v16, align 8
  br label %L1
L4:
  %t10 = load i32, ptr %v21, align 4
  ret i32 %t10
}

$"??$count@V<lambda_1>@?$less_than@$04@@@@YAHPEBH0V<lambda_1>@?$less_than@$04@@@Z" = comdat any

@"??$less_than@$02@@3V<lambda_1>@?$less_than@$02@@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"??$less_than@$02@@3V<lambda_1>@?$less_than@$02@@B" = comdat any

@"??$less_than@$04@@3V<lambda_1>@?$less_than@$04@@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"??$less_than@$04@@3V<lambda_1>@?$less_than@$04@@B" = comdat any

@"??$less_than@$01@@3V<lambda_1>@?$less_than@$01@@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"??$less_than@$01@@3V<lambda_1>@?$less_than@$01@@B" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


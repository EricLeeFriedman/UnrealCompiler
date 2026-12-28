target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?sum232@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?first23@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

define internal i64 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca i64, align 8
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store ptr %a0, ptr %v12, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v13, align 8
  store i32 0, ptr %v14, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v14, align 4
  %t2 = icmp slt i32 %t1, 2
  br i1 %t2, label %L2, label %L4
L2:
  store i32 0, ptr %v15, align 4
  br label %L5
L5:
  %t3 = load i32, ptr %v15, align 4
  %t4 = icmp slt i32 %t3, 3
  br i1 %t4, label %L6, label %L8
L6:
  store i32 0, ptr %v16, align 4
  br label %L9
L9:
  %t5 = load i32, ptr %v16, align 4
  %t6 = icmp slt i32 %t5, 2
  br i1 %t6, label %L10, label %L12
L10:
  %t7 = load ptr, ptr %v12, align 8
  %t8 = load i32, ptr %v14, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 24
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = load i32, ptr %v15, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %t11, i64 %t14
  %t16 = load i32, ptr %v16, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t15, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = load i64, ptr %v13, align 8
  %t22 = sext i32 %t20 to i64
  %t23 = add nsw i64 %t21, %t22
  store i64 %t23, ptr %v13, align 8
  br label %L11
L11:
  %t24 = load i32, ptr %v16, align 4
  %t25 = add nsw i32 %t24, 1
  store i32 %t25, ptr %v16, align 4
  br label %L9
L12:
  br label %L7
L7:
  %t26 = load i32, ptr %v15, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v15, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t28 = load i32, ptr %v14, align 4
  %t29 = add nsw i32 %t28, 1
  store i32 %t29, ptr %v14, align 4
  br label %L1
L4:
  %t30 = load i64, ptr %v13, align 8
  %t31 = add nsw i64 %t30, 4
  ret i64 %t31
}

define internal i16 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 6
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 2
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i16, ptr %t6, align 2
  ret i16 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca [2 x [3 x [2 x i32]]], align 4
  %v21 = alloca [2 x [3 x i16]], align 2
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 8, i1 false)
  store i32 1, ptr %v20, align 4
  %t0 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v20, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v20, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v20, i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 7, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 8, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  store i32 9, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 10, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  store i32 11, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  store i32 12, ptr %t10, align 4
  call void @llvm.memset.p0.i64(ptr align 2 %v21, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %v21, i8 0, i64 6, i1 false)
  %t11 = trunc i32 1 to i16
  store i16 %t11, ptr %v21, align 2
  %t12 = getelementptr inbounds i8, ptr %v21, i64 2
  %t13 = trunc i32 2 to i16
  store i16 %t13, ptr %t12, align 2
  %t14 = getelementptr inbounds i8, ptr %v21, i64 4
  %t15 = trunc i32 3 to i16
  store i16 %t15, ptr %t14, align 2
  %t16 = getelementptr inbounds i8, ptr %v21, i64 6
  call void @llvm.memset.p0.i64(ptr align 2 %t16, i8 0, i64 6, i1 false)
  %t17 = trunc i32 4 to i16
  store i16 %t17, ptr %t16, align 2
  %t18 = getelementptr inbounds i8, ptr %t16, i64 2
  %t19 = trunc i32 5 to i16
  store i16 %t19, ptr %t18, align 2
  %t20 = getelementptr inbounds i8, ptr %t16, i64 4
  %t21 = trunc i32 6 to i16
  store i16 %t21, ptr %t20, align 2
  %t22 = call i64 @"lambda.1"(ptr @"?sum232@@3V<lambda_1>@0?A0x74C3D617@@B", ptr %v20)
  %t23 = trunc i64 %t22 to i32
  %t24 = call i16 @"lambda.3"(ptr @"?first23@@3V<lambda_1>@0?A0x74C3D617@@B", ptr %v21)
  %t25 = sext i16 %t24 to i32
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t23, %t26
  %t28 = srem i32 %t27, 251
  ret i32 %t28
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


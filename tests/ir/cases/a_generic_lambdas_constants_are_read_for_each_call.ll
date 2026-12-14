target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v18 = alloca i64, align 8
  %v19 = alloca [48 x i8], align 1
  %t0 = call i64 @"?required@@YA_KII@Z"(i32 16, i32 16)
  store i64 %t0, ptr %v18, align 8
  %t1 = load i64, ptr %v18, align 8
  %t2 = sext i32 1 to i64
  %t3 = sub i64 %t1, %t2
  %t4 = getelementptr inbounds i8, ptr %v19, i64 %t3
  %t5 = trunc i32 1 to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = trunc i64 48 to i32
  %t7 = load i64, ptr %v18, align 8
  %t8 = sext i32 1 to i64
  %t9 = sub i64 %t7, %t8
  %t10 = getelementptr inbounds i8, ptr %v19, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = zext i8 %t11 to i32
  %t13 = add nsw i32 %t6, %t12
  %t14 = sub nsw i32 %t13, 1
  ret i32 %t14
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v18 = alloca i64, align 8
  %v19 = alloca [64 x i8], align 1
  %t0 = call i64 @"?required@@YA_KII@Z"(i32 16, i32 32)
  store i64 %t0, ptr %v18, align 8
  %t1 = load i64, ptr %v18, align 8
  %t2 = sext i32 1 to i64
  %t3 = sub i64 %t1, %t2
  %t4 = getelementptr inbounds i8, ptr %v19, i64 %t3
  %t5 = trunc i32 1 to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = trunc i64 64 to i32
  %t7 = load i64, ptr %v18, align 8
  %t8 = sext i32 1 to i64
  %t9 = sub i64 %t7, %t8
  %t10 = getelementptr inbounds i8, ptr %v19, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = zext i8 %t11 to i32
  %t13 = add nsw i32 %t6, %t12
  %t14 = sub nsw i32 %t13, 1
  ret i32 %t14
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca [5 x i8], align 1
  %t0 = add i32 4, 1
  store i32 %t0, ptr %v22, align 4
  %t1 = trunc i64 5 to i32
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr %v22, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca [9 x i8], align 1
  %t0 = add i32 8, 1
  store i32 %t0, ptr %v22, align 4
  %t1 = trunc i64 9 to i32
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr %v22, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v15 = alloca [1 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  %v24 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v15, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v20, ptr align 1 %m1, i64 1, i1 false)
  store i32 0, ptr %v24, align 4
  %t0 = call i32 @"lambda.2"(ptr %v15)
  %t1 = icmp eq i32 %t0, 48
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v24, align 4
  br label %L2
L2:
  %t4 = call i32 @"lambda.3"(ptr %v15)
  %t5 = icmp eq i32 %t4, 64
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v24, align 4
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr %v24, align 4
  br label %L4
L4:
  %t8 = call i32 @"lambda.4"(ptr %v20)
  %t9 = icmp eq i32 %t8, 5005
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v24, align 4
  %t11 = add nsw i32 %t10, 4
  store i32 %t11, ptr %v24, align 4
  br label %L6
L6:
  %t12 = call i32 @"lambda.5"(ptr %v20)
  %t13 = icmp eq i32 %t12, 9009
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr %v24, align 4
  %t15 = add nsw i32 %t14, 8
  store i32 %t15, ptr %v24, align 4
  br label %L8
L8:
  %t16 = load i32, ptr %v24, align 4
  ret i32 %t16
}

define linkonce_odr dso_local i64 @"?required@@YA_KII@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v11 = alloca i32, align 4
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  store i32 %a1, ptr %v12, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul i32 %t0, 2
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  %t4 = zext i32 %t3 to i64
  ret i64 %t4
}

$"?required@@YA_KII@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


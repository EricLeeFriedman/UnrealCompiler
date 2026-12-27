target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?measured@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = load i32, ptr %v17, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = load i32, ptr %v17, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = call ptr @llvm.stacksave.p0()
  store ptr %t6, ptr %m0, align 8
  %v21 = alloca i8, i64 %t5, align 16
  store i32 100, ptr %v17, align 4
  %t7 = call ptr @llvm.stacksave.p0()
  store ptr %t7, ptr %m1, align 8
  %v22 = alloca i32, i64 %t1, align 16
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v22, i64 %t9
  store i32 1, ptr %t10, align 4
  %t11 = mul i64 %t1, 4
  %t12 = sext i32 10000 to i64
  %t13 = mul i64 %t11, %t12
  %t14 = mul i64 %t5, 1
  %t15 = sext i32 1000 to i64
  %t16 = mul i64 %t14, %t15
  %t17 = add i64 %t13, %t16
  %t18 = mul i64 %t3, 4
  %t19 = mul i64 1, %t18
  %t20 = sext i32 10 to i64
  %t21 = mul i64 %t19, %t20
  %t22 = add i64 %t17, %t21
  %t23 = mul i64 %t1, 4
  %t24 = add i64 %t22, %t23
  %t25 = trunc i64 %t24 to i32
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %v22, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t25, %t29
  %t31 = load ptr, ptr %m1, align 8
  call void @llvm.stackrestore.p0(ptr %t31)
  %t32 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t32)
  ret i32 %t30
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v23 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = call ptr @llvm.stacksave.p0()
  store ptr %t3, ptr %m0, align 8
  %v25 = alloca i32, i64 %t2, align 16
  %t4 = load ptr, ptr %v23, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sub nsw i32 %t5, 1
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v25, i64 %t8
  store i32 2, ptr %t9, align 4
  %t10 = mul i64 %t2, 4
  %t11 = load ptr, ptr %v23, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, 1
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = add i64 %t10, %t15
  %t17 = trunc i64 %t16 to i32
  %t18 = load ptr, ptr %v23, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = sub nsw i32 %t19, 1
  %t21 = sext i32 %t20 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %v25, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t17, %t24
  %t26 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t26)
  ret i32 %t25
}

define dso_local i32 @"?in_a_lambda@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v26 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 1
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v26 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?nested@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  store ptr %v26, ptr %m0, align 8
  %t0 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$typed@F@@YAHH@Z"(i32 5)
  %t1 = call i32 @"?measured@@YAHH@Z"(i32 7)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?in_a_lambda@@YAHH@Z"(i32 3)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?nested@@YAHH@Z"(i32 8)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$typed@F@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = call ptr @llvm.stacksave.p0()
  store ptr %t2, ptr %m0, align 8
  %v16 = alloca i16, i64 %t1, align 16
  %t3 = load i32, ptr %v12, align 4
  %t4 = sub nsw i32 %t3, 1
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %v16, i64 %t6
  %t8 = trunc i32 1 to i16
  store i16 %t8, ptr %t7, align 2
  %t9 = mul i64 %t1, 2
  %t10 = mul i64 %t1, 2
  %t11 = add i64 %t9, %t10
  %t12 = load i32, ptr %v12, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 4
  %t15 = add i64 %t11, %t14
  %t16 = trunc i64 %t15 to i32
  %t17 = load i32, ptr %v12, align 4
  %t18 = sub nsw i32 %t17, 1
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 2
  %t21 = getelementptr inbounds i8, ptr %v16, i64 %t20
  %t22 = load i16, ptr %t21, align 2
  %t23 = sext i16 %t22 to i32
  %t24 = add nsw i32 %t16, %t23
  %t25 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t25)
  ret i32 %t24
}

$"??$typed@F@@YAHH@Z" = comdat any

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)


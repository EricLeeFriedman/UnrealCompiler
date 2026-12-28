target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v14 = alloca ptr, align 8
  %v11 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %b1 = load i64, ptr %c1, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %b2 = load i64, ptr %c2, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 24
  %r3 = load ptr, ptr %c3, align 8
  store ptr %r3, ptr %v11, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = trunc i32 3 to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = mul i64 %b1, 1
  %t5 = sext i32 100 to i64
  %t6 = mul i64 %t4, %t5
  %t7 = mul i64 %b2, 4
  %t8 = add i64 %t6, %t7
  %t9 = trunc i64 %t8 to i32
  %t10 = load ptr, ptr %v14, align 8
  %t11 = sext i32 1 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = add nsw i32 %t9, %t14
  %t16 = load ptr, ptr %v11, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

define dso_local i32 @"?by_reference@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = load i32, ptr %v11, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = call ptr @llvm.stacksave.p0()
  store ptr %t4, ptr %m0, align 8
  %v14 = alloca i8, i64 %t3, align 16
  store i32 100, ptr %v11, align 4
  store ptr %v14, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 %t3, ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 16
  store i64 %t1, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %m1, i64 24
  store ptr %v11, ptr %t7, align 8
  %t8 = call i32 @"lambda.0"(ptr %m1)
  %t9 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t9)
  ret i32 %t8
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v17 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v17, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %b1 = load i64, ptr %c1, align 8
  %t0 = mul i64 %b1, 4
  %t1 = mul i64 2, %t0
  %t2 = sext i32 1000 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = mul i64 %b1, 4
  %t5 = sext i32 10 to i64
  %t6 = mul i64 %t4, %t5
  %t7 = add i64 %t3, %t6
  %t8 = trunc i64 %t7 to i32
  %t9 = load ptr, ptr %v17, align 8
  %t10 = mul i64 %b1, 4
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, %t10
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t8, %t17
  ret i32 %t18
}

define dso_local i32 @"?rows@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = mul i64 2, %t2
  %t4 = call ptr @llvm.stacksave.p0()
  store ptr %t4, ptr %m0, align 8
  %v17 = alloca i8, i64 %t3, align 16
  %t5 = mul i64 %t1, 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, %t5
  %t8 = getelementptr inbounds i8, ptr %v17, i64 %t7
  %t9 = sext i32 2 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  store i32 5, ptr %t11, align 4
  store i32 100, ptr %v15, align 4
  store ptr %v17, ptr %m1, align 8
  %t12 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 %t1, ptr %t12, align 8
  %t13 = call i32 @"lambda.1"(ptr %m1)
  %t14 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t14)
  ret i32 %t13
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v20, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %b1 = load i64, ptr %c1, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v18, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = trunc i32 2 to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = mul i64 %b1, 1
  %t5 = trunc i64 %t4 to i32
  %t6 = load ptr, ptr %v20, align 8
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t5, %t10
  %t12 = load ptr, ptr %v18, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v20 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v20, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %b1 = load i64, ptr %c1, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v18, align 8
  %t0 = load ptr, ptr %v20, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 %b1, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 16
  %t3 = load ptr, ptr %v18, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t4
}

define dso_local i32 @"?nested@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = call ptr @llvm.stacksave.p0()
  store ptr %t2, ptr %m0, align 8
  %v20 = alloca i8, i64 %t1, align 16
  store i32 100, ptr %v18, align 4
  store ptr %v20, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 %t1, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %v18, ptr %t4, align 8
  %t5 = call i32 @"lambda.2"(ptr %m1)
  %t6 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t6)
  ret i32 %t5
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %b0 = load i64, ptr %c0, align 8
  %t0 = call ptr @llvm.stacksave.p0()
  store ptr %t0, ptr %m0, align 8
  %v24 = alloca i32, i64 %b0, align 16
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v24, i64 %t2
  store i32 4, ptr %t3, align 4
  %t4 = mul i64 %b0, 4
  %t5 = trunc i64 %t4 to i32
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v24, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t5, %t9
  %t11 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t11)
  ret i32 %t10
}

define dso_local i32 @"?declared_by_typedef@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = sext i32 %t0 to i64
  store i64 %t1, ptr %m0, align 8
  %t2 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?by_reference@@YAHH@Z"(i32 7)
  %t1 = call i32 @"?rows@@YAHH@Z"(i32 3)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?nested@@YAHH@Z"(i32 4)
  %t5 = mul nsw i32 %t4, 10000000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?declared_by_typedef@@YAHH@Z"(i32 5)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)


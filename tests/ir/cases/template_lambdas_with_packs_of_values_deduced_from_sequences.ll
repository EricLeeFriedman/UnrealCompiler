target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?more@@YAHXZ"() {
L0:
  %v31 = alloca [3 x i32], align 4
  %v32 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 12, i1 false)
  store i32 4, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v31, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 6, ptr %t1, align 4
  call void @"??$make@H$02@@YA?AU?$Arr@H$02@@AEAY02$$CBH@Z"(ptr sret([12 x i8]) align 4 %v32, ptr %v31)
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v32, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v32, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t5, %t10
  %t12 = sext i32 2 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v32, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca [4 x i32], align 4
  store i8 %a0, ptr %v36, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 16, i1 false)
  store i32 0, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v37, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v37, i64 12
  store i32 9, ptr %t2, align 4
  %t3 = sext i32 100 to i64
  %t4 = mul i64 3, %t3
  %t5 = sext i32 1 to i64
  %t6 = sub i64 3, %t5
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v37, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul i32 %t9, 10
  %t11 = zext i32 %t10 to i64
  %t12 = add i64 %t4, %t11
  %t13 = add i32 0, 0
  %t14 = add i32 %t13, 1
  %t15 = add i32 %t14, 2
  %t16 = zext i32 %t15 to i64
  %t17 = add i64 %t12, %t16
  %t18 = trunc i64 %t17 to i32
  ret i32 %t18
}

define internal i32 @"lambda.2"(ptr %closure, i8 %a0) {
L0:
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca [4 x i32], align 4
  store i8 %a0, ptr %v36, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 16, i1 false)
  store i32 5, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 7, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v37, i64 8
  store i32 9, ptr %t1, align 4
  %t2 = sext i32 100 to i64
  %t3 = mul i64 2, %t2
  %t4 = sext i32 1 to i64
  %t5 = sub i64 2, %t4
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v37, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul i32 %t8, 10
  %t10 = zext i32 %t9 to i64
  %t11 = add i64 %t3, %t10
  %t12 = add i32 0, 5
  %t13 = add i32 %t12, 7
  %t14 = zext i32 %t13 to i64
  %t15 = add i64 %t11, %t14
  %t16 = trunc i64 %t15 to i32
  ret i32 %t16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.1"(ptr %v34, i8 %t0)
  call void @llvm.memset.p0.i64(ptr align 1 %m2, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %m2, align 1
  %t3 = call i32 @"lambda.2"(ptr %v34, i8 %t2)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i32 @"?more@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 100000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal void @"lambda.4"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, ptr %a0, i8 %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v28, align 8
  store i8 %a1, ptr %v29, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v28, align 8
  %t1 = zext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %ret, align 4
  %t5 = getelementptr inbounds i8, ptr %ret, i64 4
  %t6 = load ptr, ptr %v28, align 8
  %t7 = zext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t5, align 4
  %t11 = getelementptr inbounds i8, ptr %ret, i64 8
  %t12 = load ptr, ptr %v28, align 8
  %t13 = zext i32 2 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %t11, align 4
  ret void
}

define linkonce_odr dso_local void @"??$make@H$02@@YA?AU?$Arr@H$02@@AEAY02$$CBH@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [12 x i8], align 4
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  call void @"lambda.4"(ptr %m0, ptr sret([12 x i8]) align 4 %m2, ptr %t0, i8 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m2, i64 12, i1 false)
  ret void
}

$"??$make@H$02@@YA?AU?$Arr@H$02@@AEAY02$$CBH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


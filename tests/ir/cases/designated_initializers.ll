target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHUHandle@@@Z"(i32 %a0) {
L0:
  %v26 = alloca [4 x i8], align 4
  %v28 = alloca [16 x i8], align 4
  store i32 %a0, ptr %v26, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v28, ptr align 4 %v26, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v28, i64 4
  %t1 = getelementptr inbounds i8, ptr %v28, i64 8
  store i32 7, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v28, i64 12
  %t3 = zext i1 true to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = load i32, ptr %v28, align 4
  %t5 = getelementptr inbounds i8, ptr %v28, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr %v28, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = getelementptr inbounds i8, ptr %v28, i64 12
  %t14 = load i8, ptr %t13, align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define dso_local i32 @"?f2@@YAHUHandle@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v32 = alloca [16 x i8], align 4
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v32, ptr align 4 %v29, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v32, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %v30, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v32, i64 8
  store i32 7, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v32, i64 12
  %t3 = zext i1 false to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = load i32, ptr %v32, align 4
  %t5 = getelementptr inbounds i8, ptr %v32, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr %v32, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = getelementptr inbounds i8, ptr %v32, i64 12
  %t14 = load i8, ptr %t13, align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define dso_local i32 @"?f3@@YAHXZ"() {
L0:
  %v34 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 16, i1 false)
  store i32 1, ptr %v34, align 4
  %t0 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v34, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v34, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = load i32, ptr %v34, align 4
  %t4 = getelementptr inbounds i8, ptr %v34, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = getelementptr inbounds i8, ptr %v34, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr %v34, i64 12
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"?f1@@YAHUHandle@@@Z"(i32 %t0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t2 = load i32, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 2, ptr %m2, align 4
  %t3 = load i32, ptr %m2, align 4
  %t4 = call i32 @"?f2@@YAHUHandle@@0@Z"(i32 %t2, i32 %t3)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t1, %t5
  %t7 = call i32 @"?f3@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


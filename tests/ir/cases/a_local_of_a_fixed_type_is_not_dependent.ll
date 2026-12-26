target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??$run@UX@A@@@@YAHUX@A@@0@Z"(i32 %t1, i32 %t0)
  ret i32 %t2
}

define internal i32 @"??$run@UX@A@@@@YAHUX@A@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v17 = alloca [4 x i8], align 4
  %v18 = alloca [4 x i8], align 4
  %v21 = alloca [4 x i8], align 4
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca [2 x [4 x i8]], align 4
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  store i32 1, ptr %v21, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v22, ptr align 4 %v21, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v23, ptr align 4 %v21, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v23, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %v18, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v24, ptr align 4 %v17, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v21, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 (...) @"?g@@YAHZZ"(i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v22, i64 4, i1 false)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 (...) @"?g@@YAHZZ"(i32 %t3)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 (...) @"?g@@YAHZZ"(ptr %v21)
  %t8 = mul nsw i32 %t7, 9
  %t9 = add nsw i32 %t6, %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v18, i64 4, i1 false)
  %t10 = load i32, ptr %m2, align 4
  %t11 = call i32 (...) @"?g@@YAHZZ"(i32 %t10)
  %t12 = mul nsw i32 %t11, 27
  %t13 = add nsw i32 %t9, %t12
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v23, i64 %t15
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %t16, i64 4, i1 false)
  %t17 = load i32, ptr %m3, align 4
  %t18 = call i32 (...) @"?g@@YAHZZ"(i32 %t17)
  %t19 = mul nsw i32 %t18, 81
  %t20 = add nsw i32 %t13, %t19
  store i32 %t20, ptr %v25, align 4
  %t21 = load i32, ptr %v25, align 4
  %t22 = mul nsw i32 %t21, 100
  %t23 = call i32 @"?g@A@@YAHAEBUX@1@@Z"(ptr %v24)
  %t24 = mul nsw i32 %t23, 3
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"?g@A@@YAHAEBUX@1@@Z"(ptr %v17)
  %t27 = add nsw i32 %t25, %t26
  ret i32 %t27
}

define internal i32 @"?g@@YAHZZ"(...) {
L0:
  ret i32 1
}

define internal i32 @"?g@A@@YAHAEBUX@1@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 2
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


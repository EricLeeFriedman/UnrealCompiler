target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?sink@@YAXZZ"(...) {
L0:
  ret void
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %t0 = add i64 4, 4
  %t1 = zext i1 true to i64
  %t2 = add i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  ret void
}

define internal double @"lambda.4"(ptr %closure) {
L0:
  %v22 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load double, ptr %t0, align 8
  ret double %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v13 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v21 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"lambda.8"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.9"(ptr %closure) {
L0:
  ret void
}

define internal i64 @"lambda.7"(ptr %closure, i8 %a0, i1 zeroext %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v24 = alloca i8, align 1
  %v25 = alloca i8, align 1
  store i8 %a0, ptr %v24, align 1
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v25, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m2, i64 1, i1 false)
  %t2 = load i8, ptr %m3, align 1
  call void (...) @"?sink@@YAXZZ"(i8 %t2, i8 %t1)
  ret i64 2
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define internal i32 @"lambda.10"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca double, align 8
  %v19 = alloca [1 x i8], align 1
  store double %a0, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v19, ptr align 1 %m0, i64 1, i1 false)
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"lambda.11"(ptr %v19)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca [1 x i8], align 1
  %v17 = alloca [1 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  store i32 4, ptr %v13, align 4
  store i32 0, ptr %v14, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v15, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v17, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v20, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m3, i64 1, i1 false)
  %t0 = load i8, ptr %m4, align 1
  call void (...) @"?sink@@YAXZZ"(i8 %t0)
  %t1 = load i32, ptr %v13, align 4
  %t2 = sitofp i32 %t1 to double
  %t3 = fmul double %t2, 0x4000000000000000
  store double %t3, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m5, i64 8, i1 false)
  %t4 = load i64, ptr %m6, align 8
  %t5 = load i32, ptr %v13, align 4
  store i32 %t5, ptr %m7, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %m7, i64 4, i1 false)
  %t6 = load i32, ptr %m8, align 4
  %t7 = load i32, ptr %v14, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v14, align 4
  %t9 = load i32, ptr %v14, align 4
  store i32 %t9, ptr %m9, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %m9, i64 4, i1 false)
  %t10 = load i32, ptr %m10, align 4
  call void (...) @"?sink@@YAXZZ"(i32 %t10, i32 %t6, i64 %t4)
  %t11 = load i32, ptr %v14, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = call i64 @"lambda.7"(ptr %v15, i8 97, i1 zeroext true)
  %t14 = trunc i64 %t13 to i32
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"lambda.10"(ptr %v17, double 0x3FF0000000000000)
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t15, %t17
  %t19 = trunc i64 1 to i32
  %t20 = mul nsw i32 %t19, 10000
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"lambda.2"(ptr %v20)
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


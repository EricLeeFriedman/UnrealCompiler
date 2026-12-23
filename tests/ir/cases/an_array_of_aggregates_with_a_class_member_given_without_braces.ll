target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?make@@YA?AUA@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v19, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v19, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i64, ptr %m0, align 4
  ret i64 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [1 x [12 x i8]], align 4
  %v23 = alloca [2 x [12 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 12, i1 false)
  %t0 = call i64 @"?make@@YA?AUA@@H@Z"(i32 1)
  store i64 %t0, ptr %v22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 12, i1 false)
  %t1 = call i64 @"?make@@YA?AUA@@H@Z"(i32 2)
  store i64 %t1, ptr %v23, align 4
  %t2 = getelementptr inbounds i8, ptr %v23, i64 8
  store i32 7, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v23, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 12, i1 false)
  %t4 = call i64 @"?make@@YA?AUA@@H@Z"(i32 4)
  store i64 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 8, ptr %t5, align 4
  %t6 = sext i32 1000 to i64
  %t7 = mul i64 12, %t6
  %t8 = sext i32 100 to i64
  %t9 = mul i64 24, %t8
  %t10 = add i64 %t7, %t9
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 12
  %t13 = getelementptr inbounds i8, ptr %v22, i64 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = add i64 %t10, %t16
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 12
  %t20 = getelementptr inbounds i8, ptr %v22, i64 %t19
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = sext i32 %t22 to i64
  %t24 = add i64 %t17, %t23
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 12
  %t27 = getelementptr inbounds i8, ptr %v23, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = sext i32 %t28 to i64
  %t30 = add i64 %t24, %t29
  %t31 = sext i32 1 to i64
  %t32 = mul i64 %t31, 12
  %t33 = getelementptr inbounds i8, ptr %v23, i64 %t32
  %t34 = getelementptr inbounds i8, ptr %t33, i64 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = sext i32 %t35 to i64
  %t37 = add i64 %t30, %t36
  %t38 = trunc i64 %t37 to i32
  ret i32 %t38
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


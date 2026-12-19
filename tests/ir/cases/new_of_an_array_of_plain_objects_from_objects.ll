target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?make@@YA?AUP@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v15 = alloca i32, align 4
  %v17 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v17, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v15, align 4
  store i32 %t0, ptr %v17, align 4
  %t1 = getelementptr inbounds i8, ptr %v17, i64 4
  %t2 = load i32, ptr %v15, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v17, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 4
  ret i64 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 8
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  call void @llvm.memset.p0.i64(ptr align 1 %t2, i8 0, i64 %t1, i1 false)
  %t3 = call i64 @"?make@@YA?AUP@@H@Z"(i32 5)
  store i64 %t3, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %m0, i64 8, i1 false)
  %t4 = call i64 @"?make@@YA?AUP@@H@Z"(i32 7)
  store i64 %t4, ptr %m1, align 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %m1, i64 8, i1 false)
  store ptr %t2, ptr %v19, align 8
  %t6 = load ptr, ptr %v19, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr %v19, align 8
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t10, %t17
  %t19 = load ptr, ptr %v19, align 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t18, %t24
  %t26 = load ptr, ptr %v19, align 8
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 1000
  %t33 = add nsw i32 %t25, %t32
  %t34 = load ptr, ptr %v19, align 8
  %t35 = sext i32 2 to i64
  %t36 = mul i64 %t35, 8
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t33, %t38
  %t40 = load ptr, ptr %v19, align 8
  %t41 = sext i32 2 to i64
  %t42 = mul i64 %t41, 8
  %t43 = getelementptr inbounds i8, ptr %t40, i64 %t42
  %t44 = getelementptr inbounds i8, ptr %t43, i64 4
  %t45 = load i32, ptr %t44, align 4
  %t46 = add nsw i32 %t39, %t45
  store i32 %t46, ptr %v20, align 4
  %t47 = load ptr, ptr %v19, align 8
  %t48 = icmp ne ptr %t47, null
  br i1 %t48, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t47)
  br label %L2
L2:
  %t49 = load i32, ptr %v20, align 4
  ret i32 %t49
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


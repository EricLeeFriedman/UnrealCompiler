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
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %t0 = sext i32 3 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 24, i1 false)
  %t2 = call i64 @"?make@@YA?AUP@@H@Z"(i32 5)
  store i64 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call i64 @"?make@@YA?AUP@@H@Z"(i32 7)
  store i64 %t4, ptr %t3, align 4
  store ptr %t1, ptr %v19, align 8
  %t5 = load ptr, ptr %v19, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %v19, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t9, %t16
  %t18 = load ptr, ptr %v19, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 100
  %t24 = add nsw i32 %t17, %t23
  %t25 = load ptr, ptr %v19, align 8
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 8
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t30, 1000
  %t32 = add nsw i32 %t24, %t31
  %t33 = load ptr, ptr %v19, align 8
  %t34 = sext i32 2 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t32, %t37
  %t39 = load ptr, ptr %v19, align 8
  %t40 = sext i32 2 to i64
  %t41 = mul i64 %t40, 8
  %t42 = getelementptr inbounds i8, ptr %t39, i64 %t41
  %t43 = getelementptr inbounds i8, ptr %t42, i64 4
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t38, %t44
  store i32 %t45, ptr %v20, align 4
  %t46 = load ptr, ptr %v19, align 8
  %t47 = icmp ne ptr %t46, null
  br i1 %t47, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t46)
  br label %L2
L2:
  %t48 = load i32, ptr %v20, align 4
  ret i32 %t48
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


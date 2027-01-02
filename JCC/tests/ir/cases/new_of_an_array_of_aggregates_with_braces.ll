target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?braces@@YAHXZ"() {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %t0 = sext i32 2 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 3, ptr %t3, align 4
  store ptr %t1, ptr %v32, align 8
  %t4 = load ptr, ptr %v32, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = load ptr, ptr %v32, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t9, %t16
  %t18 = load ptr, ptr %v32, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t17, %t23
  %t25 = load ptr, ptr %v32, align 8
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 8
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t24, %t30
  store i32 %t31, ptr %v33, align 4
  %t32 = load ptr, ptr %v32, align 8
  %t33 = icmp ne ptr %t32, null
  br i1 %t33, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t32)
  br label %L2
L2:
  %t34 = load i32, ptr %v33, align 4
  ret i32 %t34
}

define dso_local i32 @"?larger@@YAHH@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = icmp ugt i64 %t1, 2305843009213693951
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = icmp ult i64 %t1, 2
  %t6 = select i1 %t5, i64 -1, i64 %t4
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t6)
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  store i32 1, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 2, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t7, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  store i32 3, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  store i32 4, ptr %t10, align 4
  %t11 = sub i64 %t2, 16
  %t12 = getelementptr inbounds i8, ptr %t7, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t12, i8 0, i64 %t11, i1 false)
  store ptr %t7, ptr %v36, align 8
  store i32 0, ptr %v37, align 4
  store i32 0, ptr %v38, align 4
  br label %L1
L1:
  %t13 = load i32, ptr %v38, align 4
  %t14 = load i32, ptr %v34, align 4
  %t15 = icmp slt i32 %t13, %t14
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load i32, ptr %v37, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = load ptr, ptr %v36, align 8
  %t19 = load i32, ptr %v38, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t18, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t17, %t23
  %t25 = load ptr, ptr %v36, align 8
  %t26 = load i32, ptr %v38, align 4
  %t27 = sext i32 %t26 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %t25, i64 %t28
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t24, %t31
  store i32 %t32, ptr %v37, align 4
  br label %L3
L3:
  %t33 = load i32, ptr %v38, align 4
  %t34 = add nsw i32 %t33, 1
  store i32 %t34, ptr %v38, align 4
  br label %L1
L4:
  %t35 = load ptr, ptr %v36, align 8
  %t36 = icmp ne ptr %t35, null
  br i1 %t36, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t35)
  br label %L6
L6:
  %t37 = load i32, ptr %v37, align 4
  ret i32 %t37
}

define dso_local i32 @"?designated@@YAHXZ"() {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %t0 = sext i32 3 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 2, ptr %t3, align 4
  store ptr %t1, ptr %v40, align 8
  %t4 = load ptr, ptr %v40, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = load ptr, ptr %v40, align 8
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t10, %t16
  %t18 = load ptr, ptr %v40, align 8
  %t19 = sext i32 2 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t17, %t22
  store i32 %t23, ptr %v41, align 4
  %t24 = load ptr, ptr %v40, align 8
  %t25 = icmp ne ptr %t24, null
  br i1 %t25, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t24)
  br label %L2
L2:
  %t26 = load i32, ptr %v41, align 4
  ret i32 %t26
}

define dso_local i32 @"?nested@@YAHXZ"() {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %t0 = sext i32 2 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 4, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 6, ptr %t6, align 4
  store ptr %t1, ptr %v43, align 8
  %t7 = load ptr, ptr %v43, align 8
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 12
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = load ptr, ptr %v43, align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 12
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t13, %t20
  %t22 = load ptr, ptr %v43, align 8
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 12
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t21, %t26
  %t28 = load ptr, ptr %v43, align 8
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 12
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = getelementptr inbounds i8, ptr %t31, i64 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 1000
  %t35 = add nsw i32 %t27, %t34
  store i32 %t35, ptr %v44, align 4
  %t36 = load ptr, ptr %v43, align 8
  %t37 = icmp ne ptr %t36, null
  br i1 %t37, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t36)
  br label %L2
L2:
  %t38 = load i32, ptr %v44, align 4
  ret i32 %t38
}

define dso_local i32 @"?strings@@YAHXZ"() {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %t0 = sext i32 2 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 32)
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  store ptr %t1, ptr %v46, align 8
  %t3 = load ptr, ptr %v46, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 16
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = sext i32 1 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = load ptr, ptr %v46, align 8
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 16
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 1000
  %t18 = sext i8 %t10 to i32
  %t19 = add nsw i32 %t18, %t17
  %t20 = load ptr, ptr %v46, align 8
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 16
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load ptr, ptr %t23, align 8
  %t25 = icmp eq ptr %t24, null
  %t26 = zext i1 %t25 to i32
  %t27 = add nsw i32 %t19, %t26
  store i32 %t27, ptr %v47, align 4
  %t28 = load ptr, ptr %v46, align 8
  %t29 = icmp ne ptr %t28, null
  br i1 %t29, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t28)
  br label %L2
L2:
  %t30 = load i32, ptr %v47, align 4
  ret i32 %t30
}

define dso_local i32 @"?defaults@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v48 = alloca i32, align 4
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = icmp ugt i64 %t1, 2305843009213693951
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = icmp ult i64 %t1, 1
  %t6 = select i1 %t5, i64 -1, i64 %t4
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t6)
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  store i32 1, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 9, ptr %t8, align 4
  store i64 1, ptr %m0, align 8
  br label %L1
L1:
  %t9 = load i64, ptr %m0, align 8
  %t10 = icmp ult i64 %t9, %t1
  br i1 %t10, label %L2, label %L3
L2:
  %t11 = getelementptr inbounds [8 x i8], ptr %t7, i64 %t9
  call void @llvm.memset.p0.i64(ptr align 1 %t11, i8 0, i64 8, i1 false)
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store i32 9, ptr %t12, align 4
  %t13 = add i64 %t9, 1
  store i64 %t13, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t7, ptr %v50, align 8
  %t14 = load ptr, ptr %v50, align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = load ptr, ptr %v50, align 8
  %t22 = load i32, ptr %v48, align 4
  %t23 = sub nsw i32 %t22, 1
  %t24 = sext i32 %t23 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %t21, i64 %t25
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t20, %t29
  %t31 = load ptr, ptr %v50, align 8
  %t32 = load i32, ptr %v48, align 4
  %t33 = sub nsw i32 %t32, 1
  %t34 = sext i32 %t33 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %t31, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t30, %t37
  store i32 %t38, ptr %v51, align 4
  %t39 = load ptr, ptr %v50, align 8
  %t40 = icmp ne ptr %t39, null
  br i1 %t40, label %L4, label %L5
L4:
  call void @"??_V@YAXPEAX@Z"(ptr %t39)
  br label %L5
L5:
  %t41 = load i32, ptr %v51, align 4
  ret i32 %t41
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?braces@@YAHXZ"()
  %t1 = call i32 @"?larger@@YAHH@Z"(i32 4)
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?designated@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?nested@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?strings@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 11
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?defaults@@YAHH@Z"(i32 3)
  %t14 = mul nsw i32 %t13, 13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?braces@@YAHXZ"() {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 8
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 3, ptr %t4, align 4
  store ptr %t2, ptr %v32, align 8
  %t5 = load ptr, ptr %v32, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = load ptr, ptr %v32, align 8
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t10, %t17
  %t19 = load ptr, ptr %v32, align 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t18, %t24
  %t26 = load ptr, ptr %v32, align 8
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t25, %t31
  store i32 %t32, ptr %v33, align 4
  %t33 = load ptr, ptr %v32, align 8
  %t34 = icmp ne ptr %t33, null
  br i1 %t34, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t33)
  br label %L2
L2:
  %t35 = load i32, ptr %v33, align 4
  ret i32 %t35
}

define dso_local i32 @"?larger@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v34 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = icmp ult i64 %t1, 2
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 1, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  store i32 3, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 4, ptr %t8, align 4
  store i64 2, ptr %m0, align 8
  br label %L1
L1:
  %t9 = load i64, ptr %m0, align 8
  %t10 = icmp ult i64 %t9, %t1
  br i1 %t10, label %L2, label %L3
L2:
  %t11 = getelementptr inbounds [8 x i8], ptr %t5, i64 %t9
  call void @llvm.memset.p0.i64(ptr align 1 %t11, i8 0, i64 8, i1 false)
  %t12 = add i64 %t9, 1
  store i64 %t12, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t5, ptr %v36, align 8
  store i32 0, ptr %v37, align 4
  store i32 0, ptr %v38, align 4
  br label %L4
L4:
  %t13 = load i32, ptr %v38, align 4
  %t14 = load i32, ptr %v34, align 4
  %t15 = icmp slt i32 %t13, %t14
  br i1 %t15, label %L5, label %L7
L5:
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
  br label %L6
L6:
  %t33 = load i32, ptr %v38, align 4
  %t34 = add nsw i32 %t33, 1
  store i32 %t34, ptr %v38, align 4
  br label %L4
L7:
  %t35 = load ptr, ptr %v36, align 8
  %t36 = icmp ne ptr %t35, null
  br i1 %t36, label %L8, label %L9
L8:
  call void @"??_V@YAXPEAX@Z"(ptr %t35)
  br label %L9
L9:
  %t37 = load i32, ptr %v37, align 4
  ret i32 %t37
}

define dso_local i32 @"?designated@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 8
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 1, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 2, ptr %t4, align 4
  store i64 2, ptr %m0, align 8
  br label %L1
L1:
  %t5 = load i64, ptr %m0, align 8
  %t6 = icmp ult i64 %t5, %t0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = getelementptr inbounds [8 x i8], ptr %t2, i64 %t5
  call void @llvm.memset.p0.i64(ptr align 1 %t7, i8 0, i64 8, i1 false)
  %t8 = add i64 %t5, 1
  store i64 %t8, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t2, ptr %v40, align 8
  %t9 = load ptr, ptr %v40, align 8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = load ptr, ptr %v40, align 8
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t15, %t21
  %t23 = load ptr, ptr %v40, align 8
  %t24 = sext i32 2 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t22, %t27
  store i32 %t28, ptr %v41, align 4
  %t29 = load ptr, ptr %v40, align 8
  %t30 = icmp ne ptr %t29, null
  br i1 %t30, label %L4, label %L5
L4:
  call void @"??_V@YAXPEAX@Z"(ptr %t29)
  br label %L5
L5:
  %t31 = load i32, ptr %v41, align 4
  ret i32 %t31
}

define dso_local i32 @"?nested@@YAHXZ"() {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 12
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 4, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  store i32 6, ptr %t7, align 4
  store ptr %t2, ptr %v43, align 8
  %t8 = load ptr, ptr %v43, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 12
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = load ptr, ptr %v43, align 8
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 12
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t14, %t21
  %t23 = load ptr, ptr %v43, align 8
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 12
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t22, %t27
  %t29 = load ptr, ptr %v43, align 8
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 12
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = getelementptr inbounds i8, ptr %t32, i64 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 1000
  %t36 = add nsw i32 %t28, %t35
  store i32 %t36, ptr %v44, align 4
  %t37 = load ptr, ptr %v43, align 8
  %t38 = icmp ne ptr %t37, null
  br i1 %t38, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t37)
  br label %L2
L2:
  %t39 = load i32, ptr %v44, align 4
  ret i32 %t39
}

define dso_local i32 @"?strings@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 16
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 2, ptr %t3, align 4
  store i64 1, ptr %m0, align 8
  br label %L1
L1:
  %t4 = load i64, ptr %m0, align 8
  %t5 = icmp ult i64 %t4, %t0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = getelementptr inbounds [16 x i8], ptr %t2, i64 %t4
  call void @llvm.memset.p0.i64(ptr align 1 %t6, i8 0, i64 16, i1 false)
  %t7 = add i64 %t4, 1
  store i64 %t7, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t2, ptr %v46, align 8
  %t8 = load ptr, ptr %v46, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 16
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load ptr, ptr %t11, align 8
  %t13 = sext i32 1 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = load ptr, ptr %v46, align 8
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 16
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 1000
  %t23 = sext i8 %t15 to i32
  %t24 = add nsw i32 %t23, %t22
  %t25 = load ptr, ptr %v46, align 8
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 16
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load ptr, ptr %t28, align 8
  %t30 = icmp eq ptr %t29, null
  %t31 = zext i1 %t30 to i32
  %t32 = add nsw i32 %t24, %t31
  store i32 %t32, ptr %v47, align 4
  %t33 = load ptr, ptr %v46, align 8
  %t34 = icmp ne ptr %t33, null
  br i1 %t34, label %L4, label %L5
L4:
  call void @"??_V@YAXPEAX@Z"(ptr %t33)
  br label %L5
L5:
  %t35 = load i32, ptr %v47, align 4
  ret i32 %t35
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
  %t3 = icmp ult i64 %t1, 1
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 1, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 9, ptr %t6, align 4
  store i64 1, ptr %m0, align 8
  br label %L1
L1:
  %t7 = load i64, ptr %m0, align 8
  %t8 = icmp ult i64 %t7, %t1
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = getelementptr inbounds [8 x i8], ptr %t5, i64 %t7
  call void @llvm.memset.p0.i64(ptr align 1 %t9, i8 0, i64 8, i1 false)
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  store i32 9, ptr %t10, align 4
  %t11 = add i64 %t7, 1
  store i64 %t11, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t5, ptr %v50, align 8
  %t12 = load ptr, ptr %v50, align 8
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load ptr, ptr %v50, align 8
  %t20 = load i32, ptr %v48, align 4
  %t21 = sub nsw i32 %t20, 1
  %t22 = sext i32 %t21 to i64
  %t23 = mul i64 %t22, 8
  %t24 = getelementptr inbounds i8, ptr %t19, i64 %t23
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t18, %t27
  %t29 = load ptr, ptr %v50, align 8
  %t30 = load i32, ptr %v48, align 4
  %t31 = sub nsw i32 %t30, 1
  %t32 = sext i32 %t31 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr %t29, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t28, %t35
  store i32 %t36, ptr %v51, align 4
  %t37 = load ptr, ptr %v50, align 8
  %t38 = icmp ne ptr %t37, null
  br i1 %t38, label %L4, label %L5
L4:
  call void @"??_V@YAXPEAX@Z"(ptr %t37)
  br label %L5
L5:
  %t39 = load i32, ptr %v51, align 4
  ret i32 %t39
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


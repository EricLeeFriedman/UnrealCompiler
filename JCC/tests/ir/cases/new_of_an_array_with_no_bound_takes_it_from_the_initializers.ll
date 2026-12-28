target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 4, ptr %t0, align 4
  store ptr %t0, ptr %v50, align 8
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  %t2 = sext i32 1 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = sext i32 2 to i64
  store i64 %t4, ptr %t3, align 8
  store ptr %t1, ptr %v51, align 8
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 0)
  call void @llvm.memset.p0.i64(ptr align 1 %t5, i8 0, i64 0, i1 false)
  store ptr %t5, ptr %v52, align 8
  %t6 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  store i32 1, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 2, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t6, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  store i32 3, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 4, ptr %t9, align 4
  store ptr %t6, ptr %v53, align 8
  %t10 = load ptr, ptr %v50, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 100000
  %t16 = load ptr, ptr %v51, align 8
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i64, ptr %t19, align 8
  %t21 = trunc i64 %t20 to i32
  %t22 = mul nsw i32 %t21, 10000
  %t23 = add nsw i32 %t15, %t22
  %t24 = load ptr, ptr %v53, align 8
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 1000000
  %t31 = add nsw i32 %t23, %t30
  store i32 %t31, ptr %v54, align 4
  %t32 = load ptr, ptr %v50, align 8
  %t33 = icmp ne ptr %t32, null
  br i1 %t33, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t32)
  br label %L2
L2:
  %t34 = load ptr, ptr %v51, align 8
  %t35 = icmp ne ptr %t34, null
  br i1 %t35, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t34)
  br label %L4
L4:
  %t36 = load ptr, ptr %v52, align 8
  %t37 = icmp ne ptr %t36, null
  br i1 %t37, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t36)
  br label %L6
L6:
  %t38 = load ptr, ptr %v53, align 8
  %t39 = icmp ne ptr %t38, null
  br i1 %t39, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t38)
  br label %L8
L8:
  %t40 = load i32, ptr %v54, align 4
  %t41 = call i32 @"??$made@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t42 = add nsw i32 %t40, %t41
  %t43 = call i32 @"??$made@H@@YAHH@Z"(i32 5)
  %t44 = mul nsw i32 %t43, 3
  %t45 = add nsw i32 %t42, %t44
  %t46 = call i32 @"??$zeroed@$$CBH$$V@@YAHXZ"()
  %t47 = add nsw i32 %t45, %t46
  %t48 = call i32 @"??$zeroed@HH@@YAHH@Z"(i32 6)
  %t49 = mul nsw i32 %t48, 7
  %t50 = add nsw i32 %t47, %t49
  %t51 = call i32 @"?objects@@YAHXZ"()
  %t52 = mul nsw i32 %t51, 11
  %t53 = add nsw i32 %t50, %t52
  ret i32 %t53
}

define linkonce_odr dso_local i32 @"??$made@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  store i32 %a2, ptr %v58, align 4
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  %t1 = load i32, ptr %v56, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = load i32, ptr %v57, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 8
  %t5 = load i32, ptr %v58, align 4
  store i32 %t5, ptr %t4, align 4
  store ptr %t0, ptr %v19, align 8
  %t6 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 20)
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 20, i1 false)
  store i32 9, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %v56, align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 8
  %t10 = load i32, ptr %v57, align 4
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %t6, i64 12
  %t12 = load i32, ptr %v58, align 4
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %t6, i64 16
  store i32 8, ptr %t13, align 4
  store ptr %t6, ptr %v20, align 8
  %t14 = sext i32 6 to i64
  %t15 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 4 %t15, i8 0, i64 24, i1 false)
  %t16 = load i32, ptr %v56, align 4
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %t15, i64 4
  %t18 = load i32, ptr %v57, align 4
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %t15, i64 8
  %t20 = load i32, ptr %v58, align 4
  store i32 %t20, ptr %t19, align 4
  store ptr %t15, ptr %v21, align 8
  %t21 = load ptr, ptr %v19, align 8
  %t22 = sext i32 1 to i64
  %t23 = sub i64 3, %t22
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t21, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = load ptr, ptr %v20, align 8
  %t29 = sext i32 0 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 100
  %t34 = add nsw i32 %t27, %t33
  %t35 = load ptr, ptr %v20, align 8
  %t36 = sext i32 1 to i64
  %t37 = add i64 3, %t36
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %t35, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 %t40, 10
  %t42 = add nsw i32 %t34, %t41
  %t43 = load ptr, ptr %v21, align 8
  %t44 = sext i32 5 to i64
  %t45 = mul i64 %t44, 4
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t42, %t47
  %t49 = load ptr, ptr %v21, align 8
  %t50 = sext i32 0 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %t49, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = add nsw i32 %t48, %t53
  store i32 %t54, ptr %v22, align 4
  %t55 = load ptr, ptr %v19, align 8
  %t56 = icmp ne ptr %t55, null
  br i1 %t56, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t55)
  br label %L2
L2:
  %t57 = load ptr, ptr %v20, align 8
  %t58 = icmp ne ptr %t57, null
  br i1 %t58, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t57)
  br label %L4
L4:
  %t59 = load ptr, ptr %v21, align 8
  %t60 = icmp ne ptr %t59, null
  br i1 %t60, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t59)
  br label %L6
L6:
  %t61 = load i32, ptr %v22, align 4
  ret i32 %t61
}

$"??$made@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$made@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v56 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %v56, align 4
  store i32 %t1, ptr %t0, align 4
  store ptr %t0, ptr %v19, align 8
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 9, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %v56, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 8, ptr %t5, align 4
  store ptr %t2, ptr %v20, align 8
  %t6 = sext i32 6 to i64
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 24, i1 false)
  %t8 = load i32, ptr %v56, align 4
  store i32 %t8, ptr %t7, align 4
  store ptr %t7, ptr %v21, align 8
  %t9 = load ptr, ptr %v19, align 8
  %t10 = sext i32 1 to i64
  %t11 = sub i64 1, %t10
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 1000
  %t16 = load ptr, ptr %v20, align 8
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t15, %t21
  %t23 = load ptr, ptr %v20, align 8
  %t24 = sext i32 1 to i64
  %t25 = add i64 1, %t24
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t23, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t22, %t29
  %t31 = load ptr, ptr %v21, align 8
  %t32 = sext i32 5 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t30, %t35
  %t37 = load ptr, ptr %v21, align 8
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = add nsw i32 %t36, %t41
  store i32 %t42, ptr %v22, align 4
  %t43 = load ptr, ptr %v19, align 8
  %t44 = icmp ne ptr %t43, null
  br i1 %t44, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t43)
  br label %L2
L2:
  %t45 = load ptr, ptr %v20, align 8
  %t46 = icmp ne ptr %t45, null
  br i1 %t46, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t45)
  br label %L4
L4:
  %t47 = load ptr, ptr %v21, align 8
  %t48 = icmp ne ptr %t47, null
  br i1 %t48, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t47)
  br label %L6
L6:
  %t49 = load i32, ptr %v22, align 4
  ret i32 %t49
}

$"??$made@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$zeroed@$$CBH$$V@@YAHXZ"() comdat {
L0:
  %v28 = alloca i32, align 4
  store i32 0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  ret i32 %t0
}

$"??$zeroed@$$CBH$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$zeroed@HH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v56 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  store i32 %t0, ptr %v28, align 4
  %t1 = load i32, ptr %v28, align 4
  ret i32 %t1
}

$"??$zeroed@HH@@YAHH@Z" = comdat any

define internal i32 @"?objects@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0Made@@QEAA@H@Z"(ptr %t0, i32 3)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = call ptr @"??0Made@@QEAA@H@Z"(ptr %t2, i32 4)
  store ptr %t0, ptr %v44, align 8
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i64 2, ptr %t4, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  %t6 = call ptr @"??0Ended@@QEAA@H@Z"(ptr %t5, i32 5)
  %t7 = getelementptr inbounds i8, ptr %t5, i64 4
  %t8 = call ptr @"??0Ended@@QEAA@H@Z"(ptr %t7, i32 6)
  store ptr %t5, ptr %v45, align 8
  %t9 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  store i32 1, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  store i32 2, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %t9, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t11, i8 0, i64 8, i1 false)
  store i32 7, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store i32 8, ptr %t12, align 4
  store ptr %t9, ptr %v46, align 8
  %t13 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t13, i8 0, i64 8, i1 false)
  store i32 2, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  store i32 9, ptr %t14, align 4
  store ptr %t13, ptr %v47, align 8
  %t15 = load ptr, ptr %v44, align 8
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = load ptr, ptr %v45, align 8
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t20, %t26
  %t28 = load ptr, ptr %v46, align 8
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 8
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = getelementptr inbounds i8, ptr %t31, i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 10
  %t35 = add nsw i32 %t27, %t34
  %t36 = load ptr, ptr %v47, align 8
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t35, %t40
  store i32 %t41, ptr %v48, align 4
  %t42 = load ptr, ptr %v44, align 8
  %t43 = icmp ne ptr %t42, null
  br i1 %t43, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t42)
  br label %L2
L2:
  %t44 = load ptr, ptr %v45, align 8
  %t45 = icmp ne ptr %t44, null
  br i1 %t45, label %L3, label %L4
L3:
  %t46 = getelementptr inbounds i8, ptr %t44, i64 -8
  %t47 = load i64, ptr %t46, align 8
  store i64 %t47, ptr %m0, align 8
  br label %L5
L5:
  %t48 = load i64, ptr %m0, align 8
  %t49 = icmp ne i64 %t48, 0
  br i1 %t49, label %L6, label %L7
L6:
  %t50 = sub i64 %t48, 1
  store i64 %t50, ptr %m0, align 8
  %t51 = getelementptr inbounds [4 x i8], ptr %t44, i64 %t50
  call void @"??1Ended@@QEAA@XZ"(ptr %t51)
  br label %L5
L7:
  %t52 = mul i64 %t47, 4
  %t53 = add i64 %t52, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t46, i64 %t53)
  br label %L4
L4:
  %t54 = load ptr, ptr %v46, align 8
  %t55 = icmp ne ptr %t54, null
  br i1 %t55, label %L8, label %L9
L8:
  call void @"??_V@YAXPEAX@Z"(ptr %t54)
  br label %L9
L9:
  %t56 = load ptr, ptr %v47, align 8
  %t57 = icmp ne ptr %t56, null
  br i1 %t57, label %L10, label %L11
L10:
  call void @"??_V@YAXPEAX@Z"(ptr %t56)
  br label %L11
L11:
  %t58 = load i32, ptr %v48, align 4
  %t59 = load i32, ptr @"?ended@@3HA", align 4
  %t60 = add nsw i32 %t58, %t59
  ret i32 %t60
}

define linkonce_odr dso_local ptr @"??0Made@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v34, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Made@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ended@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ended@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Ended@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ended@@QEAA@XZ" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


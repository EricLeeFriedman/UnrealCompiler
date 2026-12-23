target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %t0 = mul i64 1, 4
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  store i32 4, ptr %t1, align 4
  store ptr %t1, ptr %v30, align 8
  %t2 = mul i64 2, 8
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t2)
  %t4 = sext i32 1 to i64
  store i64 %t4, ptr %t3, align 8
  %t5 = sext i32 2 to i64
  %t6 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 %t5, ptr %t6, align 8
  store ptr %t3, ptr %v31, align 8
  %t7 = mul i64 0, 4
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  store ptr %t8, ptr %v32, align 8
  %t9 = mul i64 2, 8
  %t10 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t9)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t11 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t11, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t10, ptr align 4 %m0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 3, ptr %m1, align 4
  %t12 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 4, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t13, ptr align 4 %m1, i64 8, i1 false)
  store ptr %t10, ptr %v33, align 8
  %t14 = load ptr, ptr %v30, align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 100000
  %t20 = load ptr, ptr %v31, align 8
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i64, ptr %t23, align 8
  %t25 = trunc i64 %t24 to i32
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t19, %t26
  %t28 = load ptr, ptr %v33, align 8
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 8
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = getelementptr inbounds i8, ptr %t31, i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 1000000
  %t35 = add nsw i32 %t27, %t34
  store i32 %t35, ptr %v34, align 4
  %t36 = load ptr, ptr %v30, align 8
  %t37 = icmp ne ptr %t36, null
  br i1 %t37, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t36)
  br label %L2
L2:
  %t38 = load ptr, ptr %v31, align 8
  %t39 = icmp ne ptr %t38, null
  br i1 %t39, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t38)
  br label %L4
L4:
  %t40 = load ptr, ptr %v32, align 8
  %t41 = icmp ne ptr %t40, null
  br i1 %t41, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t40)
  br label %L6
L6:
  %t42 = load ptr, ptr %v33, align 8
  %t43 = icmp ne ptr %t42, null
  br i1 %t43, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t42)
  br label %L8
L8:
  %t44 = load i32, ptr %v34, align 4
  %t45 = call i32 @"??$made@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t46 = add nsw i32 %t44, %t45
  %t47 = call i32 @"??$made@H@@YAHH@Z"(i32 5)
  %t48 = mul nsw i32 %t47, 3
  %t49 = add nsw i32 %t46, %t48
  %t50 = call i32 @"??$zeroed@$$CBH$$V@@YAHXZ"()
  %t51 = add nsw i32 %t49, %t50
  %t52 = call i32 @"??$zeroed@HH@@YAHH@Z"(i32 6)
  %t53 = mul nsw i32 %t52, 7
  %t54 = add nsw i32 %t51, %t53
  ret i32 %t54
}

define linkonce_odr dso_local i32 @"??$made@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  store i32 %a2, ptr %v38, align 4
  %t0 = mul i64 3, 4
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v37, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v38, align 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 %t5, ptr %t6, align 4
  store ptr %t1, ptr %v19, align 8
  %t7 = mul i64 5, 4
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  store i32 9, ptr %t8, align 4
  %t9 = load i32, ptr %v36, align 4
  %t10 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 %t9, ptr %t10, align 4
  %t11 = load i32, ptr %v37, align 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 %t11, ptr %t12, align 4
  %t13 = load i32, ptr %v38, align 4
  %t14 = getelementptr inbounds i8, ptr %t8, i64 12
  store i32 %t13, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %t8, i64 16
  store i32 8, ptr %t15, align 4
  store ptr %t8, ptr %v20, align 8
  %t16 = sext i32 6 to i64
  %t17 = mul i64 %t16, 4
  %t18 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t17)
  call void @llvm.memset.p0.i64(ptr align 1 %t18, i8 0, i64 %t17, i1 false)
  %t19 = load i32, ptr %v36, align 4
  store i32 %t19, ptr %t18, align 4
  %t20 = load i32, ptr %v37, align 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 4
  store i32 %t20, ptr %t21, align 4
  %t22 = load i32, ptr %v38, align 4
  %t23 = getelementptr inbounds i8, ptr %t18, i64 8
  store i32 %t22, ptr %t23, align 4
  store ptr %t18, ptr %v21, align 8
  %t24 = load ptr, ptr %v19, align 8
  %t25 = sext i32 1 to i64
  %t26 = sub i64 3, %t25
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t24, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 1000
  %t31 = load ptr, ptr %v20, align 8
  %t32 = sext i32 0 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 100
  %t37 = add nsw i32 %t30, %t36
  %t38 = load ptr, ptr %v20, align 8
  %t39 = sext i32 1 to i64
  %t40 = add i64 3, %t39
  %t41 = mul i64 %t40, 4
  %t42 = getelementptr inbounds i8, ptr %t38, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  %t44 = mul nsw i32 %t43, 10
  %t45 = add nsw i32 %t37, %t44
  %t46 = load ptr, ptr %v21, align 8
  %t47 = sext i32 5 to i64
  %t48 = mul i64 %t47, 4
  %t49 = getelementptr inbounds i8, ptr %t46, i64 %t48
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t45, %t50
  %t52 = load ptr, ptr %v21, align 8
  %t53 = sext i32 0 to i64
  %t54 = mul i64 %t53, 4
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = load i32, ptr %t55, align 4
  %t57 = add nsw i32 %t51, %t56
  store i32 %t57, ptr %v22, align 4
  %t58 = load ptr, ptr %v19, align 8
  %t59 = icmp ne ptr %t58, null
  br i1 %t59, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t58)
  br label %L2
L2:
  %t60 = load ptr, ptr %v20, align 8
  %t61 = icmp ne ptr %t60, null
  br i1 %t61, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t60)
  br label %L4
L4:
  %t62 = load ptr, ptr %v21, align 8
  %t63 = icmp ne ptr %t62, null
  br i1 %t63, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t62)
  br label %L6
L6:
  %t64 = load i32, ptr %v22, align 4
  ret i32 %t64
}

$"??$made@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$made@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = mul i64 1, 4
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %t1, align 4
  store ptr %t1, ptr %v19, align 8
  %t3 = mul i64 3, 4
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
  store i32 9, ptr %t4, align 4
  %t5 = load i32, ptr %v36, align 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 %t5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 8, ptr %t7, align 4
  store ptr %t4, ptr %v20, align 8
  %t8 = sext i32 6 to i64
  %t9 = mul i64 %t8, 4
  %t10 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t9)
  call void @llvm.memset.p0.i64(ptr align 1 %t10, i8 0, i64 %t9, i1 false)
  %t11 = load i32, ptr %v36, align 4
  store i32 %t11, ptr %t10, align 4
  store ptr %t10, ptr %v21, align 8
  %t12 = load ptr, ptr %v19, align 8
  %t13 = sext i32 1 to i64
  %t14 = sub i64 1, %t13
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t12, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = load ptr, ptr %v20, align 8
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t18, %t24
  %t26 = load ptr, ptr %v20, align 8
  %t27 = sext i32 1 to i64
  %t28 = add i64 1, %t27
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %t26, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 10
  %t33 = add nsw i32 %t25, %t32
  %t34 = load ptr, ptr %v21, align 8
  %t35 = sext i32 5 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t33, %t38
  %t40 = load ptr, ptr %v21, align 8
  %t41 = sext i32 0 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %t40, i64 %t42
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t39, %t44
  store i32 %t45, ptr %v22, align 4
  %t46 = load ptr, ptr %v19, align 8
  %t47 = icmp ne ptr %t46, null
  br i1 %t47, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t46)
  br label %L2
L2:
  %t48 = load ptr, ptr %v20, align 8
  %t49 = icmp ne ptr %t48, null
  br i1 %t49, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t48)
  br label %L4
L4:
  %t50 = load ptr, ptr %v21, align 8
  %t51 = icmp ne ptr %t50, null
  br i1 %t51, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t50)
  br label %L6
L6:
  %t52 = load i32, ptr %v22, align 4
  ret i32 %t52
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
  %v36 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %v28, align 4
  %t1 = load i32, ptr %v28, align 4
  ret i32 %t1
}

$"??$zeroed@HH@@YAHH@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


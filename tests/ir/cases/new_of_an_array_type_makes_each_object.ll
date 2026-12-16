target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %t0 = sext i32 2 to i64
  %t1 = call ptr @"??$make@$$BY04US@@@@YAPEAY04US@@_K@Z"(i64 %t0)
  store ptr %t1, ptr %v20, align 8
  %t2 = sext i32 3 to i64
  %t3 = mul i64 %t2, 20
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
  %t5 = mul i64 %t2, 5
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t6 = load i64, ptr %m0, align 8
  %t7 = icmp ult i64 %t6, %t5
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = getelementptr inbounds [4 x i8], ptr %t4, i64 %t6
  store i32 106, ptr %t8, align 4
  %t9 = add i64 %t6, 1
  store i64 %t9, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t4, ptr %v21, align 8
  store i32 0, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  br label %L4
L4:
  %t10 = load i32, ptr %v23, align 4
  %t11 = icmp slt i32 %t10, 2
  br i1 %t11, label %L5, label %L7
L5:
  store i32 0, ptr %v24, align 4
  br label %L8
L8:
  %t12 = load i32, ptr %v24, align 4
  %t13 = icmp slt i32 %t12, 5
  br i1 %t13, label %L9, label %L11
L9:
  %t14 = load ptr, ptr %v20, align 8
  %t15 = load i32, ptr %v23, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = mul i64 %t16, 20
  %t18 = getelementptr inbounds i8, ptr %t14, i64 %t17
  %t19 = load i32, ptr %v24, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t18, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = load i32, ptr %v22, align 4
  %t25 = add nsw i32 %t24, %t23
  store i32 %t25, ptr %v22, align 4
  br label %L10
L10:
  %t26 = load i32, ptr %v24, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v24, align 4
  br label %L8
L11:
  br label %L6
L6:
  %t28 = load i32, ptr %v23, align 4
  %t29 = add nsw i32 %t28, 1
  store i32 %t29, ptr %v23, align 4
  br label %L4
L7:
  store i32 0, ptr %v25, align 4
  br label %L12
L12:
  %t30 = load i32, ptr %v25, align 4
  %t31 = icmp slt i32 %t30, 3
  br i1 %t31, label %L13, label %L15
L13:
  store i32 0, ptr %v26, align 4
  br label %L16
L16:
  %t32 = load i32, ptr %v26, align 4
  %t33 = icmp slt i32 %t32, 5
  br i1 %t33, label %L17, label %L19
L17:
  %t34 = load ptr, ptr %v21, align 8
  %t35 = load i32, ptr %v25, align 4
  %t36 = sext i32 %t35 to i64
  %t37 = mul i64 %t36, 20
  %t38 = getelementptr inbounds i8, ptr %t34, i64 %t37
  %t39 = load i32, ptr %v26, align 4
  %t40 = sext i32 %t39 to i64
  %t41 = mul i64 %t40, 4
  %t42 = getelementptr inbounds i8, ptr %t38, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  %t44 = load i32, ptr %v22, align 4
  %t45 = add nsw i32 %t44, %t43
  store i32 %t45, ptr %v22, align 4
  br label %L18
L18:
  %t46 = load i32, ptr %v26, align 4
  %t47 = add nsw i32 %t46, 1
  store i32 %t47, ptr %v26, align 4
  br label %L16
L19:
  br label %L14
L14:
  %t48 = load i32, ptr %v25, align 4
  %t49 = add nsw i32 %t48, 1
  store i32 %t49, ptr %v25, align 4
  br label %L12
L15:
  %t50 = load i32, ptr %v22, align 4
  %t51 = mul nsw i32 106, 25
  %t52 = icmp eq i32 %t50, %t51
  br i1 %t52, label %L20, label %L21
L20:
  br label %L22
L21:
  br label %L22
L22:
  %t53 = phi i32 [ 1, %L20 ], [ 0, %L21 ]
  ret i32 %t53
}

define linkonce_odr dso_local ptr @"??$make@$$BY04US@@@@YAPEAY04US@@_K@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v16 = alloca i64, align 8
  store i64 %a0, ptr %v16, align 8
  %t0 = load i64, ptr %v16, align 8
  %t1 = mul i64 %t0, 20
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  %t3 = mul i64 %t0, 5
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t4 = load i64, ptr %m0, align 8
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = getelementptr inbounds [4 x i8], ptr %t2, i64 %t4
  store i32 106, ptr %t6, align 4
  %t7 = add i64 %t4, 1
  store i64 %t7, ptr %m0, align 8
  br label %L1
L3:
  ret ptr %t2
}

$"??$make@$$BY04US@@@@YAPEAY04US@@_K@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)


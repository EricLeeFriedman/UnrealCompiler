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
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 60)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t4 = load i64, ptr %m0, align 8
  %t5 = icmp ult i64 %t4, 15
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = getelementptr inbounds [4 x i8], ptr %t3, i64 %t4
  store i32 106, ptr %t6, align 4
  %t7 = add i64 %t4, 1
  store i64 %t7, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t3, ptr %v21, align 8
  store i32 0, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  br label %L4
L4:
  %t8 = load i32, ptr %v23, align 4
  %t9 = icmp slt i32 %t8, 2
  br i1 %t9, label %L5, label %L7
L5:
  store i32 0, ptr %v24, align 4
  br label %L8
L8:
  %t10 = load i32, ptr %v24, align 4
  %t11 = icmp slt i32 %t10, 5
  br i1 %t11, label %L9, label %L11
L9:
  %t12 = load ptr, ptr %v20, align 8
  %t13 = load i32, ptr %v23, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 20
  %t16 = getelementptr inbounds i8, ptr %t12, i64 %t15
  %t17 = load i32, ptr %v24, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t16, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = load i32, ptr %v22, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v22, align 4
  br label %L10
L10:
  %t24 = load i32, ptr %v24, align 4
  %t25 = add nsw i32 %t24, 1
  store i32 %t25, ptr %v24, align 4
  br label %L8
L11:
  br label %L6
L6:
  %t26 = load i32, ptr %v23, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v23, align 4
  br label %L4
L7:
  store i32 0, ptr %v25, align 4
  br label %L12
L12:
  %t28 = load i32, ptr %v25, align 4
  %t29 = icmp slt i32 %t28, 3
  br i1 %t29, label %L13, label %L15
L13:
  store i32 0, ptr %v26, align 4
  br label %L16
L16:
  %t30 = load i32, ptr %v26, align 4
  %t31 = icmp slt i32 %t30, 5
  br i1 %t31, label %L17, label %L19
L17:
  %t32 = load ptr, ptr %v21, align 8
  %t33 = load i32, ptr %v25, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = mul i64 %t34, 20
  %t36 = getelementptr inbounds i8, ptr %t32, i64 %t35
  %t37 = load i32, ptr %v26, align 4
  %t38 = sext i32 %t37 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %t36, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = load i32, ptr %v22, align 4
  %t43 = add nsw i32 %t42, %t41
  store i32 %t43, ptr %v22, align 4
  br label %L18
L18:
  %t44 = load i32, ptr %v26, align 4
  %t45 = add nsw i32 %t44, 1
  store i32 %t45, ptr %v26, align 4
  br label %L16
L19:
  br label %L14
L14:
  %t46 = load i32, ptr %v25, align 4
  %t47 = add nsw i32 %t46, 1
  store i32 %t47, ptr %v25, align 4
  br label %L12
L15:
  %t48 = load i32, ptr %v22, align 4
  %t49 = mul nsw i32 106, 25
  %t50 = icmp eq i32 %t48, %t49
  br i1 %t50, label %L20, label %L21
L20:
  br label %L22
L21:
  br label %L22
L22:
  %t51 = phi i32 [ 1, %L20 ], [ 0, %L21 ]
  ret i32 %t51
}

define linkonce_odr dso_local ptr @"??$make@$$BY04US@@@@YAPEAY04US@@_K@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v16 = alloca i64, align 8
  store i64 %a0, ptr %v16, align 8
  %t0 = load i64, ptr %v16, align 8
  %t1 = mul i64 %t0, 5
  %t2 = mul i64 %t0, 20
  %t3 = icmp ugt i64 %t0, 922337203685477580
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t6 = load i64, ptr %m0, align 8
  %t7 = icmp ult i64 %t6, %t1
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = getelementptr inbounds [4 x i8], ptr %t5, i64 %t6
  store i32 106, ptr %t8, align 4
  %t9 = add i64 %t6, 1
  store i64 %t9, ptr %m0, align 8
  br label %L1
L3:
  ret ptr %t5
}

$"??$make@$$BY04US@@@@YAPEAY04US@@_K@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)


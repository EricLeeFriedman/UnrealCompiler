target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr %t0, ptr %v12, align 8
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr %t1, ptr %v13, align 8
  %t2 = sext i32 4 to i64
  %t3 = mul i64 %t2, 4
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
  store ptr %t4, ptr %v14, align 8
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 4
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t6)
  store ptr %t7, ptr %v15, align 8
  %t8 = load ptr, ptr %v12, align 8
  store i32 1, ptr %t8, align 4
  %t9 = load ptr, ptr %v13, align 8
  store i32 2, ptr %t9, align 4
  %t10 = load ptr, ptr %v14, align 8
  %t11 = sext i32 3 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  store i32 3, ptr %t13, align 4
  %t14 = load ptr, ptr %v15, align 8
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  store i32 4, ptr %t17, align 4
  %t18 = load ptr, ptr %v12, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = load ptr, ptr %v13, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t19, %t22
  %t24 = load ptr, ptr %v14, align 8
  %t25 = sext i32 3 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 100
  %t30 = add nsw i32 %t23, %t29
  %t31 = load ptr, ptr %v15, align 8
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 1000
  %t37 = add nsw i32 %t30, %t36
  store i32 %t37, ptr %v16, align 4
  %t38 = load ptr, ptr %v12, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t38)
  %t39 = load ptr, ptr %v13, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t39)
  %t40 = load ptr, ptr %v14, align 8
  call void @"??_V@YAXPEAX@Z"(ptr %t40)
  %t41 = load ptr, ptr %v15, align 8
  call void @"??_V@YAXPEAX@Z"(ptr %t41)
  %t42 = load i32, ptr %v16, align 4
  ret i32 %t42
}

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)


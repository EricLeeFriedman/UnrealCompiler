target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %t0 = sext i32 8 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  store ptr %t1, ptr %v12, align 8
  %t2 = sext i32 4 to i64
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t2)
  store ptr %t3, ptr %v13, align 8
  %t4 = sext i32 4 to i64
  %t5 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t4)
  store ptr %t5, ptr %v14, align 8
  %t6 = sext i32 4 to i64
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t6)
  store ptr %t7, ptr %v15, align 8
  %t8 = load ptr, ptr %v12, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  store i32 1, ptr %t11, align 4
  %t12 = load ptr, ptr %v13, align 8
  store i32 2, ptr %t12, align 4
  %t13 = load ptr, ptr %v14, align 8
  store i32 3, ptr %t13, align 4
  %t14 = load ptr, ptr %v15, align 8
  store i32 4, ptr %t14, align 4
  %t15 = load ptr, ptr %v12, align 8
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = load ptr, ptr %v13, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  %t23 = load ptr, ptr %v14, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t22, %t24
  %t26 = load ptr, ptr %v15, align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t25, %t27
  store i32 %t28, ptr %v16, align 4
  %t29 = load ptr, ptr %v12, align 8
  call void @"??_V@YAXPEAX@Z"(ptr %t29)
  %t30 = load ptr, ptr %v13, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t30)
  %t31 = load ptr, ptr %v14, align 8
  call void @"??3@YAXPEAX_K@Z"(ptr %t31, i64 4)
  %t32 = load ptr, ptr %v15, align 8
  %t33 = sext i32 4 to i64
  call void @"??_V@YAXPEAX_K@Z"(ptr %t32, i64 %t33)
  %t34 = load i32, ptr %v16, align 4
  ret i32 %t34
}

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  %v14 = alloca ptr, align 8
  %t0 = sext i32 2 to i64
  %t1 = mul i64 4, %t0
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t1)
  store ptr %t2, ptr %v12, align 8
  %t3 = load ptr, ptr %v12, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  store i32 20, ptr %t6, align 4
  %t7 = load ptr, ptr %v12, align 8
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  store i32 22, ptr %t10, align 4
  %t11 = load ptr, ptr %v12, align 8
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = load ptr, ptr %v12, align 8
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t15, %t20
  store i32 %t21, ptr %v13, align 4
  %t22 = load ptr, ptr %v12, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t22)
  %t23 = sext i32 4 to i64
  %t24 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t23)
  store ptr %t24, ptr %v14, align 8
  %t25 = load ptr, ptr %v14, align 8
  %t26 = sext i32 0 to i64
  %t27 = getelementptr inbounds i8, ptr %t25, i64 %t26
  %t28 = trunc i32 1 to i8
  store i8 %t28, ptr %t27, align 1
  %t29 = load ptr, ptr %v14, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t29)
  %t30 = load i32, ptr %v13, align 4
  ret i32 %t30
}

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)


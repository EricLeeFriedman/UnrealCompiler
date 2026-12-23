target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  %v14 = alloca ptr, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr %t0, ptr %v12, align 8
  %t1 = load ptr, ptr %v12, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %v12, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v13, align 4
  %t4 = load ptr, ptr %v12, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t4)
  %t5 = sext i32 4 to i64
  %t6 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t5)
  store ptr %t6, ptr %v14, align 8
  %t7 = load ptr, ptr %v14, align 8
  %t8 = sext i32 0 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = trunc i32 2 to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = load ptr, ptr %v14, align 8
  %t12 = sext i32 0 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = load i32, ptr %v13, align 4
  %t16 = sext i8 %t14 to i32
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v13, align 4
  %t18 = load ptr, ptr %v14, align 8
  call void @"??_V@YAXPEAX@Z"(ptr %t18)
  %t19 = load i32, ptr %v13, align 4
  ret i32 %t19
}

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 3, ptr %t0, align 4
  store ptr %t0, ptr %v24, align 8
  %t1 = sext i32 8 to i64
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t1)
  store ptr %t2, ptr %v25, align 8
  %t3 = sext i32 8 to i64
  %t4 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t3)
  store ptr %t4, ptr %v26, align 8
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 8)
  store ptr %t5, ptr %v27, align 8
  %t6 = load ptr, ptr %v25, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t6)
  %t7 = load ptr, ptr %v26, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t7)
  %t8 = load ptr, ptr %v27, align 8
  call void @"??_V@YAXPEAX@Z"(ptr %t8)
  %t9 = call ptr @"??2S@@SAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 4, i1 false)
  store i32 4, ptr %t9, align 4
  store ptr %t9, ptr %v28, align 8
  %t10 = load ptr, ptr %v24, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = load ptr, ptr %v28, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v29, align 4
  %t16 = load ptr, ptr %v28, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t16)
  %t17 = load ptr, ptr %v24, align 8
  %t18 = icmp ne ptr %t17, null
  br i1 %t18, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t17, i64 4)
  br label %L2
L2:
  %t19 = load i32, ptr %v29, align 4
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??2S@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v20 = alloca i64, align 8
  store i64 %a0, ptr %v20, align 8
  %t0 = load i64, ptr %v20, align 8
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t0)
  ret ptr %t1
}

$"??2S@@SAPEAX_K@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


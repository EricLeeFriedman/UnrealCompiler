target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca [8 x i8], align 4
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v16, i8 0, i64 8, i1 false)
  store i32 3, ptr %v16, align 4
  %t0 = getelementptr inbounds i8, ptr %v16, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v16, i64 8, i1 false)
  store ptr %t1, ptr %v17, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 7, ptr %t2, align 4
  store ptr %t2, ptr %v18, align 8
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 9, ptr %t3, align 4
  store ptr %t3, ptr %v19, align 8
  %t4 = load ptr, ptr %v17, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v17, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr %v18, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v19, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  store i32 %t17, ptr %v20, align 4
  %t18 = load ptr, ptr %v17, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t18, i64 8)
  br label %L2
L2:
  %t20 = load ptr, ptr %v18, align 8
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L3, label %L4
L3:
  call void @"??3@YAXPEAX_K@Z"(ptr %t20, i64 4)
  br label %L4
L4:
  %t22 = load ptr, ptr %v19, align 8
  %t23 = icmp ne ptr %t22, null
  br i1 %t23, label %L5, label %L6
L5:
  call void @"??3@YAXPEAX_K@Z"(ptr %t22, i64 4)
  br label %L6
L6:
  %t24 = load i32, ptr %v20, align 4
  ret i32 %t24
}

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


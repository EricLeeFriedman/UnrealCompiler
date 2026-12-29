target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?order@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?at@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr @"?order@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v19, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?order@@3HA", align 4
  %t4 = load i32, ptr %v19, align 4
  %t5 = icmp eq i32 %t4, 1
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 8, %L1 ], [ 64, %L2 ]
  ret i32 %t6
}

define dso_local ptr @"?same@@YAPEAXPEAX@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load i32, ptr @"?order@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr @"?order@@3HA", align 4
  %t3 = load ptr, ptr %v21, align 8
  ret ptr %t3
}

define dso_local i32 @"?plain@@YAHXZ"() {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store i32 0, ptr @"?order@@3HA", align 4
  %t0 = call i32 @"?at@@YAHH@Z"(i32 1)
  %t1 = sext i32 %t0 to i64
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t1)
  store ptr %t2, ptr %v24, align 8
  %t3 = call i32 @"?at@@YAHH@Z"(i32 3)
  %t4 = sext i32 %t3 to i64
  %t5 = load ptr, ptr %v24, align 8
  %t6 = call ptr @"?same@@YAPEAXPEAX@Z"(ptr %t5)
  call void @"??3@YAXPEAX_K@Z"(ptr %t6, i64 %t4)
  %t7 = sext i32 8 to i64
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  store ptr %t8, ptr %v25, align 8
  %t9 = load ptr, ptr %v25, align 8
  call void @"??_V@YAXPEAX@Z"(ptr %t9)
  %t10 = load i32, ptr @"?order@@3HA", align 4
  ret i32 %t10
}

define dso_local i32 @"?aligned@@YAHXZ"() {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store i32 0, ptr @"?order@@3HA", align 4
  %t0 = call i32 @"?at@@YAHH@Z"(i32 2)
  %t1 = sext i32 %t0 to i64
  %t2 = call i32 @"?at@@YAHH@Z"(i32 1)
  %t3 = sext i32 %t2 to i64
  %t4 = call noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64 %t3, i64 %t1)
  store ptr %t4, ptr %v27, align 8
  %t5 = load ptr, ptr %v27, align 8
  %t6 = ptrtoint ptr %t5 to i64
  %t7 = sext i32 64 to i64
  %t8 = urem i64 %t6, %t7
  %t9 = sext i32 0 to i64
  %t10 = icmp eq i64 %t8, %t9
  %t11 = zext i1 %t10 to i32
  store i32 %t11, ptr %v28, align 4
  %t12 = call i32 @"?at@@YAHH@Z"(i32 4)
  %t13 = sext i32 %t12 to i64
  %t14 = call i32 @"?at@@YAHH@Z"(i32 3)
  %t15 = sext i32 %t14 to i64
  %t16 = load ptr, ptr %v27, align 8
  call void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %t16, i64 %t15, i64 %t13)
  %t17 = sext i32 64 to i64
  %t18 = sext i32 8 to i64
  %t19 = call noundef nonnull ptr @"??_U@YAPEAX_KW4align_val_t@std@@@Z"(i64 %t18, i64 %t17)
  store ptr %t19, ptr %v29, align 8
  %t20 = load ptr, ptr %v29, align 8
  %t21 = ptrtoint ptr %t20 to i64
  %t22 = sext i32 64 to i64
  %t23 = urem i64 %t21, %t22
  %t24 = sext i32 0 to i64
  %t25 = icmp eq i64 %t23, %t24
  %t26 = load i32, ptr %v28, align 4
  %t27 = zext i1 %t25 to i32
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v28, align 4
  %t29 = sext i32 64 to i64
  %t30 = load ptr, ptr %v29, align 8
  call void @"??_V@YAXPEAXW4align_val_t@std@@@Z"(ptr %t30, i64 %t29)
  %t31 = sext i32 32 to i64
  %t32 = sext i32 8 to i64
  %t33 = call noundef nonnull ptr @"??_U@YAPEAX_KW4align_val_t@std@@@Z"(i64 %t32, i64 %t31)
  store ptr %t33, ptr %v30, align 8
  %t34 = sext i32 32 to i64
  %t35 = sext i32 8 to i64
  %t36 = load ptr, ptr %v30, align 8
  call void @"??_V@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %t36, i64 %t35, i64 %t34)
  %t37 = sext i32 32 to i64
  %t38 = sext i32 8 to i64
  %t39 = call noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64 %t38, i64 %t37)
  store ptr %t39, ptr %v31, align 8
  %t40 = sext i32 32 to i64
  %t41 = load ptr, ptr %v31, align 8
  call void @"??3@YAXPEAXW4align_val_t@std@@@Z"(ptr %t41, i64 %t40)
  %t42 = load i32, ptr @"?order@@3HA", align 4
  %t43 = mul nsw i32 %t42, 10
  %t44 = load i32, ptr %v28, align 4
  %t45 = add nsw i32 %t43, %t44
  ret i32 %t45
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?plain@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"?aligned@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$in_template@H@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$in_template@H@@YAHXZ"() comdat {
L0:
  %v35 = alloca ptr, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64 4, i64 4)
  store ptr %t0, ptr %v35, align 8
  %t1 = load ptr, ptr %v35, align 8
  call void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %t1, i64 4, i64 4)
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 2, %t2
  %t4 = zext i1 true to i32
  %t5 = add nsw i32 %t4, %t3
  ret i32 %t5
}

$"??$in_template@H@@YAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64, i64)

declare dso_local void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr, i64, i64)

declare dso_local void @"??3@YAXPEAXW4align_val_t@std@@@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_KW4align_val_t@std@@@Z"(i64, i64)

declare dso_local void @"??_V@YAXPEAXW4align_val_t@std@@@Z"(ptr, i64)

declare dso_local void @"??_V@YAXPEAX_KW4align_val_t@std@@@Z"(ptr, i64, i64)


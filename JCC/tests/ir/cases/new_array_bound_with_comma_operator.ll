target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 1, ptr %v16, align 4
  %t0 = call i32 @"??$f@H@@YAHH@Z"(i32 3)
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t2)
  store ptr %t3, ptr %v17, align 8
  %t4 = load ptr, ptr %v17, align 8
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store i32 7, ptr %t7, align 4
  %t8 = load ptr, ptr %v17, align 8
  %t9 = sext i32 2 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = load i32, ptr %v16, align 4
  %t14 = add nsw i32 %t12, %t13
  %t15 = sub nsw i32 %t14, 1
  store i32 %t15, ptr %v18, align 4
  %t16 = load ptr, ptr %v17, align 8
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t16)
  br label %L2
L2:
  %t18 = load i32, ptr %v18, align 4
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  ret i32 %t0
}

$"??$f@H@@YAHH@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)


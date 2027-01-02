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
  %t3 = icmp ugt i64 %t1, 4611686018427387903
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  store ptr %t5, ptr %v17, align 8
  %t6 = load ptr, ptr %v17, align 8
  %t7 = sext i32 2 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store i32 7, ptr %t9, align 4
  %t10 = load ptr, ptr %v17, align 8
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = load i32, ptr %v16, align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = sub nsw i32 %t16, 1
  store i32 %t17, ptr %v18, align 4
  %t18 = load ptr, ptr %v17, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t18)
  br label %L2
L2:
  %t20 = load i32, ptr %v18, align 4
  ret i32 %t20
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


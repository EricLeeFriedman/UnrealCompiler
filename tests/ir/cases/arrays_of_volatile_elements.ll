target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_lvl@?A0x7FC3D3CA@@3RCHC" = internal global [2 x i32] zeroinitializer, align 4

@"?g_open@@3RCJC" = dso_local global [3 x i32] zeroinitializer, align 4

@"?g_cv@@3SDFD" = dso_local constant [2 x i16] [i16 1, i16 2], align 2

@"?flags@S@@2RCDC" = dso_local global [4 x i8] [i8 1, i8 2, i8 3, i8 4], align 1

define dso_local i32 @"?Count@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"static.27.0", i64 %t1
  %t3 = load atomic volatile i32, ptr %t2 acquire, align 4
  %t4 = add nsw i32 %t3, 1
  store atomic volatile i32 %t4, ptr %t2 release, align 4
  %t5 = load atomic volatile i32, ptr %t2 acquire, align 4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?g_lvl@?A0x7FC3D3CA@@3RCHC", i64 %t1
  store atomic volatile i32 4, ptr %t2 release, align 4
  %t3 = sext i32 2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?g_open@@3RCJC", i64 %t4
  store atomic volatile i32 5, ptr %t5 release, align 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?g_lvl@?A0x7FC3D3CA@@3RCHC", i64 %t7
  %t9 = load atomic volatile i32, ptr %t8 acquire, align 4
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 2
  %t12 = getelementptr inbounds i8, ptr @"?g_cv@@3SDFD", i64 %t11
  %t13 = load atomic volatile i16, ptr %t12 acquire, align 2
  %t14 = sext i16 %t13 to i32
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t9, %t15
  %t17 = sext i32 2 to i64
  %t18 = getelementptr inbounds i8, ptr @"?flags@S@@2RCDC", i64 %t17
  %t19 = load atomic volatile i8, ptr %t18 acquire, align 1
  %t20 = sext i8 %t19 to i32
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t16, %t21
  %t23 = sext i32 2 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr @"?g_open@@3RCJC", i64 %t24
  %t26 = load atomic volatile i32, ptr %t25 acquire, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = add nsw i32 %t22, %t27
  %t29 = call i32 @"?Count@@YAHXZ"()
  %t30 = mul nsw i32 %t29, 10000
  %t31 = add nsw i32 %t28, %t30
  ret i32 %t31
}

@"static.27.0" = internal global [8 x i8] zeroinitializer, align 4


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"g_t" = internal constant [20 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00", align 4

@"g_os" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"g_t", i64 16) }>, align 8

@"g_third" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"g_t", i64 12) }>, align 8

@"g_back" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"g_t", i64 16), i64 -4) }>, align 8

@"g_support" = dso_local global [12 x i8] c"\01\02\03\04\0A\00\14\00\1E\00(\00", align 2

@"g_self" = dso_local global <{ ptr, ptr, [8 x i8] }> <{ ptr @"g_self", ptr getelementptr (i8, ptr @"g_self", i64 20), [8 x i8] c"\06\00\00\00\07\00\00\00" }>, align 8

@"g_heap" = dso_local global <{ ptr, ptr, [8 x i8] }> <{ ptr @"g_support", ptr getelementptr (i8, ptr @"g_support", i64 6), [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"run"() {
L0:
  %v39 = alloca i32, align 4
  %t0 = load ptr, ptr @"g_os", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"g_third", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr @"g_back", align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v39, align 4
  %t8 = load i32, ptr %v39, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = load ptr, ptr @"g_heap", align 8
  %t11 = sext i32 2 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = zext i8 %t13 to i32
  %t15 = add nsw i32 %t9, %t14
  %t16 = getelementptr inbounds i8, ptr @"g_heap", i64 8
  %t17 = load ptr, ptr %t16, align 8
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 2
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i16, ptr %t20, align 2
  %t22 = zext i16 %t21 to i32
  %t23 = add nsw i32 %t15, %t22
  %t24 = getelementptr inbounds i8, ptr @"g_heap", i64 16
  %t25 = load ptr, ptr %t24, align 8
  %t26 = icmp eq ptr %t25, null
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t23, %t27
  store i32 %t28, ptr %v39, align 4
  %t29 = load i32, ptr %v39, align 4
  %t30 = mul nsw i32 %t29, 31
  %t31 = load ptr, ptr @"g_self", align 8
  %t32 = icmp eq ptr %t31, @"g_self"
  %t33 = zext i1 %t32 to i32
  %t34 = add nsw i32 %t30, %t33
  %t35 = getelementptr inbounds i8, ptr @"g_self", i64 8
  %t36 = load ptr, ptr %t35, align 8
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t34, %t37
  store i32 %t38, ptr %v39, align 4
  %t39 = load i32, ptr %v39, align 4
  ret i32 %t39
}


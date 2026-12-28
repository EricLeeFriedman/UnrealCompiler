target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s_print@internal@xa@@3P6AHPEBDZZEA" = internal global <{ ptr }> <{ ptr @"?count_args@@YAHPEBDZZ" }>, align 8

@"?s_plain@internal@xa@@3P6AHH@ZEA" = internal global ptr null, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca float, align 4
  %v27 = alloca i8, align 1
  %v28 = alloca ptr, align 8
  store i32 0, ptr %v25, align 4
  store float 0x4004000000000000, ptr %v26, align 4
  %t0 = trunc i32 3 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = load ptr, ptr @"?s_print@internal@xa@@3P6AHPEBDZZEA", align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr @"?s_print@internal@xa@@3P6AHPEBDZZEA", align 8
  %t4 = load i8, ptr %v27, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = load float, ptr %v26, align 4
  %t7 = fpext float %t6 to double
  %t8 = call i32 (ptr, ...) %t3(ptr @.str.0, i32 1, double %t7, i32 %t5)
  %t9 = load i32, ptr %v25, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v25, align 4
  br label %L2
L2:
  store ptr @"?s_print@internal@xa@@3P6AHPEBDZZEA", ptr %v28, align 8
  %t11 = load ptr, ptr %v28, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 (ptr, ...) %t12(ptr @.str.1, i32 4)
  %t14 = mul nsw i32 %t13, 100
  %t15 = load i32, ptr %v25, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v25, align 4
  store ptr @"?twice@@YAHH@Z", ptr @"?s_plain@internal@xa@@3P6AHH@ZEA", align 8
  %t17 = load ptr, ptr @"?s_plain@internal@xa@@3P6AHH@ZEA", align 8
  %t18 = call i32 %t17(i32 20)
  %t19 = mul nsw i32 %t18, 1000
  %t20 = load i32, ptr %v25, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v25, align 4
  %t22 = load i32, ptr %v25, align 4
  ret i32 %t22
}

define internal i32 @"?count_args@@YAHPEBDZZ"(ptr %a0, ...) {
L0:
  %v13 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store i32 0, ptr %v15, align 4
  %t0 = load ptr, ptr %v13, align 8
  store ptr %t0, ptr %v16, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %v16, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = icmp ne i8 %t2, 0
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v16, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = sext i8 37 to i32
  %t8 = icmp eq i32 %t6, %t7
  %t9 = load i32, ptr %v15, align 4
  %t10 = zext i1 %t8 to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v15, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %v16, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 1
  store ptr %t13, ptr %v16, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v15, align 4
  ret i32 %t14
}

define internal i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

@.str.0 = private unnamed_addr constant [9 x i8] c"%d %f %c\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"%d\00", align 1


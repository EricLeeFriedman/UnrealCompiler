target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?kPlain@@3_NB" = dso_local constant i8 0, align 1

@"?kQuiet@@3_NB" = internal constant i8 1, align 1

@"?kAll@@3QB_NB" = dso_local constant [9 x i8] [i8 0, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 1, i8 0], align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v30 = alloca i32, align 4
  %v31 = alloca i8, align 1
  %t0 = load i8, ptr @"?kPlain@@3_NB", align 1
  %t1 = trunc i8 %t0 to i1
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t1 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 %t6, 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = mul nsw i32 2, 8
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v30, align 4
  store ptr @"?kAll@@3QB_NB", ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr @"?kAll@@3QB_NB", i64 9
  store ptr %t11, ptr %m1, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = load ptr, ptr %m1, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L2, label %L4
L2:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load i8, ptr %t15, align 1
  %t17 = trunc i8 %t16 to i1
  %t18 = zext i1 %t17 to i8
  store i8 %t18, ptr %v31, align 1
  %t19 = load i32, ptr %v30, align 4
  %t20 = mul nsw i32 %t19, 2
  %t21 = load i8, ptr %v31, align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t20, %t23
  store i32 %t24, ptr %v30, align 4
  br label %L3
L3:
  %t25 = load ptr, ptr %m0, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 1
  store ptr %t26, ptr %m0, align 8
  br label %L1
L4:
  %t27 = load i32, ptr %v30, align 4
  %t28 = mul nsw i32 %t27, 4
  %t29 = zext i1 true to i32
  %t30 = mul nsw i32 %t29, 2
  %t31 = add nsw i32 %t28, %t30
  %t32 = zext i1 true to i32
  %t33 = add nsw i32 %t31, %t32
  ret i32 %t33
}


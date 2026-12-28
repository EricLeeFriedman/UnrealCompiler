target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?variable@@3HA" = dso_local global i32 0, align 4

@"?one@@3HB" = dso_local constant i32 1, align 4

@"chosen" = dso_local constant [11 x i32] [i32 1, i32 2, i32 1, i32 2, i32 1, i32 3, i32 3, i32 1, i32 2, i32 1, i32 2], align 16

@"converted" = dso_local constant [2 x i32] [i32 1, i32 2], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v144 = alloca i32, align 4
  %v145 = alloca i32, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"converted", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"converted", i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t4, %t8
  %t10 = sub nsw i32 %t9, 4
  store i32 %t10, ptr %v144, align 4
  store ptr @"chosen", ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr @"chosen", i64 44
  store ptr %t11, ptr %m1, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = load ptr, ptr %m1, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L2, label %L4
L2:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %v145, align 4
  %t17 = load i32, ptr %v144, align 4
  %t18 = mul nsw i32 %t17, 4
  %t19 = load i32, ptr %v145, align 4
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v144, align 4
  br label %L3
L3:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  store ptr %t22, ptr %m0, align 8
  br label %L1
L4:
  %t23 = load i32, ptr %v144, align 4
  %t24 = mul nsw i32 1, 4
  %t25 = add nsw i32 %t24, 2
  %t26 = mul nsw i32 %t25, 4
  %t27 = add nsw i32 %t26, 1
  %t28 = mul nsw i32 %t27, 4
  %t29 = add nsw i32 %t28, 2
  %t30 = mul nsw i32 %t29, 4
  %t31 = add nsw i32 %t30, 1
  %t32 = mul nsw i32 %t31, 4
  %t33 = add nsw i32 %t32, 3
  %t34 = mul nsw i32 %t33, 4
  %t35 = add nsw i32 %t34, 3
  %t36 = mul nsw i32 %t35, 4
  %t37 = add nsw i32 %t36, 1
  %t38 = mul nsw i32 %t37, 4
  %t39 = add nsw i32 %t38, 2
  %t40 = mul nsw i32 %t39, 4
  %t41 = add nsw i32 %t40, 1
  %t42 = mul nsw i32 %t41, 4
  %t43 = add nsw i32 %t42, 2
  %t44 = sub nsw i32 %t23, %t43
  ret i32 %t44
}


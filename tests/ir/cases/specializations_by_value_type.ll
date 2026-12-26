target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?one@@3HB" = dso_local constant i32 1, align 4

@"chosen" = dso_local constant [11 x i32] [i32 1, i32 2, i32 1, i32 2, i32 1, i32 3, i32 3, i32 1, i32 2, i32 1, i32 2], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v114 = alloca i32, align 4
  %v115 = alloca i32, align 4
  store i32 0, ptr %v114, align 4
  store ptr @"chosen", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"chosen", i64 44
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v115, align 4
  %t6 = load i32, ptr %v114, align 4
  %t7 = mul nsw i32 %t6, 4
  %t8 = load i32, ptr %v115, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v114, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v114, align 4
  %t13 = mul nsw i32 1, 4
  %t14 = add nsw i32 %t13, 2
  %t15 = mul nsw i32 %t14, 4
  %t16 = add nsw i32 %t15, 1
  %t17 = mul nsw i32 %t16, 4
  %t18 = add nsw i32 %t17, 2
  %t19 = mul nsw i32 %t18, 4
  %t20 = add nsw i32 %t19, 1
  %t21 = mul nsw i32 %t20, 4
  %t22 = add nsw i32 %t21, 3
  %t23 = mul nsw i32 %t22, 4
  %t24 = add nsw i32 %t23, 3
  %t25 = mul nsw i32 %t24, 4
  %t26 = add nsw i32 %t25, 1
  %t27 = mul nsw i32 %t26, 4
  %t28 = add nsw i32 %t27, 2
  %t29 = mul nsw i32 %t28, 4
  %t30 = add nsw i32 %t29, 1
  %t31 = mul nsw i32 %t30, 4
  %t32 = add nsw i32 %t31, 2
  %t33 = sub nsw i32 %t12, %t32
  ret i32 %t33
}


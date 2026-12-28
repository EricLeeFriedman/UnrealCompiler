target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3_JA" = dso_local global i64 18446744073709551615, align 8

@"?mask@@3_KA" = dso_local global i64 18446744073709551615, align 8

@"?so@@3US@@B" = internal constant [16 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF\FE\FF\FF\FF\00\00\00\00", align 8

@"?arr@@3PA_JA" = dso_local global [2 x i64] [i64 18446744073709551615, i64 2], align 16

@"?Off@NS@@3_JB" = dso_local constant i64 18446744073709551613, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i64, align 8
  %v26 = alloca i32, align 4
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v25, align 8
  store i32 0, ptr %v26, align 4
  %t1 = load i64, ptr @"?g@@3_JA", align 8
  %t2 = load atomic volatile i64, ptr %v25 acquire, align 8
  %t3 = add nsw i64 %t1, %t2
  %t4 = sext i32 0 to i64
  %t5 = icmp eq i64 %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load i32, ptr %v26, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v26, align 4
  br label %L2
L2:
  %t8 = load i64, ptr @"?mask@@3_KA", align 8
  %t9 = sext i32 63 to i64
  %t10 = lshr i64 %t8, %t9
  %t11 = sext i32 1 to i64
  %t12 = icmp eq i64 %t10, %t11
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = load i32, ptr %v26, align 4
  %t14 = add nsw i32 %t13, 2
  store i32 %t14, ptr %v26, align 4
  br label %L4
L4:
  %t15 = load i64, ptr @"?so@@3US@@B", align 8
  %t16 = load atomic volatile i64, ptr %v25 acquire, align 8
  %t17 = add nsw i64 %t15, %t16
  %t18 = sext i32 0 to i64
  %t19 = icmp eq i64 %t17, %t18
  br i1 %t19, label %L5, label %L6
L5:
  %t20 = load i32, ptr %v26, align 4
  %t21 = add nsw i32 %t20, 4
  store i32 %t21, ptr %v26, align 4
  br label %L6
L6:
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 8
  %t24 = getelementptr inbounds i8, ptr @"?arr@@3PA_JA", i64 %t23
  %t25 = load i64, ptr %t24, align 8
  %t26 = load atomic volatile i64, ptr %v25 acquire, align 8
  %t27 = add nsw i64 %t25, %t26
  %t28 = sext i32 0 to i64
  %t29 = icmp eq i64 %t27, %t28
  br i1 %t29, label %L7, label %L8
L7:
  %t30 = load i32, ptr %v26, align 4
  %t31 = add nsw i32 %t30, 8
  store i32 %t31, ptr %v26, align 4
  br label %L8
L8:
  %t32 = load i64, ptr @"?g@@3_JA", align 8
  %t33 = call i32 @"?sw@@YAH_J@Z"(i64 %t32)
  %t34 = icmp eq i32 %t33, 1
  br i1 %t34, label %L9, label %L10
L9:
  %t35 = load i32, ptr %v26, align 4
  %t36 = add nsw i32 %t35, 16
  store i32 %t36, ptr %v26, align 4
  br label %L10
L10:
  %t37 = load i64, ptr @"?Off@NS@@3_JB", align 8
  %t38 = call i32 @"?sw@@YAH_J@Z"(i64 %t37)
  %t39 = icmp eq i32 %t38, 2
  br i1 %t39, label %L11, label %L12
L11:
  %t40 = load i32, ptr %v26, align 4
  %t41 = add nsw i32 %t40, 32
  store i32 %t41, ptr %v26, align 4
  br label %L12
L12:
  %t42 = load i64, ptr @"?Off@NS@@3_JB", align 8
  %t43 = load atomic volatile i64, ptr %v25 acquire, align 8
  %t44 = sext i32 3 to i64
  %t45 = mul nsw i64 %t44, %t43
  %t46 = add nsw i64 %t42, %t45
  %t47 = sext i32 0 to i64
  %t48 = icmp eq i64 %t46, %t47
  br i1 %t48, label %L13, label %L14
L13:
  %t49 = load i32, ptr %v26, align 4
  %t50 = add nsw i32 %t49, 64
  store i32 %t50, ptr %v26, align 4
  br label %L14
L14:
  %t51 = load i32, ptr %v26, align 4
  ret i32 %t51
}

define internal i32 @"?sw@@YAH_J@Z"(i64 %a0) {
L0:
  %v22 = alloca i64, align 8
  store i64 %a0, ptr %v22, align 8
  %t0 = load i64, ptr %v22, align 8
  switch i64 %t0, label %L4 [
    i64 18446744073709551615, label %L2
    i64 18446744073709551613, label %L3
  ]
L2:
  ret i32 1
L3:
  ret i32 2
L4:
  ret i32 0
L1:
  unreachable
}


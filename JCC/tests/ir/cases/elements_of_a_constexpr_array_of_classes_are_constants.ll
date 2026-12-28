target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3QBUP@@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\04\00\00\00\05\00\00\00", align 16

@"?unsized@@3QBUP@@B" = internal constant [24 x i8] c"\07\00\00\00\08\00\00\00\09\00\00\00\0A\00\00\00\0B\00\00\00\0C\00\00\00", align 16

@"?cs@@3QBUC@@B" = internal constant [12 x i8] c"\02\00\00\00\04\00\00\00\06\00\00\00", align 4

@"?grid@@3QAY01$$CBUP@@A" = internal global [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00", align 16

@"?ns@@3QBUN@@B" = internal constant [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00", align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca [5 x i32], align 4
  %v53 = alloca [9 x i32], align 4
  %t0 = mul nsw i32 4, 1000
  %t1 = add nsw i32 %t0, 11
  %t2 = mul nsw i32 4, 3
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 6, 5
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v51, align 4
  %t6 = load i32, ptr %v51, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 5
  %t9 = mul nsw i32 6, 7
  %t10 = add nsw i32 %t8, %t9
  %t11 = add nsw i32 %t10, 8
  store i32 %t11, ptr %v51, align 4
  %t12 = load i32, ptr %v51, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t13, 9845
  store i32 %t14, ptr %v51, align 4
  %t15 = load i32, ptr %v51, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = add i64 %t16, 20
  %t18 = trunc i64 %t17 to i32
  store i32 %t18, ptr %v51, align 4
  %t19 = load i32, ptr %v51, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = add i64 %t20, 36
  %t22 = trunc i64 %t21 to i32
  store i32 %t22, ptr %v51, align 4
  %t23 = load i32, ptr %v51, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = sext i32 %t24 to i64
  %t26 = add i64 %t25, 4
  %t27 = add i64 %t26, 16
  %t28 = sext i32 2 to i64
  %t29 = add i64 %t27, %t28
  %t30 = trunc i64 %t29 to i32
  store i32 %t30, ptr %v51, align 4
  %t31 = load i32, ptr %v51, align 4
  %t32 = srem i32 %t31, 10
  switch i32 %t32, label %L5 [
    i32 1, label %L2
    i32 4, label %L3
    i32 8, label %L4
  ]
L2:
  %t33 = load i32, ptr %v51, align 4
  %t34 = add nsw i32 %t33, 1
  store i32 %t34, ptr %v51, align 4
  br label %L1
L3:
  %t35 = load i32, ptr %v51, align 4
  %t36 = add nsw i32 %t35, 2
  store i32 %t36, ptr %v51, align 4
  br label %L1
L4:
  %t37 = load i32, ptr %v51, align 4
  %t38 = add nsw i32 %t37, 3
  store i32 %t38, ptr %v51, align 4
  br label %L1
L5:
  %t39 = load i32, ptr %v51, align 4
  %t40 = add nsw i32 %t39, 4
  store i32 %t40, ptr %v51, align 4
  br label %L1
L1:
  %t41 = load i32, ptr %v51, align 4
  ret i32 %t41
}


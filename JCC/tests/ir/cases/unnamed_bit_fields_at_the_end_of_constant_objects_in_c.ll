target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"row" = internal global [12 x i8] c"\05\00\00\00\00\00\00\00\00\00\00\00", align 4

@"none" = internal global [40 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"some" = internal global [40 x i8] c"\05\00\00\00\00\00\00\00\06\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"all" = internal global [40 x i8] c"\01\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00\05\00\00\00\00\00\00\00", align 8

@"bits" = internal global [48 x i8] c"\01\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define dso_local i32 @"sum"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 16
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v38, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i64, ptr %t9, align 8
  %t11 = trunc i64 %t10 to i32
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t4, %t12
  %t14 = load ptr, ptr %v38, align 8
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 16
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 3
  %t20 = add nsw i32 %t13, %t19
  %t21 = load ptr, ptr %v38, align 8
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 16
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = getelementptr inbounds i8, ptr %t24, i64 8
  %t26 = load i64, ptr %t25, align 8
  %t27 = trunc i64 %t26 to i32
  %t28 = mul nsw i32 %t27, 4
  %t29 = add nsw i32 %t20, %t28
  %t30 = load ptr, ptr %v38, align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 32
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 5
  %t34 = add nsw i32 %t29, %t33
  ret i32 %t34
}

define dso_local i32 @"run"() {
L0:
  %v41 = alloca i32, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"row", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"row", i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t3, %t7
  %t9 = call i32 @"sum"(ptr @"none")
  %t10 = mul nsw i32 %t9, 3
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"sum"(ptr @"some")
  %t13 = mul nsw i32 %t12, 7
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"sum"(ptr @"all")
  %t16 = mul nsw i32 %t15, 11
  %t17 = add nsw i32 %t14, %t16
  store i32 %t17, ptr %v41, align 4
  %t18 = load i32, ptr %v41, align 4
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 16
  %t21 = getelementptr inbounds i8, ptr @"bits", i64 %t20
  %t22 = load i32, ptr %t21, align 1
  %t23 = trunc i32 %t22 to i29
  %t24 = sext i29 %t23 to i32
  %t25 = add nsw i32 %t18, %t24
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 16
  %t28 = getelementptr inbounds i8, ptr @"bits", i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 8
  %t30 = load i40, ptr %t29, align 1
  %t31 = trunc i40 %t30 to i37
  %t32 = sext i37 %t31 to i64
  %t33 = trunc i64 %t32 to i32
  %t34 = mul nsw i32 %t33, 2
  %t35 = add nsw i32 %t25, %t34
  %t36 = sext i32 1 to i64
  %t37 = mul i64 %t36, 16
  %t38 = getelementptr inbounds i8, ptr @"bits", i64 %t37
  %t39 = load i32, ptr %t38, align 1
  %t40 = trunc i32 %t39 to i29
  %t41 = sext i29 %t40 to i32
  %t42 = mul nsw i32 %t41, 3
  %t43 = add nsw i32 %t35, %t42
  %t44 = sext i32 2 to i64
  %t45 = mul i64 %t44, 16
  %t46 = getelementptr inbounds i8, ptr @"bits", i64 %t45
  %t47 = load i32, ptr %t46, align 1
  %t48 = trunc i32 %t47 to i29
  %t49 = sext i29 %t48 to i32
  %t50 = add nsw i32 %t43, %t49
  ret i32 %t50
}


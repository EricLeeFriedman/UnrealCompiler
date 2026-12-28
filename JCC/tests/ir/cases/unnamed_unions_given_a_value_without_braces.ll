target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Invalid@@3UD@@A" = internal global [4 x i8] c"\FF\FF\FF\FF", align 4

@"?a@@3UD1@@A" = dso_local global [4 x i8] c"\05\00\00\00", align 4

@"?f@@3UD1@@A" = dso_local global [4 x i8] c"\06\00\00\00", align 4

@"?e1@@3UE@@A" = dso_local global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?e2@@3UE@@A" = dso_local global [12 x i8] c"\01\00\00\00\00\00 @\03\00\00\00", align 4

@"?e3@@3UE@@A" = dso_local global [12 x i8] c"\01\00\00\00\00\00\00\00\03\00\00\00", align 4

@"?e4@@3UE@@A" = dso_local global [12 x i8] c"\01\00\00\00\00\00\C0?\03\00\00\00", align 4

@"?g1@@3UG@@A" = dso_local global [4 x i8] c"\02\00\01\00", align 4

@"?g2@@3UG@@A" = dso_local global [4 x i8] c"\01\00\02\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?Invalid@@3UD@@A", i64 3
  %t1 = load i8, ptr %t0, align 1
  %t2 = lshr i8 %t1, 6
  %t3 = trunc i8 %t2 to i2
  %t4 = zext i2 %t3 to i32
  %t5 = icmp eq i32 %t4, 3
  %t6 = load i32, ptr @"?a@@3UD1@@A", align 4
  %t7 = mul i32 %t6, 2
  %t8 = zext i1 %t5 to i32
  %t9 = add i32 %t8, %t7
  %t10 = load i32, ptr @"?f@@3UD1@@A", align 4
  %t11 = mul i32 %t10, 4
  %t12 = add i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr @"?e1@@3UE@@A", i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr @"?e2@@3UE@@A", i64 4
  %t17 = load float, ptr %t16, align 4
  %t18 = fptosi float %t17 to i32
  %t19 = mul nsw i32 %t18, 10
  %t20 = add i32 %t15, %t19
  %t21 = getelementptr inbounds i8, ptr @"?e3@@3UE@@A", i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 100
  %t24 = add i32 %t20, %t23
  %t25 = getelementptr inbounds i8, ptr @"?e3@@3UE@@A", i64 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = add i32 %t24, %t26
  %t28 = getelementptr inbounds i8, ptr @"?e4@@3UE@@A", i64 4
  %t29 = load float, ptr %t28, align 4
  %t30 = sitofp i32 2 to float
  %t31 = fmul float %t29, %t30
  %t32 = fptosi float %t31 to i32
  %t33 = mul nsw i32 %t32, 1000
  %t34 = add i32 %t27, %t33
  %t35 = getelementptr inbounds i8, ptr @"?g1@@3UG@@A", i64 2
  %t36 = load i16, ptr %t35, align 2
  %t37 = sext i16 %t36 to i32
  %t38 = mul nsw i32 %t37, 10000
  %t39 = add i32 %t34, %t38
  %t40 = load i16, ptr @"?g2@@3UG@@A", align 2
  %t41 = sext i16 %t40 to i32
  %t42 = add i32 %t39, %t41
  %t43 = getelementptr inbounds i8, ptr @"?g2@@3UG@@A", i64 2
  %t44 = load i16, ptr %t43, align 2
  %t45 = sext i16 %t44 to i32
  %t46 = mul nsw i32 %t45, 7
  %t47 = add i32 %t42, %t46
  ret i32 %t47
}


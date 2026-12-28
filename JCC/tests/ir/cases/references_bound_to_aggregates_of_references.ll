target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?o@@3UO@@A" = dso_local global <{ ptr, ptr, ptr }> <{ ptr @"?$RT1@o@@3UO@@A", ptr @"?$RT4@o@@3UO@@A", ptr @"?$RT7@o@@3UO@@A" }>, align 8

@"?os@@3PAUO@@A" = dso_local global <{ ptr, ptr, ptr, ptr, ptr, ptr }> <{ ptr @"?$RT1@os@@3PAUO@@A", ptr @"?$RT4@os@@3PAUO@@A", ptr @"?$RT7@os@@3PAUO@@A", ptr @"?$RT8@os@@3PAUO@@A", ptr @"?$RT11@os@@3PAUO@@A", ptr @"?$RT14@os@@3PAUO@@A" }>, align 16

@"?$RT1@ro@@3AEBUO@@EB" = internal global <{ ptr, ptr, ptr }> <{ ptr @"?$RT2@ro@@3AEBUO@@EB", ptr @"?$RT5@ro@@3AEBUO@@EB", ptr @"?$RT8@ro@@3AEBUO@@EB" }>, align 8

@"?ro@@3AEBUO@@EB" = dso_local constant ptr @"?$RT1@ro@@3AEBUO@@EB", align 8

$"?io@@3UO@@A" = comdat any

@"?io@@3UO@@A" = linkonce_odr dso_local global <{ ptr, ptr, ptr }> <{ ptr @"?$RT1@io@@3UO@@A", ptr @"?$RT4@io@@3UO@@A", ptr @"?$RT7@io@@3UO@@A" }>, comdat, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?o@@3UO@@A", align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr @"?o@@3UO@@A", i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t2, %t8
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 24
  %t12 = getelementptr inbounds i8, ptr @"?os@@3PAUO@@A", i64 %t11
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t9, %t17
  %t19 = load ptr, ptr @"?ro@@3AEBUO@@EB", align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %t20, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 1000
  %t24 = add nsw i32 %t18, %t23
  %t25 = load ptr, ptr @"?ro@@3AEBUO@@EB", align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 16
  %t27 = load ptr, ptr %t26, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t24, %t28
  %t30 = getelementptr inbounds i8, ptr @"?io@@3UO@@A", i64 8
  %t31 = load ptr, ptr %t30, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 8
  %t33 = load ptr, ptr %t32, align 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 10000
  %t36 = add nsw i32 %t29, %t35
  %t37 = sext i32 0 to i64
  %t38 = mul i64 %t37, 24
  %t39 = getelementptr inbounds i8, ptr @"?os@@3PAUO@@A", i64 %t38
  %t40 = getelementptr inbounds i8, ptr %t39, i64 16
  %t41 = load ptr, ptr %t40, align 8
  %t42 = load i32, ptr %t41, align 4
  %t43 = add nsw i32 %t36, %t42
  ret i32 %t43
}

@"?$RT2@o@@3UO@@A" = internal global [4 x i8] c"\01\00\00\00", align 4

@"?$RT3@o@@3UO@@A" = internal global [4 x i8] c"\02\00\00\00", align 4

@"?$RT1@o@@3UO@@A" = internal global <{ ptr, ptr }> <{ ptr @"?$RT2@o@@3UO@@A", ptr @"?$RT3@o@@3UO@@A" }>, align 8

@"?$RT5@o@@3UO@@A" = internal global [4 x i8] c"\03\00\00\00", align 4

@"?$RT6@o@@3UO@@A" = internal global [4 x i8] c"\04\00\00\00", align 4

@"?$RT4@o@@3UO@@A" = internal global <{ ptr, ptr }> <{ ptr @"?$RT5@o@@3UO@@A", ptr @"?$RT6@o@@3UO@@A" }>, align 8

@"?$RT7@o@@3UO@@A" = internal global [4 x i8] c"\05\00\00\00", align 4

@"?$RT2@os@@3PAUO@@A" = internal global [4 x i8] c"\06\00\00\00", align 4

@"?$RT3@os@@3PAUO@@A" = internal global [4 x i8] c"\07\00\00\00", align 4

@"?$RT1@os@@3PAUO@@A" = internal global <{ ptr, ptr }> <{ ptr @"?$RT2@os@@3PAUO@@A", ptr @"?$RT3@os@@3PAUO@@A" }>, align 8

@"?$RT5@os@@3PAUO@@A" = internal global [4 x i8] c"\08\00\00\00", align 4

@"?$RT6@os@@3PAUO@@A" = internal global [4 x i8] c"\09\00\00\00", align 4

@"?$RT4@os@@3PAUO@@A" = internal global <{ ptr, ptr }> <{ ptr @"?$RT5@os@@3PAUO@@A", ptr @"?$RT6@os@@3PAUO@@A" }>, align 8

@"?$RT7@os@@3PAUO@@A" = internal global [4 x i8] c"\0A\00\00\00", align 4

@"?$RT9@os@@3PAUO@@A" = internal global [4 x i8] c"\0B\00\00\00", align 4

@"?$RT10@os@@3PAUO@@A" = internal global [4 x i8] c"\0C\00\00\00", align 4

@"?$RT8@os@@3PAUO@@A" = internal global <{ ptr, ptr }> <{ ptr @"?$RT9@os@@3PAUO@@A", ptr @"?$RT10@os@@3PAUO@@A" }>, align 8

@"?$RT12@os@@3PAUO@@A" = internal global [4 x i8] c"\0D\00\00\00", align 4

@"?$RT13@os@@3PAUO@@A" = internal global [4 x i8] c"\0E\00\00\00", align 4

@"?$RT11@os@@3PAUO@@A" = internal global <{ ptr, ptr }> <{ ptr @"?$RT12@os@@3PAUO@@A", ptr @"?$RT13@os@@3PAUO@@A" }>, align 8

@"?$RT14@os@@3PAUO@@A" = internal global [4 x i8] c"\0F\00\00\00", align 4

@"?$RT3@ro@@3AEBUO@@EB" = internal global [4 x i8] c"\10\00\00\00", align 4

@"?$RT4@ro@@3AEBUO@@EB" = internal global [4 x i8] c"\11\00\00\00", align 4

@"?$RT2@ro@@3AEBUO@@EB" = internal global <{ ptr, ptr }> <{ ptr @"?$RT3@ro@@3AEBUO@@EB", ptr @"?$RT4@ro@@3AEBUO@@EB" }>, align 8

@"?$RT6@ro@@3AEBUO@@EB" = internal global [4 x i8] c"\12\00\00\00", align 4

@"?$RT7@ro@@3AEBUO@@EB" = internal global [4 x i8] c"\13\00\00\00", align 4

@"?$RT5@ro@@3AEBUO@@EB" = internal global <{ ptr, ptr }> <{ ptr @"?$RT6@ro@@3AEBUO@@EB", ptr @"?$RT7@ro@@3AEBUO@@EB" }>, align 8

@"?$RT8@ro@@3AEBUO@@EB" = internal global [4 x i8] c"\14\00\00\00", align 4

$"?$RT2@io@@3UO@@A" = comdat any

@"?$RT2@io@@3UO@@A" = linkonce_odr dso_local global [4 x i8] c"\15\00\00\00", comdat, align 4

$"?$RT3@io@@3UO@@A" = comdat any

@"?$RT3@io@@3UO@@A" = linkonce_odr dso_local global [4 x i8] c"\16\00\00\00", comdat, align 4

$"?$RT1@io@@3UO@@A" = comdat any

@"?$RT1@io@@3UO@@A" = linkonce_odr dso_local global <{ ptr, ptr }> <{ ptr @"?$RT2@io@@3UO@@A", ptr @"?$RT3@io@@3UO@@A" }>, comdat, align 8

$"?$RT5@io@@3UO@@A" = comdat any

@"?$RT5@io@@3UO@@A" = linkonce_odr dso_local global [4 x i8] c"\17\00\00\00", comdat, align 4

$"?$RT6@io@@3UO@@A" = comdat any

@"?$RT6@io@@3UO@@A" = linkonce_odr dso_local global [4 x i8] c"\18\00\00\00", comdat, align 4

$"?$RT4@io@@3UO@@A" = comdat any

@"?$RT4@io@@3UO@@A" = linkonce_odr dso_local global <{ ptr, ptr }> <{ ptr @"?$RT5@io@@3UO@@A", ptr @"?$RT6@io@@3UO@@A" }>, comdat, align 8

$"?$RT7@io@@3UO@@A" = comdat any

@"?$RT7@io@@3UO@@A" = linkonce_odr dso_local global [4 x i8] c"\19\00\00\00", comdat, align 4


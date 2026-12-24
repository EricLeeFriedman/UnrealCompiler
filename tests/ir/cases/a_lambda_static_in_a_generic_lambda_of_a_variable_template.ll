target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?other@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?other@@3V<lambda_1>@0@A" = comdat any

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr @"?n@?1???$?RH@<lambda_1>@?$counter@H@@QEBA@H@Z@4HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?n@?1???$?RH@<lambda_1>@?$counter@H@@QEBA@H@Z@4HA", align 4
  %t3 = load i32, ptr @"?n@?1???$?RH@<lambda_1>@?$counter@H@@QEBA@H@Z@4HA", align 4
  ret i32 %t3
}

define internal i64 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i64, ptr @"?n@?1???$?RH@<lambda_1>@?$counter@_J@@QEBA@H@Z@4_JA", align 8
  %t2 = sext i32 %t0 to i64
  %t3 = add nsw i64 %t1, %t2
  store i64 %t3, ptr @"?n@?1???$?RH@<lambda_1>@?$counter@_J@@QEBA@H@Z@4_JA", align 8
  %t4 = load i64, ptr @"?n@?1???$?RH@<lambda_1>@?$counter@_J@@QEBA@H@Z@4_JA", align 8
  ret i64 %t4
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?m@?1???$?RH@<lambda_1>@other@@QEBA@H@Z@4HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?m@?1???$?RH@<lambda_1>@other@@QEBA@H@Z@4HA", align 4
  %t3 = load i32, ptr @"?m@?1???$?RH@<lambda_1>@other@@QEBA@H@Z@4HA", align 4
  ret i32 %t3
}

define internal i32 @"lambda.6"(ptr %closure, double %a0) {
L0:
  %v17 = alloca double, align 8
  store double %a0, ptr %v17, align 8
  %t0 = load double, ptr %v17, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = load i32, ptr @"?m@?1???$?RN@<lambda_1>@other@@QEBA@N@Z@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?m@?1???$?RN@<lambda_1>@other@@QEBA@N@Z@4HA", align 4
  %t4 = load i32, ptr @"?m@?1???$?RN@<lambda_1>@other@@QEBA@N@Z@4HA", align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"lambda.1"(ptr @"??$counter@H@@3V<lambda_1>@?$counter@H@@A", i32 2)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.1"(ptr @"??$counter@H@@3V<lambda_1>@?$counter@H@@A", i32 3)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i64 @"lambda.3"(ptr @"??$counter@_J@@3V<lambda_1>@?$counter@_J@@A", i32 4)
  %t6 = trunc i64 %t5 to i32
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"lambda.5"(ptr @"?other@@3V<lambda_1>@0@A", i32 1)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"lambda.6"(ptr @"?other@@3V<lambda_1>@0@A", double 0x4000000000000000)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"lambda.5"(ptr @"?other@@3V<lambda_1>@0@A", i32 5)
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

@"??$counter@H@@3V<lambda_1>@?$counter@H@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$counter@H@@3V<lambda_1>@?$counter@H@@A" = comdat any

$"?n@?1???$?RH@<lambda_1>@?$counter@H@@QEBA@H@Z@4HA" = comdat any

@"?n@?1???$?RH@<lambda_1>@?$counter@H@@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"??$counter@_J@@3V<lambda_1>@?$counter@_J@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$counter@_J@@3V<lambda_1>@?$counter@_J@@A" = comdat any

$"?n@?1???$?RH@<lambda_1>@?$counter@_J@@QEBA@H@Z@4_JA" = comdat any

@"?n@?1???$?RH@<lambda_1>@?$counter@_J@@QEBA@H@Z@4_JA" = linkonce_odr dso_local global i64 0, comdat, align 8

$"?m@?1???$?RH@<lambda_1>@other@@QEBA@H@Z@4HA" = comdat any

@"?m@?1???$?RH@<lambda_1>@other@@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?m@?1???$?RN@<lambda_1>@other@@QEBA@N@Z@4HA" = comdat any

@"?m@?1???$?RN@<lambda_1>@other@@QEBA@N@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?n@?1???R<lambda_1>@?$C@H@@QEBA@XZ@4HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@?1???R<lambda_1>@?$C@H@@QEBA@XZ@4HA", align 4
  %t4 = load i32, ptr @"?n@?1???R<lambda_1>@?$C@H@@QEBA@XZ@4HA", align 4
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?n@?1???R<lambda_1>@?$C@D@@QEBA@XZ@4HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@?1???R<lambda_1>@?$C@D@@QEBA@XZ@4HA", align 4
  %t4 = load i32, ptr @"?n@?1???R<lambda_1>@?$C@D@@QEBA@XZ@4HA", align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v20 = alloca [4 x i8], align 4
  %v21 = alloca [4 x i8], align 4
  %v22 = alloca [4 x i8], align 4
  %t0 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t0, ptr %v20, align 4
  %t1 = call i32 @"lambda.0"(ptr %m1)
  store i32 %t1, ptr %v21, align 4
  %t2 = call i32 @"lambda.1"(ptr %m2)
  store i32 %t2, ptr %v22, align 4
  %t3 = load i32, ptr %v22, align 4
  %t4 = load i32, ptr %v21, align 4
  %t5 = load i32, ptr %v20, align 4
  %t6 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t5, i32 %t4, i32 %t3)
  ret i32 0
}

@.str.0 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

$"?n@?1???R<lambda_1>@?$C@H@@QEBA@XZ@4HA" = comdat any

@"?n@?1???R<lambda_1>@?$C@H@@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???R<lambda_1>@?$C@D@@QEBA@XZ@4HA" = comdat any

@"?n@?1???R<lambda_1>@?$C@D@@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare dso_local i32 @"printf"(ptr, ...)


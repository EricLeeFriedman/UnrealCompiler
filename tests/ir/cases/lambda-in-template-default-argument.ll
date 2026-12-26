target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = load i32, ptr @"static.15.0", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"static.15.0", align 4
  %t3 = add nsw i32 %t0, %t1
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"static.14.1", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.14.1", align 4
  %t2 = load i32, ptr @"static.14.1", align 4
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?i@?1???R<lambda_1_1>@?1??f@?$X@H@@QEAAHH@Z@QEBA@XZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?i@?1???R<lambda_1_1>@?1??f@?$X@H@@QEAAHH@Z@QEBA@XZ@4HA", align 4
  %t2 = load i32, ptr @"?i@?1???R<lambda_1_1>@?1??f@?$X@H@@QEAAHH@Z@QEBA@XZ@4HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v28 = alloca i32, align 4
  %v29 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.1"(ptr %m1)
  %t1 = call i32 @"lambda.0"(ptr %m0, i32 %t0)
  %t2 = call i32 @"??$f@H@@YAHH@Z"(i32 %t1)
  %t3 = mul nsw i32 %t2, 1000
  store i32 %t3, ptr %v28, align 4
  %t4 = call i32 @"lambda.1"(ptr %m3)
  %t5 = call i32 @"lambda.0"(ptr %m2, i32 %t4)
  %t6 = call i32 @"??$f@H@@YAHH@Z"(i32 %t5)
  %t7 = mul nsw i32 %t6, 100
  %t8 = load i32, ptr %v28, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v28, align 4
  %t10 = load i32, ptr %v28, align 4
  %t11 = call i32 @"lambda.2"(ptr %m4)
  %t12 = call i32 @"?f@?$X@H@@QEAAHH@Z"(ptr %v29, i32 %t11)
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"lambda.2"(ptr %m5)
  %t15 = call i32 @"?f@?$X@H@@QEAAHH@Z"(ptr %v29, i32 %t14)
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  ret i32 %t0
}

$"??$f@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$X@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  ret i32 %t0
}

$"?f@?$X@H@@QEAAHH@Z" = comdat any

@"static.15.0" = internal global i32 1, align 4

@"static.14.1" = internal global i32 40, align 4

$"?i@?1???R<lambda_1_1>@?1??f@?$X@H@@QEAAHH@Z@QEBA@XZ@4HA" = comdat any

@"?i@?1???R<lambda_1_1>@?1??f@?$X@H@@QEAAHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 41, comdat, align 4


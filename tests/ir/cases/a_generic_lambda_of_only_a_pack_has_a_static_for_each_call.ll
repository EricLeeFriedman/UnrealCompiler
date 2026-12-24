target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?v@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?w@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?w@@3V<lambda_1>@0@A" = comdat any

define internal i32 @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = load i32, ptr @"?n@?1???$?RHH@<lambda_1>@m@S@@QEBA@HH@Z@4HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@?1???$?RHH@<lambda_1>@m@S@@QEBA@HH@Z@4HA", align 4
  %t4 = load i32, ptr @"?n@?1???$?RHH@<lambda_1>@m@S@@QEBA@HH@Z@4HA", align 4
  ret i32 %t4
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr @"?n@?1???$?RH@<lambda_1>@m@S@@QEBA@H@Z@4HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@?1???$?RH@<lambda_1>@m@S@@QEBA@H@Z@4HA", align 4
  %t4 = load i32, ptr @"?n@?1???$?RH@<lambda_1>@m@S@@QEBA@H@Z@4HA", align 4
  ret i32 %t4
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?n@?1???$?R$$V@<lambda_1>@m@S@@QEBA@XZ@4HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 0
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@?1???$?R$$V@<lambda_1>@m@S@@QEBA@XZ@4HA", align 4
  %t4 = load i32, ptr @"?n@?1???$?R$$V@<lambda_1>@m@S@@QEBA@XZ@4HA", align 4
  ret i32 %t4
}

define internal i32 @"lambda.4"(ptr %closure, double %a0) {
L0:
  %v31 = alloca double, align 8
  store double %a0, ptr %v31, align 8
  %t0 = load i32, ptr @"?n@?1???$?RN@<lambda_1>@m@S@@QEBA@N@Z@4HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@?1???$?RN@<lambda_1>@m@S@@QEBA@N@Z@4HA", align 4
  %t4 = load i32, ptr @"?n@?1???$?RN@<lambda_1>@m@S@@QEBA@N@Z@4HA", align 4
  ret i32 %t4
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = load i32, ptr @"static.18.4", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"static.18.4", align 4
  %t4 = load i32, ptr @"static.18.4", align 4
  ret i32 %t4
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr @"static.18.5", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"static.18.5", align 4
  %t4 = load i32, ptr @"static.18.5", align 4
  ret i32 %t4
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"static.18.6", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 0
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"static.18.6", align 4
  %t4 = load i32, ptr @"static.18.6", align 4
  ret i32 %t4
}

define internal i32 @"lambda.9"(ptr %closure, double %a0) {
L0:
  %v31 = alloca double, align 8
  store double %a0, ptr %v31, align 8
  %t0 = load i32, ptr @"static.18.7", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"static.18.7", align 4
  %t4 = load i32, ptr @"static.18.7", align 4
  ret i32 %t4
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v20 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v31, align 4
  %t0 = load i32, ptr @"?n@?1???$?RHH@<lambda_1>@w@@QEBA@HH@Z@4HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@?1???$?RHH@<lambda_1>@w@@QEBA@HH@Z@4HA", align 4
  %t4 = load i32, ptr @"?n@?1???$?RHH@<lambda_1>@w@@QEBA@HH@Z@4HA", align 4
  ret i32 %t4
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr @"?n@?1???$?RH$$V@<lambda_1>@w@@QEBA@H@Z@4HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 0
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@?1???$?RH$$V@<lambda_1>@w@@QEBA@H@Z@4HA", align 4
  %t4 = load i32, ptr @"?n@?1???$?RH$$V@<lambda_1>@w@@QEBA@H@Z@4HA", align 4
  ret i32 %t4
}

define internal i32 @"lambda.13"(ptr %closure, double %a0) {
L0:
  %v20 = alloca double, align 8
  store double %a0, ptr %v20, align 8
  %t0 = load i32, ptr @"?n@?1???$?RN$$V@<lambda_1>@w@@QEBA@N@Z@4HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 0
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@?1???$?RN$$V@<lambda_1>@w@@QEBA@N@Z@4HA", align 4
  %t4 = load i32, ptr @"?n@?1???$?RN$$V@<lambda_1>@w@@QEBA@N@Z@4HA", align 4
  ret i32 %t4
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0, double %a1) {
L0:
  %v20 = alloca i32, align 4
  %v31 = alloca double, align 8
  store i32 %a0, ptr %v20, align 4
  store double %a1, ptr %v31, align 8
  %t0 = load i32, ptr @"?n@?1???$?RHN@<lambda_1>@w@@QEBA@HN@Z@4HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@?1???$?RHN@<lambda_1>@w@@QEBA@HN@Z@4HA", align 4
  %t4 = load i32, ptr @"?n@?1???$?RHN@<lambda_1>@w@@QEBA@HN@Z@4HA", align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  %t0 = call i32 @"lambda.1"(ptr @"?m@S@@2V<lambda_1>@01@B", i32 1, i32 2)
  store i32 %t0, ptr %v26, align 4
  %t1 = call i32 @"lambda.2"(ptr @"?m@S@@2V<lambda_1>@01@B", i32 1)
  store i32 %t1, ptr %v27, align 4
  %t2 = call i32 @"lambda.3"(ptr @"?m@S@@2V<lambda_1>@01@B")
  store i32 %t2, ptr %v28, align 4
  %t3 = call i32 @"lambda.4"(ptr @"?m@S@@2V<lambda_1>@01@B", double 0x3FF0000000000000)
  store i32 %t3, ptr %v29, align 4
  %t4 = load i32, ptr %v29, align 4
  %t5 = load i32, ptr %v28, align 4
  %t6 = load i32, ptr %v27, align 4
  %t7 = load i32, ptr %v26, align 4
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t7, i32 %t6, i32 %t5, i32 %t4)
  %t9 = call i32 @"lambda.6"(ptr @"?v@@3V<lambda_1>@0?A0x74C3D617@@A", i32 1, i32 2)
  store i32 %t9, ptr %v26, align 4
  %t10 = call i32 @"lambda.7"(ptr @"?v@@3V<lambda_1>@0?A0x74C3D617@@A", i32 1)
  store i32 %t10, ptr %v27, align 4
  %t11 = call i32 @"lambda.8"(ptr @"?v@@3V<lambda_1>@0?A0x74C3D617@@A")
  store i32 %t11, ptr %v28, align 4
  %t12 = call i32 @"lambda.9"(ptr @"?v@@3V<lambda_1>@0?A0x74C3D617@@A", double 0x3FF0000000000000)
  store i32 %t12, ptr %v29, align 4
  %t13 = load i32, ptr %v29, align 4
  %t14 = load i32, ptr %v28, align 4
  %t15 = load i32, ptr %v27, align 4
  %t16 = load i32, ptr %v26, align 4
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t16, i32 %t15, i32 %t14, i32 %t13)
  %t18 = call i32 @"lambda.11"(ptr @"?w@@3V<lambda_1>@0@A", i32 1, i32 2)
  store i32 %t18, ptr %v26, align 4
  %t19 = call i32 @"lambda.12"(ptr @"?w@@3V<lambda_1>@0@A", i32 1)
  store i32 %t19, ptr %v27, align 4
  %t20 = call i32 @"lambda.13"(ptr @"?w@@3V<lambda_1>@0@A", double 0x3FF0000000000000)
  store i32 %t20, ptr %v28, align 4
  %t21 = call i32 @"lambda.14"(ptr @"?w@@3V<lambda_1>@0@A", i32 1, double 0x3FF0000000000000)
  store i32 %t21, ptr %v29, align 4
  %t22 = load i32, ptr %v29, align 4
  %t23 = load i32, ptr %v28, align 4
  %t24 = load i32, ptr %v27, align 4
  %t25 = load i32, ptr %v26, align 4
  %t26 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t25, i32 %t24, i32 %t23, i32 %t22)
  ret i32 0
}

@.str.0 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.1 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.2 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@"?m@S@@2V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?m@S@@2V<lambda_1>@01@B" = comdat any

$"?n@?1???$?RHH@<lambda_1>@m@S@@QEBA@HH@Z@4HA" = comdat any

@"?n@?1???$?RHH@<lambda_1>@m@S@@QEBA@HH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$?RH@<lambda_1>@m@S@@QEBA@H@Z@4HA" = comdat any

@"?n@?1???$?RH@<lambda_1>@m@S@@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$?R$$V@<lambda_1>@m@S@@QEBA@XZ@4HA" = comdat any

@"?n@?1???$?R$$V@<lambda_1>@m@S@@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$?RN@<lambda_1>@m@S@@QEBA@N@Z@4HA" = comdat any

@"?n@?1???$?RN@<lambda_1>@m@S@@QEBA@N@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"static.18.4" = internal global i32 0, align 4

@"static.18.5" = internal global i32 0, align 4

@"static.18.6" = internal global i32 0, align 4

@"static.18.7" = internal global i32 0, align 4

$"?n@?1???$?RHH@<lambda_1>@w@@QEBA@HH@Z@4HA" = comdat any

@"?n@?1???$?RHH@<lambda_1>@w@@QEBA@HH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$?RH$$V@<lambda_1>@w@@QEBA@H@Z@4HA" = comdat any

@"?n@?1???$?RH$$V@<lambda_1>@w@@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$?RN$$V@<lambda_1>@w@@QEBA@N@Z@4HA" = comdat any

@"?n@?1???$?RN$$V@<lambda_1>@w@@QEBA@N@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$?RHN@<lambda_1>@w@@QEBA@HN@Z@4HA" = comdat any

@"?n@?1???$?RHN@<lambda_1>@w@@QEBA@HN@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare dso_local i32 @"printf"(ptr, ...)


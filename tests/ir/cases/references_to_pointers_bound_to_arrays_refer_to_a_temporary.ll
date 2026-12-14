target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?widened@@YAHAEB_J@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %v43 = alloca i32, align 4
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  store i32 0, ptr %v43, align 4
  %t0 = call i32 @"??$pass@AEAY04$$CB_W@@YAHAEAY04$$CB_W@Z"(ptr @.str.0)
  %t1 = zext i16 65 to i32
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v43, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v43, align 4
  br label %L2
L2:
  store ptr @.str.1, ptr %m0, align 8
  store ptr %m0, ptr %v44, align 8
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 2
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i16, ptr %t9, align 2
  %t11 = zext i16 %t10 to i32
  %t12 = zext i16 121 to i32
  %t13 = icmp eq i32 %t11, %t12
  br i1 %t13, label %L3, label %L4
L3:
  %t14 = load i32, ptr %v43, align 4
  %t15 = add nsw i32 %t14, 2
  store i32 %t15, ptr %v43, align 4
  br label %L4
L4:
  store i32 40, ptr %v45, align 4
  %t16 = load i32, ptr %v45, align 4
  %t17 = sext i32 %t16 to i64
  store i64 %t17, ptr %m1, align 8
  %t18 = call i32 @"?widened@@YAHAEB_J@Z"(ptr %m1)
  %t19 = icmp eq i32 %t18, 40
  br i1 %t19, label %L5, label %L6
L5:
  %t20 = load i32, ptr %v43, align 4
  %t21 = add nsw i32 %t20, 4
  store i32 %t21, ptr %v43, align 4
  br label %L6
L6:
  %t22 = load i32, ptr %v45, align 4
  %t23 = sext i32 %t22 to i64
  store i64 %t23, ptr %m2, align 8
  store ptr %m2, ptr %v46, align 8
  store i32 1, ptr %v45, align 4
  %t24 = load ptr, ptr %v46, align 8
  %t25 = load i64, ptr %t24, align 8
  %t26 = sext i32 40 to i64
  %t27 = icmp eq i64 %t25, %t26
  br i1 %t27, label %L7, label %L8
L7:
  %t28 = load i32, ptr %v43, align 4
  %t29 = add nsw i32 %t28, 8
  store i32 %t29, ptr %v43, align 4
  br label %L8
L8:
  %t30 = call i32 @"??$store@V<lambda_1>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m3)
  %t31 = icmp eq i32 %t30, 16
  br i1 %t31, label %L9, label %L10
L9:
  %t32 = load i32, ptr %v43, align 4
  %t33 = add nsw i32 %t32, 16
  store i32 %t33, ptr %v43, align 4
  br label %L10
L10:
  %t34 = load i32, ptr %v43, align 4
  ret i32 %t34
}

define linkonce_odr dso_local i32 @"??$pass@AEAY04$$CB_W@@YAHAEAY04$$CB_W@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call ptr @"??$forward_it@AEAY04$$CB_W@@YAAEAY04$$CB_WAEAY04$$CB_W@Z"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call i32 @"??$first@PEB_W@@YAHAEBQEB_W@Z"(ptr %m0)
  ret i32 %t2
}

$"??$pass@AEAY04$$CB_W@@YAHAEAY04$$CB_W@Z" = comdat any

define linkonce_odr dso_local i32 @"??$store@V<lambda_1>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call i32 @"??$call_it@V<lambda_1>@?0??run@@YAHXZ@@@YAHAEBV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %t0)
  ret i32 %t1
}

$"??$store@V<lambda_1>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$forward_it@AEAY04$$CB_W@@YAAEAY04$$CB_WAEAY04$$CB_W@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$forward_it@AEAY04$$CB_W@@YAAEAY04$$CB_WAEAY04$$CB_W@Z" = comdat any

define linkonce_odr dso_local i32 @"??$first@PEB_W@@YAHAEBQEB_W@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = zext i16 %t5 to i32
  ret i32 %t6
}

$"??$first@PEB_W@@YAHAEBQEB_W@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call_it@V<lambda_1>@?0??run@@YAHXZ@@@YAHAEBV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  ret i32 %t1
}

$"??$call_it@V<lambda_1>@?0??run@@YAHXZ@@@YAHAEBV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

@.str.0 = private unnamed_addr constant [5 x i16] [i16 65, i16 116, i16 116, i16 114, i16 0], align 2

@.str.1 = private unnamed_addr constant [3 x i16] [i16 120, i16 121, i16 0], align 2


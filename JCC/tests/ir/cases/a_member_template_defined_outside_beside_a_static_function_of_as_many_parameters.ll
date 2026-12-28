target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gb@P@U@@3UB@12@A" = internal global [4 x i8] c"\07\00\00\00", align 4

@"?storage@P@U@@3PAEA" = internal global [64 x i8] zeroinitializer, align 16

define dso_local ptr @"?Make@T@P@U@@CAAEAV123@XZ"() {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr @"?storage@P@U@@3PAEA", ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  store i32 4, ptr %t0, align 4
  store i32 0, ptr %v36, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v36, align 4
  %t2 = icmp slt i32 %t1, 4
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v35, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %v36, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  store ptr null, ptr %t8, align 8
  br label %L3
L3:
  %t9 = load i32, ptr %v36, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v36, align 4
  br label %L1
L4:
  %t11 = load ptr, ptr %v35, align 8
  ret ptr %t11
}

define internal ptr @"lambda.0"(ptr %closure) {
L0:
  ret ptr @"?gb@P@U@@3UB@12@A"
}

define dso_local ptr @"?Find@T@P@U@@SAAEAUB@23@PEBXAEAH@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  store i32 1, ptr %t0, align 4
  %t1 = call ptr @"?Make@T@P@U@@CAAEAV123@XZ"()
  %t2 = call ptr @"??$Find@V<lambda_1>@?1??0T@P@U@@SAAEAUB@34@PEBXAEAH@Z@@T@P@U@@AEAAAEAUB@12@I$$QEAV<lambda_1>@?1??Find@012@SAAEAU312@PEBXAEAH@Z@@Z"(ptr %t1, i32 3, ptr %m0)
  ret ptr %t2
}

define internal ptr @"lambda.1"(ptr %closure) {
L0:
  ret ptr @"?gb@P@U@@3UB@12@A"
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v49 = alloca i32, align 4
  %v50 = alloca ptr, align 8
  store i32 0, ptr %v49, align 4
  %t0 = call ptr @"?Find@T@P@U@@SAAEAUB@23@PEBXAEAH@Z"(ptr null, ptr %v49)
  store ptr %t0, ptr %v50, align 8
  %t1 = load ptr, ptr %v50, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v49, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?Go@T@P@U@@SAHI@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v46 = alloca i32, align 4
  %v48 = alloca ptr, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = call ptr @"?Make@T@P@U@@CAAEAV123@XZ"()
  store ptr %t0, ptr %v48, align 8
  %t1 = load ptr, ptr %v48, align 8
  %t2 = load i32, ptr %v46, align 4
  %t3 = load ptr, ptr %v48, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = urem i32 %t2, %t4
  %t6 = call ptr @"??$Find@V<lambda_1>@?1??Go@T@P@U@@SAHI@Z@@T@P@U@@AEAAAEAUB@12@I$$QEAV<lambda_1>@?1??Go@012@SAHI@Z@@Z"(ptr %t1, i32 %t5, ptr %m0)
  %t7 = load i32, ptr %t6, align 4
  %t8 = trunc i64 8 to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"lambda.2"(ptr %m1)
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Go@T@P@U@@SAHI@Z"(i32 5)
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??$Find@V<lambda_1>@?1??0T@P@U@@SAAEAUB@34@PEBXAEAH@Z@@T@P@U@@AEAAAEAUB@12@I$$QEAV<lambda_1>@?1??Find@012@SAAEAU312@PEBXAEAH@Z@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %v38, align 4
  %t3 = zext i32 %t2 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  store ptr %t5, ptr %v42, align 8
  %t6 = load ptr, ptr %v42, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = icmp ne ptr %t7, null
  %t9 = xor i1 %t8, true
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load ptr, ptr %v39, align 8
  %t11 = call ptr @"lambda.0"(ptr %t10)
  %t12 = load ptr, ptr %v42, align 8
  store ptr %t11, ptr %t12, align 8
  br label %L2
L2:
  %t13 = load ptr, ptr %v42, align 8
  %t14 = load ptr, ptr %t13, align 8
  ret ptr %t14
}

$"??$Find@V<lambda_1>@?1??0T@P@U@@SAAEAUB@34@PEBXAEAH@Z@@T@P@U@@AEAAAEAUB@12@I$$QEAV<lambda_1>@?1??Find@012@SAAEAU312@PEBXAEAH@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Find@V<lambda_1>@?1??Go@T@P@U@@SAHI@Z@@T@P@U@@AEAAAEAUB@12@I$$QEAV<lambda_1>@?1??Go@012@SAHI@Z@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %v38, align 4
  %t3 = zext i32 %t2 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  store ptr %t5, ptr %v42, align 8
  %t6 = load ptr, ptr %v42, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = icmp ne ptr %t7, null
  %t9 = xor i1 %t8, true
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load ptr, ptr %v39, align 8
  %t11 = call ptr @"lambda.1"(ptr %t10)
  %t12 = load ptr, ptr %v42, align 8
  store ptr %t11, ptr %t12, align 8
  br label %L2
L2:
  %t13 = load ptr, ptr %v42, align 8
  %t14 = load ptr, ptr %t13, align 8
  ret ptr %t14
}

$"??$Find@V<lambda_1>@?1??Go@T@P@U@@SAHI@Z@@T@P@U@@AEAAAEAUB@12@I$$QEAV<lambda_1>@?1??Go@012@SAHI@Z@@Z" = comdat any


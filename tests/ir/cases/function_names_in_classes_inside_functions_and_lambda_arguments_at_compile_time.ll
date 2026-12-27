target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?half@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?wide@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?big@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sdiv i32 %t1, 2
  ret i32 %t2
}

define internal i64 @"lambda.3"(ptr %closure, i64 %a0) {
L0:
  %v27 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v27, align 8
  %t0 = load i64, ptr %v27, align 8
  ret i64 %t0
}

define internal double @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 2 to double
  %t3 = fdiv double %t1, %t2
  ret double %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i64, align 8
  %v39 = alloca i32, align 4
  %v46 = alloca [16 x i8], align 8
  %t0 = fptosi double 0x401F99999999999A to i32
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.1"(ptr @"?half@@3V<lambda_1>@0?A0x74C3D617@@B", ptr %m0)
  store i32 %t1, ptr %v36, align 4
  %t2 = call ptr @"??0Big@@QEAA@H@Z"(ptr %m1, i32 2)
  %t3 = load i64, ptr %m1, align 8
  %t4 = call i64 @"lambda.3"(ptr @"?big@@3V<lambda_1>@0?A0x74C3D617@@B", i64 %t3)
  store i64 %t4, ptr %v37, align 8
  %t5 = sitofp i32 3 to double
  store double %t5, ptr %m2, align 8
  %t6 = call double @"lambda.4"(ptr @"?half@@3V<lambda_1>@0?A0x74C3D617@@B", ptr %m2)
  %t7 = sitofp i32 2 to double
  %t8 = fmul double %t6, %t7
  %t9 = fptosi double %t8 to i32
  %t10 = sext i32 %t9 to i64
  %t11 = call ptr @llvm.stacksave.p0()
  store ptr %t11, ptr %m3, align 8
  %v38 = alloca i32, i64 %t10, align 16
  %t12 = load i32, ptr %v36, align 4
  %t13 = load i64, ptr %v37, align 8
  %t14 = trunc i64 %t13 to i32
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t12, %t15
  %t17 = mul i64 %t10, 4
  %t18 = trunc i64 %t17 to i32
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t16, %t19
  %t21 = mul nsw i32 25, 1000
  %t22 = add nsw i32 %t20, %t21
  store i32 %t22, ptr %v39, align 4
  store ptr @.str.0, ptr %v46, align 8
  %t23 = load i32, ptr %v39, align 4
  %t24 = load ptr, ptr %v46, align 8
  %t25 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t24)
  %t26 = add nsw i32 %t23, %t25
  %t27 = trunc i64 4 to i32
  %t28 = mul nsw i32 %t27, 7
  %t29 = add nsw i32 %t26, %t28
  %t30 = call i32 @"?f@M@?1??run@@YAHXZ@QEAAHPEBD@Z"(ptr %v46, ptr @.str.1)
  %t31 = mul nsw i32 %t30, 11
  %t32 = add nsw i32 %t29, %t31
  %t33 = load ptr, ptr %m3, align 8
  call void @llvm.stackrestore.p0(ptr %t33)
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??0Big@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = sext i32 %t3 to i64
  store i64 %t4, ptr %t1, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Big@@QEAA@H@Z" = comdat any

define internal i32 @"?hash@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v13, align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v11, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v11, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr %v13, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v13, align 4
  %t11 = urem i32 %t10, 100000
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"?f@M@?1??run@@YAHXZ@QEAAHPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 3
  %t3 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.2)
  %t4 = add nsw i32 %t2, %t3
  %t5 = trunc i64 2 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"?f@M@?1??run@@YAHXZ@QEAAHPEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"run\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"run\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"f\00", align 1

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)


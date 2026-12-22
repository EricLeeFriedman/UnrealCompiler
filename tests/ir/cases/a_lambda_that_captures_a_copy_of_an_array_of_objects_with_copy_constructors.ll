target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = internal global i32 0, align 4

@"?ends@@3HA" = internal global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 24
  store ptr %c1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v28, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v27 = alloca [3 x [8 x i8]], align 8
  %v28 = alloca [8 x i8], align 8
  store i32 3, ptr %v25, align 4
  store i32 0, ptr %v26, align 4
  %t0 = call ptr @"??0R@@QEAA@XZ"(ptr %v27)
  %t1 = getelementptr inbounds i8, ptr %v27, i64 8
  %t2 = call ptr @"??0R@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %v27, i64 16
  %t4 = call ptr @"??0R@@QEAA@XZ"(ptr %t3)
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %v27, i64 %t6
  store ptr %v25, ptr %t7, align 8
  %t8 = call ptr @"??0R@@QEAA@XZ"(ptr %v28)
  store ptr %v25, ptr %v28, align 8
  %t9 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v27)
  %t10 = getelementptr inbounds i8, ptr %m1, i64 8
  %t11 = getelementptr inbounds i8, ptr %v27, i64 8
  %t12 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %t10, ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %m1, i64 16
  %t14 = getelementptr inbounds i8, ptr %v27, i64 16
  %t15 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %t13, ptr %t14)
  %t16 = getelementptr inbounds i8, ptr %m1, i64 24
  %t17 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %t16, ptr %v28)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 32, i1 false)
  %t18 = call i32 @"??$call@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %m0)
  store i32 %t18, ptr %v26, align 4
  call void @"??1R@@QEAA@XZ"(ptr %v28)
  %t19 = getelementptr inbounds i8, ptr %v27, i64 16
  call void @"??1R@@QEAA@XZ"(ptr %t19)
  %t20 = getelementptr inbounds i8, ptr %v27, i64 8
  call void @"??1R@@QEAA@XZ"(ptr %t20)
  call void @"??1R@@QEAA@XZ"(ptr %v27)
  %t21 = load i32, ptr %v26, align 4
  %t22 = mul nsw i32 %t21, 10000
  %t23 = load i32, ptr @"?copies@@3HA", align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr @"?ends@@3HA", align 4
  %t27 = add nsw i32 %t25, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??0R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0R@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0R@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  %t2 = mul nsw i32 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %a0, i64 24
  call void @"??1R@@QEAA@XZ"(ptr %t3)
  %t4 = getelementptr inbounds i8, ptr %a0, i64 16
  call void @"??1R@@QEAA@XZ"(ptr %t4)
  %t5 = getelementptr inbounds i8, ptr %a0, i64 8
  call void @"??1R@@QEAA@XZ"(ptr %t5)
  call void @"??1R@@QEAA@XZ"(ptr %a0)
  ret i32 %t2
}

$"??$call@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ends@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ends@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1R@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


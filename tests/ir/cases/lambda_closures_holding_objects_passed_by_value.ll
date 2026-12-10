target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?with_h@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0H@@QEAA@H@Z"(ptr %v31, i32 3)
  %t1 = load i32, ptr %v31, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$call@V<lambda_1>@?0??with_h@@YAHXZ@@@YAHV<lambda_1>@?0??with_h@@YAHXZ@@Z"(i32 %t2)
  call void @"??1H@@QEAA@XZ"(ptr %v31)
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?with_k@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@@QEAA@H@Z"(ptr %v33, i32 5)
  %t1 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v33)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 4, i1 false)
  %t2 = call i32 @"??$call@V<lambda_1>@?0??with_k@@YAHXZ@@@YAHV<lambda_1>@?0??with_k@@YAHXZ@@Z"(ptr %m0)
  call void @"??1K@@QEAA@XZ"(ptr %v33)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %t0 = call i32 @"?with_h@@YAHXZ"()
  store i32 %t0, ptr %v35, align 4
  %t1 = call i32 @"?with_k@@YAHXZ"()
  store i32 %t1, ptr %v36, align 4
  %t2 = load i32, ptr %v35, align 4
  %t3 = load i32, ptr %v36, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr @"?ended@@3HA", align 4
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??with_h@@YAHXZ@@@YAHV<lambda_1>@?0??with_h@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = call i32 @"lambda.0"(ptr %v27)
  call void @"??1H@@QEAA@XZ"(ptr %v27)
  ret i32 %t0
}

$"??$call@V<lambda_1>@?0??with_h@@YAHXZ@@@YAHV<lambda_1>@?0??with_h@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0K@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0K@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0K@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??with_k@@YAHXZ@@@YAHV<lambda_1>@?0??with_k@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 @"lambda.1"(ptr %t0)
  call void @"??1K@@QEAA@XZ"(ptr %a0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?0??with_k@@YAHXZ@@@YAHV<lambda_1>@?0??with_k@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1K@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1K@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


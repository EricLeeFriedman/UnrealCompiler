target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v40 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 4, ptr %v40, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Future@H@@QEAA?A_PV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v40, i8 %t0)
  %t2 = call i32 @"?Bumped@?$Future@H@@QEAA@XZ"(ptr %v40)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v32 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %v35, align 4
  %t2 = call i32 @"lambda.0"(ptr %t0, i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Future@H@@QEAA?A_PV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v32 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v32, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v32, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$Then@V<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Future@H@@QEAA?A_PV1?0??run@@YAHXZ@@Z@@?$Future@H@@QEAA?A_PV<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@0@QEAA?A_PV1?0??run@@YAHXZ@@Z@@Z"(ptr %t0, i8 %t1)
  ret i32 %t2
}

$"??$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Future@H@@QEAA?A_PV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?Bumped@?$Future@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"lambda.2"(ptr %m0, i32 %t1)
  ret i32 %t2
}

$"?Bumped@?$Future@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$Then@V<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Future@H@@QEAA?A_PV1?0??run@@YAHXZ@@Z@@?$Future@H@@QEAA?A_PV<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@0@QEAA?A_PV1?0??run@@YAHXZ@@Z@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"lambda.1"(ptr %v27, i32 %t1)
  ret i32 %t2
}

$"??$Then@V<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Future@H@@QEAA?A_PV1?0??run@@YAHXZ@@Z@@?$Future@H@@QEAA?A_PV<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@0@QEAA?A_PV1?0??run@@YAHXZ@@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v48, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = load ptr, ptr %v48, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v48 = alloca i32, align 4
  %v49 = alloca [4 x i8], align 4
  %v51 = alloca [1 x i8], align 1
  %v53 = alloca [4 x i8], align 4
  store i32 3, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v49, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v51, ptr align 1 %m1, i64 1, i1 false)
  %t1 = call ptr @"??$?0AEAV<lambda_1>@?0??run@@YAHXZ@@?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@AEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v53, ptr %v49)
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 true to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call i32 @"?call@?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAAHH@Z"(ptr %v53, i32 1)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??$?0AEAV<lambda_1>@?0??run@@YAHXZ@@?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@AEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %t2, i64 4, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0AEAV<lambda_1>@?0??run@@YAHXZ@@?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@AEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?call@?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v45, align 4
  %t2 = call i32 @"lambda.0"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?call@?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


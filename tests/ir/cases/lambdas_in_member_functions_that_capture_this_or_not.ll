target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 4, i1 false)
  store i32 5, ptr %v24, align 4
  %t0 = call i32 @"?a@S@@QEAAHXZ"(ptr %v24)
  %t1 = call i32 @"?b@S@@QEAAHXZ"(ptr %v24)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?c@S@@QEAAHXZ"(ptr %v24)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?d@S@@QEAAHXZ"(ptr %v24)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?a@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$call@V<lambda_1>@?0??a@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??a@S@@QEAAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

$"?a@S@@QEAAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?b@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$call@V<lambda_1>@?0??b@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??b@S@@QEAAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

$"?b@S@@QEAAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v22 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?c@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 3, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$call@V<lambda_1>@?0??c@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??c@S@@QEAAHXZ@@Z"(i32 %t1)
  ret i32 %t2
}

$"?c@S@@QEAAHXZ" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?d@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$call@V<lambda_1>@?0??d@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??d@S@@QEAAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

$"?d@S@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??a@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??a@S@@QEAAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.0"(ptr %v12)
  ret i32 %t0
}

$"??$call@V<lambda_1>@?0??a@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??a@S@@QEAAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??b@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??b@S@@QEAAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.1"(ptr %v12)
  ret i32 %t0
}

$"??$call@V<lambda_1>@?0??b@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??b@S@@QEAAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??c@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??c@S@@QEAAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = call i32 @"lambda.2"(ptr %v12)
  ret i32 %t0
}

$"??$call@V<lambda_1>@?0??c@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??c@S@@QEAAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??d@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??d@S@@QEAAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.3"(ptr %v12)
  ret i32 %t0
}

$"??$call@V<lambda_1>@?0??d@S@@QEAAHXZ@@@YAHV<lambda_1>@?0??d@S@@QEAAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


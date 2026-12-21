target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?second@@YAJH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$With@V<lambda_1>@?1??second@@YAJH@Z@@@YA?A_PV<lambda_1>@?1??second@@YAJH@Z@@Z"(i32 %t1)
  store i32 %t2, ptr %v35, align 4
  %t3 = load i32, ptr %v35, align 4
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v38 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [16 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$With@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %t0)
  store i32 %t1, ptr %v38, align 4
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = call i32 @"?second@@YAJH@Z"(i32 %t3)
  store i32 %t4, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 3, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 16, i1 false)
  store i32 1, ptr %v42, align 4
  %t5 = getelementptr inbounds i8, ptr %v42, i64 8
  store ptr %v41, ptr %t5, align 8
  %t6 = load i32, ptr %v38, align 4
  %t7 = load i32, ptr %v40, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?AddValues@Helper@@QEAAHH@Z"(ptr %v42, i32 2)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v41, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$With@V<lambda_1>@?1??second@@YAJH@Z@@@YA?A_PV<lambda_1>@?1??second@@YAJH@Z@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = call i32 @"lambda.0"(ptr %v12, i32 1)
  ret i32 %t0
}

$"??$With@V<lambda_1>@?1??second@@YAJH@Z@@@YA?A_PV<lambda_1>@?1??second@@YAJH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$With@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.1"(ptr %v12, i32 1)
  ret i32 %t0
}

$"??$With@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?AddValues@Helper@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v29, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t3, align 8
  %t4 = call i32 @"??$WithArray@V<lambda_1>@?1??AddValues@Helper@@QEAAHH@Z@@Helper@@AEBA?A_P$$QEAV<lambda_1>@?1??AddValues@0@QEAAHH@Z@@Z"(ptr %t0, ptr %m0)
  store i32 %t4, ptr %v31, align 4
  %t5 = load i32, ptr %v31, align 4
  ret i32 %t5
}

$"?AddValues@Helper@@QEAAHH@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v29, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?Add@Array@@QEAAHH@Z"(ptr %t0, i32 %t5)
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$WithArray@V<lambda_1>@?1??AddValues@Helper@@QEAAHH@Z@@Helper@@AEBA?A_P$$QEAV<lambda_1>@?1??AddValues@0@QEAAHH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 @"lambda.3"(ptr %t0, ptr %t3)
  ret i32 %t4
}

$"??$WithArray@V<lambda_1>@?1??AddValues@Helper@@QEAAHH@Z@@Helper@@AEBA?A_P$$QEAV<lambda_1>@?1??AddValues@0@QEAAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Add@Array@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v20, align 4
  %t2 = load i32, ptr %v18, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load i32, ptr %v20, align 4
  ret i32 %t6
}

$"?Add@Array@@QEAAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


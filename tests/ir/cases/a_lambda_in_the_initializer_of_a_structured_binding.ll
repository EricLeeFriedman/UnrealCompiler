target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?each@@YA?AUP@@U?$Fn@$$A6AHH@Z@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v34, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %v34, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t2(ptr %t4, i32 3)
  store i32 %t5, ptr %m0, align 4
  %t6 = getelementptr inbounds i8, ptr %m0, i64 4
  %t7 = load ptr, ptr %v34, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load ptr, ptr %v34, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call i32 %t9(ptr %t11, i32 4)
  store i32 %t12, ptr %t6, align 4
  %t13 = load i64, ptr %m0, align 4
  ret i64 %t13
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = load ptr, ptr %v36, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = call ptr @"??$?0V<lambda_1>@?0??g@@YAHH@Z@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@?0??g@@YAHH@Z@@Z"(ptr %m0, ptr %m1)
  %t2 = call i64 @"?each@@YA?AUP@@U?$Fn@$$A6AHH@Z@@@Z"(ptr %m0)
  store i64 %t2, ptr %v38, align 4
  store ptr %v38, ptr %v39, align 8
  %t3 = getelementptr inbounds i8, ptr %v38, i64 4
  store ptr %t3, ptr %v40, align 8
  %t4 = load ptr, ptr %v39, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v40, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@@YAHH@Z"(i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %v32, align 4
  %t2 = call i32 @"lambda.0"(ptr %t0, i32 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0??g@@YAHH@Z@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@?0??g@@YAHH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"lambda.1.invoke", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?0??g@@YAHH@Z@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@?0??g@@YAHH@Z@@Z" = comdat any

define internal i32 @"lambda.1.invoke"(ptr %a0, i32 %a1) {
L0:
  %r = call i32 @"lambda.1"(ptr null, ptr %a0, i32 %a1)
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


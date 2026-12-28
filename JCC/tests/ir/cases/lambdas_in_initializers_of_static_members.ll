target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 4
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@c4@Reg@@@@YAHV<lambda_1>@c4@Reg@@@Z"(i8 %t0)
  %t2 = call ptr @"??0Cmd@@QEAA@H@Z"(ptr @"?c4@Reg@@2UCmd@@A", i32 %t1)
  ret void
}

@"?c4@Reg@@2UCmd@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  ret i32 5
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  ret i32 6
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@n@Reg@@@@YAHV<lambda_1>@n@Reg@@@Z"(i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t2 = load i8, ptr %m2, align 1
  %t3 = call i32 @"??$call@V<lambda_2>@n@Reg@@@@YAHV<lambda_2>@n@Reg@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?n@Reg@@2HA", align 4
  ret void
}

@"?n@Reg@@2HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  ret i32 7
}

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@c@In@N@@@@YAHV<lambda_1>@c@In@N@@@Z"(i8 %t0)
  %t2 = call ptr @"??0Cmd@@QEAA@H@Z"(ptr @"?c@In@N@@2UCmd@@A", i32 %t1)
  ret void
}

@"?c@In@N@@2UCmd@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?c4@Reg@@2UCmd@@A", align 4
  %t1 = load i32, ptr @"?n@Reg@@2HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr @"?c@In@N@@2UCmd@@A", align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@c4@Reg@@@@YAHV<lambda_1>@c4@Reg@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.0"(ptr %v12)
  ret i32 %t0
}

$"??$call@V<lambda_1>@c4@Reg@@@@YAHV<lambda_1>@c4@Reg@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Cmd@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Cmd@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@n@Reg@@@@YAHV<lambda_1>@n@Reg@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.1"(ptr %v12)
  ret i32 %t0
}

$"??$call@V<lambda_1>@n@Reg@@@@YAHV<lambda_1>@n@Reg@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2>@n@Reg@@@@YAHV<lambda_2>@n@Reg@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.2"(ptr %v12)
  ret i32 %t0
}

$"??$call@V<lambda_2>@n@Reg@@@@YAHV<lambda_2>@n@Reg@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@c@In@N@@@@YAHV<lambda_1>@c@In@N@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.3"(ptr %v12)
  ret i32 %t0
}

$"??$call@V<lambda_1>@c@In@N@@@@YAHV<lambda_1>@c@In@N@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


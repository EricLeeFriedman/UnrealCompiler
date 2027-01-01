target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?held@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca i32, align 4
  %v29 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call ptr @"??$?0V<lambda_1>@?1??held@@YAHH@Z@@?$fwd@V<lambda_1>@?1??held@@YAHH@Z@@@QEAA@$$QEAV<lambda_1>@?1??held@@YAHH@Z@@Z"(ptr %v29, ptr %m0)
  %t2 = call i32 @"?go@?$fwd@V<lambda_1>@?1??held@@YAHH@Z@@@QEAAHH@Z"(ptr %v29, i32 2)
  ret i32 %t2
}

define dso_local i32 @"?none@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@@3HA", align 4
  %t2 = call ptr @"??$?0V<lambda_1>@?1??none@@YAHXZ@@?$fwd@V<lambda_1>@?1??none@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??none@@YAHXZ@@Z"(ptr %v32, ptr %m0)
  %t3 = call i32 @"?go@?$fwd@V<lambda_1>@?1??none@@YAHXZ@@@QEAAHH@Z"(ptr %v32, i32 5)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?held@@YAHH@Z"(i32 40)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?none@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?calls@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1??held@@YAHH@Z@@?$fwd@V<lambda_1>@?1??held@@YAHH@Z@@@QEAA@$$QEAV<lambda_1>@?1??held@@YAHH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v36, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0V<lambda_1>@?1??held@@YAHH@Z@@?$fwd@V<lambda_1>@?1??held@@YAHH@Z@@@QEAA@$$QEAV<lambda_1>@?1??held@@YAHH@Z@@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?go@?$fwd@V<lambda_1>@?1??held@@YAHH@Z@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = call i32 @"lambda.2"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?go@?$fwd@V<lambda_1>@?1??held@@YAHH@Z@@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1??none@@YAHXZ@@?$fwd@V<lambda_1>@?1??none@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??none@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v36, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0V<lambda_1>@?1??none@@YAHXZ@@?$fwd@V<lambda_1>@?1??none@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??none@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?go@?$fwd@V<lambda_1>@?1??none@@YAHXZ@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = call i32 @"lambda.3"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?go@?$fwd@V<lambda_1>@?1??none@@YAHXZ@@@QEAAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


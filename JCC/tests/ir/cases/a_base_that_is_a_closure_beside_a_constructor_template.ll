target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v36 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  store i32 4, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$use@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$use@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = call ptr @"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$Conv@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v33, ptr %v30)
  %t1 = call ptr @"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$Conv@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v34, ptr %v30)
  %t2 = call i32 @"?go@?$Conv@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %v33)
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"?go@?$Conv@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %v34)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$use@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$Conv@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call ptr @"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$Inh@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$Conv@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$Conv@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call ptr @"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$Inh@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$Conv@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Conv@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  ret i32 %t1
}

$"?go@?$Conv@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$Inh@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$Inh@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$Inh@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$Inh@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


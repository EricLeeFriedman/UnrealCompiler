target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v38 = alloca [32 x i8], align 8
  %v39 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0H@@QEAA@XZ"(ptr %v38)
  %t1 = call ptr @"??$?0V<lambda_1>@C@P@@@?$Fn@$$A6AHXZ@@QEAA@$$QEAV<lambda_1>@C@P@@@Z"(ptr %v39, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v39, i64 16
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v38, i64 16
  %t4 = load i32, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v38, i64 24
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr %v39, i64 16
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??$?0V<lambda_1>@C@P@@@?$Fn@$$A6AHXZ@@QEAA@$$QEAV<lambda_1>@C@P@@@Z"(ptr %t1, ptr %m0)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 24
  store i32 3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@C@P@@@?$Fn@$$A6AHXZ@@QEAA@$$QEAV<lambda_1>@C@P@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"??$thunk@V<lambda_1>@C@P@@@?$Fn@$$A6AHXZ@@SAHPEAX@Z", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v25, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@C@P@@@?$Fn@$$A6AHXZ@@QEAA@$$QEAV<lambda_1>@C@P@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$thunk@V<lambda_1>@C@P@@@?$Fn@$$A6AHXZ@@SAHPEAX@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  ret i32 %t1
}

$"??$thunk@V<lambda_1>@C@P@@@?$Fn@$$A6AHXZ@@SAHPEAX@Z" = comdat any


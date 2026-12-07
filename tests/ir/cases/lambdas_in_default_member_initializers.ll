target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca [56 x i8], align 8
  %v48 = alloca [56 x i8], align 8
  %t0 = call ptr @"??0Streamer@@QEAA@XZ"(ptr %v47)
  %t1 = call ptr @"??0Streamer@@QEAA@H@Z"(ptr %v48, i32 7)
  %t2 = getelementptr inbounds i8, ptr %v47, i64 8
  %t3 = call i32 @"??R?$Fn@$$A6AHH@Z@@QEAAHH@Z"(ptr %t2, i32 4)
  %t4 = getelementptr inbounds i8, ptr %v47, i64 32
  %t5 = call i32 @"??R?$Fn@$$A6AHH@Z@@QEAAHH@Z"(ptr %t4, i32 5)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = getelementptr inbounds i8, ptr %v48, i64 32
  %t9 = call i32 @"??R?$Fn@$$A6AHH@Z@@QEAAHH@Z"(ptr %t8, i32 1)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0Streamer@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = call ptr @"??$?0V<lambda_1>@Post@Streamer@@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@Post@Streamer@@@Z"(ptr %t2, ptr %m0)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 32
  %t5 = load ptr, ptr %this.addr, align 8
  store ptr %t5, ptr %m1, align 8
  %t6 = call ptr @"??$?0V<lambda_1>@Other@Streamer@@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@Other@Streamer@@@Z"(ptr %t4, ptr %m1)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Streamer@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Streamer@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v44, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??$?0V<lambda_1>@Post@Streamer@@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@Post@Streamer@@@Z"(ptr %t3, ptr %m0)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 32
  %t6 = load ptr, ptr %this.addr, align 8
  store ptr %t6, ptr %m1, align 8
  %t7 = call ptr @"??$?0V<lambda_1>@Other@Streamer@@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@Other@Streamer@@@Z"(ptr %t5, ptr %m1)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Streamer@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Fn@$$A6AHH@Z@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v50, align 4
  %t5 = call i32 %t2(ptr %t3, i32 %t4)
  ret i32 %t5
}

$"??R?$Fn@$$A6AHH@Z@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@Post@Streamer@@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@Post@Streamer@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 16, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store ptr @"??$call@V<lambda_1>@Post@Streamer@@@?$Fn@$$A6AHH@Z@@SAHPEAXH@Z", ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr %t3, ptr %t4, i64 1, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0V<lambda_1>@Post@Streamer@@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@Post@Streamer@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@Other@Streamer@@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@Other@Streamer@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 16, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store ptr @"??$call@V<lambda_1>@Other@Streamer@@@?$Fn@$$A6AHH@Z@@SAHPEAXH@Z", ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr %t3, ptr %t4, i64 8, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0V<lambda_1>@Other@Streamer@@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@Other@Streamer@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@Post@Streamer@@@?$Fn@$$A6AHH@Z@@SAHPEAXH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v50, align 4
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %v50, align 4
  %t2 = call i32 @"lambda.0"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$call@V<lambda_1>@Post@Streamer@@@?$Fn@$$A6AHH@Z@@SAHPEAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@Other@Streamer@@@?$Fn@$$A6AHH@Z@@SAHPEAXH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v50, align 4
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %v50, align 4
  %t2 = call i32 @"lambda.1"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$call@V<lambda_1>@Other@Streamer@@@?$Fn@$$A6AHH@Z@@SAHPEAXH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


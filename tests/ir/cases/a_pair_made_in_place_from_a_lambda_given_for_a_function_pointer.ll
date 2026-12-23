target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal float @"lambda.0"(ptr %closure, float %a0) {
L0:
  %v46 = alloca float, align 4
  store float %a0, ptr %v46, align 4
  %t0 = load float, ptr %v46, align 4
  %t1 = sitofp i32 2 to float
  %t2 = fmul float %t0, %t1
  ret float %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca [72 x i8], align 8
  %v45 = alloca [1 x i8], align 1
  %v47 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 72, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v45, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"??$Emplace@AEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@?$Arr@U?$Tup@P6AMM@ZUS@@@@@@QEAAHAEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@Z"(ptr %v44, ptr %v45, ptr @.str.0)
  store ptr %v44, ptr %v47, align 8
  %t1 = load ptr, ptr %v47, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call float %t2(float 0x4008000000000000)
  %t4 = fptosi float %t3 to i32
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load ptr, ptr %v47, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$Emplace@AEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@?$Arr@U?$Tup@P6AMM@ZUS@@@@@@QEAAHAEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 16, %t4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  %t7 = load ptr, ptr %v51, align 8
  %t8 = load ptr, ptr %v50, align 8
  %t9 = call ptr @"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@?$Tup@P6AMM@ZUS@@@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@Z"(ptr %t6, ptr %t8, ptr %t7)
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 64
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %t11, align 4
  ret i32 %t12
}

$"??$Emplace@AEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@?$Arr@U?$Tup@P6AMM@ZUS@@@@@@QEAAHAEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@?$Tup@P6AMM@ZUS@@@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  store ptr @"lambda.0.invoke", ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v26, align 8
  %t5 = call ptr @"??0S@@QEAA@PEB_W@Z"(ptr %t3, ptr %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@?$Tup@P6AMM@ZUS@@@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@AEAY03$$CB_W@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@PEB_W@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v13, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 2
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i16, ptr %t5, align 2
  %t7 = zext i16 %t6 to i32
  store i32 %t7, ptr %t1, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0S@@QEAA@PEB_W@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i16] [i16 97, i16 98, i16 99, i16 0], align 2

define internal float @"lambda.0.invoke"(float %a0) {
L0:
  %r = call float @"lambda.0"(ptr null, float %a0)
  ret float %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


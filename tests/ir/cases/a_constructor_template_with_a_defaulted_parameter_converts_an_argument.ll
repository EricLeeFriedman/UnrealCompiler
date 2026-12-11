target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Take@@YAHUFIdent@@@Z"(i64 %a0) {
L0:
  %v44 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = getelementptr inbounds i8, ptr %v44, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store i32 1, ptr %m1, align 4
  %t0 = call ptr @"??$?0W4EName@@$00@FIdent@@QEAA@AEBW4EName@@H@Z"(ptr %m0, ptr %m1, i32 3)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"?Take@@YAHUFIdent@@@Z"(i64 %t1)
  store i32 %t2, ptr %v56, align 4
  store i32 1, ptr %m3, align 4
  %t3 = call ptr @"??$?0W4EName@@$00@FIdent@@QEAA@AEBW4EName@@H@Z"(ptr %m2, ptr %m3, i32 3)
  %t4 = load i64, ptr %m2, align 4
  store i32 5, ptr %m4, align 4
  %t5 = call i32 @"??$TakeT@H@@YAHUFIdent@@AEBH@Z"(i64 %t4, ptr %m4)
  store i32 %t5, ptr %v57, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %m6, i64 1, i1 false)
  %t6 = load i8, ptr %m5, align 1
  %t7 = call i32 @"??$WithType@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %t6)
  store i32 %t7, ptr %v58, align 4
  %t8 = load i32, ptr %v56, align 4
  %t9 = load i32, ptr %v57, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr %v58, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??$?0W4EName@@$00@FIdent@@QEAA@AEBW4EName@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??0FName@@QEAA@W4EName@@@Z"(ptr %t1, i32 %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = load i32, ptr %v41, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0W4EName@@$00@FIdent@@QEAA@AEBW4EName@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$TakeT@H@@YAHUFIdent@@AEBH@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v47 = alloca [8 x i8], align 4
  %v48 = alloca ptr, align 8
  store i64 %a0, ptr %v47, align 4
  store ptr %a1, ptr %v48, align 8
  %t0 = load i32, ptr %v47, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = getelementptr inbounds i8, ptr %v47, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v48, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$TakeT@H@@YAHUFIdent@@AEBH@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  store i32 0, ptr %v61, align 4
  store i32 0, ptr %m1, align 4
  %t0 = call ptr @"??$?0W4EName@@$00@FIdent@@QEAA@AEBW4EName@@H@Z"(ptr %m0, ptr %m1, i32 3)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"??$TakeT@H@@YAHUFIdent@@AEBH@Z"(i64 %t1, ptr %v61)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$WithType@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v52 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v52, align 1
  %t0 = call i32 @"lambda.1"(ptr %v52, i32 0)
  ret i32 %t0
}

$"??$WithType@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FName@@QEAA@W4EName@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0FName@@QEAA@W4EName@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


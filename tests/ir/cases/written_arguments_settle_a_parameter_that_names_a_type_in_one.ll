target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i8 @"lambda.0"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %v66 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v66, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$ref@$$A6A?AU?$V@D@@AEBHAEBU?$St@ULat@@@@@Z@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %m1, ptr %v66)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??$q2@UAn@@D@@YAHU?$ref@$$A6A?AU?$V@D@@AEBHAEBU?$St@ULat@@@@@Z@@@Z"(i32 %t1)
  %t3 = call ptr @"??$?0UFun@@@?$ref@$$A6A?AU?$V@D@@H@Z@@QEAA@$$QEAUFun@@@Z"(ptr %m2, ptr %m3)
  %t4 = load i32, ptr %m2, align 4
  %t5 = call i32 @"??$q3@D@@YAHU?$ref@$$A6A?AU?$V@D@@H@Z@@@Z"(i32 %t4)
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t2, %t6
  %t8 = call ptr @"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$ref@$$A6AHAEBU?$St@ULat@@@@@Z@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %m4, ptr %v66)
  %t9 = load i32, ptr %m4, align 4
  %t10 = call i32 @"??$q4@UAn@@@@YAHU?$ref@$$A6AHAEBU?$St@ULat@@@@@Z@@@Z"(i32 %t9)
  %t11 = mul nsw i32 %t10, 3
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$ref@$$A6A?AU?$V@D@@AEBHAEBU?$St@ULat@@@@@Z@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$ref@$$A6A?AU?$V@D@@AEBHAEBU?$St@ULat@@@@@Z@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q2@UAn@@D@@YAHU?$ref@$$A6A?AU?$V@D@@AEBHAEBU?$St@ULat@@@@@Z@@@Z"(i32 %a0) comdat {
L0:
  %v48 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  ret i32 %t0
}

$"??$q2@UAn@@D@@YAHU?$ref@$$A6A?AU?$V@D@@AEBHAEBU?$St@ULat@@@@@Z@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UFun@@@?$ref@$$A6A?AU?$V@D@@H@Z@@QEAA@$$QEAUFun@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UFun@@@?$ref@$$A6A?AU?$V@D@@H@Z@@QEAA@$$QEAUFun@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q3@D@@YAHU?$ref@$$A6A?AU?$V@D@@H@Z@@@Z"(i32 %a0) comdat {
L0:
  %v53 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  ret i32 %t0
}

$"??$q3@D@@YAHU?$ref@$$A6A?AU?$V@D@@H@Z@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$ref@$$A6AHAEBU?$St@ULat@@@@@Z@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAV<lambda_1>@?1??run@@YAHXZ@@?$ref@$$A6AHAEBU?$St@ULat@@@@@Z@@QEAA@AEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q4@UAn@@@@YAHU?$ref@$$A6AHAEBU?$St@ULat@@@@@Z@@@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  ret i32 %t0
}

$"??$q4@UAn@@@@YAHU?$ref@$$A6AHAEBU?$St@ULat@@@@@Z@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v53 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v53, align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = load ptr, ptr %v53, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret void
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %v53 = alloca i32, align 4
  store i32 7, ptr %v53, align 4
  %t0 = call i32 @"??$check@V<lambda_1>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %m0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$check@V<lambda_2>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %m1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v53, align 4
  store i32 %t5, ptr %m2, align 4
  %t6 = call i32 @"??$check@V<lambda_3>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %m2)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$truth@V<lambda_4>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %m3)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$check@V<lambda_1>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 3
}

$"??$check@V<lambda_1>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$check@V<lambda_2>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca ptr, align 8
  %v47 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"??0?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v47, i8 %t1)
  %t3 = xor i1 true, true
  %t4 = xor i1 %t3, true
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t5
L4:
  ret i32 3
}

$"??$check@V<lambda_2>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$check@V<lambda_3>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 3
}

$"??$check@V<lambda_3>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$truth@V<lambda_4>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 4, %L1 ], [ 5, %L2 ]
  ret i32 %t1
}

$"??$truth@V<lambda_4>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_4>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v38, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


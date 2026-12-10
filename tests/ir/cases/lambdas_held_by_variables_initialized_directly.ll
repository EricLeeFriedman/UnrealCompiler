target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v25 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v25 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v25, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v26 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = load ptr, ptr %v26, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [8 x i8], align 8
  %v29 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  store i32 3, ptr %v25, align 4
  %t0 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %v26, i32 10)
  store ptr %v25, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v27, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i32, ptr %v25, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %m1, i64 4, i1 false)
  %t2 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %m2, ptr %v26)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v31, ptr align 4 %m2, i64 4, i1 false)
  store i32 5, ptr %v25, align 4
  %t3 = call i32 @"lambda.0"(ptr %v27, i32 2)
  %t4 = call i32 @"lambda.1"(ptr %v29, i32 3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$apply@V<lambda_3>@?0??run@@YAHXZ@@@YAHAEBV<lambda_3>@?0??run@@YAHXZ@H@Z"(ptr %v31, i32 1)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  call void @"??1Counted@@QEAA@XZ"(ptr %v31)
  call void @"??1Counted@@QEAA@XZ"(ptr %v26)
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply@V<lambda_3>@?0??run@@YAHXZ@@@YAHAEBV<lambda_3>@?0??run@@YAHXZ@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %v21, align 4
  %t2 = call i32 @"lambda.2"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$apply@V<lambda_3>@?0??run@@YAHXZ@@@YAHAEBV<lambda_3>@?0??run@@YAHXZ@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


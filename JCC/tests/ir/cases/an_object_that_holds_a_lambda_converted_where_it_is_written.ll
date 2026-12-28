target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?two@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret i32 2
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca ptr, align 8
  %v58 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v56, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v56, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v60, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v56 = alloca i32, align 4
  %v57 = alloca [24 x i8], align 8
  %v59 = alloca [4 x i8], align 4
  store i32 3, ptr %v56, align 4
  store ptr %v56, ptr %m1, align 8
  call void @"??$holds@V<lambda_1>@?1??run@@YAHXZ@@@YA?AU?$Holds@V<lambda_1>@?1??run@@YAHXZ@@@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr sret([8 x i8]) align 8 %m0, ptr %m1)
  call void @"??B?$Holds@V<lambda_1>@?1??run@@YAHXZ@@@QEHAA?AUAny@@XZ"(ptr %m0, ptr sret([24 x i8]) align 8 %v57)
  store ptr %v56, ptr %m2, align 8
  call void @"??$derived@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$Derived@V<lambda_2>@?1??run@@YAHXZ@@@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %m3, ptr %m2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v59, ptr align 4 %m3, i64 4, i1 false)
  %t0 = load ptr, ptr %v57, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load i32, ptr %v59, align 4
  %t3 = add nsw i32 %t1, %t2
  call void @"??1Any@@QEAA@XZ"(ptr %v57)
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$holds@V<lambda_1>@?1??run@@YAHXZ@@@YA?AU?$Holds@V<lambda_1>@?1??run@@YAHXZ@@@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @"??0?$Holds@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@H$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %ret, i32 1, ptr %t0)
  ret void
}

$"??$holds@V<lambda_1>@?1??run@@YAHXZ@@@YA?AU?$Holds@V<lambda_1>@?1??run@@YAHXZ@@@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??B?$Holds@V<lambda_1>@?1??run@@YAHXZ@@@QEHAA?AUAny@@XZ"(ptr %this, ptr sret([24 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Any@@QEAA@P6AHH@Z@Z"(ptr %ret, ptr @"?two@@YAHH@Z")
  ret void
}

$"??B?$Holds@V<lambda_1>@?1??run@@YAHXZ@@@QEHAA?AUAny@@XZ" = comdat any

define linkonce_odr dso_local void @"??$derived@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$Derived@V<lambda_2>@?1??run@@YAHXZ@@@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = call ptr @"??0?$Derived@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$derived@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$Derived@V<lambda_2>@?1??run@@YAHXZ@@@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1Any@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Any@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holds@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@H$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %t2, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Holds@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@H$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Any@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Derived@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v49, align 8
  %t2 = call i32 @"lambda.1"(ptr %t1, i32 2)
  %t3 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t5, ptr align 1 %t6, i64 8, i1 false)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Derived@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v42, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


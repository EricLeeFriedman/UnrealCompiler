target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = call i32 @"??RFn@@QEBAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?f1@@YAH$$QEAUFn@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call ptr @"??$Move@UFn@@@@YA$$QEAUFn@@AEAU0@@Z"(ptr %t0)
  %t2 = call ptr @"??0Fn@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %t1)
  %t3 = call i32 @"??$call@V<lambda_1>@?0??f1@@YAH$$QEAUFn@@@Z@@@YAH$$QEAV<lambda_1>@?0??f1@@YAH$$QEAUFn@@@Z@@Z"(ptr %m0)
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?f2@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"??$call@V<lambda_1>@?0??f2@@YAHH@Z@@@YAH$$QEAV<lambda_1>@?0??f2@@YAHH@Z@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@H@Z"(ptr %m0, i32 5)
  %t1 = call i32 @"?f1@@YAH$$QEAUFn@@@Z"(ptr %m0)
  %t2 = call i32 @"?f2@@YAHH@Z"(i32 4)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call ptr @"??0Fn@@QEAA@H@Z"(ptr %m1, i32 7)
  %t6 = call i32 @"??$f3@H@@YAH$$QEAUFn@@@Z"(ptr %m1)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"?f4@@YAHH@Z"(i32 8)
  %t10 = mul nsw i32 %t9, 10000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?f4@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  %v43 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v43, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.2"(ptr %v43)
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$Move@UFn@@@@YA$$QEAUFn@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$Move@UFn@@@@YA$$QEAUFn@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fn@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v20, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Fn@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??RFn@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??RFn@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??f1@@YAH$$QEAUFn@@@Z@@@YAH$$QEAV<lambda_1>@?0??f1@@YAH$$QEAUFn@@@Z@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?0??f1@@YAH$$QEAUFn@@@Z@@@YAH$$QEAV<lambda_1>@?0??f1@@YAH$$QEAUFn@@@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??f2@@YAHH@Z@@@YAH$$QEAV<lambda_1>@?0??f2@@YAHH@Z@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call i32 @"lambda.1"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?0??f2@@YAHH@Z@@@YAH$$QEAV<lambda_1>@?0??f2@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fn@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Fn@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"??RFn@@QEBAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 3
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$f3@H@@YAH$$QEAUFn@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call ptr @"??$Move@UFn@@@@YA$$QEAUFn@@AEAU0@@Z"(ptr %t0)
  %t2 = call ptr @"??0Fn@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %t1)
  %t3 = call i32 @"??$call@V<lambda_1>@?0???$f3@H@@YAH$$QEAUFn@@@Z@@@YAH$$QEAV<lambda_1>@?0???$f3@H@@YAH$$QEAUFn@@@Z@@Z"(ptr %m0)
  ret i32 %t3
}

$"??$f3@H@@YAH$$QEAUFn@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0???$f3@H@@YAH$$QEAUFn@@@Z@@@YAH$$QEAV<lambda_1>@?0???$f3@H@@YAH$$QEAUFn@@@Z@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?0???$f3@H@@YAH$$QEAUFn@@@Z@@@YAH$$QEAV<lambda_1>@?0???$f3@H@@YAH$$QEAUFn@@@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


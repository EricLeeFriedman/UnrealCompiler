target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?half@@YAHN@Z"(double %a0) {
L0:
  %v51 = alloca double, align 8
  store double %a0, ptr %v51, align 8
  %t0 = load double, ptr %v51, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fdiv double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i32 @"??$twice@HH@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$direct@ND@@YAHH@Z"(i32 5)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"?half@@YAHN@Z", ptr %m0, align 8
  %t4 = load i64, ptr %m0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  store ptr @"?half@@YAHN@Z", ptr %m1, align 8
  %t5 = load i64, ptr %m1, align 8
  %t6 = call i32 @"??$forward@UEvent@@N@@YAHUEvent@@0N@Z"(i64 %t4, i64 %t5, double 0x4022000000000000)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$twice@HH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  %v28 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$make@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@@YA?AU?$Holder@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@Z"(ptr sret([4 x i8]) align 4 %v28, i32 %t1)
  %t2 = call i32 @"??$call@HH@?$Holder@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@@QEBAHHH@Z"(ptr %v28, i32 2, i32 2)
  ret i32 %t2
}

$"??$twice@HH@@YAHH@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v31 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 2 to i32
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$direct@ND@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %m0, i64 4, i1 false)
  %t1 = sitofp i32 1 to double
  store double %t1, ptr %m1, align 8
  %t2 = trunc i32 1 to i8
  store i8 %t2, ptr %m2, align 1
  %t3 = call i32 @"lambda.2"(ptr %v34, ptr %m1, ptr %m2)
  ret i32 %t3
}

$"??$direct@ND@@YAHH@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure, double %a0) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v55 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v44, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v45, align 8
  store double %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load double, ptr %v55, align 8
  %t2 = call i32 @"?Execute@Event@@QEBAHN@Z"(ptr %t0, double %t1)
  %t3 = load ptr, ptr %v45, align 8
  %t4 = load double, ptr %v55, align 8
  %t5 = call i32 @"?Execute@Event@@QEBAHN@Z"(ptr %t3, double %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$forward@UEvent@@N@@YAHUEvent@@0N@Z"(i64 %a0, i64 %a1, double %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v44 = alloca [8 x i8], align 8
  %v45 = alloca [8 x i8], align 8
  %v55 = alloca double, align 8
  %v49 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v44, align 8
  store i64 %a1, ptr %v45, align 8
  store double %a2, ptr %v55, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v44, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v45, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v49, ptr align 8 %m0, i64 16, i1 false)
  %t1 = load double, ptr %v55, align 8
  %t2 = call i32 @"lambda.4"(ptr %v49, double %t1)
  ret i32 %t2
}

$"??$forward@UEvent@@N@@YAHUEvent@@0N@Z" = comdat any

define linkonce_odr dso_local void @"??$make@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@@YA?AU?$Holder@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %v21 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v21, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v21, i64 4, i1 false)
  ret void
}

$"??$make@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@@YA?AU?$Holder@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v25, align 8
  store i32 %a0, ptr %v55, align 4
  store i32 %a1, ptr %v56, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v55, align 4
  %t3 = add nsw i32 0, %t2
  %t4 = load i32, ptr %v56, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$call@HH@?$Holder@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  store i32 %a1, ptr %v56, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v55, align 4
  %t2 = load i32, ptr %v56, align 4
  %t3 = call i32 @"lambda.5"(ptr %t0, i32 %t1, i32 %t2)
  ret i32 %t3
}

$"??$call@HH@?$Holder@V<lambda_1>@?0???$twice@HH@@YAHH@Z@@@QEBAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Execute@Event@@QEBAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load double, ptr %v40, align 8
  %t3 = call i32 %t1(double %t2)
  ret i32 %t3
}

$"?Execute@Event@@QEBAHN@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


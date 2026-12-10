target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i64 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add nsw i64 %t2, 1
  ret i64 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [8 x i8], align 8
  %v52 = alloca [1 x i8], align 1
  store i32 7, ptr %v49, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Fut@H@@QEAA?A_PV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v49, ptr sret([8 x i8]) align 8 %v50, i8 %t0)
  %t1 = load i64, ptr %v50, align 8
  %t2 = trunc i64 %t1 to i32
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t3 = load i8, ptr %m2, align 1
  %t4 = call i32 @"??$Twice@V<lambda_2>@?0??run@@YAHXZ@@S@@QEAA?A_PV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %v52, i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i64 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v36 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i64 @"lambda.0"(ptr %t0, ptr %v36)
  %t2 = sext i32 3 to i64
  %t3 = mul nsw i64 %t1, %t2
  ret i64 %t3
}

define linkonce_odr dso_local void @"??$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Fut@H@@QEAA?A_PV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v33 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v33, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v33, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  call void @"??$Then@V<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Fut@H@@QEAA?A_PV1?0??run@@YAHXZ@@Z@@?$Fut@H@@QEAA?A_PV<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@0@QEAA?A_PV1?0??run@@YAHXZ@@Z@@Z"(ptr %t0, ptr sret([8 x i8]) align 8 %ret, i8 %t1)
  ret void
}

$"??$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Fut@H@@QEAA?A_PV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v44 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v44, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %v47, align 4
  %t2 = call i32 @"lambda.1"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %v44, align 8
  %t4 = load i32, ptr %v47, align 4
  %t5 = call i32 @"lambda.1"(ptr %t3, i32 %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$Twice@V<lambda_2>@?0??run@@YAHXZ@@S@@QEAA?A_PV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v44 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v44, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v44, i64 1, i1 false)
  %t0 = call i32 @"lambda.3"(ptr %m0, i32 5)
  ret i32 %t0
}

$"??$Twice@V<lambda_2>@?0??run@@YAHXZ@@S@@QEAA?A_PV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$Then@V<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Fut@H@@QEAA?A_PV1?0??run@@YAHXZ@@Z@@?$Fut@H@@QEAA?A_PV<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@0@QEAA?A_PV1?0??run@@YAHXZ@@Z@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v26 = alloca [1 x i8], align 1
  %v30 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v26, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i64 @"lambda.2"(ptr %v26, i32 %t1)
  store i64 %t2, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v30, i64 8, i1 false)
  ret void
}

$"??$Then@V<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@?$Fut@H@@QEAA?A_PV1?0??run@@YAHXZ@@Z@@?$Fut@H@@QEAA?A_PV<lambda_1>@?0???$Next@V<lambda_1>@?0??run@@YAHXZ@@0@QEAA?A_PV1?0??run@@YAHXZ@@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


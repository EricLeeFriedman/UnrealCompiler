target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$test@H$00@@YAHXZ"()
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define internal void @"lambda.9"(ptr %closure, ptr %a0, ptr %a1, ptr %a2, ptr %a3) {
L0:
  %v49 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v49, align 8
  store ptr %a0, ptr %v53, align 8
  store ptr %a1, ptr %v54, align 8
  store ptr %a2, ptr %v55, align 8
  store ptr %a3, ptr %v56, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define internal void @"lambda.8"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v40 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v45, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %v48, align 8
  %t2 = load ptr, ptr %v47, align 8
  %t3 = load ptr, ptr %v45, align 8
  %t4 = load ptr, ptr %v44, align 8
  call void @"lambda.9"(ptr %t0, ptr %t4, ptr %t3, ptr %t2, ptr %t1)
  ret void
}

define internal void @"lambda.7"(ptr %closure) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v23, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v24, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v25, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load ptr, ptr %v24, align 8
  call void @"lambda.8"(ptr %t0, ptr %t2, ptr %t1)
  ret void
}

define internal void @"lambda.6"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  store ptr %a2, ptr %v25, align 8
  %t0 = load ptr, ptr %v23, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load ptr, ptr %v25, align 8
  store ptr %t4, ptr %t3, align 8
  call void @"??$single@$00V<lambda_2_4e70fc54a80ae337>@?1???$test@H$00@@YAHXZ@@@YAX$$QEAV<lambda_2_4e70fc54a80ae337>@?1???$test@H$00@@YAHXZ@@Z"(ptr %m0)
  ret void
}

define internal void @"lambda.4"(ptr %closure, ptr %a0, ptr %a1, ptr %a2, ptr %a3, ptr %a4, ptr %a5, ptr %a6) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  store ptr %a2, ptr %v41, align 8
  store ptr %a3, ptr %v42, align 8
  store ptr %a4, ptr %v43, align 8
  store ptr %a5, ptr %v44, align 8
  store ptr %a6, ptr %v45, align 8
  %t0 = load ptr, ptr %v40, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v44, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load ptr, ptr %v45, align 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 %m0, i64 24, i1 false)
  %t5 = load ptr, ptr %v42, align 8
  %t6 = load ptr, ptr %v41, align 8
  call void @"lambda.6"(ptr @"?base@?1???$test@H$00@@YAHXZ@4V<lambda_1>@?1???$test@H$00@@YAHXZ@A", ptr %v46, ptr %t6, ptr %t5)
  ret void
}

define linkonce_odr dso_local i32 @"??$test@H$00@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 1, ptr %v20, align 4
  store i32 2, ptr %v21, align 4
  store i32 0, ptr %v49, align 4
  store ptr %v49, ptr %m0, align 8
  store ptr %v49, ptr %m1, align 8
  call void @"lambda.4"(ptr @"?di@?2???$test@H$00@@YAHXZ@4V<lambda_4>@?2???$test@H$00@@YAHXZ@A", ptr %m1, ptr %m0, ptr %v20, ptr %v21, ptr %v20, ptr %v20, ptr %v21)
  ret i32 0
}

$"??$test@H$00@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$single@$00V<lambda_2_4e70fc54a80ae337>@?1???$test@H$00@@YAHXZ@@@YAX$$QEAV<lambda_2_4e70fc54a80ae337>@?1???$test@H$00@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  call void @"lambda.7"(ptr %t0)
  ret void
}

$"??$single@$00V<lambda_2_4e70fc54a80ae337>@?1???$test@H$00@@YAHXZ@@@YAX$$QEAV<lambda_2_4e70fc54a80ae337>@?1???$test@H$00@@YAHXZ@@Z" = comdat any

$"?base@?1???$test@H$00@@YAHXZ@4V<lambda_1>@?1???$test@H$00@@YAHXZ@A" = comdat any

@"?base@?1???$test@H$00@@YAHXZ@4V<lambda_1>@?1???$test@H$00@@YAHXZ@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?di@?2???$test@H$00@@YAHXZ@4V<lambda_4>@?2???$test@H$00@@YAHXZ@A" = comdat any

@"?di@?2???$test@H$00@@YAHXZ@4V<lambda_4>@?2???$test@H$00@@YAHXZ@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


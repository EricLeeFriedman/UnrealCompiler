target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHW4Mode@@@Z"(i32 %a0) {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 7, %L1 ], [ 3, %L2 ]
  ret i32 %t2
}

define internal void @"lambda.0"(ptr %closure, i8 %a0, ptr %a1) {
L0:
  %v55 = alloca ptr, align 8
  %v57 = alloca [1 x i8], align 1
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  store i8 %a0, ptr %v57, align 1
  store ptr %a1, ptr %v58, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v58, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure, i8 %a0, ptr %a1) {
L0:
  %v55 = alloca ptr, align 8
  %v64 = alloca [1 x i8], align 1
  %v65 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  store i8 %a0, ptr %v64, align 1
  store ptr %a1, ptr %v65, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v65, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t1
  store i32 %t5, ptr %t3, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v55 = alloca i32, align 4
  %v56 = alloca [4 x i8], align 4
  %v59 = alloca [1 x i8], align 1
  %v60 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  %v63 = alloca [4 x i8], align 4
  store i32 1, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v56, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v60, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i32, ptr %v55, align 4
  store i32 %t1, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v63, ptr align 4 %m2, i64 4, i1 false)
  %t2 = call i32 @"?go@?$P@V<lambda_1>@?0??run@@YAHXZ@@@QEAAHXZ"(ptr %v59)
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i32 @"?go@?$P@V<lambda_2>@?0??run@@YAHXZ@@@QEAAHXZ"(ptr %v62)
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 1, 100
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?go@?$P@V<lambda_1>@?0??run@@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?take@@YAHW4Mode@@@Z"(i32 1)
  ret i32 %t0
}

$"?go@?$P@V<lambda_1>@?0??run@@YAHXZ@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$P@V<lambda_2>@?0??run@@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?take@@YAHW4Mode@@@Z"(i32 0)
  ret i32 %t0
}

$"?go@?$P@V<lambda_2>@?0??run@@YAHXZ@@@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


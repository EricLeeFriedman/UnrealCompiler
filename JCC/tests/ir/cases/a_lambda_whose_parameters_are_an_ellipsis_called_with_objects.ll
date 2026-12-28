target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, ...) {
L0:
  %v28 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %v28 = alloca i32, align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [16 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  store i32 9, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 16, i1 false)
  store i32 1, ptr %v30, align 4
  %t1 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v30, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v30, i64 12
  store i32 4, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 5, ptr %v31, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v31, i64 4, i1 false)
  %t4 = load i32, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v30, i64 16, i1 false)
  %t5 = call i32 @"??$Invoke@V<lambda_1>@?1??run@@YAHXZ@@@YAHAEAV<lambda_1>@?1??run@@YAHXZ@PEAXUGuid@@USeqId@@@Z"(ptr %v29, ptr null, ptr %m2, i32 %t4)
  %t6 = call i32 (ptr, ...) @"lambda.0"(ptr %v29)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$Invoke@V<lambda_1>@?1??run@@YAHXZ@@@YAHAEAV<lambda_1>@?1??run@@YAHXZ@PEAXUGuid@@USeqId@@@Z"(ptr %a0, ptr %a1, ptr %a2, i32 %a3) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  store ptr %a2, ptr %v23, align 8
  store i32 %a3, ptr %v24, align 4
  %t0 = load ptr, ptr %v21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v24, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load ptr, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t2, i64 16, i1 false)
  %t3 = load ptr, ptr %v22, align 8
  %t4 = call i32 (ptr, ...) @"lambda.0"(ptr %t0, ptr %t3, ptr %m1, i32 %t1)
  ret i32 %t4
}

$"??$Invoke@V<lambda_1>@?1??run@@YAHXZ@@@YAHAEAV<lambda_1>@?1??run@@YAHXZ@PEAXUGuid@@USeqId@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


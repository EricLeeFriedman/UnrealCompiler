target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal ptr @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

define dso_local i32 @"?r1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  %v27 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  store i32 3, ptr %v27, align 4
  %t0 = call ptr @"lambda.0"(ptr %v25, ptr %v27)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 4, ptr %v29, align 4
  %t0 = call ptr @"?Get@S@@QEBAAEBHXZ"(ptr %v29)
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?r1@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"?Get@S@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"??$Down@V<lambda_1>@?0??Get@S@@QEBAAEBHXZ@@S@@QEBA?A_TV<lambda_1>@?0??Get@0@QEBAAEBHXZ@@Z"(ptr %t0, i8 %t1)
  ret ptr %t2
}

$"?Get@S@@QEBAAEBHXZ" = comdat any

define internal ptr @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = call ptr @"?Get@D@@QEBAAEBHXZ"(ptr %t0)
  ret ptr %t1
}

define linkonce_odr dso_local ptr @"??$Down@V<lambda_1>@?0??Get@S@@QEBAAEBHXZ@@S@@QEBA?A_TV<lambda_1>@?0??Get@0@QEBAAEBHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v19, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"lambda.2"(ptr %v19, ptr %t0)
  ret ptr %t1
}

$"??$Down@V<lambda_1>@?0??Get@S@@QEBAAEBHXZ@@S@@QEBA?A_TV<lambda_1>@?0??Get@0@QEBAAEBHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@D@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Get@D@@QEBAAEBHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v40 = alloca i32, align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  store i32 3, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v42, ptr align 1 %v41, i64 4, i1 false)
  %t1 = call i32 @"?Run@?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAAHXZ"(ptr %v42)
  %t2 = call i32 @"??$flags@U?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@@@YAHAEAU?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@@Z"(ptr %v42)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?run2@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v44 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v44, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = load ptr, ptr %v44, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v44 = alloca i32, align 4
  %v45 = alloca [8 x i8], align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store i32 4, ptr %v44, align 4
  store ptr %v44, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v45, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v45, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call ptr @"??0?$Pass@V<lambda_1>@?0??run2@@YAHXZ@@@QEAA@HV<lambda_1>@?0??run2@@YAHXZ@@Z"(ptr %t0, i32 1, i64 %t1)
  store ptr %t0, ptr %v47, align 8
  %t3 = load ptr, ptr %v47, align 8
  %t4 = call i32 @"?Run@?$Pass@V<lambda_1>@?0??run2@@YAHXZ@@@QEAAHH@Z"(ptr %t3, i32 2)
  store i32 %t4, ptr %v48, align 4
  %t5 = load ptr, ptr %v47, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t5, i64 16)
  br label %L2
L2:
  %t7 = load i32, ptr %v48, align 4
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?Run@?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  ret i32 %t1
}

$"?Run@?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$flags@U?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@@@YAHAEAU?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 7
}

$"??$flags@U?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@@@YAHAEAU?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pass@V<lambda_1>@?0??run2@@YAHXZ@@@QEAA@HV<lambda_1>@?0??run2@@YAHXZ@@Z"(ptr %this, i32 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  store i64 %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t3, ptr align 1 %v24, i64 8, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Pass@V<lambda_1>@?0??run2@@YAHXZ@@@QEAA@HV<lambda_1>@?0??run2@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Run@?$Pass@V<lambda_1>@?0??run2@@YAHXZ@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %v26, align 4
  %t5 = call i32 @"lambda.1"(ptr %t3, i32 %t4)
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"?Run@?$Pass@V<lambda_1>@?0??run2@@YAHXZ@@@QEAAHH@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


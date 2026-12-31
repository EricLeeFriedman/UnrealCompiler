target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = call ptr @"?tool@@YAAEAUTool@@XZ"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  call void @"??$Register@V<lambda_1>@?1???R1Measure@?A0x74C3D617@Net@@QEBA@H@Z@@Tool@@QEAAXV<lambda_1>@?1???R1Measure@?A0x74C3D617@Net@@QEBA@H@Z@@Z"(ptr %t0, i8 %t1)
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t2, 4
  ret i32 %t3
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"??$Create@V<lambda_1>@Measure@?A0x74C3D617@Net@@@Delegate@@SA?AU0@V<lambda_1>@Measure@?A0x74C3D617@Net@@@Z"(ptr sret([16 x i8]) align 8 %m0, i8 %t0)
  %t1 = call ptr @"??0Command@@QEAA@PEBDUDelegate@@@Z"(ptr @"?Measure@Net@@3UCommand@@A", ptr @.str.0, ptr %m0)
  ret void
}

@"?Measure@Net@@3UCommand@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local ptr @"?tool@@YAAEAUTool@@XZ"() {
L0:
  ret ptr @"static.29.0"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Measure@Net@@3UCommand@@A", align 4
  %t1 = call ptr @"?tool@@YAAEAUTool@@XZ"()
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$Register@V<lambda_1>@?1???R1Measure@?A0x74C3D617@Net@@QEBA@H@Z@@Tool@@QEAAXV<lambda_1>@?1???R1Measure@?A0x74C3D617@Net@@QEBA@H@Z@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v25, align 1
  %t0 = call i32 @"lambda.1"(ptr %v25, i32 10)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"??$Register@V<lambda_1>@?1???R1Measure@?A0x74C3D617@Net@@QEBA@H@Z@@Tool@@QEAAXV<lambda_1>@?1???R1Measure@?A0x74C3D617@Net@@QEBA@H@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$Create@V<lambda_1>@Measure@?A0x74C3D617@Net@@@Delegate@@SA?AU0@V<lambda_1>@Measure@?A0x74C3D617@Net@@@Z"(ptr sret([16 x i8]) align 8 %ret, i8 %a0) comdat {
L0:
  %v17 = alloca [1 x i8], align 1
  %v20 = getelementptr inbounds i8, ptr %ret, i64 0
  store i8 %a0, ptr %v17, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v20, i8 0, i64 16, i1 false)
  store ptr null, ptr %v20, align 8
  %t0 = getelementptr inbounds i8, ptr %v20, i64 8
  %t1 = call i32 @"lambda.0"(ptr %v17, i32 1)
  store i32 %t1, ptr %t0, align 4
  ret void
}

$"??$Create@V<lambda_1>@Measure@?A0x74C3D617@Net@@@Delegate@@SA?AU0@V<lambda_1>@Measure@?A0x74C3D617@Net@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Command@@QEAA@PEBDUDelegate@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Command@@QEAA@PEBDUDelegate@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [8 x i8] c"measure\00", align 1

@"static.29.0" = internal global [4 x i8] c"\00\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


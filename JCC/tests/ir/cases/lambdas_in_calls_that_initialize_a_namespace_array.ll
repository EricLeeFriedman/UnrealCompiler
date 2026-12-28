target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 @"?G@N@@3PAUHolder@@A", i8 0, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$Make@PEBDV<lambda_1>@G@?A0x74C3D617@N@@@@YA?AU?$Tup@PEBDV<lambda_1>@G@?A0x74C3D617@N@@@@PEBDV<lambda_1>@G@?A0x74C3D617@N@@@Z"(ptr sret([16 x i8]) align 8 %m2, ptr @.str.0, i8 %t0)
  %t1 = call ptr @"??$?0V<lambda_1>@G@?A0x74C3D617@N@@@Holder@@QEAA@AEBU?$Tup@PEBDV<lambda_1>@G@?A0x74C3D617@N@@@@@Z"(ptr @"?G@N@@3PAUHolder@@A", ptr %m2)
  %t2 = getelementptr inbounds i8, ptr @"?G@N@@3PAUHolder@@A", i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m4, i64 1, i1 false)
  %t3 = load i8, ptr %m3, align 1
  call void @"??$Make@PEBDV<lambda_2>@G@?A0x74C3D617@N@@@@YA?AU?$Tup@PEBDV<lambda_2>@G@?A0x74C3D617@N@@@@PEBDV<lambda_2>@G@?A0x74C3D617@N@@@Z"(ptr sret([16 x i8]) align 8 %m5, ptr @.str.1, i8 %t3)
  %t4 = call ptr @"??$?0V<lambda_2>@G@?A0x74C3D617@N@@@Holder@@QEAA@AEBU?$Tup@PEBDV<lambda_2>@G@?A0x74C3D617@N@@@@@Z"(ptr %t2, ptr %m5)
  ret void
}

@"?G@N@@3PAUHolder@@A" = internal global [32 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?G@N@@3PAUHolder@@A", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 1)
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr @"?G@N@@3PAUHolder@@A", i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 %t10(i32 2)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t5, %t12
  ret i32 %t13
}

define internal void @"??$Make@PEBDV<lambda_1>@G@?A0x74C3D617@N@@@@YA?AU?$Tup@PEBDV<lambda_1>@G@?A0x74C3D617@N@@@@PEBDV<lambda_1>@G@?A0x74C3D617@N@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i8 %a1) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v20, align 8
  store i8 %a1, ptr %v21, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v20, align 8
  store ptr %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v21, i64 1, i1 false)
  ret void
}

define internal ptr @"??$?0V<lambda_1>@G@?A0x74C3D617@N@@@Holder@@QEAA@AEBU?$Tup@PEBDV<lambda_1>@G@?A0x74C3D617@N@@@@@Z"(ptr %this, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v37, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t6, i64 1, i1 false)
  %t7 = load i8, ptr %m0, align 1
  %t8 = call ptr @"??$?0V<lambda_1>@G@?A0x74C3D617@N@@@Fn@@QEAA@V<lambda_1>@G@?A0x74C3D617@N@@@Z"(ptr %t4, i8 %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

define internal void @"??$Make@PEBDV<lambda_2>@G@?A0x74C3D617@N@@@@YA?AU?$Tup@PEBDV<lambda_2>@G@?A0x74C3D617@N@@@@PEBDV<lambda_2>@G@?A0x74C3D617@N@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i8 %a1) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v20, align 8
  store i8 %a1, ptr %v21, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v20, align 8
  store ptr %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v21, i64 1, i1 false)
  ret void
}

define internal ptr @"??$?0V<lambda_2>@G@?A0x74C3D617@N@@@Holder@@QEAA@AEBU?$Tup@PEBDV<lambda_2>@G@?A0x74C3D617@N@@@@@Z"(ptr %this, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v37, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t6, i64 1, i1 false)
  %t7 = load i8, ptr %m0, align 1
  %t8 = call ptr @"??$?0V<lambda_2>@G@?A0x74C3D617@N@@@Fn@@QEAA@V<lambda_2>@G@?A0x74C3D617@N@@@Z"(ptr %t4, i8 %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

define internal ptr @"??$?0V<lambda_1>@G@?A0x74C3D617@N@@@Fn@@QEAA@V<lambda_1>@G@?A0x74C3D617@N@@@Z"(ptr %this, i8 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v29, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"lambda.0.invoke", ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define internal ptr @"??$?0V<lambda_2>@G@?A0x74C3D617@N@@@Fn@@QEAA@V<lambda_2>@G@?A0x74C3D617@N@@@Z"(ptr %this, i8 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v29, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"lambda.1.invoke", ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


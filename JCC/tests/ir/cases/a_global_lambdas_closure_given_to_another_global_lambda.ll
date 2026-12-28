target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?twice@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?sum@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?add@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?give@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?List@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define internal void @"lambda.2"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"lambda.2"(ptr @"?List@@3V<lambda_1>@0?A0x74C3D617@@A", ptr sret([4 x i8]) align 4 %m0, i32 42)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l1@@3V<lambda_2_8d2e32824d274ce3>@List@?A0x74C3D617@@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?l1@@3V<lambda_2_8d2e32824d274ce3>@List@?A0x74C3D617@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?made@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define internal void @"lambda.8"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal void @"lambda.7"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v20 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v20, align 1
  call void @"lambda.8"(ptr %v20, ptr sret([4 x i8]) align 4 %m0, i32 42)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v32 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 0
  ret i32 %t2
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"lambda.14"(ptr %v23, i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"lambda.13"(ptr @"?l1@@3V<lambda_2_8d2e32824d274ce3>@List@?A0x74C3D617@@A", i32 %t2)
  ret i32 %t3
}

define internal void @"lambda.11"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal void @"lambda.10"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v22 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  store i8 %a0, ptr %v23, align 1
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"lambda.11"(ptr %v23, ptr sret([4 x i8]) align 4 %m0, i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.16"(ptr %closure, i8 %a0) {
L0:
  %v20 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v20, align 1
  %t0 = call i32 @"lambda.15"(ptr %v20, i32 42)
  ret i32 %t0
}

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

define internal i32 @"lambda.18"(ptr %closure, i8 %a0) {
L0:
  %v20 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v20, align 1
  %t0 = call i32 @"lambda.19"(ptr %v20, i32 42)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?twice@@3V<lambda_1>@0?A0x74C3D617@@A", i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"lambda.7"(ptr @"?give@@3V<lambda_1>@0?A0x74C3D617@@A", ptr sret([4 x i8]) align 4 %m1, i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %m1, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 @"?made@@3V<lambda_1>@0?A0x74C3D617@@A", i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  call void @"lambda.10"(ptr @"?l1@@3V<lambda_2_8d2e32824d274ce3>@List@?A0x74C3D617@@A", ptr sret([4 x i8]) align 4 %m3, i8 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v30, ptr align 4 %m3, i64 4, i1 false)
  %t2 = call i32 @"lambda.4"(ptr %v30)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 @"?add@@3V<lambda_1>@0?A0x74C3D617@@A", i64 1, i1 false)
  %t3 = load i8, ptr %m4, align 1
  %t4 = call i32 @"lambda.16"(ptr @"?give@@3V<lambda_1>@0?A0x74C3D617@@A", i8 %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 @"?sum@@3V<lambda_1>@0?A0x74C3D617@@A", i64 1, i1 false)
  %t5 = load i8, ptr %m5, align 1
  %t6 = call i32 @"lambda.18"(ptr @"?give@@3V<lambda_1>@0?A0x74C3D617@@A", i8 %t5)
  %t7 = call i32 @"lambda.3"(ptr %v29)
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t7, i32 %t6, i32 %t4, i32 %t2)
  ret i32 0
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)


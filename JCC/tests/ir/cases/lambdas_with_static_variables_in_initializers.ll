target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?next@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"static.12.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.12.0", align 4
  ret i32 %t0
}

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"lambda.0"(ptr @"?next@@3V<lambda_1>@0?A0x74C3D617@@A")
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"lambda.0"(ptr @"?next@@3V<lambda_1>@0?A0x74C3D617@@A")
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?first@@3HA", align 4
  ret void
}

@"?first@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v15 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v15, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr @"static.18.1", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.18.1", align 4
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  %t5 = load i32, ptr %v17, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.4"(ptr %closure, i8 %a0) {
L0:
  %v15 = alloca ptr, align 8
  %v17 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v15, align 8
  store i8 %a0, ptr %v17, align 1
  %t0 = load i32, ptr @"static.18.2", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.18.2", align 4
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  %t5 = load i8, ptr %v17, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v15 = alloca i32, align 4
  %v16 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v16, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"lambda.3"(ptr %v16, i32 1)
  %t2 = call i32 @"lambda.3"(ptr %v16, i32 2)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"lambda.4"(ptr %v16, i8 97)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.1"(ptr %m0, i32 10)
  store i32 %t0, ptr @"?inner@@3HA", align 4
  ret void
}

@"?inner@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?fixed@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?known@@3HA" = dso_local global i32 6, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"lambda.0"(ptr @"?next@@3V<lambda_1>@0?A0x74C3D617@@A")
  %t1 = mul nsw i32 %t0, 1000000
  %t2 = load i32, ptr @"?first@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?inner@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?known@@3HA", align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.12.0" = internal global i32 5, align 4

@"static.18.1" = internal global i32 5, align 4

@"static.18.2" = internal global i32 5, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


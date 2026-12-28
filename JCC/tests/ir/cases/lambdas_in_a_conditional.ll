target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?l1@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?l2@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?l3@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define internal ptr @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  ret ptr %t5
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l4@@3V<lambda_1>@0?A0x74C3D617@@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?l4@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal ptr @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  ret ptr %t5
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l5@@3V<lambda_1>@0?A0x74C3D617@@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?l5@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t23
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 2
  %t2 = load i32, ptr %v49, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v13 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 1)
  %t0 = call i32 @"lambda.0"(ptr %m0)
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m1, i32 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?n@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A", ptr align 1 %m1, i64 4, i1 false)
  ret void
}

@"?n@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 2)
  %t0 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t0, ptr @"?k@@3HA", align 4
  ret void
}

@"?k@@3HA" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v17, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v19, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?mk2@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 3)
  %t0 = call i32 @"lambda.1"(ptr %m0, i32 4)
  store i32 %t0, ptr @"?q@@3HA", align 4
  ret void
}

@"?q@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @"?mk2@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 1)
  %t0 = call i32 @"lambda.1"(ptr %m0, i32 1)
  call void @"?mk2@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m1, i32 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?r@@3V<lambda_1>@?1??mk2@?A0x74C3D617@@YA@H@Z@A", ptr align 1 %m1, i64 4, i1 false)
  ret void
}

@"?r@@3V<lambda_1>@?1??mk2@?A0x74C3D617@@YA@H@Z@A" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v23, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?pair@@YA@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = call i32 @"lambda.3"(ptr %m0, i32 5)
  store i32 %t0, ptr @"?s@@3HA", align 4
  ret void
}

@"?s@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.5"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 9)
  %t0 = call i32 @"lambda.0"(ptr %m0)
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m1, i32 %t0)
  %t1 = call i32 @"lambda.0"(ptr %m1)
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t1)
  %t2 = call i32 @"lambda.0"(ptr %m2)
  store i32 %t2, ptr @"?t@@3HA", align 4
  ret void
}

@"?t@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v38, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v39, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal void @"global.init.6"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"??$List@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 1, i32 2)
  %t0 = call i32 @"lambda.4"(ptr %m0)
  store i32 %t0, ptr @"?u@@3HA", align 4
  ret void
}

@"?u@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v38 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  ret i32 %t2
}

define internal void @"global.init.7"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @"??$List@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %m0, i32 3)
  %t0 = call i32 @"lambda.5"(ptr %m0)
  call void @"??$List@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m1, i32 %t0, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?v@@3V<lambda_1>@?1???$List@HH@?A0x74C3D617@@YA?A_PHH@Z@A", ptr align 1 %m1, i64 8, i1 false)
  ret void
}

@"?v@@3V<lambda_1>@?1???$List@HH@?A0x74C3D617@@YA?A_PHH@Z@A" = internal global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"lambda.0"(ptr @"?n@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A")
  %t1 = mul nsw i32 %t0, 1
  %t2 = load i32, ptr @"?k@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?q@@3HA", align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"lambda.1"(ptr @"?r@@3V<lambda_1>@?1??mk2@?A0x74C3D617@@YA@H@Z@A", i32 1)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr @"?s@@3HA", align 4
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr @"?t@@3HA", align 4
  %t15 = mul nsw i32 %t14, 100000
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr @"?u@@3HA", align 4
  %t18 = mul nsw i32 %t17, 1000000
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"lambda.4"(ptr @"?v@@3V<lambda_1>@?1???$List@HH@?A0x74C3D617@@YA?A_PHH@Z@A")
  %t21 = mul nsw i32 %t20, 10000000
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr @"?w@S@@2HA", align 4
  %t24 = mul nsw i32 %t23, 100000000
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

define internal void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal void @"?mk2@@YA@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal void @"?pair@@YA@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v23 = alloca i32, align 4
  store i32 2, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal void @"??$List@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = load i32, ptr %v38, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v39, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

define internal void @"??$List@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  call void @"global.init.7"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?w@S@@2HA@@YAXXZ", ptr @"?w@S@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [1 x ptr] [ptr @"?w@S@@2HA"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?w@S@@2HA@@YAXXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 8)
  %t0 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t0, ptr @"?w@S@@2HA", align 4
  ret void
}

$"??__E?w@S@@2HA@@YAXXZ" = comdat any

$"?w@S@@2HA" = comdat any

@"?w@S@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@Dump@?A0x74C3D617@UE@@@@YAHV<lambda_1>@Dump@?A0x74C3D617@UE@@@Z"(i8 %t0)
  store i32 %t1, ptr @"?Dump@UE@@3HA", align 4
  ret void
}

@"?Dump@UE@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = sub nsw i32 %t0, 1
  ret i32 %t1
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@Two@?A0x74C3D617@UE@@@@YAHV<lambda_1>@Two@?A0x74C3D617@UE@@@Z"(i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t2 = load i8, ptr %m2, align 1
  %t3 = call i32 @"??$call@V<lambda_2>@Two@?A0x74C3D617@UE@@@@YAHV<lambda_2>@Two@?A0x74C3D617@UE@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?Two@UE@@3HA", align 4
  ret void
}

@"?Two@UE@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?ended@Id@@2HA" = dso_local global i32 0, align 4

define internal zeroext i1 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v45 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v45, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = load ptr, ptr %v45, align 8
  %t2 = call i32 @"?get@Id@@QEBAHXZ"(ptr %t1)
  %t3 = icmp eq i32 %t0, %t2
  ret i1 %t3
}

define dso_local i32 @"?use@@YAHAEBUId@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call ptr @"??0Id@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 4, i1 false)
  %t2 = call i32 @"??$find@V<lambda_1>@?1??use@@YAHAEBUId@@@Z@@@YAHV<lambda_1>@?1??use@@YAHAEBUId@@@Z@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca i32, align 4
  %t0 = call ptr @"??0Id@@QEAA@H@Z"(ptr %v49, i32 3)
  %t1 = call i32 @"?use@@YAHAEBUId@@@Z"(ptr %v49)
  store i32 %t1, ptr %v50, align 4
  %t2 = load i32, ptr @"?Dump@UE@@3HA", align 4
  %t3 = load i32, ptr @"?Two@UE@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v50, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr @"?ended@Id@@2HA", align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  call void @"??1Id@@QEAA@XZ"(ptr %v49)
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@Dump@?A0x74C3D617@UE@@@@YAHV<lambda_1>@Dump@?A0x74C3D617@UE@@@Z"(i8 %a0) comdat {
L0:
  %v21 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  %t0 = call i32 @"lambda.0"(ptr %v21, i32 2)
  ret i32 %t0
}

$"??$call@V<lambda_1>@Dump@?A0x74C3D617@UE@@@@YAHV<lambda_1>@Dump@?A0x74C3D617@UE@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@Two@?A0x74C3D617@UE@@@@YAHV<lambda_1>@Two@?A0x74C3D617@UE@@@Z"(i8 %a0) comdat {
L0:
  %v21 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  %t0 = call i32 @"lambda.1"(ptr %v21, i32 2)
  ret i32 %t0
}

$"??$call@V<lambda_1>@Two@?A0x74C3D617@UE@@@@YAHV<lambda_1>@Two@?A0x74C3D617@UE@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2>@Two@?A0x74C3D617@UE@@@@YAHV<lambda_2>@Two@?A0x74C3D617@UE@@@Z"(i8 %a0) comdat {
L0:
  %v21 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  %t0 = call i32 @"lambda.2"(ptr %v21, i32 2)
  ret i32 %t0
}

$"??$call@V<lambda_2>@Two@?A0x74C3D617@UE@@@@YAHV<lambda_2>@Two@?A0x74C3D617@UE@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Id@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Id@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Id@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Id@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$find@V<lambda_1>@?1??use@@YAHAEBUId@@@Z@@@YAHV<lambda_1>@?1??use@@YAHAEBUId@@@Z@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = call zeroext i1 @"lambda.3"(ptr %t0, i32 4)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  call void @"??1Id@@QEAA@XZ"(ptr %a0)
  ret i32 %t2
}

$"??$find@V<lambda_1>@?1??use@@YAHAEBUId@@@Z@@@YAHV<lambda_1>@?1??use@@YAHAEBUId@@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Id@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v35, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Id@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Id@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@Id@@2HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@Id@@2HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Id@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


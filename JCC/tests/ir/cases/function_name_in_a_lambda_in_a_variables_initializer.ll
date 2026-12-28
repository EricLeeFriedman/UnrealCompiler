target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3PEBDEB" = dso_local global ptr null, align 8

@"?b@@3PEBDEB" = dso_local global ptr null, align 8

@"?d@@3PEB_WEB" = dso_local global ptr null, align 8

define internal void @"lambda.1"(ptr %closure) {
L0:
  store ptr @.str.3, ptr @"?b@@3PEBDEB", align 8
  ret void
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  store ptr @.str.0, ptr @"?a@@3PEBDEB", align 8
  store ptr @.str.1, ptr @"?b@@3PEBDEB", align 8
  store ptr @.str.2, ptr @"?d@@3PEB_WEB", align 8
  call void @"lambda.1"(ptr %m0)
  ret void
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0V<lambda_1>@reg@?A0x74C3D617@@@Run@@QEAA@HV<lambda_1>@reg@?A0x74C3D617@@@Z"(ptr @"?reg@@3URun@@A", i32 1, i8 %t0)
  ret void
}

@"?reg@@3URun@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?l@N@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [1 x i8] zeroinitializer, align 1

@"?k@M@N@@3V<lambda_1>@012@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?k@M@N@@3V<lambda_1>@012@A" = comdat any

define internal ptr @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret ptr @.str.4
}

define internal ptr @"lambda.3"(ptr %closure) {
L0:
  ret ptr @.str.5
}

define internal ptr @"lambda.5"(ptr %closure) {
L0:
  ret ptr @.str.6
}

define internal ptr @"lambda.4"(ptr %closure, float %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca float, align 4
  %v31 = alloca i32, align 4
  store float %a0, ptr %v30, align 4
  store i32 %a1, ptr %v31, align 4
  %t0 = call ptr @"lambda.5"(ptr %m0)
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?a@@3PEBDEB", align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i64
  %t5 = add i64 4, %t4
  %t6 = load ptr, ptr @"?b@@3PEBDEB", align 8
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i64
  %t11 = add i64 %t5, %t10
  %t12 = load ptr, ptr @"?d@@3PEB_WEB", align 8
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 2
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i16, ptr %t15, align 2
  %t17 = zext i16 %t16 to i64
  %t18 = add i64 %t11, %t17
  %t19 = call ptr @"lambda.2"(ptr @"?l@N@@3V<lambda_1>@0?A0x74C3D617@1@A", i32 1)
  %t20 = sext i32 0 to i64
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  %t22 = load i8, ptr %t21, align 1
  %t23 = sext i8 %t22 to i64
  %t24 = add i64 %t18, %t23
  %t25 = call ptr @"lambda.3"(ptr @"?m@S@N@@2V<lambda_1>@012@A")
  %t26 = sext i32 3 to i64
  %t27 = getelementptr inbounds i8, ptr %t25, i64 %t26
  %t28 = load i8, ptr %t27, align 1
  %t29 = sext i8 %t28 to i64
  %t30 = add i64 %t24, %t29
  %t31 = call ptr @"lambda.4"(ptr @"?k@M@N@@3V<lambda_1>@012@A", float 0x3FF0000000000000, i32 2)
  %t32 = sext i32 5 to i64
  %t33 = getelementptr inbounds i8, ptr %t31, i64 %t32
  %t34 = load i8, ptr %t33, align 1
  %t35 = sext i8 %t34 to i64
  %t36 = add i64 %t30, %t35
  %t37 = trunc i64 %t36 to i32
  ret i32 %t37
}

define internal ptr @"??$?0V<lambda_1>@reg@?A0x74C3D617@@@Run@@QEAA@HV<lambda_1>@reg@?A0x74C3D617@@@Z"(ptr %this, i32 %a0, i8 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  %v15 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  store i8 %a1, ptr %v15, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"lambda.0"(ptr %v15)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [30 x i8] c"(anonymous class)::operator()\00", align 1

@.str.1 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.2 = private unnamed_addr constant [11 x i16] [i16 111, i16 112, i16 101, i16 114, i16 97, i16 116, i16 111, i16 114, i16 40, i16 41, i16 0], align 2

@.str.3 = private unnamed_addr constant [63 x i8] c"(anonymous class)::operator()()::(anonymous class)::operator()\00", align 1

@.str.4 = private unnamed_addr constant [33 x i8] c"N::(anonymous class)::operator()\00", align 1

@.str.5 = private unnamed_addr constant [36 x i8] c"N::S::(anonymous class)::operator()\00", align 1

@.str.6 = private unnamed_addr constant [79 x i8] c"N::M::(anonymous class)::operator()(float, int)::(anonymous class)::operator()\00", align 1

@"?m@S@N@@2V<lambda_1>@012@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?m@S@N@@2V<lambda_1>@012@A" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


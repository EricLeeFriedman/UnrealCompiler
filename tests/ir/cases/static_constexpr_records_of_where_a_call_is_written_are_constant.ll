target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 4

@"?N@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [4 x i8], align 4
  store i32 3, ptr %v42, align 4
  %t0 = call i32 @"?Check@Detector@@QEAAHXZ"(ptr %v42)
  call void @"?put@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?Free@@YAHXZ"()
  call void @"?put@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = call i32 @"?Use@@YAHPEBUFStaticEnsureRecord@@@Z"(ptr @"?ENSURE_Static@?1???R<lambda_1>@?0???R<lambda_1>@?0??Check@Detector@@QEAAHXZ@QEBA?A?<auto>@@XZ@QEBA?A?<auto>@@XZ@4UFStaticEnsureRecord@@B")
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.1"(ptr %m0)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?Check@Detector@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v37 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %v37)
  ret i32 %t1
}

$"?Check@Detector@@QEAAHXZ" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define linkonce_odr dso_local i32 @"?Free@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?Use@@YAHPEBUFStaticEnsureRecord@@@Z"(ptr @"?R@?1??Free@@YAHXZ@4UFStaticEnsureRecord@@B")
  ret i32 %t0
}

$"?Free@@YAHXZ" = comdat any

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

define internal i32 @"?Use@@YAHPEBUFStaticEnsureRecord@@@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v31, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = sext i32 0 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = add nsw i32 %t2, %t9
  %t11 = load ptr, ptr %v31, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = icmp ne ptr %t12, null
  br i1 %t13, label %L1, label %L2
L1:
  %t14 = load ptr, ptr %v31, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 2
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i16, ptr %t18, align 2
  %t20 = zext i16 %t19 to i32
  br label %L3
L2:
  br label %L3
L3:
  %t21 = phi i32 [ %t20, %L1 ], [ 0, %L2 ]
  %t22 = add nsw i32 %t10, %t21
  %t23 = load ptr, ptr %v31, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 28
  %t25 = load i8, ptr %t24, align 1
  %t26 = trunc i8 %t25 to i1
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t22, %t27
  %t29 = load ptr, ptr %v31, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 16
  %t31 = load ptr, ptr %t30, align 8
  %t32 = sext i32 0 to i64
  %t33 = getelementptr inbounds i8, ptr %t31, i64 %t32
  %t34 = load i8, ptr %t33, align 1
  %t35 = sext i8 %t34 to i32
  %t36 = add nsw i32 %t28, %t35
  ret i32 %t36
}

@.str.0 = private unnamed_addr constant [4 x i16] [i16 102, i16 109, i16 116, i16 0], align 2

@.str.1 = private unnamed_addr constant [6 x i8] c"x > 2\00", align 1

@.str.2 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.4 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

$"?ENSURE_Static@?1???R<lambda_1>@?0???R<lambda_1>@?0??Check@Detector@@QEAAHXZ@QEBA?A?<auto>@@XZ@QEBA?A?<auto>@@XZ@4UFStaticEnsureRecord@@B" = comdat any

@"?ENSURE_Static@?1???R<lambda_1>@?0???R<lambda_1>@?0??Check@Detector@@QEAAHXZ@QEBA?A?<auto>@@XZ@QEBA?A?<auto>@@XZ@4UFStaticEnsureRecord@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, [8 x i8] }> <{ ptr @.str.0, ptr @.str.1, ptr @.str.2, [8 x i8] c"\12\00\00\00\00\00\00\00" }>, comdat, align 8

$"?R@?1??Free@@YAHXZ@4UFStaticEnsureRecord@@B" = comdat any

@"?R@?1??Free@@YAHXZ@4UFStaticEnsureRecord@@B" = linkonce_odr dso_local constant <{ [8 x i8], ptr, ptr, [8 x i8] }> <{ [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @.str.3, ptr @.str.4, [8 x i8] c"\16\00\00\00\01\00\00\00" }>, comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


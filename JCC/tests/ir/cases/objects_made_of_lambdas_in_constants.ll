target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  %t0 = load i32, ptr %v94, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load ptr, ptr %v95, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = sext i8 97 to i32
  %t6 = sub nsw i32 %t4, %t5
  ret i32 %t6
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  ret void
}

@"?kept@@3U?$Over@V<lambda_1>@kept@?A0x74C3D617@@V<lambda_2>@2?A0x74C3D617@@@@B" = internal global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v99 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v97, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v98, align 8
  store i32 %a0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = load ptr, ptr %v97, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v98, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 @"?held@@3U?$Holds@V<lambda_1>@held@?A0x74C3D617@@@@B", i8 0, i64 12, i1 false)
  store i32 6, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i8 97, ptr %t0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?held@@3U?$Holds@V<lambda_1>@held@?A0x74C3D617@@@@B", ptr align 1 %m0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr @"?held@@3U?$Holds@V<lambda_1>@held@?A0x74C3D617@@@@B", i64 8
  store i32 4, ptr %t1, align 4
  ret void
}

@"?held@@3U?$Holds@V<lambda_1>@held@?A0x74C3D617@@@@B" = internal global [12 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v101 = alloca i32, align 4
  %v102 = alloca i32, align 4
  %v103 = alloca i32, align 4
  %v104 = alloca i32, align 4
  %v105 = alloca i32, align 4
  store i32 1018, ptr %v101, align 4
  store i32 4703, ptr %v102, align 4
  store i32 54155, ptr %v103, align 4
  store i32 143, ptr %v104, align 4
  %t0 = call i32 @"lambda.0"(ptr @"?kept@@3U?$Over@V<lambda_1>@kept@?A0x74C3D617@@V<lambda_2>@2?A0x74C3D617@@@@B", i32 4)
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr @"?kept@@3U?$Over@V<lambda_1>@kept@?A0x74C3D617@@V<lambda_2>@2?A0x74C3D617@@@@B", i64 1
  %t3 = call i32 @"lambda.1"(ptr %t2, ptr @.str.0)
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?go@?$Holds@V<lambda_1>@held@?A0x74C3D617@@@@QEBAHH@Z"(ptr @"?held@@3U?$Holds@V<lambda_1>@held@?A0x74C3D617@@@@B", i32 2)
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v105, align 4
  %t7 = load i32, ptr %v101, align 4
  %t8 = load i32, ptr %v102, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr %v103, align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = load i32, ptr %v104, align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = load i32, ptr %v105, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"?go@?$Holds@V<lambda_1>@held@?A0x74C3D617@@@@QEBAHH@Z"(ptr @"?held@@3U?$Holds@V<lambda_1>@held@?A0x74C3D617@@@@B", i32 1)
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"lambda.0"(ptr @"?kept@@3U?$Over@V<lambda_1>@kept@?A0x74C3D617@@V<lambda_2>@2?A0x74C3D617@@@@B", i32 1)
  %t19 = add nsw i32 %t17, %t18
  %t20 = and i32 %t19, 65535
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"?go@?$Holds@V<lambda_1>@held@?A0x74C3D617@@@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = call i32 @"lambda.2"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?go@?$Holds@V<lambda_1>@held@?A0x74C3D617@@@@QEBAHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"d\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


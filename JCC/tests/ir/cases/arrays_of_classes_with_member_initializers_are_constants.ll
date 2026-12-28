target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?sa@@3PAUS@@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?sa@@3PAUS@@A" = dso_local global [12 x i8] c"\02\00\00\00\02\00\00\00\02\00\00\00", align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t0 = load i64, ptr %m0, align 8
  %t1 = icmp ult i64 %t0, 4
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = getelementptr inbounds [4 x i8], ptr @"?ma@@3PAY01UM@@A", i64 %t0
  store i32 1, ptr %t2, align 4
  %t3 = add i64 %t0, 1
  store i64 %t3, ptr %m0, align 8
  br label %L1
L3:
  %t4 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?ma@@3PAY01UM@@A" = dso_local global [16 x i8] zeroinitializer, align 16

@"?sb@@3PAUS@@A" = dso_local global [16 x i8] c"\01\00\00\00\02\00\00\00\02\00\00\00\02\00\00\00", align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr @"?ma@@3PAY01UM@@A", i64 %t2
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t0, %t8
  %t10 = sext i32 3 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr @"?sb@@3PAUS@@A", i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t9, %t14
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr @"?sb@@3PAUS@@A", i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t15, %t20
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr @"?sa@@3PAUS@@A", i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t21, %t26
  ret i32 %t27
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?ma@@3PAY01UM@@A", i64 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"??1M@@QEAA@XZ"(ptr %t1)
  call void @"??1M@@QEAA@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr @"?ma@@3PAY01UM@@A", i64 4
  call void @"??1M@@QEAA@XZ"(ptr %t2)
  call void @"??1M@@QEAA@XZ"(ptr @"?ma@@3PAY01UM@@A")
  ret void
}

define linkonce_odr dso_local void @"??1M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1M@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)


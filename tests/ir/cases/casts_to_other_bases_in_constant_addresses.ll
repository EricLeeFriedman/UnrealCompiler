target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"?d@@3UD@@A", i32 1)
  ret void
}

@"?d@@3UD@@A" = dso_local global [40 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr null, ptr %m0, align 8
  %t0 = icmp eq ptr @"?d@@3UD@@A", null
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr @"?v@@3PEAXEA", align 8
  ret void
}

@"?v@@3PEAXEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr null, ptr %m0, align 8
  %t0 = icmp eq ptr @"?d@@3UD@@A", null
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr @"?b@@3PEAUB@@EA", align 8
  ret void
}

@"?b@@3PEAUB@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?e@@3UE@@A" = dso_local global <{ ptr, [16 x i8] }> <{ ptr @"??_7E@@6B@", [16 x i8] c"\02\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00" }>, align 8

@"?ch@@3PEADEA" = dso_local global <{ ptr }> <{ ptr @"?e@@3UE@@A" }>, align 8

@"?vv@@3PEAXEA" = dso_local global <{ ptr }> <{ ptr @"?e@@3UE@@A" }>, align 8

@"?cv@@3PEBXEB" = dso_local global <{ ptr }> <{ ptr @"?e@@3UE@@A" }>, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?e@@3UE@@A", i64 16
  store ptr %t0, ptr @"?ra@@3AEAUA@@EA", align 8
  ret void
}

@"?ra@@3AEAUA@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?rb@@3AEAUB@@EA" = dso_local constant ptr @"?e@@3UE@@A", align 8

define internal void @"global.init.4"() {
L0:
  %t0 = icmp ne ptr @"?e@@3UE@@A", null
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr @"?bo@@3_NA", align 1
  ret void
}

@"?bo@@3_NA" = dso_local global [1 x i8] zeroinitializer, align 1

define internal void @"global.init.5"() {
L0:
  %t0 = ptrtoint ptr @"?e@@3UE@@A" to i64
  %t1 = ptrtoint ptr @"?e@@3UE@@A" to i64
  %t2 = sub i64 %t0, %t1
  store i64 %t2, ptr @"?ad@@3_KA", align 8
  ret void
}

@"?ad@@3_KA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?b@@3PEAUB@@EA", align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = load ptr, ptr @"?v@@3PEAXEA", align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 0
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %t5)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t4, %t10
  %t12 = load ptr, ptr @"?ch@@3PEADEA", align 8
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = ptrtoint ptr @"?e@@3UE@@A" to i64
  %t15 = sub i64 %t13, %t14
  %t16 = trunc i64 %t15 to i32
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t11, %t17
  %t19 = load ptr, ptr @"?vv@@3PEAXEA", align 8
  %t20 = ptrtoint ptr %t19 to i64
  %t21 = ptrtoint ptr @"?e@@3UE@@A" to i64
  %t22 = sub i64 %t20, %t21
  %t23 = trunc i64 %t22 to i32
  %t24 = add nsw i32 %t18, %t23
  %t25 = load ptr, ptr @"?cv@@3PEBXEB", align 8
  %t26 = ptrtoint ptr %t25 to i64
  %t27 = ptrtoint ptr @"?e@@3UE@@A" to i64
  %t28 = sub i64 %t26, %t27
  %t29 = trunc i64 %t28 to i32
  %t30 = mul nsw i32 %t29, 3
  %t31 = add nsw i32 %t24, %t30
  %t32 = load ptr, ptr @"?ra@@3AEAUA@@EA", align 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  %t35 = load ptr, ptr @"?rb@@3AEAUB@@EA", align 8
  %t36 = load ptr, ptr %t35, align 8
  %t37 = getelementptr inbounds ptr, ptr %t36, i64 0
  %t38 = load ptr, ptr %t37, align 8
  %t39 = call i32 %t38(ptr %t35)
  %t40 = mul nsw i32 %t39, 7
  %t41 = add nsw i32 %t34, %t40
  %t42 = load i8, ptr @"?bo@@3_NA", align 1
  %t43 = trunc i8 %t42 to i1
  %t44 = zext i1 %t43 to i32
  %t45 = add nsw i32 %t41, %t44
  %t46 = load i64, ptr @"?ad@@3_KA", align 8
  %t47 = trunc i64 %t46 to i32
  %t48 = mul nsw i32 %t47, 1000
  %t49 = add nsw i32 %t45, %t48
  ret i32 %t49
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8D@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7B@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  br label %L2
L2:
  store i32 1, ptr %this, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  store ptr @"??_7D@@6B@", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 3, ptr %t9, align 4
  ret ptr %this
}

$"??0D@@QEAA@XZ" = comdat any

@"??_7E@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@B@@UEAAHXZ"], comdat, align 8

$"??_7E@@6B@" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@B@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@B@@UEAAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?g@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?g@B@@UEAAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"??_8D@@7B@" = comdat any

@"??_8D@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4


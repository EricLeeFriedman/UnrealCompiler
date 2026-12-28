target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

$"?layers@@3PAULayer@@A" = comdat any

@"?layers@@3PAULayer@@A" = linkonce_odr dso_local global <{ ptr, ptr, [32 x i8], ptr, ptr, [32 x i8], ptr, ptr, [32 x i8] }> <{ ptr @.str.0, ptr @.str.1, [32 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @.str.2, ptr @.str.3, [32 x i8] c"\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @.str.4, ptr @.str.5, [32 x i8] c"\08\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, comdat, align 16

define linkonce_odr dso_local void @"??__Elayers@@3PAULayer@@A@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

$"??__Elayers@@3PAULayer@@A@@YAXXZ" = comdat any

@"?pairs@@3PAUPair@@A" = dso_local global [96 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00", align 16

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 48
  %t2 = getelementptr inbounds i8, ptr @"?layers@@3PAULayer@@A", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = sext i32 2 to i64
  %t7 = mul i64 %t6, 48
  %t8 = getelementptr inbounds i8, ptr @"?layers@@3PAULayer@@A", i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 2
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load i16, ptr %t12, align 2
  %t14 = zext i16 %t13 to i32
  %t15 = zext i16 80 to i32
  %t16 = icmp eq i32 %t14, %t15
  br i1 %t16, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t17 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t18 = add nsw i32 %t5, %t17
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 32
  %t21 = getelementptr inbounds i8, ptr @"?pairs@@3PAUPair@@A", i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t18, %t23
  %t25 = sext i32 2 to i64
  %t26 = mul i64 %t25, 32
  %t27 = getelementptr inbounds i8, ptr @"?pairs@@3PAUPair@@A", i64 %t26
  %t28 = getelementptr inbounds i8, ptr %t27, i64 24
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t24, %t29
  ret i32 %t30
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 48
  %t4 = getelementptr inbounds i8, ptr @"?layers@@3PAULayer@@A", i64 %t3
  %t5 = getelementptr inbounds i8, ptr %t4, i64 24
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t1, %t7
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 32
  %t11 = getelementptr inbounds i8, ptr @"?pairs@@3PAUPair@@A", i64 %t10
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = icmp eq ptr %t13, null
  br i1 %t14, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t15 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t16 = add nsw i32 %t8, %t15
  ret i32 %t16
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?layers@@3PAULayer@@A", i64 96
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  call void @"??1Text@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr @"?layers@@3PAULayer@@A", i64 48
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  call void @"??1Text@@QEAA@XZ"(ptr %t3)
  %t4 = getelementptr inbounds i8, ptr @"?layers@@3PAULayer@@A", i64 24
  call void @"??1Text@@QEAA@XZ"(ptr %t4)
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?pairs@@3PAUPair@@A", i64 64
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @"??1Text@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr @"?pairs@@3PAUPair@@A", i64 32
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @"??1Text@@QEAA@XZ"(ptr %t3)
  %t4 = getelementptr inbounds i8, ptr @"?pairs@@3PAUPair@@A", i64 8
  call void @"??1Text@@QEAA@XZ"(ptr %t4)
  ret void
}

define linkonce_odr dso_local void @"??1Text@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = sub nsw i32 0, 1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 %t3, ptr %t5, align 4
  br label %L3
L3:
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Text@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__Elayers@@3PAULayer@@A@@YAXXZ", ptr @"?layers@@3PAULayer@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [1 x ptr] [ptr @"?layers@@3PAULayer@@A"], section "llvm.metadata"

declare dso_local i32 @atexit(ptr)

@.str.0 = private unnamed_addr constant [5 x i16] [i16 66, i16 97, i16 115, i16 101, i16 0], align 2

@.str.1 = private unnamed_addr constant [18 x i16] [i16 123, i16 69, i16 78, i16 71, i16 73, i16 78, i16 69, i16 125, i16 47, i16 66, i16 97, i16 115, i16 101, i16 46, i16 105, i16 110, i16 105, i16 0], align 2

@.str.2 = private unnamed_addr constant [8 x i16] [i16 80, i16 114, i16 111, i16 106, i16 101, i16 99, i16 116, i16 0], align 2

@.str.3 = private unnamed_addr constant [22 x i16] [i16 123, i16 80, i16 82, i16 79, i16 74, i16 69, i16 67, i16 84, i16 125, i16 47, i16 68, i16 101, i16 102, i16 97, i16 117, i16 108, i16 116, i16 46, i16 105, i16 110, i16 105, i16 0], align 2

@.str.4 = private unnamed_addr constant [7 x i16] [i16 80, i16 108, i16 117, i16 103, i16 105, i16 110, i16 0], align 2

@.str.5 = private unnamed_addr constant [18 x i16] [i16 123, i16 80, i16 76, i16 85, i16 71, i16 73, i16 78, i16 125, i16 47, i16 66, i16 97, i16 115, i16 101, i16 46, i16 105, i16 110, i16 105, i16 0], align 2


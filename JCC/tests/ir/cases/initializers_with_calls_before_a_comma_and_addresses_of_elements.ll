target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_all@@YAHXZ"()
  call void @"?put@@YAXH@Z"(i32 %t0)
  store i32 5, ptr @"?Early@@3HA", align 4
  ret void
}

@"?Early@@3HA" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?plus1@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?Plain@@3HA", align 4
  ret void
}

@"?Plain@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @"?plus1@@YAHH@Z"(i32 7)
  store i32 %t0, ptr @"?Chosen@@3HA", align 4
  ret void
}

$"?Chosen@@3HA" = comdat any

@"?Chosen@@3HA" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"?Table@@3QBHB" = internal constant [4 x i32] [i32 10, i32 20, i32 30, i32 40], align 16

@"?Pointers@@3UAgg@@A" = dso_local global <{ [8 x i8], ptr, ptr }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr getelementptr (i8, ptr @"?Table@@3QBHB", i64 4), ptr getelementptr (i8, ptr @"?Table@@3QBHB", i64 8) }>, align 8

define linkonce_odr dso_local void @"??__EShared@@3HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?plus1@@YAHH@Z"(i32 9)
  store i32 %t0, ptr @"?Shared@@3HA", align 4
  ret void
}

$"??__EShared@@3HA@@YAXXZ" = comdat any

$"?Shared@@3HA" = comdat any

@"?Shared@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?read_all@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Plain@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = getelementptr inbounds i8, ptr @"?Pointers@@3UAgg@@A", i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = getelementptr inbounds i8, ptr @"?Pointers@@3UAgg@@A", i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %t6, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ %t7, %L1 ], [ 0, %L2 ]
  %t9 = add nsw i32 %t1, %t8
  %t10 = getelementptr inbounds i8, ptr @"?Pointers@@3UAgg@@A", i64 16
  %t11 = load ptr, ptr %t10, align 8
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L4, label %L5
L4:
  %t13 = getelementptr inbounds i8, ptr @"?Pointers@@3UAgg@@A", i64 16
  %t14 = load ptr, ptr %t13, align 8
  %t15 = load i32, ptr %t14, align 4
  br label %L6
L5:
  br label %L6
L6:
  %t16 = phi i32 [ %t15, %L4 ], [ 0, %L5 ]
  %t17 = add nsw i32 %t9, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Early@@3HA", align 4
  call void @"?put@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?read_all@@YAHXZ"()
  call void @"?put@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr @"?Chosen@@3HA", align 4
  call void @"?put@@YAXH@Z"(i32 %t2)
  %t3 = load i32, ptr @"?Shared@@3HA", align 4
  call void @"?put@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t4
}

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

define internal i32 @"?plus1@@YAHH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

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

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.2", ptr @"?Chosen@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__EShared@@3HA@@YAXXZ", ptr @"?Shared@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [2 x ptr] [ptr @"?Chosen@@3HA", ptr @"?Shared@@3HA"], section "llvm.metadata"


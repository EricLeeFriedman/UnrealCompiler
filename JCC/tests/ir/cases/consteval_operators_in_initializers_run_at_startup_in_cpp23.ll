target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = icmp eq i32 1005, 1005
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = call i32 @"?id@@YAHH@Z"(i32 8)
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 7, %L2 ]
  store i32 %t2, ptr @"?plus@@3HA", align 4
  ret void
}

@"?plus@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = icmp eq i32 1004, 1004
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = call i32 @"?id@@YAHH@Z"(i32 8)
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 7, %L2 ]
  store i32 %t2, ptr @"?at@@3HA", align 4
  ret void
}

@"?at@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = icmp eq i32 1003, 1003
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = call i32 @"?id@@YAHH@Z"(i32 8)
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 7, %L2 ]
  store i32 %t2, ptr @"?less@@3HA", align 4
  ret void
}

@"?less@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %t0 = sub nsw i32 0, 1004
  %t1 = icmp eq i32 4294966292, %t0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"?id@@YAHH@Z"(i32 8)
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ %t2, %L1 ], [ 7, %L2 ]
  store i32 %t3, ptr @"?minus@@3HA", align 4
  ret void
}

@"?minus@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?plain@@3HA" = dso_local global i32 7, align 4

define dso_local i32 @"?id@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?plus@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10000
  %t2 = load i32, ptr @"?at@@3HA", align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?less@@3HA", align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?minus@@3HA", align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr @"?plain@@3HA", align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


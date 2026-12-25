target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Seen@@3HD" = dso_local constant i32 8, align 4

@"?Deduced@@3HD" = dso_local constant i32 7, align 4

@"?Turned@@3HD" = dso_local constant i32 9, align 4

@"?Ready@@3_ND" = dso_local constant i8 1, align 1

@"?Half@@3MD" = dso_local constant float 0x4004000000000000, align 4

@"?Fixed@@3HD" = dso_local constant i32 10, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = load atomic volatile i32, ptr @"?Seen@@3HD" acquire, align 4
  store i32 %t0, ptr @"?Copied@@3HA", align 4
  ret void
}

@"?Copied@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?Read@@YAHXZ"() {
L0:
  %t0 = load atomic volatile i32, ptr @"?Seen@@3HD" acquire, align 4
  %t1 = load atomic volatile i32, ptr @"?Deduced@@3HD" acquire, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?Twice@@YAHXZ"() {
L0:
  %t0 = load atomic volatile i32, ptr @"?Seen@@3HD" acquire, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load atomic volatile i32, ptr @"?Seen@@3HD" acquire, align 4
  %t3 = icmp sgt i32 %t2, 3
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load atomic volatile i32, ptr @"?Turned@@3HD" acquire, align 4
  br label %L5
L4:
  br label %L5
L5:
  %t6 = phi i32 [ %t5, %L3 ], [ 0, %L4 ]
  ret i32 %t6
}

define dso_local i32 @"?Local@@YAHXZ"() {
L0:
  %t0 = load atomic volatile i32, ptr @"static.24.0" acquire, align 4
  ret i32 %t0
}

define dso_local i32 @"?Waits@@YAHXZ"() {
L0:
  %t0 = load atomic volatile i8, ptr @"?Ready@@3_ND" acquire, align 1
  %t1 = trunc i8 %t0 to i1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load atomic volatile i32, ptr @"?Member@Held@@2HD" acquire, align 4
  ret i32 %t2
L2:
  ret i32 1
}

define dso_local i32 @"?Both@@YAHXZ"() {
L0:
  %t0 = load atomic volatile float, ptr @"?Half@@3MD" acquire, align 4
  %t1 = sitofp i32 2 to float
  %t2 = fmul float %t0, %t1
  %t3 = fptosi float %t2 to i32
  %t4 = load atomic volatile i32, ptr @"?Fixed@@3HD" acquire, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Both@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr @"?Copied@@3HA", align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 31
  %t5 = call i32 @"?Read@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 31
  %t8 = call i32 @"?Twice@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 31
  %t11 = call i32 @"?Local@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  %t13 = mul nsw i32 %t12, 31
  %t14 = call i32 @"?Waits@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.24.0" = internal global i32 13, align 4

$"?Member@Held@@2HD" = comdat any

@"?Member@Held@@2HD" = linkonce_odr dso_local constant [4 x i8] c"\0C\00\00\00", comdat, align 4


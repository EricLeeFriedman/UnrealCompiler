target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?t@@3HA" = dso_local thread_local global i32 3, align 4

define internal void @"global.init.0"() {
L0:
  store ptr @"?t@@3HA", ptr @"?pt@@3PEAHEA", align 8
  ret void
}

@"?pt@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  store ptr @"?t@@3HA", ptr @"?rt@@3AEAHEA", align 8
  ret void
}

@"?rt@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = load ptr, ptr @"?rt@@3AEAHEA", align 8
  store ptr %t0, ptr @"?prt@@3PEAHEA", align 8
  ret void
}

@"?prt@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?v@S@@2HA" = dso_local thread_local global i32 4, align 4

define internal void @"global.init.3"() {
L0:
  store ptr @"?v@S@@2HA", ptr @"?rv@@3AEAHEA", align 8
  ret void
}

@"?rv@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?o@@3US@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  store ptr @"?v@S@@2HA", ptr @"?pv@@3PEAHEA", align 8
  ret void
}

@"?pv@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?pt@@3PEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 3
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load ptr, ptr @"?rt@@3AEAHEA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 3
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L4, label %L3
L3:
  %t7 = load ptr, ptr @"?prt@@3PEAHEA", align 8
  %t8 = icmp ne ptr %t7, @"?t@@3HA"
  br label %L4
L4:
  %t9 = phi i1 [ true, %L2 ], [ %t8, %L3 ]
  br i1 %t9, label %L6, label %L5
L5:
  %t10 = load ptr, ptr @"?rv@@3AEAHEA", align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp ne i32 %t11, 4
  br label %L6
L6:
  %t13 = phi i1 [ true, %L4 ], [ %t12, %L5 ]
  br i1 %t13, label %L8, label %L7
L7:
  %t14 = load ptr, ptr @"?pv@@3PEAHEA", align 8
  %t15 = icmp ne ptr %t14, @"?v@S@@2HA"
  br label %L8
L8:
  %t16 = phi i1 [ true, %L6 ], [ %t15, %L7 ]
  %t17 = zext i1 %t16 to i32
  ret i32 %t17
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


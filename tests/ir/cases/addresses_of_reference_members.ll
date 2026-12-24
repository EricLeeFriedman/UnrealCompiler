target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@S@@2HA" = dso_local global i32 5, align 4

@"?r@S@@2AEAHEA" = dso_local constant ptr @"?s@S@@2HA", align 8

define internal void @"global.init.0"() {
L0:
  %t0 = load ptr, ptr @"?r@S@@2AEAHEA", align 8
  store ptr %t0, ptr @"?cr@S@@2AEBHEB", align 8
  ret void
}

@"?cr@S@@2AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

@"?arr@S@@2PAHA" = dso_local global [2 x i32] [i32 1, i32 2], align 4

define internal void @"global.init.1"() {
L0:
  %t0 = load ptr, ptr @"?r@S@@2AEAHEA", align 8
  store ptr %t0, ptr @"?p1@@3PEAHEA", align 8
  ret void
}

@"?p1@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = load ptr, ptr @"?cr@S@@2AEBHEB", align 8
  store ptr %t0, ptr @"?p2@@3PEBHEB", align 8
  ret void
}

@"?p2@@3PEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

@"?p3@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?s@S@@2HA" }>, align 8

@"?o@@3US@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define internal void @"global.init.3"() {
L0:
  %t0 = load ptr, ptr @"?r@S@@2AEAHEA", align 8
  store ptr %t0, ptr @"?p4@@3PEAHEA", align 8
  ret void
}

@"?p4@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?p5@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?arr@S@@2PAHA" }>, align 8

@"?p6@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?arr@S@@2PAHA", i64 4) }>, align 8

@"?p7@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?arr@S@@2PAHA", i64 4) }>, align 8

@"?po@@3PEAUS@@EA" = dso_local global <{ ptr }> <{ ptr @"?o@@3US@@A" }>, align 8

define internal void @"global.init.4"() {
L0:
  %t0 = load ptr, ptr @"?po@@3PEAUS@@EA", align 8
  store ptr @"?s@S@@2HA", ptr @"?p8@@3PEAHEA", align 8
  ret void
}

@"?p8@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?p1@@3PEAHEA", align 8
  %t1 = icmp ne ptr %t0, @"?s@S@@2HA"
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr @"?p2@@3PEBHEB", align 8
  %t3 = load ptr, ptr @"?p1@@3PEAHEA", align 8
  %t4 = icmp ne ptr %t2, %t3
  br label %L2
L2:
  %t5 = phi i1 [ true, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L4, label %L3
L3:
  %t6 = load ptr, ptr @"?p3@@3PEAHEA", align 8
  %t7 = load ptr, ptr @"?p1@@3PEAHEA", align 8
  %t8 = icmp ne ptr %t6, %t7
  br label %L4
L4:
  %t9 = phi i1 [ true, %L2 ], [ %t8, %L3 ]
  br i1 %t9, label %L6, label %L5
L5:
  %t10 = load ptr, ptr @"?p4@@3PEAHEA", align 8
  %t11 = load ptr, ptr @"?p1@@3PEAHEA", align 8
  %t12 = icmp ne ptr %t10, %t11
  br label %L6
L6:
  %t13 = phi i1 [ true, %L4 ], [ %t12, %L5 ]
  br i1 %t13, label %L8, label %L7
L7:
  %t14 = load ptr, ptr @"?p8@@3PEAHEA", align 8
  %t15 = load ptr, ptr @"?p1@@3PEAHEA", align 8
  %t16 = icmp ne ptr %t14, %t15
  br label %L8
L8:
  %t17 = phi i1 [ true, %L6 ], [ %t16, %L7 ]
  br i1 %t17, label %L9, label %L10
L9:
  ret i32 1
L10:
  %t18 = load ptr, ptr @"?p5@@3PEAHEA", align 8
  %t19 = icmp ne ptr %t18, @"?arr@S@@2PAHA"
  br i1 %t19, label %L12, label %L11
L11:
  %t20 = load ptr, ptr @"?p6@@3PEAHEA", align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp ne i32 %t21, 2
  br label %L12
L12:
  %t23 = phi i1 [ true, %L10 ], [ %t22, %L11 ]
  br i1 %t23, label %L14, label %L13
L13:
  %t24 = load ptr, ptr @"?p7@@3PEAHEA", align 8
  %t25 = load ptr, ptr @"?p6@@3PEAHEA", align 8
  %t26 = icmp ne ptr %t24, %t25
  br label %L14
L14:
  %t27 = phi i1 [ true, %L12 ], [ %t26, %L13 ]
  %t28 = zext i1 %t27 to i32
  ret i32 %t28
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


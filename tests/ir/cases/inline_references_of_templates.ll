target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?gi@@3HA" = comdat any

@"?gi@@3HA" = linkonce_odr dso_local global i32 7, comdat, align 4

$"?gr@@3AEAHEA" = comdat any

@"?gr@@3AEAHEA" = linkonce_odr dso_local constant ptr @"?gi@@3HA", comdat, align 8

$"?gp@@3PEAHEA" = comdat any

@"?gp@@3PEAHEA" = linkonce_odr dso_local global <{ ptr }> <{ ptr @"?gi@@3HA" }>, comdat, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = load ptr, ptr @"?p@?$A@H@@2PEAHEA", align 8
  store ptr %t0, ptr @"?z@@3PEAHEA", align 8
  ret void
}

@"?z@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = load ptr, ptr @"?c@?$A@H@@2AEBHEB", align 8
  store ptr %t0, ptr @"?y@@3PEBHEB", align 8
  ret void
}

@"?y@@3PEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = load ptr, ptr @"??$vr@H@@3AEAHEA", align 8
  store ptr %t0, ptr @"?vp@@3PEAHEA", align 8
  ret void
}

@"?vp@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?ve@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"??$vt@H@@3PAHA", i64 8) }>, align 8

@"?va@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"??$vt@H@@3PAHA" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?p@?$A@H@@2PEAHEA", align 8
  %t1 = icmp ne ptr %t0, @"?v@?$A@H@@2HA"
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr @"?y@@3PEBHEB", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t3, 3
  br label %L2
L2:
  %t5 = phi i1 [ true, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L4, label %L3
L3:
  %t6 = load ptr, ptr @"?gp@@3PEAHEA", align 8
  %t7 = icmp ne ptr %t6, @"?gi@@3HA"
  br label %L4
L4:
  %t8 = phi i1 [ true, %L2 ], [ %t7, %L3 ]
  br i1 %t8, label %L6, label %L5
L5:
  %t9 = load ptr, ptr @"?vp@@3PEAHEA", align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp ne i32 %t10, 2
  br label %L6
L6:
  %t12 = phi i1 [ true, %L4 ], [ %t11, %L5 ]
  br i1 %t12, label %L8, label %L7
L7:
  %t13 = load ptr, ptr @"?ve@@3PEAHEA", align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp ne i32 %t14, 3
  br label %L8
L8:
  %t16 = phi i1 [ true, %L6 ], [ %t15, %L7 ]
  br i1 %t16, label %L10, label %L9
L9:
  %t17 = load ptr, ptr @"?va@@3PEAHEA", align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = icmp ne i32 %t18, 1
  br label %L10
L10:
  %t20 = phi i1 [ true, %L8 ], [ %t19, %L9 ]
  %t21 = zext i1 %t20 to i32
  ret i32 %t21
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?p@?$A@H@@2PEAHEA@@YAXXZ", ptr @"?p@?$A@H@@2PEAHEA" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?r@?$A@H@@2AEAHEA" = comdat any

@"?r@?$A@H@@2AEAHEA" = linkonce_odr dso_local constant ptr @"?v@?$A@H@@2HA", comdat, align 8

define linkonce_odr dso_local void @"??__E?p@?$A@H@@2PEAHEA@@YAXXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?r@?$A@H@@2AEAHEA", align 8
  store ptr %t0, ptr @"?p@?$A@H@@2PEAHEA", align 8
  ret void
}

$"??__E?p@?$A@H@@2PEAHEA@@YAXXZ" = comdat any

$"?p@?$A@H@@2PEAHEA" = comdat any

@"?p@?$A@H@@2PEAHEA" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

$"?c@?$A@H@@2AEBHEB" = comdat any

@"?c@?$A@H@@2AEBHEB" = linkonce_odr dso_local constant ptr @"?v@?$A@H@@2HA", comdat, align 8

$"??$vt@H@@3PAHA" = comdat any

@"??$vt@H@@3PAHA" = linkonce_odr dso_local global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", comdat, align 4

$"??$vr@H@@3AEAHEA" = comdat any

@"??$vr@H@@3AEAHEA" = linkonce_odr dso_local constant ptr getelementptr (i8, ptr @"??$vt@H@@3PAHA", i64 4), comdat, align 8

$"?v@?$A@H@@2HA" = comdat any

@"?v@?$A@H@@2HA" = linkonce_odr dso_local global i32 3, comdat, align 4


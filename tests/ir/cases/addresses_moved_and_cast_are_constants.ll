target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ints@@3PAHA" = dso_local global [5 x i32] [i32 1, i32 2, i32 3, i32 4, i32 5], align 4

@"?t@@3PAUT@@A" = dso_local global [16 x i8] c"\06\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = load ptr, ptr @"?p1@@3PEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?p2@@3PEAHEA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr @"?p4@@3PEAHEA", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr @"?p7@@3PEAHEA", align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr @"?p3@@3PEADEA", align 8
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t13, %t17
  %t19 = load ptr, ptr @"?p6@@3PEADEA", align 8
  %t20 = load i8, ptr %t19, align 1
  %t21 = sext i8 %t20 to i32
  %t22 = mul nsw i32 %t21, 100000
  %t23 = add nsw i32 %t18, %t22
  store i32 %t23, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?p1@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?ints@@3PAHA", i64 16), i64 -4) }>, align 8

@"?p2@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?ints@@3PAHA", i64 4), i64 8) }>, align 8

@"?p3@@3PEADEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?ints@@3PAHA", i64 4) }>, align 8

@"?p4@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?ints@@3PAHA", i64 8) }>, align 8

@"?p6@@3PEADEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?ints@@3PAHA", i64 8), i64 -4) }>, align 8

@"?p7@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?t@@3PAUT@@A", i64 12), i64 -4) }>, align 8

@"?p8@@3PEAXEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?t@@3PAUT@@A", i64 8) }>, align 8

@"?p9@@3PEBDEB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @.str.0, i64 4), i64 -2) }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = load ptr, ptr @"?p1@@3PEAHEA", align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr @"?p2@@3PEAHEA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr @"?p4@@3PEAHEA", align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr @"?p7@@3PEAHEA", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr @"?p3@@3PEADEA", align 8
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t16 to i32
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t14, %t18
  %t20 = load ptr, ptr @"?p6@@3PEADEA", align 8
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t21 to i32
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add nsw i32 %t19, %t23
  %t25 = icmp eq i32 %t0, %t24
  br i1 %t25, label %L1, label %L2
L1:
  %t26 = load i32, ptr @"?early@@3HA", align 4
  %t27 = srem i32 %t26, 1000000
  %t28 = load ptr, ptr @"?p8@@3PEAXEA", align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 1000000
  %t31 = add nsw i32 %t27, %t30
  %t32 = load ptr, ptr @"?p9@@3PEBDEB", align 8
  %t33 = sext i32 0 to i64
  %t34 = getelementptr inbounds i8, ptr %t32, i64 %t33
  %t35 = load i8, ptr %t34, align 1
  %t36 = sext i8 %t35 to i32
  %t37 = mul nsw i32 %t36, 10000000
  %t38 = add nsw i32 %t31, %t37
  br label %L3
L2:
  %t39 = sub nsw i32 0, 1
  br label %L3
L3:
  %t40 = phi i32 [ %t38, %L1 ], [ %t39, %L2 ]
  ret i32 %t40
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1


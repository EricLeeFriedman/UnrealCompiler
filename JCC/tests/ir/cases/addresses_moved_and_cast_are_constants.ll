target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ints@@3PAHA" = dso_local global [5 x i32] [i32 1, i32 2, i32 3, i32 4, i32 5], align 16

@"?grid@@3PAY02HA" = dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 16

@"?t@@3PAUT@@A" = dso_local global [16 x i8] c"\06\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00", align 16

@"?row1@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?grid@@3PAY02HA", i64 12), i64 4) }>, align 8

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
  %t0 = load ptr, ptr @"?row1@@3PEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 5
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr @"?early@@3HA", align 4
  %t4 = load ptr, ptr @"?p1@@3PEAHEA", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr @"?p2@@3PEAHEA", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr @"?p4@@3PEAHEA", align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr @"?p7@@3PEAHEA", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  %t18 = load ptr, ptr @"?p3@@3PEADEA", align 8
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t19 to i32
  %t21 = mul nsw i32 %t20, 10000
  %t22 = add nsw i32 %t17, %t21
  %t23 = load ptr, ptr @"?p6@@3PEADEA", align 8
  %t24 = load i8, ptr %t23, align 1
  %t25 = sext i8 %t24 to i32
  %t26 = mul nsw i32 %t25, 100000
  %t27 = add nsw i32 %t22, %t26
  %t28 = icmp eq i32 %t3, %t27
  br label %L2
L2:
  %t29 = phi i1 [ false, %L0 ], [ %t28, %L1 ]
  br i1 %t29, label %L3, label %L4
L3:
  %t30 = load i32, ptr @"?early@@3HA", align 4
  %t31 = srem i32 %t30, 1000000
  %t32 = load ptr, ptr @"?p8@@3PEAXEA", align 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 1000000
  %t35 = add nsw i32 %t31, %t34
  %t36 = load ptr, ptr @"?p9@@3PEBDEB", align 8
  %t37 = sext i32 0 to i64
  %t38 = getelementptr inbounds i8, ptr %t36, i64 %t37
  %t39 = load i8, ptr %t38, align 1
  %t40 = sext i8 %t39 to i32
  %t41 = mul nsw i32 %t40, 10000000
  %t42 = add nsw i32 %t35, %t41
  br label %L5
L4:
  %t43 = sub nsw i32 0, 1
  br label %L5
L5:
  %t44 = phi i32 [ %t42, %L3 ], [ %t43, %L4 ]
  ret i32 %t44
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1


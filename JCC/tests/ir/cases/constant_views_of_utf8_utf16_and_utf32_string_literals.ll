target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?A@@3U?$View@_Q@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\06\00\00\00\00\00\00\00" }>, align 8

@"?B@@3U?$View@_S@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8

@"?C@@3U?$View@_U@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.2, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?TypeName@Decl@@2U?$View@_Q@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?TypeName@Decl@@2U?$View@_Q@@B", align 8
  %t3 = sext i32 1 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = zext i8 %t5 to i32
  %t7 = add nsw i32 %t1, %t6
  %t8 = getelementptr inbounds i8, ptr @"?A@@3U?$View@_Q@@B", i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr @"?A@@3U?$View@_Q@@B", align 8
  %t12 = sext i32 4 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = zext i8 %t14 to i32
  %t16 = add nsw i32 %t10, %t15
  %t17 = getelementptr inbounds i8, ptr @"?B@@3U?$View@_S@@B", i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  %t20 = load ptr, ptr @"?B@@3U?$View@_S@@B", align 8
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 2
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i16, ptr %t23, align 2
  %t25 = zext i16 %t24 to i32
  %t26 = add nsw i32 %t19, %t25
  %t27 = load ptr, ptr @"?B@@3U?$View@_S@@B", align 8
  %t28 = sext i32 2 to i64
  %t29 = mul i64 %t28, 2
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = load i16, ptr %t30, align 2
  %t32 = zext i16 %t31 to i32
  %t33 = add nsw i32 %t26, %t32
  %t34 = getelementptr inbounds i8, ptr @"?C@@3U?$View@_U@@B", i64 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t33, %t35
  %t37 = load ptr, ptr @"?C@@3U?$View@_U@@B", align 8
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = and i32 %t41, 65535
  %t43 = add nsw i32 %t36, %t42
  ret i32 %t43
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = call i32 @"?read_early@@YAHXZ"()
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr @"?early@@3HA", align 4
  %t4 = sext i8 111 to i32
  %t5 = add nsw i32 24, %t4
  %t6 = add nsw i32 %t5, 6
  %t7 = add nsw i32 %t6, 195
  %t8 = add nsw i32 %t7, 4
  %t9 = add nsw i32 %t8, 233
  %t10 = add nsw i32 %t9, 55357
  %t11 = add nsw i32 %t10, 2
  %t12 = add nsw i32 %t11, 62976
  %t13 = icmp eq i32 %t3, %t12
  br label %L2
L2:
  %t14 = phi i1 [ false, %L0 ], [ %t13, %L1 ]
  br i1 %t14, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t15 = phi i32 [ 1, %L3 ], [ 0, %L4 ]
  ret i32 %t15
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [7 x i8] c"Core\C3\A9\00", align 1

@.str.1 = private unnamed_addr constant [5 x i16] [i16 120, i16 233, i16 55357, i16 56832, i16 0], align 2

@.str.2 = private unnamed_addr constant [3 x i32] [i32 120, i32 128512, i32 0], align 4

@.str.3 = private unnamed_addr constant [25 x i8] c"Core::FCancellationError\00", align 1

$"?TypeName@Decl@@2U?$View@_Q@@B" = comdat any

@"?TypeName@Decl@@2U?$View@_Q@@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @.str.3, [8 x i8] c"\18\00\00\00\00\00\00\00" }>, comdat, align 8


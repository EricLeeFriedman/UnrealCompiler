target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?Numbers@@3QBHB" = internal constant [3 x i32] [i32 5, i32 6, i32 7], align 4

@"?Tail@@3USpan@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr getelementptr (i8, ptr @"?Numbers@@3QBHB", i64 4), [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 40
  %t2 = getelementptr inbounds i8, ptr @"?Funcs@Statics@@2QBUFunc@@B", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 40
  %t9 = getelementptr inbounds i8, ptr @"?Funcs@Statics@@2QBUFunc@@B", i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 32
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t6, %t13
  %t15 = load ptr, ptr @"?Tail@@3USpan@@B", align 8
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t14, %t19
  ret i32 %t20
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca ptr, align 8
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 40
  %t2 = getelementptr inbounds i8, ptr @"?Funcs@Statics@@2QBUFunc@@B", i64 %t1
  store ptr %t2, ptr %v54, align 8
  %t3 = load i32, ptr @"?early@@3HA", align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load ptr, ptr %v54, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7()
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t4, %t9
  %t11 = load ptr, ptr %v54, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 16
  %t13 = load ptr, ptr %t12, align 8
  %t14 = icmp eq ptr %t13, @"?Params@Statics@@2QBUArg@@B"
  br i1 %t14, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t15 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t16 = add nsw i32 %t10, %t15
  %t17 = load ptr, ptr @"?Tail@@3USpan@@B", align 8
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr @"?Numbers@@3QBHB", i64 %t19
  %t21 = icmp eq ptr %t17, %t20
  br i1 %t21, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t22 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t23 = add nsw i32 %t16, %t22
  ret i32 %t23
}

define linkonce_odr dso_local i32 @"?Exec@Unit@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?Exec@Unit@@SAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [11 x i8] c"Unit::Exec\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"Item\00", align 1

@.str.2 = private unnamed_addr constant [6 x i8] c"Space\00", align 1

$"?Params@Statics@@2QBUArg@@B" = comdat any

@"?Params@Statics@@2QBUArg@@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @.str.2, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, comdat, align 16

$"?Funcs@Statics@@2QBUFunc@@B" = comdat any

@"?Funcs@Statics@@2QBUFunc@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, [8 x i8], ptr }> <{ ptr @.str.0, ptr @"?Exec@Unit@@SAHXZ", ptr @"?Params@Statics@@2QBUArg@@B", [8 x i8] c"\02\00\00\00\00\00\00\00", ptr getelementptr (i8, ptr @"?Params@Statics@@2QBUArg@@B", i64 16) }>, comdat, align 16


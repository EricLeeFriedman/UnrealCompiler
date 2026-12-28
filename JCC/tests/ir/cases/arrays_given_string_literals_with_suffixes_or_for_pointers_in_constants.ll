target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?platforms@@3QBUView@@B" = dso_local constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @.str.1, [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 16

@"?made@@3US@@B" = dso_local constant <{ ptr, [32 x i8] }> <{ ptr @.str.2, [32 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?platforms@@3QBUView@@B", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr @"?platforms@@3QBUView@@B", i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = sext i32 0 to i64
  %t11 = getelementptr inbounds i8, ptr %t9, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = zext i8 %t12 to i32
  %t14 = add nsw i32 %t5, %t13
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr @"?made@@3US@@B", i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = sext i32 1 to i64
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t21 to i32
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t14, %t23
  %t25 = getelementptr inbounds i8, ptr @"?made@@3US@@B", i64 32
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 8
  %t30 = getelementptr inbounds i8, ptr @"?made@@3US@@B", i64 %t29
  %t31 = load ptr, ptr %t30, align 8
  %t32 = icmp eq ptr %t31, null
  br i1 %t32, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t33 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t34 = add nsw i32 %t27, %t33
  ret i32 %t34
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  ret i32 %t0
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [6 x i8] c"Win64\00", align 1

@.str.1 = private unnamed_addr constant [6 x i8] c"Linux\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"ab\00", align 1


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?ReadEarly@@YAHXZ"()
  store i32 %t0, ptr @"?Early@@3HA", align 4
  ret void
}

@"?Early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?Default@@3UWaitName@@A" = dso_local global <{ ptr, [16 x i8] }> <{ ptr @.str.0, [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 8

@"?Both@@3UWaitName@@A" = dso_local global <{ ptr, ptr, [8 x i8] }> <{ ptr @.str.1, ptr @.str.2, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?ReadEarly@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?Default@@3UWaitName@@A", align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr @"?Default@@3UWaitName@@A", align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = sext i8 69 to i32
  %t8 = icmp eq i32 %t6, %t7
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t10 = phi i32 [ 1, %L3 ], [ 0, %L4 ]
  %t11 = getelementptr inbounds i8, ptr @"?Default@@3UWaitName@@A", i64 16
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t10, %t13
  %t15 = getelementptr inbounds i8, ptr @"?Both@@3UWaitName@@A", i64 8
  %t16 = load ptr, ptr %t15, align 8
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L6, label %L7
L6:
  br label %L8
L7:
  br label %L8
L8:
  %t18 = phi i32 [ 100, %L6 ], [ 0, %L7 ]
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Early@@3HA", align 4
  %t1 = add nsw i32 1, 30
  %t2 = add nsw i32 %t1, 100
  %t3 = icmp eq i32 %t0, %t2
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t4
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [10 x i8] c"EventWait\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"y\00", align 1


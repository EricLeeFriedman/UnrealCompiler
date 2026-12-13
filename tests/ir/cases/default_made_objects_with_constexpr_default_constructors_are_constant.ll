target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?GChaos@@3UChaos@@A" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?SetEarly@@YAHXZ"()
  store i32 %t0, ptr @"?Early@@3HA", align 4
  ret void
}

@"?Early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?Counter@@3U?$Atomic@I@@A" = dso_local global [4 x i8] c"\00\00\00\00", align 4

@"?Max@@3U?$Wrapped@_J@@A" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?Held@@3UHolder@@A" = dso_local global [8 x i8] c"\00\00\00\00\03\00\00\00", align 4

@"?Plain@@3U?$Padded@H@@A" = internal global [4 x i8] c"\00\00\00\00", align 4

define dso_local i32 @"?SetEarly@@YAHXZ"() {
L0:
  store i32 5, ptr @"?Counter@@3U?$Atomic@I@@A", align 4
  %t0 = sext i32 7 to i64
  store i64 %t0, ptr @"?Max@@3U?$Wrapped@_J@@A", align 8
  %t1 = getelementptr inbounds i8, ptr @"?Held@@3UHolder@@A", i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  store ptr @"?Early@@3HA", ptr @"?GChaos@@3UChaos@@A", align 8
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca i32, align 4
  %t0 = load i32, ptr @"?Counter@@3U?$Atomic@I@@A", align 4
  %t1 = load i64, ptr @"?Max@@3U?$Wrapped@_J@@A", align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = getelementptr inbounds i8, ptr @"?Held@@3UHolder@@A", i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = load i32, ptr @"?Held@@3UHolder@@A", align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load ptr, ptr @"?GChaos@@3UChaos@@A", align 8
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 10000, %L1 ], [ 0, %L2 ]
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i32, ptr @"?Plain@@3U?$Padded@H@@A", align 4
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v64, align 4
  %t17 = load i32, ptr %v64, align 4
  %t18 = add nsw i32 5, 70
  %t19 = add nsw i32 %t18, 1300
  %t20 = add nsw i32 %t19, 10000
  %t21 = icmp eq i32 %t17, %t20
  br i1 %t21, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t22 = phi i32 [ 0, %L4 ], [ 1, %L5 ]
  ret i32 %t22
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


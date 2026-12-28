target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counter@@3HA" = dso_local global i32 4, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?Register@@YAHPEBD@Z"(ptr @.str.0)
  store i32 %t0, ptr @"?Id@M@@3HB", align 4
  ret void
}

@"?Id@M@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  %t1 = call i32 @"?Pick@@YA?AW4E@@H@Z"(i32 %t0)
  store i32 %t1, ptr @"?Which@M@@3W4E@@B", align 4
  ret void
}

@"?Which@M@@3W4E@@B" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  %t1 = icmp sgt i32 %t0, 5
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr @"?Big@M@@3_NB", align 1
  ret void
}

@"?Big@M@@3_NB" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?Register@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?counter@@3HA", align 4
  %t2 = load i32, ptr @"?counter@@3HA", align 4
  %t3 = load ptr, ptr %v12, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = sext i8 97 to i32
  %t9 = icmp eq i32 %t7, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t2, %t10
  ret i32 %t11
}

define dso_local i32 @"?Pick@@YA?AW4E@@H@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = icmp sgt i32 %t0, 5
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?GetId@M@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Id@M@@3HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?GetId@M@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr @"?counter@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?Which@M@@3W4E@@B", align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i8, ptr @"?Big@M@@3_NB", align 1
  %t9 = trunc i8 %t8 to i1
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1


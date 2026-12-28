target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

@"?Value@Private@@3UHolder@@A" = dso_local global [8 x i8] c"\07\00\00\00*\00\00\00", align 4

@"?Numbers@Private@@3QBHB" = internal constant [3 x i32] [i32 1, i32 2, i32 3], align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?first_read@@YAHXZ"()
  store i32 %t0, ptr @"?Early@@3HA", align 4
  ret void
}

@"?Early@@3HA" = internal global [4 x i8] zeroinitializer, align 4

@"?Ref@@3AEBUHolder@@EB" = dso_local constant ptr @"?Value@Private@@3UHolder@@A", align 8

$"?Marker@@3AEAY04$$CBDEA" = comdat any

@"?Marker@@3AEAY04$$CBDEA" = linkonce_odr dso_local constant ptr @.str.0, comdat, align 8

$"?Nums@@3AEAY02$$CBHEA" = comdat any

@"?Nums@@3AEAY02$$CBHEA" = linkonce_odr dso_local constant ptr @"?Numbers@Private@@3QBHB", comdat, align 8

@"?Member@S@@2AEBUHolder@@EB" = dso_local constant ptr @"?Value@Private@@3UHolder@@A", align 8

define dso_local i32 @"?first_read@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?Ref@@3AEBUHolder@@EB", align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 1 to i64
  %t4 = getelementptr inbounds i8, ptr @.str.0, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = add nsw i32 %t2, %t6
  %t8 = load ptr, ptr @"?Nums@@3AEAY02$$CBHEA", align 8
  %t9 = sext i32 2 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t7, %t12
  %t14 = load ptr, ptr @"?Member@S@@2AEBUHolder@@EB", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Early@@3HA", align 4
  call void @"?put@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?first_read@@YAHXZ"()
  call void @"?put@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr @"?Ref@@3AEBUHolder@@EB", align 8
  %t3 = icmp eq ptr %t2, @"?Value@Private@@3UHolder@@A"
  %t4 = zext i1 %t3 to i32
  call void @"?put@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t5
}

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?first@@3UParams@@B", i8 0, i64 16, i1 false)
  store ptr @"?construct_package@@YAPEAUPackage@@W4Phase@@@Z", ptr @"?first@@3UParams@@B", align 8
  %t0 = getelementptr inbounds i8, ptr @"?first@@3UParams@@B", i64 8
  %t1 = call i32 @"?count@@YAHXZ"()
  store i32 %t1, ptr %t0, align 4
  ret void
}

@"?first@@3UParams@@B" = internal global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?last@@3UParams@@B", i8 0, i64 16, i1 false)
  store ptr @"?construct_package@@YAPEAUPackage@@W4Phase@@@Z", ptr @"?last@@3UParams@@B", align 8
  %t0 = getelementptr inbounds i8, ptr @"?last@@3UParams@@B", i64 8
  %t1 = call i32 @"?count@@YAHXZ"()
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

@"?last@@3UParams@@B" = internal global [16 x i8] zeroinitializer, align 8

@"?package@@3UPackage@@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local ptr @"?construct_package@@YAPEAUPackage@@W4Phase@@@Z"(i32 %a0) {
L0:
  %v190 = alloca i32, align 4
  store i32 %a0, ptr %v190, align 4
  %t0 = load i32, ptr %v190, align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ @"?package@@3UPackage@@A", %L1 ], [ null, %L2 ]
  ret ptr %t2
}

define dso_local i32 @"?count@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?first@@3UParams@@B", align 8
  %t1 = call ptr %t0(i32 1)
  %t2 = icmp eq ptr %t1, @"?package@@3UPackage@@A"
  %t3 = load ptr, ptr @"?last@@3UParams@@B", align 8
  %t4 = call ptr %t3(i32 0)
  %t5 = icmp eq ptr %t4, null
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 10
  %t8 = zext i1 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = getelementptr inbounds i8, ptr @"?first@@3UParams@@B", i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  %t14 = getelementptr inbounds i8, ptr @"?last@@3UParams@@B", i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


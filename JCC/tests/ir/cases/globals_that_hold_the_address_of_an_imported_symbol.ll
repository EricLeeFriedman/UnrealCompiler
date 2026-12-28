target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store ptr @"?GCore@@3PEAUS@N@@EA", ptr @"?GRef@@3AEAPEAUS@N@@EA", align 8
  ret void
}

@"?GRef@@3AEAPEAUS@N@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  store ptr @"?GCore@@3PEAUS@N@@EA", ptr @"?GAddress@@3PEAPEAUS@N@@EA", align 8
  ret void
}

@"?GAddress@@3PEAPEAUS@N@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?Table@@3QBQ6AHXZB", i8 0, i64 16, i1 false)
  store ptr @"?Local@@YAHXZ", ptr @"?Table@@3QBQ6AHXZB", align 8
  %t0 = getelementptr inbounds i8, ptr @"?Table@@3QBQ6AHXZB", i64 8
  store ptr @"?Imported@@YAHXZ", ptr %t0, align 8
  ret void
}

@"?Table@@3QBQ6AHXZB" = internal global [16 x i8] zeroinitializer, align 16

@"?Own@@3QBQ6AHXZB" = internal constant [1 x ptr] [ptr @"?Local@@YAHXZ"], align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?Table@@3QBQ6AHXZB", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3()
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr @"?Table@@3QBQ6AHXZB", i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8()
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t4, %t10
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr @"?Own@@3QBQ6AHXZB", i64 %t13
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call i32 %t15()
  %t17 = add nsw i32 %t11, %t16
  %t18 = load ptr, ptr @"?GRef@@3AEAPEAUS@N@@EA", align 8
  %t19 = load ptr, ptr %t18, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t17, %t21
  %t23 = load ptr, ptr @"?GAddress@@3PEAPEAUS@N@@EA", align 8
  %t24 = icmp eq ptr %t23, @"?GCore@@3PEAUS@N@@EA"
  %t25 = zext i1 %t24 to i32
  %t26 = add nsw i32 %t22, %t25
  %t27 = load ptr, ptr @"?GRef@@3AEAPEAUS@N@@EA", align 8
  %t28 = icmp eq ptr %t27, @"?GCore@@3PEAUS@N@@EA"
  %t29 = zext i1 %t28 to i32
  %t30 = mul nsw i32 %t29, 1000
  %t31 = add nsw i32 %t26, %t30
  ret i32 %t31
}

define internal i32 @"?Local@@YAHXZ"() {
L0:
  ret i32 2
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

@"?GCore@@3PEAUS@N@@EA" = external dllimport global ptr, align 8

declare dllimport i32 @"?Imported@@YAHXZ"()


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@@3HA" = dso_local global i32 4, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v13, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v14, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v14, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 2
  ret i32 %t5
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [16 x i8], align 8
  store ptr @"?x@@3HA", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr @"?x@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t3, ptr @"?y@@3HA", align 4
  ret void
}

@"?y@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v16, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v17, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 5, ptr %m0, align 4
  %t0 = call i32 @"lambda.1"(ptr %m0, i32 1)
  store i32 %t0, ptr @"?z@@3HA", align 4
  ret void
}

@"?z@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v19 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = load i32, ptr @"?z@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.2"(ptr %m0)
  store i32 %t2, ptr @"?w@@3HA", align 4
  ret void
}

@"?w@@3HA" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?x@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr @"?y@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?z@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr @"?w@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


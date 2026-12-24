target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  switch i32 %t0, label %L5 [
    i32 1, label %L2
    i32 2, label %L3
    i32 5, label %L4
  ]
L2:
  br label %L3
L3:
  ret i32 10
L4:
  ret i32 20
L5:
  ret i32 30
L1:
  unreachable
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  switch i32 %t0, label %L3 [
    i32 4, label %L2
  ]
L2:
  ret i32 7
L3:
  ret i32 8
L1:
  unreachable
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  switch i32 %t0, label %L3 [
    i32 4, label %L2
  ]
L2:
  ret i32 7
L3:
  ret i32 8
L1:
  unreachable
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v11 = alloca i32, align 4
  %v13 = alloca i32, align 4
  %v14 = alloca [1 x i8], align 1
  %v16 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v11, align 4
  store i32 0, ptr %v13, align 4
  %t0 = load i32, ptr %v11, align 4
  switch i32 %t0, label %L6 [
    i32 1, label %L2
    i32 2, label %L3
    i32 3, label %L4
    i32 4, label %L5
  ]
L2:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v14, ptr align 1 %m0, i64 1, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %v14, i32 1)
  %t2 = call i32 @"lambda.0"(ptr %v14, i32 5)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"lambda.0"(ptr %v14, i32 9)
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v13, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v13, align 4
  br label %L3
L3:
  br label %L4
L4:
  %t8 = load i32, ptr %v13, align 4
  %t9 = add nsw i32 %t8, 100
  store i32 %t9, ptr %v13, align 4
  br label %L1
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v16, ptr align 1 %m1, i64 1, i1 false)
  %t10 = call i32 @"lambda.2"(ptr %v16, i32 4)
  %t11 = call i32 @"lambda.3"(ptr %v16, i32 5)
  %t12 = add nsw i32 %t10, %t11
  %t13 = load i32, ptr %v13, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v13, align 4
  br label %L1
L6:
  store i32 1, ptr %v13, align 4
  %t15 = load i32, ptr %v11, align 4
  switch i32 %t15, label %L10 [
    i32 9, label %L8
    i32 10, label %L9
  ]
L8:
  store i32 2, ptr %v13, align 4
  br label %L9
L9:
  %t16 = load i32, ptr %v13, align 4
  %t17 = add nsw i32 %t16, 5
  store i32 %t17, ptr %v13, align 4
  br label %L7
L10:
  %t18 = load i32, ptr %v13, align 4
  %t19 = add nsw i32 %t18, 50
  store i32 %t19, ptr %v13, align 4
  br label %L7
L7:
  br label %L1
L1:
  %t20 = load i32, ptr %v13, align 4
  ret i32 %t20
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca i32, align 4
  store i32 0, ptr %v19, align 4
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  %t1 = icmp ne i32 %t0, 160
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v19, align 4
  %t3 = or i32 %t2, 1
  store i32 %t3, ptr %v19, align 4
  br label %L2
L2:
  %t4 = call i32 @"?f@@YAHH@Z"(i32 3)
  %t5 = icmp ne i32 %t4, 100
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v19, align 4
  %t7 = or i32 %t6, 2
  store i32 %t7, ptr %v19, align 4
  br label %L4
L4:
  %t8 = call i32 @"?f@@YAHH@Z"(i32 4)
  %t9 = icmp ne i32 %t8, 15
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v19, align 4
  %t11 = or i32 %t10, 4
  store i32 %t11, ptr %v19, align 4
  br label %L6
L6:
  %t12 = call i32 @"?f@@YAHH@Z"(i32 9)
  %t13 = icmp ne i32 %t12, 7
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr %v19, align 4
  %t15 = or i32 %t14, 8
  store i32 %t15, ptr %v19, align 4
  br label %L8
L8:
  %t16 = call i32 @"?f@@YAHH@Z"(i32 10)
  %t17 = icmp ne i32 %t16, 6
  br i1 %t17, label %L9, label %L10
L9:
  %t18 = load i32, ptr %v19, align 4
  %t19 = or i32 %t18, 16
  store i32 %t19, ptr %v19, align 4
  br label %L10
L10:
  %t20 = call i32 @"?f@@YAHH@Z"(i32 70)
  %t21 = icmp ne i32 %t20, 51
  br i1 %t21, label %L11, label %L12
L11:
  %t22 = load i32, ptr %v19, align 4
  %t23 = or i32 %t22, 32
  store i32 %t23, ptr %v19, align 4
  br label %L12
L12:
  %t24 = load i32, ptr %v19, align 4
  ret i32 %t24
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


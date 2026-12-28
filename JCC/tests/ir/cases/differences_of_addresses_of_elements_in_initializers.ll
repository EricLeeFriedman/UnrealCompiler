target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?items@@3PAHA" = dso_local global [5 x i32] zeroinitializer, align 16

@"?rows@@3PAURow@@A" = dso_local global [36 x i8] zeroinitializer, align 16

@"?grid@@3PAY03HA" = dso_local global [48 x i8] zeroinitializer, align 16

@"?numbers@@3_JA" = dso_local global i64 3, align 8

@"?back@@3_JA" = dso_local global i64 18446744073709551613, align 8

@"?objects@@3HA" = dso_local global i32 2, align 4

@"?lines@@3HA" = dso_local global i32 2, align 4

@"?bytes@@3JA" = dso_local global i32 12, align 4

@"?halves@@3JA" = dso_local global i32 6, align 4

@"?span@@3USpan@@A" = dso_local global <{ ptr, [8 x i8] }> <{ ptr getelementptr (i8, ptr @"?items@@3PAHA", i64 4), [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?past@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?items@@3PAHA", i64 8) }>, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t4
  %t6 = call i32 @"?length@@YAHPEBH0@Z"(ptr %t5, ptr %t2)
  store i32 %t6, ptr @"?counted@@3HA", align 4
  ret void
}

@"?counted@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  %t3 = call ptr @"?next@@YAPEBHPEBH@Z"(ptr %t2)
  store ptr %t3, ptr @"?second@@3PEBHEB", align 8
  ret void
}

@"?second@@3PEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i64, ptr @"?numbers@@3_JA", align 8
  %t1 = load i64, ptr @"?back@@3_JA", align 8
  %t2 = sext i32 2 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = add nsw i64 %t0, %t3
  %t5 = load i32, ptr @"?objects@@3HA", align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = sext i32 %t6 to i64
  %t8 = add nsw i64 %t4, %t7
  %t9 = load i32, ptr @"?lines@@3HA", align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = sext i32 %t10 to i64
  %t12 = add nsw i64 %t8, %t11
  %t13 = load i32, ptr @"?bytes@@3JA", align 4
  %t14 = mul nsw i32 %t13, 10000
  %t15 = sext i32 %t14 to i64
  %t16 = add nsw i64 %t12, %t15
  %t17 = load i32, ptr @"?halves@@3JA", align 4
  %t18 = mul nsw i32 %t17, 1000000
  %t19 = sext i32 %t18 to i64
  %t20 = add nsw i64 %t16, %t19
  %t21 = load i64, ptr @"static.39.0", align 8
  %t22 = sext i32 100000000 to i64
  %t23 = mul nsw i64 %t21, %t22
  %t24 = add nsw i64 %t20, %t23
  %t25 = trunc i64 %t24 to i32
  %t26 = getelementptr inbounds i8, ptr @"?span@@3USpan@@A", i64 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = add nsw i32 %t25, %t28
  %t30 = load ptr, ptr @"?past@@3PEAHEA", align 8
  %t31 = ptrtoint ptr %t30 to i64
  %t32 = ptrtoint ptr @"?items@@3PAHA" to i64
  %t33 = sub i64 %t31, %t32
  %t34 = sdiv exact i64 %t33, 4
  %t35 = trunc i64 %t34 to i32
  %t36 = add nsw i32 %t29, %t35
  %t37 = load ptr, ptr @"?span@@3USpan@@A", align 8
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t39
  %t41 = icmp eq ptr %t37, %t40
  %t42 = zext i1 %t41 to i32
  %t43 = add nsw i32 %t36, %t42
  %t44 = load i32, ptr @"?counted@@3HA", align 4
  %t45 = mul nsw i32 %t44, 10
  %t46 = add nsw i32 %t43, %t45
  %t47 = load ptr, ptr @"?second@@3PEBHEB", align 8
  %t48 = ptrtoint ptr %t47 to i64
  %t49 = ptrtoint ptr @"?items@@3PAHA" to i64
  %t50 = sub i64 %t48, %t49
  %t51 = sdiv exact i64 %t50, 4
  %t52 = trunc i64 %t51 to i32
  %t53 = add nsw i32 %t46, %t52
  ret i32 %t53
}

define linkonce_odr dso_local i32 @"?length@@YAHPEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  store i32 0, ptr %v33, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %v30, align 8
  %t4 = mul i64 1, 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  store ptr %t5, ptr %v30, align 8
  %t6 = load i32, ptr %v33, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v33, align 4
  br label %L1
L3:
  %t8 = load i32, ptr %v33, align 4
  ret i32 %t8
}

$"?length@@YAHPEBH0@Z" = comdat any

define linkonce_odr dso_local ptr @"?next@@YAPEBHPEBH@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = mul i64 1, 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  store ptr %t2, ptr %v34, align 8
  %t3 = load ptr, ptr %v34, align 8
  ret ptr %t3
}

$"?next@@YAPEBHPEBH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.39.0" = internal global i64 2, align 8


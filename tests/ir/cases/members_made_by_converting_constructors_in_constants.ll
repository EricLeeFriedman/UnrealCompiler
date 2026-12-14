target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?set_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?dd@@3UD@@A" = dso_local global [8 x i8] c"\00\00\00\00\05\00\00\00", align 4

@"?ee@@3UE@@A" = dso_local global [2 x i8] c"\01\00", align 1

@"?d2@@3UD@@A" = dso_local global [8 x i8] c"\00\00\00\00\05\00\00\00", align 4

define dso_local i32 @"?set_early@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i8
  store i8 %t0, ptr @"?dd@@3UD@@A", align 1
  %t1 = getelementptr inbounds i8, ptr @"?dd@@3UD@@A", i64 4
  store i32 9, ptr %t1, align 4
  %t2 = zext i1 false to i8
  store i8 %t2, ptr @"?ee@@3UE@@A", align 1
  %t3 = getelementptr inbounds i8, ptr @"?ee@@3UE@@A", i64 1
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr @"?d2@@3UD@@A", i64 4
  store i32 4, ptr %t5, align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.33.0", i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr @"?early@@3HA", align 4
  %t4 = mul nsw i32 %t3, 1000000
  %t5 = load i8, ptr @"?dd@@3UD@@A", align 1
  %t6 = trunc i8 %t5 to i1
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 100000
  %t9 = add nsw i32 %t4, %t8
  %t10 = getelementptr inbounds i8, ptr @"?dd@@3UD@@A", i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t9, %t12
  %t14 = load i8, ptr @"?ee@@3UE@@A", align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t13, %t17
  %t19 = getelementptr inbounds i8, ptr @"?ee@@3UE@@A", i64 1
  %t20 = load i8, ptr %t19, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 %t22, 100
  %t24 = add nsw i32 %t18, %t23
  %t25 = getelementptr inbounds i8, ptr @"?d2@@3UD@@A", i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t24, %t27
  %t29 = getelementptr inbounds i8, ptr @"static.33.0", i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t28, %t30
  %t32 = load i8, ptr @"static.34.0", align 1
  %t33 = trunc i8 %t32 to i1
  %t34 = zext i1 %t33 to i32
  %t35 = add nsw i32 %t31, %t34
  ret i32 %t35
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.33.0" = internal global [8 x i8] c"\00\00\00\00\05\00\00\00", align 4

@"static.34.0" = internal global [2 x i8] c"\01\00", align 1


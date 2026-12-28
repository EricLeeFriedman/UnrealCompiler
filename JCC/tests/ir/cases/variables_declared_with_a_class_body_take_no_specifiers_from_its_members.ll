target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?GWithConstant@@3UWithConstant@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?GWithInline@@3UWithInline@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?GWithPerThread@@3UWithPerThread@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?GWithStatic@@3UWithStatic@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?GWithConstructor@@3UWithConstructor@@A" = dso_local global [4 x i8] c"\06\00\00\00", align 4

@"?GWithDestructor@@3UWithDestructor@@A" = dso_local global [4 x i8] c"\00\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?Mine@WithPerThread@@2HA" = dso_local thread_local global i32 1, align 4

@"?Total@WithStatic@@2HA" = dso_local global i32 3, align 4

define dso_local i32 @"?Bump@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v44, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Bump@@YAHPEAH@Z"(ptr @"?GWithConstant@@3UWithConstant@@A")
  %t1 = call i32 @"?Bump@@YAHPEAH@Z"(ptr @"?GWithPerThread@@3UWithPerThread@@A")
  %t2 = call i32 @"?Bump@@YAHPEAH@Z"(ptr @"?GWithDestructor@@3UWithDestructor@@A")
  %t3 = load i32, ptr @"?GWithConstant@@3UWithConstant@@A", align 4
  %t4 = load i32, ptr @"?GWithInline@@3UWithInline@@A", align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr @"?GWithPerThread@@3UWithPerThread@@A", align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr @"?GWithStatic@@3UWithStatic@@A", align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr @"?GWithConstructor@@3UWithConstructor@@A", align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = load i32, ptr @"?GWithDestructor@@3UWithDestructor@@A", align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = add nsw i32 %t13, 4
  %t15 = load i32, ptr @"?Shared@WithInline@@2HA", align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = load i32, ptr @"?Mine@WithPerThread@@2HA", align 4
  %t18 = add nsw i32 %t16, %t17
  %t19 = load i32, ptr @"?Total@WithStatic@@2HA", align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = add nsw i32 10, 0
  %t22 = add nsw i32 %t21, 10
  %t23 = add nsw i32 %t22, 0
  %t24 = add nsw i32 %t23, 6
  %t25 = add nsw i32 %t24, 10
  %t26 = add nsw i32 %t25, 4
  %t27 = add nsw i32 %t26, 2
  %t28 = add nsw i32 %t27, 1
  %t29 = add nsw i32 %t28, 3
  %t30 = icmp eq i32 %t20, %t29
  br i1 %t30, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t31 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t31
}

define internal void @"static.end.0"() {
L0:
  call void @"??1WithDestructor@@QEAA@XZ"(ptr @"?GWithDestructor@@3UWithDestructor@@A")
  ret void
}

define linkonce_odr dso_local void @"??1WithDestructor@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 1
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1WithDestructor@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

$"?Shared@WithInline@@2HA" = comdat any

@"?Shared@WithInline@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4


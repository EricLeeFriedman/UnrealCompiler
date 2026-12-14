target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store ptr @"??_7Channel@@6B@", ptr @"?FooObject@@3UChannel@@A", align 8
  ret void
}

@"?FooObject@@3UChannel@@A" = dso_local global [24 x i8] zeroinitializer, align 8

@"?Foo@@3AEAUChannel@@EA" = dso_local constant ptr @"?FooObject@@3UChannel@@A", align 8

define internal void @"global.init.1"() {
L0:
  store i32 3, ptr @"?H@@3UHalf@@A", align 4
  ret void
}

@"?H@@3UHalf@@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?W@@3UWhole@@A" = dso_local global <{ ptr, [8 x i8] }> <{ ptr @"??_7Whole@@6B@", [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca i32, align 4
  store i32 0, ptr %v29, align 4
  %t0 = load ptr, ptr @"?Foo@@3AEAUChannel@@EA", align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = icmp eq i32 %t4, 7
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = getelementptr inbounds i8, ptr @"?FooObject@@3UChannel@@A", i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = icmp eq ptr %t7, null
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = getelementptr inbounds i8, ptr @"?FooObject@@3UChannel@@A", i64 16
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp eq i32 %t11, 0
  br label %L4
L4:
  %t13 = phi i1 [ false, %L2 ], [ %t12, %L3 ]
  br i1 %t13, label %L5, label %L6
L5:
  %t14 = load i32, ptr %v29, align 4
  %t15 = or i32 %t14, 1
  store i32 %t15, ptr %v29, align 4
  br label %L6
L6:
  %t16 = load i32, ptr @"?H@@3UHalf@@A", align 4
  %t17 = icmp eq i32 %t16, 3
  br i1 %t17, label %L7, label %L8
L7:
  %t18 = getelementptr inbounds i8, ptr @"?H@@3UHalf@@A", i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = icmp eq i32 %t19, 0
  br label %L8
L8:
  %t21 = phi i1 [ false, %L6 ], [ %t20, %L7 ]
  br i1 %t21, label %L9, label %L10
L9:
  %t22 = load i32, ptr %v29, align 4
  %t23 = or i32 %t22, 2
  store i32 %t23, ptr %v29, align 4
  br label %L10
L10:
  %t24 = load ptr, ptr @"?W@@3UWhole@@A", align 8
  %t25 = getelementptr inbounds ptr, ptr %t24, i64 0
  %t26 = load ptr, ptr %t25, align 8
  %t27 = call i32 %t26(ptr @"?W@@3UWhole@@A")
  %t28 = icmp eq i32 %t27, 1
  br i1 %t28, label %L11, label %L12
L11:
  %t29 = getelementptr inbounds i8, ptr @"?W@@3UWhole@@A", i64 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = icmp eq i32 %t30, 4
  br label %L12
L12:
  %t32 = phi i1 [ false, %L10 ], [ %t31, %L11 ]
  br i1 %t32, label %L13, label %L14
L13:
  %t33 = load i32, ptr %v29, align 4
  %t34 = or i32 %t33, 4
  store i32 %t34, ptr %v29, align 4
  br label %L14
L14:
  %t35 = load i32, ptr %v29, align 4
  ret i32 %t35
}

@"??_7Channel@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Toggle@Channel@@UEAAHXZ"], comdat, align 8

$"??_7Channel@@6B@" = comdat any

@"??_7Whole@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@Whole@@UEAAHXZ"], comdat, align 8

$"??_7Whole@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?Toggle@Channel@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?Toggle@Channel@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Whole@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@Whole@@UEAAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


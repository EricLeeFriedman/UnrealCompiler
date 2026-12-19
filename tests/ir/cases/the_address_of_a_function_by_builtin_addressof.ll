target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0T@@QEAA@XZ"(ptr @"?tt@T@@2U1@A")
  ret void
}

@"?tt@T@@2U1@A" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0T@@QEAA@XZ"(ptr @"?t@@3UT@@A")
  ret void
}

@"?t@@3UT@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local void @"?baz@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  store i32 0, ptr %v25, align 4
  %t0 = icmp eq ptr @"?tt@T@@2U1@A", @"?t@@3UT@@A"
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v25, align 4
  %t2 = or i32 %t1, 1
  store i32 %t2, ptr %v25, align 4
  br label %L2
L2:
  %t3 = call ptr @"??$addressof@UT@@@@YAPEAUT@@AEAU0@@Z"(ptr @"?tt@T@@2U1@A")
  %t4 = call ptr @"??$addressof@UT@@@@YAPEAUT@@AEAU0@@Z"(ptr @"?t@@3UT@@A")
  %t5 = icmp eq ptr %t3, %t4
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v25, align 4
  %t7 = or i32 %t6, 2
  store i32 %t7, ptr %v25, align 4
  br label %L4
L4:
  %t8 = call ptr @"??IT@@QEBAPEAU0@XZ"(ptr @"?tt@T@@2U1@A")
  %t9 = call ptr @"??IT@@QEBAPEAU0@XZ"(ptr @"?t@@3UT@@A")
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L5, label %L6
L5:
  %t11 = load i32, ptr %v25, align 4
  %t12 = or i32 %t11, 4
  store i32 %t12, ptr %v25, align 4
  br label %L6
L6:
  %t13 = icmp ne ptr @"?baz@@YAXXZ", @"?baz@@YAXXZ"
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr %v25, align 4
  %t15 = or i32 %t14, 8
  store i32 %t15, ptr %v25, align 4
  br label %L8
L8:
  %t16 = call ptr @"??$addressof@$$A6AXXZ@@YAP6AXXZA6AXXZ@Z"(ptr @"?baz@@YAXXZ")
  %t17 = icmp ne ptr %t16, @"?baz@@YAXXZ"
  br i1 %t17, label %L9, label %L10
L9:
  %t18 = load i32, ptr %v25, align 4
  %t19 = or i32 %t18, 16
  store i32 %t19, ptr %v25, align 4
  br label %L10
L10:
  %t20 = load i32, ptr %v25, align 4
  %t21 = add nsw i32 %t20, 7
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??$addressof@UT@@@@YAPEAUT@@AEAU0@@Z"(ptr @"?tt@T@@2U1@A")
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$addressof@UT@@@@YAPEAUT@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$addressof@UT@@@@YAPEAUT@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??IT@@QEBAPEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??IT@@QEBAPEAU0@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$addressof@$$A6AXXZ@@YAP6AXXZA6AXXZ@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$addressof@$$A6AXXZ@@YAP6AXXZA6AXXZ@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


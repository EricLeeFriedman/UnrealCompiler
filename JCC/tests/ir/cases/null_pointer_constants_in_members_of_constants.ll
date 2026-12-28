target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?set_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?flags@@3UFlagsMap@@A" = dso_local global [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?plain@@3UPlain@@A" = dso_local global [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?set_early@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?flags@@3UFlagsMap@@A", i64 8
  store i32 8, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?plain@@3UPlain@@A", i64 16
  store i32 9, ptr %t1, align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = getelementptr inbounds i8, ptr @"?flags@@3UFlagsMap@@A", i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  %t6 = getelementptr inbounds i8, ptr @"?plain@@3UPlain@@A", i64 16
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = call ptr @"?held@Mutex@@QEBAPEAXXZ"(ptr @"?flags@@3UFlagsMap@@A")
  %t11 = icmp eq ptr %t10, null
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t9, %t12
  %t14 = getelementptr inbounds i8, ptr @"?plain@@3UPlain@@A", i64 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = icmp eq ptr %t15, null
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t13, %t17
  ret i32 %t18
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Mutex@@QEAA@XZ"(ptr @"?flags@@3UFlagsMap@@A")
  ret void
}

define linkonce_odr dso_local ptr @"?held@Mutex@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?held@Mutex@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local void @"??1Mutex@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Mutex@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)


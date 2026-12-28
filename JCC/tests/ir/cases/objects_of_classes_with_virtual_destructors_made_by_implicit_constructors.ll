target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?profiler@@3UDerived@@A" = internal global <{ ptr, [8 x i8] }> <{ ptr @"??_7Derived@@6B@", [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0WithCtor@@QEAA@XZ"(ptr @"?counted@@3UWithCtor@@A")
  %t1 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?counted@@3UWithCtor@@A" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?profiler@@3UDerived@@A", align 8
  %t1 = getelementptr inbounds ptr, ptr %t0, i64 1
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr @"?profiler@@3UDerived@@A")
  %t4 = mul nsw i32 %t3, 10
  %t5 = getelementptr inbounds i8, ptr @"?profiler@@3UDerived@@A", i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = getelementptr inbounds i8, ptr @"?counted@@3UWithCtor@@A", i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr @"?counted@@3UWithCtor@@A", align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 1
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr @"?counted@@3UWithCtor@@A")
  %t10 = add nsw i32 %t5, %t9
  %t11 = load i32, ptr @"?ended@@3HA", align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Derived@@UEAA@XZ"(ptr @"?profiler@@3UDerived@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1WithCtor@@UEAA@XZ"(ptr @"?counted@@3UWithCtor@@A")
  ret void
}

define linkonce_odr dso_local ptr @"??0WithCtor@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  store ptr @"??_7WithCtor@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 7, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0WithCtor@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Derived@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Derived@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1Base@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??1Derived@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1WithCtor@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7WithCtor@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1Base@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??1WithCtor@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?ended@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GDerived@@UEAAPEAXI@Z", ptr @"?tag@Derived@@UEAAHXZ"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z", ptr @"?tag@Base@@UEAAHXZ"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7WithCtor@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GWithCtor@@UEAAPEAXI@Z", ptr @"?tag@Base@@UEAAHXZ"], comdat, align 8

$"??_7WithCtor@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Derived@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDerived@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GWithCtor@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1WithCtor@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GWithCtor@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?tag@Derived@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?tag@Derived@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?tag@Base@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?tag@Base@@UEAAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)


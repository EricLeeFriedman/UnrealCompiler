target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Category@@QEAA@PEBDH@Z"(ptr @"?LogThing@@3UCategory@@A", ptr @.str.0, i32 3)
  ret void
}

@"?LogThing@@3UCategory@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Owned@@QEAA@XZ"(ptr @"?Holder@@3UOwned@@A")
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?Holder@@3UOwned@@A" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @"?compute@@YAHXZ"()
  store i32 %t0, ptr @"?Number@@3HA", align 4
  ret void
}

@"?Number@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"??0Category@@QEAA@PEBDH@Z"(ptr @"?Another@@3UCategory@@A", ptr @.str.1, i32 5)
  ret void
}

@"?Another@@3UCategory@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?compute@@YAHXZ"() {
L0:
  %t0 = call ptr @"?log@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 40, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?LogThing@@3UCategory@@A", align 4
  %t1 = load i32, ptr @"?Another@@3UCategory@@A", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr @"?Holder@@3UOwned@@A", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  %t8 = load i32, ptr @"?Number@@3HA", align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call ptr @"?log@@YAAEAHXZ"()
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100000
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Owned@@QEAA@XZ"(ptr @"?Holder@@3UOwned@@A")
  ret void
}

define linkonce_odr dso_local ptr @"??0Category@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v17, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load i32, ptr %v18, align 4
  %t6 = call ptr @"?log@@YAAEAHXZ"()
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Category@@QEAA@PEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Owned@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 7, ptr %t2, align 4
  store ptr %t2, ptr %t1, align 8
  %t3 = call ptr @"?log@@YAAEAHXZ"()
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Owned@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?log@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??log@@YAAEAHXZ@4HA"
}

$"?log@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Owned@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??3@YAXPEAX_K@Z"(ptr %t1, i64 4)
  br label %L3
L3:
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Owned@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [6 x i8] c"Thing\00", align 1

@.str.1 = private unnamed_addr constant [6 x i8] c"Other\00", align 1

$"?n@?1??log@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??log@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4


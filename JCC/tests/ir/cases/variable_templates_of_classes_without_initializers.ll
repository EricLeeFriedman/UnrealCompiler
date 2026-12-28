target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

@"?gone@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0N@@QEAA@XZ"(ptr @"??$n@H@@3UN@@A")
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"??$n@H@@3UN@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"??$n@H@@3UN@@A", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr @"??$n@PEAD@@3UN@@A", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"??$n@J@@3UN@@A", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr @"?made@@3HA", align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"??$v@PEAF@@3HA", align 4
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr @"??$v@H@@3HA", align 4
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define internal void @"static.end.0"() {
L0:
  call void @"??1N@@QEAA@XZ"(ptr @"??$n@H@@3UN@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1N@@QEAA@XZ"(ptr @"??$n@PEAD@@3UN@@A")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1N@@QEAA@XZ"(ptr @"??$n@J@@3UN@@A")
  ret void
}

define linkonce_odr dso_local ptr @"??0N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1N@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$n@PEAD@@3UN@@A@@YAXXZ", ptr @"??$n@PEAD@@3UN@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$n@J@@3UN@@A@@YAXXZ", ptr @"??$n@J@@3UN@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [2 x ptr] [ptr @"??$n@PEAD@@3UN@@A", ptr @"??$n@J@@3UN@@A"], section "llvm.metadata"

declare dso_local i32 @atexit(ptr)

define linkonce_odr dso_local void @"??__E?$n@PEAD@@3UN@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0N@@QEAA@XZ"(ptr @"??$n@PEAD@@3UN@@A")
  %t1 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

$"??__E?$n@PEAD@@3UN@@A@@YAXXZ" = comdat any

$"??$n@PEAD@@3UN@@A" = comdat any

@"??$n@PEAD@@3UN@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?$n@J@@3UN@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0N@@QEAA@XZ"(ptr @"??$n@J@@3UN@@A")
  %t1 = call i32 @atexit(ptr @"static.end.2")
  ret void
}

$"??__E?$n@J@@3UN@@A@@YAXXZ" = comdat any

$"??$n@J@@3UN@@A" = comdat any

@"??$n@J@@3UN@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??$v@PEAF@@3HA" = comdat any

@"??$v@PEAF@@3HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"??$v@H@@3HA" = comdat any

@"??$v@H@@3HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4


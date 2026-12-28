target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

@"??$vt@D@@3HA" = dso_local global [4 x i8] c"\02\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr @"??$vt@J@@3UC@@A", i32 5)
  ret void
}

@"??$vt@J@@3UC@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"??$vt@F@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"??$st@D@@3HA" = dso_local global [4 x i8] c"\04\00\00\00", align 4

@"??$ct@D@@3HB" = dso_local constant [4 x i8] c"\06\00\00\00", align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr @"??$ot@H@@3UC@@A", i32 7)
  ret void
}

@"??$ot@H@@3UC@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?made@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v15, align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?made@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Name@@QEAA@H@Z"(ptr @"?NAME_A@@3UName@@B", i32 3)
  ret void
}

@"?NAME_A@@3UName@@B" = internal global [4 x i8] zeroinitializer, align 4

define linkonce_odr dso_local void @"??__ENAME_B@@3UName@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0Name@@QEAA@H@Z"(ptr @"?NAME_B@@3UName@@A", i32 4)
  ret void
}

$"??__ENAME_B@@3UName@@A@@YAXXZ" = comdat any

$"?NAME_B@@3UName@@A" = comdat any

@"?NAME_B@@3UName@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?counter@@3HA" = comdat any

@"?counter@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define linkonce_odr dso_local void @"??__Ecomputed@@3HA@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?NAME_A@@3UName@@B", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?computed@@3HA", align 4
  ret void
}

$"??__Ecomputed@@3HA@@YAXXZ" = comdat any

$"?computed@@3HA" = comdat any

@"?computed@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?counter@@3HA", align 4
  %t2 = load i32, ptr @"?NAME_A@@3UName@@B", align 4
  %t3 = load i32, ptr @"?NAME_B@@3UName@@A", align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr @"?computed@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr @"?counter@@3HA", align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  %t3 = mul nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Name@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__ENAME_B@@3UName@@A@@YAXXZ", ptr @"?NAME_B@@3UName@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__Ecomputed@@3HA@@YAXXZ", ptr @"?computed@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [2 x ptr] [ptr @"?NAME_B@@3UName@@A", ptr @"?computed@@3HA"], section "llvm.metadata"


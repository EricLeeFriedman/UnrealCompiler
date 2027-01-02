target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?order@@3HA" = dso_local global i32 1, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr @"?plain@@3UA@@A", i32 2)
  ret void
}

@"?plain@@3UA@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr @"?early@@3UA@@A", i32 3)
  ret void
}

@"?early@@3UA@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?order@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10000
  %t2 = load i32, ptr @"?plain@@3UA@@A", align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?early@@3UA@@A", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?order@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v15, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr @"?order@@3HA", align 4
  %t6 = load i32, ptr @"?order@@3HA", align 4
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

define internal void @"global.init.ordered.400"() {
L0:
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }, { i32, ptr, ptr } { i32 400, ptr @"global.init.ordered.400", ptr null }]


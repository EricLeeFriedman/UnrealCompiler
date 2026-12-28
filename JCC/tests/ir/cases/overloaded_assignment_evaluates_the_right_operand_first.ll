target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?last@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr @"?a@@3UA@@A", i32 0)
  ret void
}

@"?a@@3UA@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?note@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = load i32, ptr @"?last@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  store i32 1000, ptr @"?last@@3HA", align 4
  br label %L3
L2:
  %t3 = load i32, ptr %v12, align 4
  store i32 %t3, ptr @"?last@@3HA", align 4
  br label %L3
L3:
  %t4 = load i32, ptr %v12, align 4
  ret i32 %t4
}

define dso_local ptr @"?aref@@YAAEAUA@@H@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = call i32 @"?note@@YAHH@Z"(i32 %t0)
  ret ptr @"?a@@3UA@@A"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr @"?last@@3HA", align 4
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = call ptr @"?aref@@YAAEAUA@@H@Z"(i32 2)
  %t2 = call ptr @"??4A@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %m0)
  %t3 = call i32 @"?note@@YAHH@Z"(i32 3)
  %t4 = call ptr @"?aref@@YAAEAUA@@H@Z"(i32 4)
  %t5 = call ptr @"??YA@@QEAAAEAU0@H@Z"(ptr %t4, i32 %t3)
  %t6 = load i32, ptr @"?last@@3HA", align 4
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  %t3 = call i32 @"?note@@YAHH@Z"(i32 %t2)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4A@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??4A@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??YA@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??YA@@QEAAAEAU0@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


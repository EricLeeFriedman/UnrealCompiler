target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Count@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Reg@@QEAA@H@Z"(ptr @"?i1@@3UI@@A", i32 5)
  ret void
}

@"?i1@@3UI@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Reg@@QEAA@H@Z"(ptr @"?mm@@3UMm@@A", i32 2)
  ret void
}

@"?mm@@3UMm@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0Reg@@QEAA@XZ"(ptr @"?mb@@3UMb@@A")
  ret void
}

@"?mb@@3UMb@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"??0Reg@@QEAA@XZ"(ptr @"?arr@@3UArr@@A")
  %t1 = getelementptr inbounds i8, ptr @"?arr@@3UArr@@A", i64 4
  %t2 = call ptr @"??0Reg@@QEAA@XZ"(ptr %t1)
  ret void
}

@"?arr@@3UArr@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  %t0 = call i32 @"?f@@YAHXZ"()
  store i32 %t0, ptr @"?fd@@3UFd@@A", align 4
  ret void
}

@"?fd@@3UFd@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.5"() {
L0:
  store i32 0, ptr @"?td@@3UTd@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?td@@3UTd@@A", i64 4
  %t1 = call ptr @"??0Reg@@QEAA@XZ"(ptr %t0)
  ret void
}

@"?td@@3UTd@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Count@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?Count@@3HA", align 4
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Count@@3HA", align 4
  %t1 = icmp eq i32 %t0, 7
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0Reg@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load i32, ptr @"?Count@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Count@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Reg@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Reg@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load i32, ptr @"?Count@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Count@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Reg@@QEAA@XZ" = comdat any

@llvm.global_ctors = appending global [6 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.1", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.2", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.3", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.4", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.5", ptr null }]


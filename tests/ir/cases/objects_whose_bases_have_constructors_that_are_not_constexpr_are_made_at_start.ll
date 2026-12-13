target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Count@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Reg@@QEAA@XZ"(ptr @"?d1@@3UD1@@A")
  ret void
}

@"?d1@@3UD1@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Reg@@QEAA@XZ"(ptr @"?d2@@3UD2@@A")
  %t1 = getelementptr inbounds i8, ptr @"?d2@@3UD2@@A", i64 4
  store i32 2, ptr %t1, align 4
  ret void
}

@"?d2@@3UD2@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0Reg@@QEAA@XZ"(ptr @"?m1@@3UM@@A")
  ret void
}

@"?m1@@3UM@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"??0T@@QEAA@XZ"(ptr @"?d3@@3UD3@@A")
  ret void
}

@"?d3@@3UD3@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  %t0 = call ptr @"??0E@@QEAA@XZ"(ptr @"?d4@@3UD4@@A")
  store i32 5, ptr @"?d4@@3UD4@@A", align 4
  ret void
}

@"?d4@@3UD4@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.5"() {
L0:
  %t0 = call ptr @"??0?$TT@H@@QEAA@XZ"(ptr @"?d5@@3UD5@@A")
  store i32 6, ptr @"?d5@@3UD5@@A", align 4
  ret void
}

@"?d5@@3UD5@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Count@@3HA", align 4
  %t1 = icmp eq i32 %t0, 5
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr @"?d1@@3UD1@@A", align 4
  %t3 = icmp eq i32 %t2, 1
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = getelementptr inbounds i8, ptr @"?d2@@3UD2@@A", i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp eq i32 %t6, 2
  br label %L4
L4:
  %t8 = phi i1 [ false, %L2 ], [ %t7, %L3 ]
  br i1 %t8, label %L5, label %L6
L5:
  %t9 = load i32, ptr @"?d3@@3UD3@@A", align 4
  %t10 = icmp eq i32 %t9, 2
  br label %L6
L6:
  %t11 = phi i1 [ false, %L4 ], [ %t10, %L5 ]
  br i1 %t11, label %L7, label %L8
L7:
  %t12 = load i32, ptr @"?d4@@3UD4@@A", align 4
  %t13 = icmp eq i32 %t12, 5
  br label %L8
L8:
  %t14 = phi i1 [ false, %L6 ], [ %t13, %L7 ]
  br i1 %t14, label %L9, label %L10
L9:
  %t15 = load i32, ptr @"?d5@@3UD5@@A", align 4
  %t16 = icmp eq i32 %t15, 6
  br label %L10
L10:
  %t17 = phi i1 [ false, %L8 ], [ %t16, %L9 ]
  br i1 %t17, label %L11, label %L12
L11:
  br label %L13
L12:
  br label %L13
L13:
  %t18 = phi i32 [ 0, %L11 ], [ 1, %L12 ]
  ret i32 %t18
}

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

define linkonce_odr dso_local ptr @"??0T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?Count@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Count@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TT@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?Count@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Count@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$TT@H@@QEAA@XZ" = comdat any

@llvm.global_ctors = appending global [6 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.1", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.2", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.3", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.4", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.5", ptr null }]


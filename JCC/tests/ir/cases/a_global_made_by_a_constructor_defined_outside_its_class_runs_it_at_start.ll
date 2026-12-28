target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

@"?storage@@3HA" = internal global i32 5, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Holder@@QEAA@XZ"(ptr @"?G@@3UHolder@@A")
  ret void
}

@"?G@@3UHolder@@A" = dso_local global [8 x i8] zeroinitializer, align 8

@"?P@@3UPlain@@A" = dso_local global [4 x i8] c"\00\00\00\00", align 4

define dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"?storage@@3HA", ptr %t1, align 8
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?G@@3UHolder@@A", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?P@@3UPlain@@A", align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counter@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v20 = alloca i32, align 4
  %t0 = call i32 @"??RS@@QEAAHXZ"(ptr %m0)
  store i32 %t0, ptr %v20, align 4
  call void @"??ET@@QEAAXH@Z"(ptr %m1, i32 0)
  %t1 = load i32, ptr %v20, align 4
  %t2 = load i32, ptr @"?counter@@3HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??RS@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"??RS@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??ET@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"?counter@@3HA", align 4
  ret void
}

$"??ET@@QEAAXH@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v31)
  %t1 = call ptr @"??0?$D@H@@QEAA@XZ"(ptr %v32)
  %t2 = call ptr @"??0?$E@H@@QEAA@XZ"(ptr %v33)
  %t3 = load i32, ptr @"?made@@3HA", align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?foo@A@@QEAAHXZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$D@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?foo@?$D@H@@QEAAHXZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$D@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$E@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$E@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?foo@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?made@@3HA", align 4
  ret i32 7
}

$"?foo@A@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?foo@?$D@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?made@@3HA", align 4
  ret i32 1
}

$"?foo@?$D@H@@QEAAHXZ" = comdat any


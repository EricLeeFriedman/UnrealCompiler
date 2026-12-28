target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [8 x i8], align 8
  store i32 0, ptr %v46, align 4
  %t0 = call ptr @"??0?$Lock@UMutex@@@@QEAA@AEAUMutex@@@Z"(ptr %v47, ptr %v46)
  call void @"??1?$Lock@UMutex@@@@QEAA@XZ"(ptr %v47)
  %t1 = load i32, ptr %v46, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0?$Lock@UMutex@@@@QEAA@AEAUMutex@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"?lock@Mutex@@QEAAXXZ"(ptr %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Lock@UMutex@@@@QEAA@AEAUMutex@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Lock@UMutex@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @"?unlock@Mutex@@QEAAXXZ"(ptr %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Lock@UMutex@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?lock@Mutex@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?lock@Mutex@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?unlock@Mutex@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?unlock@Mutex@@QEAAXXZ" = comdat any


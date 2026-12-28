target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 7, ptr %v41, align 4
  %t0 = call ptr @"??0?$Strong@UUObj@@UProv@@@@QEAA@$$T@Z"(ptr %v42, ptr null)
  %t1 = call ptr @"??0?$Strong@UUObj@@UProv@@@@QEAA@PEAUUObj@@@Z"(ptr %m0, ptr %v41)
  %t2 = call ptr @"??4?$Strong@UUObj@@UProv@@@@QEAAAEAV0@AEBV0@@Z"(ptr %v42, ptr %m0)
  %t3 = call ptr @"?Get@?$Strong@UUObj@@UProv@@@@QEBAPEAUUObj@@XZ"(ptr %v42)
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0?$Strong@UUObj@@UProv@@@@QEAA@$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Strong@UUObj@@UProv@@@@QEAA@$$T@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Strong@UUObj@@UProv@@@@QEAA@PEAUUObj@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Strong@UUObj@@UProv@@@@QEAA@PEAUUObj@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Strong@UUObj@@UProv@@@@QEAAAEAV0@AEBV0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4?$Strong@UUObj@@UProv@@@@QEAAAEAV0@AEBV0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$Strong@UUObj@@UProv@@@@QEBAPEAUUObj@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?Get@?$Strong@UUObj@@UProv@@@@QEBAPEAUUObj@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


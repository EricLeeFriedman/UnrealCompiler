target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 0, ptr %v42, align 4
  %t0 = call ptr @"??0Data@Base@@QEAA@XZ"(ptr %v43)
  %t1 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAUData@Base@@@Z"(ptr %v42, ptr %v43)
  %t2 = load i32, ptr %v42, align 4
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0Data@Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Rw@I@Base@@QEAA@I@Z"(ptr %t1, i32 5)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Data@Base@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??6@YAAEAUAr@@AEAU0@AEAUData@Base@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %v38, align 8
  call void @"?Serialize@Data@Base@@QEAAXAEAUAr@@@Z"(ptr %t0, ptr %t1)
  %t2 = load ptr, ptr %v38, align 8
  ret ptr %t2
}

$"??6@YAAEAUAr@@AEAU0@AEAUData@Base@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Rw@I@Base@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Rw@I@Base@@QEAA@I@Z" = comdat any

define linkonce_odr dso_local void @"?Serialize@Data@Base@@QEAAXAEAUAr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??$?6I@@YAAEAUAr@@AEAU0@AEAU?$Rw@I@Base@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?Serialize@Data@Base@@QEAAXAEAUAr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6I@@YAAEAUAr@@AEAU0@AEAU?$Rw@I@Base@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %v34, align 8
  call void @"?Serialize@?$Rw@I@Base@@QEAAXAEAUAr@@@Z"(ptr %t0, ptr %t1)
  %t2 = load ptr, ptr %v34, align 8
  ret ptr %t2
}

$"??$?6I@@YAAEAUAr@@AEAU0@AEAU?$Rw@I@Base@@@Z" = comdat any

define linkonce_odr dso_local void @"?Serialize@?$Rw@I@Base@@QEAAXAEAUAr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??6Ar@@QEAAAEAU0@AEAI@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?Serialize@?$Rw@I@Base@@QEAAXAEAUAr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6Ar@@QEAAAEAU0@AEAI@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??6Ar@@QEAAAEAU0@AEAI@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


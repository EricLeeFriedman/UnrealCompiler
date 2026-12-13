target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?get@@YA?AUFV@@PEAUFF@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call ptr @"??0FV@@QEAA@PEBUFF@@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v53 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  call void @"?get@@YA?AUFV@@PEAUFF@@@Z"(ptr sret([8 x i8]) align 8 %m0, ptr %v53)
  %t0 = call ptr @"??0FV@@QEAA@$$T@Z"(ptr %m1, ptr null)
  %t1 = call zeroext i1 @"??8FV@@QEBA_NAEBU0@@Z"(ptr %m0, ptr %m1)
  call void @"?get@@YA?AUFV@@PEAUFF@@@Z"(ptr sret([8 x i8]) align 8 %m2, ptr null)
  %t2 = call ptr @"??0FV@@QEAA@$$T@Z"(ptr %m3, ptr null)
  %t3 = call zeroext i1 @"??8FV@@QEBA_NAEBU0@@Z"(ptr %m2, ptr %m3)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0FV@@QEAA@PEBUFF@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FV@@QEAA@PEBUFF@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FV@@QEAA@$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0FV@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FV@@QEAA@$$T@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8FV@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t1, %t3
  ret i1 %t4
}

$"??8FV@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FV@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FV@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


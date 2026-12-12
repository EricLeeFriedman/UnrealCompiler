target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0Batch@?$List@H@@QEAA@AEAV1@_N@Z"(ptr %v36, ptr %v35, i1 zeroext true)
  call void @"??1Batch@?$List@H@@QEAA@XZ"(ptr %v36)
  %t1 = call i32 @"?Count@?$List@H@@QEBAHXZ"(ptr %v35)
  ret i32 %t1
}

define weak_odr dso_local dllexport ptr @"??0Batch@?$List@H@@QEAA@AEAV1@_N@Z"(ptr %this, ptr %a0, i1 zeroext %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v26, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load i8, ptr %v27, align 1
  %t5 = trunc i8 %t4 to i1
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v26, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  br label %L2
L2:
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Batch@?$List@H@@QEAA@AEAV1@_N@Z" = comdat any

define weak_odr dso_local dllexport void @"??1Batch@?$List@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, -1
  store i32 %t6, ptr %t4, align 4
  br label %L3
L3:
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Batch@?$List@H@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport i32 @"?Count@?$List@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Count@?$List@H@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


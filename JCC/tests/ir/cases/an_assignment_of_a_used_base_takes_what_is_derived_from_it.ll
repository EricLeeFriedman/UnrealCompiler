target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca [8 x i8], align 8
  %v36 = alloca [8 x i8], align 8
  %v37 = alloca [8 x i8], align 8
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca i32, align 4
  store i32 5, ptr %v33, align 4
  store i32 6, ptr %v34, align 4
  %t0 = call ptr @"??0SP@@QEAA@PEAH@Z"(ptr %v35, ptr %v33)
  %t1 = call ptr @"??0SP@@QEAA@PEAH@Z"(ptr %v36, ptr %v34)
  %t2 = call ptr @"??0NO@@QEAA@AEBUSP@@@Z"(ptr %v37, ptr %v36)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 %v37, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 %v37, i64 8, i1 false)
  %t3 = load ptr, ptr %v38, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v39, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 %v35, i64 8, i1 false)
  %t5 = load i32, ptr %v39, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load ptr, ptr %v38, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  call void @"??1SP@@QEAA@XZ"(ptr %v36)
  call void @"??1SP@@QEAA@XZ"(ptr %v35)
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0SP@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = call ptr @"??0SB@@QEAA@PEAH@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0SP@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0NO@@QEAA@AEBUSP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t0, ptr align 8 %t1, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0NO@@QEAA@AEBUSP@@@Z" = comdat any

define linkonce_odr dso_local void @"??1SP@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1SP@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0SB@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0SB@@QEAA@PEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


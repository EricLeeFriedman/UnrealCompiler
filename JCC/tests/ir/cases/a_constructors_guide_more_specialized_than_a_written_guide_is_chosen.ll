target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v60 = alloca [8 x i8], align 8
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca ptr, align 8
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca i32, align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v60, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v60, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call ptr @"??0?$M@JD@@QEAA@U?$IL@U?$P@$$CBJD@@@@@Z"(ptr %v61, i64 %t0)
  store ptr null, ptr %v62, align 8
  %t2 = load ptr, ptr %v62, align 8
  %t3 = call ptr @"??0?$S@J@@QEAA@PEAU?$P@$$CBJH@@@Z"(ptr %v63, ptr %t2)
  store i32 0, ptr %v64, align 4
  %t4 = call ptr @"??0?$W@$$CBH@@QEAA@PEBH@Z"(ptr %v65, ptr %v64)
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 true to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 %t9, 4
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v66, align 4
  %t12 = load i32, ptr %v66, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = load i32, ptr %v61, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr %v63, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = load i32, ptr %v65, align 4
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0?$M@JD@@QEAA@U?$IL@U?$P@$$CBJD@@@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$M@JD@@QEAA@U?$IL@U?$P@$$CBJD@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@J@@QEAA@PEAU?$P@$$CBJH@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$S@J@@QEAA@PEAU?$P@$$CBJH@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$W@$$CBH@@QEAA@PEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$W@$$CBH@@QEAA@PEBH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


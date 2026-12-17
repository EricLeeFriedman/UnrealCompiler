target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v51 = alloca i32, align 4
  %v52 = alloca [8 x i8], align 8
  store i32 0, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v51, align 4
  %t2 = load i32, ptr %v51, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v51, align 4
  %t4 = load i32, ptr %v51, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v51, align 4
  %t6 = load i32, ptr %v51, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %v51, align 4
  %t8 = load i32, ptr %v51, align 4
  %t9 = add nsw i32 %t8, 10000
  store i32 %t9, ptr %v51, align 4
  %t10 = load i32, ptr %v51, align 4
  %t11 = add nsw i32 %t10, 100000
  store i32 %t11, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v51, ptr %m0, align 8
  %t12 = load i64, ptr %m0, align 8
  %t13 = call ptr @"??0?$wrap@Uquiet@@@@QEAA@Uquiet@@@Z"(ptr %v52, i64 %t12)
  %t14 = load i32, ptr %v51, align 4
  %t15 = load ptr, ptr %v52, align 8
  %t16 = icmp eq ptr %t15, %v51
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 1000000
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0?$wrap@Uquiet@@@@QEAA@Uquiet@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v32, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$wrap@Uquiet@@@@QEAA@Uquiet@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


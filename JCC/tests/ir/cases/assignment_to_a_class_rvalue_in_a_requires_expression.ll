target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca [8 x i8], align 8
  store i32 0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v35, align 4
  %t2 = load i32, ptr %v35, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %v35, align 4
  %t4 = load i32, ptr %v35, align 4
  %t5 = add nsw i32 %t4, 4
  store i32 %t5, ptr %v35, align 4
  %t6 = load i32, ptr %v35, align 4
  %t7 = add nsw i32 %t6, 8
  store i32 %t7, ptr %v35, align 4
  %t8 = load i32, ptr %v35, align 4
  %t9 = add nsw i32 %t8, 16
  store i32 %t9, ptr %v35, align 4
  %t10 = load i32, ptr %v35, align 4
  %t11 = add nsw i32 %t10, 32
  store i32 %t11, ptr %v35, align 4
  store i32 1, ptr %v36, align 4
  store i32 7, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 8, i1 false)
  store ptr %v36, ptr %v38, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v37, ptr %m0, align 8
  call void @"??DIter@@QEBA?AUProxy@@XZ"(ptr %v38, ptr sret([8 x i8]) align 8 %m1)
  %t12 = call ptr @"??4Proxy@@QEBAAEBU0@AEBU0@@Z"(ptr %m1, ptr %m0)
  %t13 = load i32, ptr %v35, align 4
  %t14 = load i32, ptr %v36, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??4Proxy@@QEBAAEBU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  store i32 %t2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4Proxy@@QEBAAEBU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??DIter@@QEBA?AUProxy@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  ret void
}

$"??DIter@@QEBA?AUProxy@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


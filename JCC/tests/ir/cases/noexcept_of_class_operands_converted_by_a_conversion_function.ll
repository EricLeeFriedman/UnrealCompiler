target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca double, align 8
  %v30 = alloca [8 x i8], align 8
  store i32 0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr %v28, align 4
  %t2 = load i32, ptr %v28, align 4
  %t3 = add nsw i32 %t2, 8
  store i32 %t3, ptr %v28, align 4
  %t4 = load i32, ptr %v28, align 4
  %t5 = add nsw i32 %t4, 16
  store i32 %t5, ptr %v28, align 4
  %t6 = load i32, ptr %v28, align 4
  %t7 = add nsw i32 %t6, 32
  store i32 %t7, ptr %v28, align 4
  store double 0x3FF8000000000000, ptr %v29, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 8, i1 false)
  store ptr %v29, ptr %v30, align 8
  %t8 = load i32, ptr %v28, align 4
  %t9 = call ptr @"??BProxy@@QEBAAEBNXZ"(ptr %v30)
  %t10 = load double, ptr %t9, align 8
  %t11 = fadd double %t10, 0x4004000000000000
  %t12 = fptosi double %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??BProxy@@QEBAAEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BProxy@@QEBAAEBNXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


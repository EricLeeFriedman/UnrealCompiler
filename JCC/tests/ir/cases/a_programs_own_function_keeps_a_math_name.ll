target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?log2@N@@YAMH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = sitofp i32 %t0 to float
  %t2 = sitofp i32 1 to float
  %t3 = fadd float %t1, %t2
  ret float %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 4, i1 false)
  store i32 3, ptr %v23, align 4
  %t0 = call double @"?hypot@@YANNN@Z"(double 0x3FF0000000000000, double 0x4000000000000000)
  %t1 = fptosi double %t0 to i32
  %t2 = call float @"?log2@N@@YAMH@Z"(i32 4)
  %t3 = fptosi float %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr %v23, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?nextafter@S@@QEBAHH@Z"(ptr %v23, i32 1)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal double @"?hypot@@YANNN@Z"(double %a0, double %a1) {
L0:
  %v11 = alloca double, align 8
  %v12 = alloca double, align 8
  store double %a0, ptr %v11, align 8
  store double %a1, ptr %v12, align 8
  %t0 = load double, ptr %v11, align 8
  %t1 = load double, ptr %v12, align 8
  %t2 = fadd double %t0, %t1
  ret double %t2
}

define linkonce_odr dso_local i32 @"?nextafter@S@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?nextafter@S@@QEBAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


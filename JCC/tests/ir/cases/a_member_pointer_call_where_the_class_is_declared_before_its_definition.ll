target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHPEAUActor@@P81@EAAHXZ@Z"(ptr %a0, ptr %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = call i32 %t1(ptr %t0)
  ret i32 %t2
}

define dso_local i32 @"?f2@@YAHAEAUDerived@@P8Actor@@EAAHXZ@Z"(ptr %a0, ptr %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call i32 %t1(ptr %t0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [12 x i8], align 4
  store i32 1, ptr %v30, align 4
  %t0 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v30, i64 8
  store i32 9, ptr %t1, align 4
  %t2 = call i32 @"?f1@@YAHPEAUActor@@P81@EAAHXZ@Z"(ptr %v30, ptr @"?Get@Actor@@QEAAHXZ")
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"?f2@@YAHAEAUDerived@@P8Actor@@EAAHXZ@Z"(ptr %v30, ptr @"?Twice@Actor@@QEAAHXZ")
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?Get@Actor@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"?Get@Actor@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Twice@Actor@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?Twice@Actor@@QEAAHXZ" = comdat any


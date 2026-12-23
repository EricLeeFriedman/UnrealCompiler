target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pass@@YAJJ@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  ret i32 %t0
}

define dso_local double @"?wide@@YANN@Z"(double %a0) {
L0:
  %v26 = alloca double, align 8
  store double %a0, ptr %v26, align 8
  %t0 = load double, ptr %v26, align 8
  ret double %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca double, align 8
  %v37 = alloca i32, align 4
  store i32 5, ptr %v31, align 4
  %t0 = call i32 @"??BNumber@@QEAAHXZ"(ptr %v29)
  store i32 %t0, ptr %v33, align 4
  %t1 = call i32 @"??BNumber@@QEBAJXZ"(ptr %v30)
  store i32 %t1, ptr %v34, align 4
  %t2 = call ptr @"??BReferred@@QEAAAEAHXZ"(ptr %v31)
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v35, align 4
  %t4 = call i32 @"??BNumber@@QEAAHXZ"(ptr %v29)
  %t5 = sitofp i32 %t4 to double
  store double %t5, ptr %v36, align 8
  %t6 = call i32 @"??BFlag@@QEAAHXZ"(ptr %v32)
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 100, %L1 ], [ 200, %L2 ]
  store i32 %t8, ptr %v37, align 4
  %t9 = load i32, ptr %v33, align 4
  %t10 = load i32, ptr %v34, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v35, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t12, %t14
  %t16 = load double, ptr %v36, align 8
  %t17 = sitofp i32 %t15 to double
  %t18 = fadd double %t17, %t16
  %t19 = fptosi double %t18 to i32
  %t20 = call i32 @"??BNumber@@QEAAHXZ"(ptr %v29)
  %t21 = call i32 @"?pass@@YAJJ@Z"(i32 %t20)
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??BNumber@@QEAAHXZ"(ptr %v29)
  %t24 = sitofp i32 %t23 to double
  %t25 = call double @"?wide@@YANN@Z"(double %t24)
  %t26 = fptosi double %t25 to i32
  %t27 = add nsw i32 %t22, %t26
  %t28 = load i32, ptr %v37, align 4
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"??BNumber@@QEAAHXZ"(ptr %v29)
  %t31 = add nsw i32 %t30, 0
  %t32 = add nsw i32 %t29, %t31
  %t33 = call i32 @"??BNumber@@QEAAHXZ"(ptr %v29)
  %t34 = add nsw i32 %t32, %t33
  ret i32 %t34
}

define linkonce_odr dso_local i32 @"??BNumber@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BNumber@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BNumber@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BNumber@@QEBAJXZ" = comdat any

define linkonce_odr dso_local ptr @"??BReferred@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BReferred@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BFlag@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BFlag@@QEAAHXZ" = comdat any


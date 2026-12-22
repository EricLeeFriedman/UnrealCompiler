target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?add@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = load i32, ptr %v23, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local double @"?scale@@YANN@Z"(double %a0) {
L0:
  %v25 = alloca double, align 8
  store double %a0, ptr %v25, align 8
  %t0 = load double, ptr %v25, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fmul double %t0, %t1
  ret double %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?call@?$X@$MP6AHHH@Z1?add@@YAHHH@Z@@SAHHH@Z"(i32 3, i32 4)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call double @"?call@?$X@$MP6ANN@Z1?scale@@YANN@Z@@SANN@Z"(double 0x3FF8000000000000)
  %t3 = fptosi double %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?call@?$X@$MP6AHHH@Z1?add@@YAHHH@Z@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = load i32, ptr %v30, align 4
  %t2 = call i32 @"?add@@YAHHH@Z"(i32 %t0, i32 %t1)
  ret i32 %t2
}

$"?call@?$X@$MP6AHHH@Z1?add@@YAHHH@Z@@SAHHH@Z" = comdat any

define linkonce_odr dso_local double @"?call@?$X@$MP6ANN@Z1?scale@@YANN@Z@@SANN@Z"(double %a0) comdat {
L0:
  %v29 = alloca double, align 8
  store double %a0, ptr %v29, align 8
  %t0 = load double, ptr %v29, align 8
  %t1 = call double @"?scale@@YANN@Z"(double %t0)
  ret double %t1
}

$"?call@?$X@$MP6ANN@Z1?scale@@YANN@Z@@SANN@Z" = comdat any


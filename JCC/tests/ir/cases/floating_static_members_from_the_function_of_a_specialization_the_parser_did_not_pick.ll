target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [1 x i8], align 1
  %t0 = call double @"?Near@?$Tree@H@@QEBANN@Z"(ptr %v29, double 0x4008000000000000)
  %t1 = fptosi double %t0 to i32
  ret i32 %t1
}

define linkonce_odr dso_local double @"?Near@?$Tree@H@@QEBANN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v26, align 8
  %t0 = load double, ptr %v26, align 8
  %t1 = load double, ptr @"?DOUBLE_MAX@?$Tree@H@@2NB", align 8
  %t2 = fcmp olt double %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load double, ptr %v26, align 8
  %t4 = load double, ptr %v26, align 8
  %t5 = fmul double %t3, %t4
  br label %L3
L2:
  %t6 = load double, ptr @"?DOUBLE_MAX@?$Tree@H@@2NB", align 8
  br label %L3
L3:
  %t7 = phi double [ %t5, %L1 ], [ %t6, %L2 ]
  ret double %t7
}

$"?Near@?$Tree@H@@QEBANN@Z" = comdat any

$"?DOUBLE_MAX@?$Tree@H@@2NB" = comdat any

@"?DOUBLE_MAX@?$Tree@H@@2NB" = linkonce_odr dso_local constant double 0x7FEFFFFFFFFFFFFF, comdat, align 8


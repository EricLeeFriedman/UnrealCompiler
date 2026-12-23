target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [16 x i8], align 8
  %t0 = call float @"??$Square@M@M@@YAMM@Z"(float 0x40B3880000000000)
  %t1 = fpext float %t0 to double
  %t2 = fpext float 0x4028000000000000 to double
  %t3 = call ptr @"??0V2@@QEAA@NN@Z"(ptr %v33, double %t2, double %t1)
  %t4 = load double, ptr %v33, align 8
  %t5 = getelementptr inbounds i8, ptr %v33, i64 8
  %t6 = load double, ptr %t5, align 8
  %t7 = fdiv double %t6, 0x412E848000000000
  %t8 = fadd double %t4, %t7
  %t9 = fptosi double %t8 to i32
  %t10 = call float @"?Loge@M@@YAMM@Z"(float 0x4024000000000000)
  %t11 = fdiv float 0x3FF0000000000000, %t10
  %t12 = fmul float %t11, 0x408F400000000000
  %t13 = fptosi float %t12 to i32
  %t14 = add nsw i32 %t9, %t13
  %t15 = sitofp i32 10 to double
  %t16 = fcmp ogt float 0x4028000000000000, 0x3FF0000000000000
  br i1 %t16, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t17 = phi double [ 0x4000000000000000, %L1 ], [ 0x4008000000000000, %L2 ]
  %t18 = fmul double %t15, %t17
  %t19 = fptosi double %t18 to i32
  %t20 = add nsw i32 %t14, %t19
  ret i32 %t20
}

define linkonce_odr dso_local float @"??$Square@M@M@@YAMM@Z"(float %a0) comdat {
L0:
  %v15 = alloca float, align 4
  store float %a0, ptr %v15, align 4
  %t0 = load float, ptr %v15, align 4
  %t1 = load float, ptr %v15, align 4
  %t2 = fmul float %t0, %t1
  ret float %t2
}

$"??$Square@M@M@@YAMM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V2@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca double, align 8
  %v30 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v29, align 8
  store double %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v29, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v30, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0V2@@QEAA@NN@Z" = comdat any

define linkonce_odr dso_local float @"?Loge@M@@YAMM@Z"(float %a0) comdat {
L0:
  %v12 = alloca float, align 4
  store float %a0, ptr %v12, align 4
  %t0 = load float, ptr %v12, align 4
  %t1 = fcmp ogt float %t0, 0x3FF0000000000000
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi float [ 0x40026BB1A0000000, %L1 ], [ 0x0000000000000000, %L2 ]
  ret float %t2
}

$"?Loge@M@@YAMM@Z" = comdat any


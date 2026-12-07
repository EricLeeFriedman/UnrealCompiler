target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [12 x i8], align 4
  %v38 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0?$V@M$02@@QEAA@MMM@Z"(ptr %v37, float 0x3FF0000000000000, float 0x4000000000000000, float 0x4008000000000000)
  %t1 = call ptr @"??0?$V@N$02@@QEAA@N@Z"(ptr %v38, double 0x4000000000000000)
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v37, i64 %t3
  %t5 = load float, ptr %t4, align 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v37, i64 %t7
  %t9 = load float, ptr %t8, align 4
  %t10 = sitofp i32 10 to float
  %t11 = fmul float %t9, %t10
  %t12 = fadd float %t5, %t11
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v37, i64 %t14
  %t16 = load float, ptr %t15, align 4
  %t17 = sitofp i32 100 to float
  %t18 = fmul float %t16, %t17
  %t19 = fadd float %t12, %t18
  %t20 = fptosi float %t19 to i32
  %t21 = load double, ptr %v38, align 8
  %t22 = getelementptr inbounds i8, ptr %v38, i64 8
  %t23 = load double, ptr %t22, align 8
  %t24 = fadd double %t21, %t23
  %t25 = getelementptr inbounds i8, ptr %v38, i64 16
  %t26 = load double, ptr %t25, align 8
  %t27 = fadd double %t24, %t26
  %t28 = fptosi double %t27 to i32
  %t29 = mul nsw i32 %t28, 1000
  %t30 = add nsw i32 %t20, %t29
  %t31 = mul nsw i32 2, 10000
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??0?$V@M$02@@QEAA@MMM@Z"(ptr %this, float %a0, float %a1, float %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca float, align 4
  %v27 = alloca float, align 4
  %v28 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v26, align 4
  store float %a1, ptr %v27, align 4
  store float %a2, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load float, ptr %v26, align 4
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = load float, ptr %v27, align 4
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 8
  %t8 = load float, ptr %v28, align 4
  store float %t8, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$V@M$02@@QEAA@MMM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@N$02@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load double, ptr %v24, align 8
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  %t6 = load double, ptr %v24, align 8
  store double %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t3, i64 16
  %t8 = load double, ptr %v24, align 8
  store double %t8, ptr %t7, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$V@N$02@@QEAA@N@Z" = comdat any


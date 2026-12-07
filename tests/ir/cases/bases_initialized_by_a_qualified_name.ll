target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [32 x i8], align 8
  %v47 = alloca [32 x i8], align 8
  %t0 = call ptr @"??0?$V@N$02@C@@QEAA@N@Z"(ptr %v46, double 0x4000000000000000)
  %t1 = call ptr @"??0?$V@N$02@C@@QEAA@NNN@Z"(ptr %v47, double 0x3FF0000000000000, double 0x4000000000000000, double 0x4008000000000000)
  %t2 = load double, ptr %v46, align 8
  %t3 = getelementptr inbounds i8, ptr %v46, i64 8
  %t4 = load double, ptr %t3, align 8
  %t5 = fadd double %t2, %t4
  %t6 = getelementptr inbounds i8, ptr %v46, i64 16
  %t7 = load double, ptr %t6, align 8
  %t8 = fadd double %t5, %t7
  %t9 = fptosi double %t8 to i32
  %t10 = load double, ptr %v47, align 8
  %t11 = getelementptr inbounds i8, ptr %v47, i64 8
  %t12 = load double, ptr %t11, align 8
  %t13 = sitofp i32 10 to double
  %t14 = fmul double %t12, %t13
  %t15 = fadd double %t10, %t14
  %t16 = getelementptr inbounds i8, ptr %v47, i64 16
  %t17 = load double, ptr %t16, align 8
  %t18 = sitofp i32 100 to double
  %t19 = fmul double %t17, %t18
  %t20 = fadd double %t15, %t19
  %t21 = fptosi double %t20 to i32
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t9, %t22
  %t24 = getelementptr inbounds i8, ptr %v46, i64 24
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t23, %t26
  %t28 = getelementptr inbounds i8, ptr %v47, i64 24
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 100000
  %t31 = add nsw i32 %t27, %t30
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0?$V@N$02@C@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %v39, align 8
  %t2 = load double, ptr %v39, align 8
  %t3 = load double, ptr %v39, align 8
  %t4 = call ptr @"??0?$Vec@N@M@U@@QEAA@NNN@Z"(ptr %t0, double %t1, double %t2, double %t3)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 24
  %t6 = call ptr @"??0Plain@M@U@@QEAA@H@Z"(ptr %t5, i32 7)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$V@N$02@C@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@N$02@C@@QEAA@NNN@Z"(ptr %this, double %a0, double %a1, double %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca double, align 8
  %v42 = alloca double, align 8
  %v43 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v41, align 8
  store double %a1, ptr %v42, align 8
  store double %a2, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %v41, align 8
  %t2 = load double, ptr %v42, align 8
  %t3 = load double, ptr %v43, align 8
  %t4 = call ptr @"??0?$Vec@N@M@U@@QEAA@NNN@Z"(ptr %t0, double %t1, double %t2, double %t3)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 24
  %t6 = call ptr @"??0Plain@M@U@@QEAA@H@Z"(ptr %t5, i32 9)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$V@N$02@C@@QEAA@NNN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@N@M@U@@QEAA@NNN@Z"(ptr %this, double %a0, double %a1, double %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca double, align 8
  %v22 = alloca double, align 8
  %v23 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v21, align 8
  store double %a1, ptr %v22, align 8
  store double %a2, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v21, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v22, align 8
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = load double, ptr %v23, align 8
  store double %t6, ptr %t5, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Vec@N@M@U@@QEAA@NNN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@M@U@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Plain@M@U@@QEAA@H@Z" = comdat any


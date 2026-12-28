target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca [24 x i8], align 8
  %v48 = alloca [24 x i8], align 8
  store i32 0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v46, align 4
  %t2 = load i32, ptr %v46, align 4
  %t3 = or i32 %t2, 4
  store i32 %t3, ptr %v46, align 4
  %t4 = call ptr @"??0?$Mat@N$02@@QEAA@XZ"(ptr %v47)
  %t5 = call ptr @"??0?$Mat@N$02@@QEAA@$$QEAU0@@Z"(ptr %v48, ptr %v47)
  %t6 = load i32, ptr %v46, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = sext i32 2 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %v48, i64 %t9
  %t11 = load double, ptr %t10, align 8
  %t12 = fptosi double %t11 to i32
  %t13 = add nsw i32 %t7, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0?$Mat@N$02@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$Base@U?$Mat@N$02@@@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Mat@N$02@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Mat@N$02@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v36, align 8
  %t2 = call ptr @"??0?$Base@U?$Mat@N$02@@@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Mat@N$02@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Base@U?$Mat@N$02@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 24, i1 false)
  %t2 = sitofp i32 1 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = sitofp i32 2 to double
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = sitofp i32 3 to double
  store double %t6, ptr %t5, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Base@U?$Mat@N$02@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Base@U?$Mat@N$02@@@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 24, i1 false)
  %t2 = load ptr, ptr %v27, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load double, ptr %t5, align 8
  store double %t6, ptr %t1, align 8
  %t7 = getelementptr inbounds i8, ptr %t1, i64 8
  %t8 = load ptr, ptr %v27, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load double, ptr %t11, align 8
  store double %t12, ptr %t7, align 8
  %t13 = getelementptr inbounds i8, ptr %t1, i64 16
  %t14 = load ptr, ptr %v27, align 8
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load double, ptr %t17, align 8
  store double %t18, ptr %t13, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??0?$Base@U?$Mat@N$02@@@@QEAA@$$QEAU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


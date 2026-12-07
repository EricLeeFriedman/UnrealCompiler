target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [16 x i8], align 8
  %v36 = alloca [24 x i8], align 8
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %t0 = sitofp i32 1 to double
  %t1 = sitofp i32 2 to double
  %t2 = call ptr @"??0?$V@N@@QEAA@NN@Z"(ptr %v35, double %t0, double %t1)
  %t3 = call ptr @"??0Q@@QEAA@AEBU?$V@N@@@Z"(ptr %v36, ptr %v35)
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 3, ptr %v37, align 4
  %t4 = call ptr @"??0R@@QEAA@AEBUP@@@Z"(ptr %v38, ptr %v37)
  %t5 = load double, ptr %v36, align 8
  %t6 = getelementptr inbounds i8, ptr %v36, i64 8
  %t7 = load double, ptr %t6, align 8
  %t8 = fadd double %t5, %t7
  %t9 = fptosi double %t8 to i32
  %t10 = load i32, ptr %v38, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr %v36, i64 16
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0?$V@N@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca double, align 8
  %v19 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v18, align 8
  store double %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v18, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v19, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V@N@@QEAA@NN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@AEBU?$V@N@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 5, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %t4, i64 16, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Q@@QEAA@AEBU?$V@N@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@AEBUP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %t3, i64 4, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0R@@QEAA@AEBUP@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


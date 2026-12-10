target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?make@@YA?AUAnimated@@NN@Z"(ptr sret([24 x i8]) align 8 %ret, double %a0, double %a1) {
L0:
  %v37 = alloca double, align 8
  %v38 = alloca double, align 8
  store double %a0, ptr %v37, align 8
  store double %a1, ptr %v38, align 8
  %t0 = load double, ptr %v37, align 8
  %t1 = load double, ptr %v38, align 8
  %t2 = call ptr @"??0Animated@@QEAA@NN@Z"(ptr %ret, double %t0, double %t1)
  ret void
}

define dso_local double @"?width@@YANU?$Range@N@@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = load ptr, ptr %v40, align 8
  %t4 = load double, ptr %t3, align 8
  %t5 = fsub double %t2, %t4
  ret double %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  call void @"?make@@YA?AUAnimated@@NN@Z"(ptr sret([24 x i8]) align 8 %m1, double 0x3FF8000000000000, double 0x4010000000000000)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t0 = call double @"?width@@YANU?$Range@N@@@Z"(ptr %m0)
  %t1 = sitofp i32 10 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0Animated@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca double, align 8
  %v35 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v34, align 8
  store double %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %v34, align 8
  %t2 = load double, ptr %v35, align 8
  %t3 = call ptr @"??0?$Range@N@@QEAA@NN@Z"(ptr %t0, double %t1, double %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  store i32 7, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Animated@@QEAA@NN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Range@N@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca double, align 8
  %v25 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v24, align 8
  store double %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v24, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v25, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Range@N@@QEAA@NN@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


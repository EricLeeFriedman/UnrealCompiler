target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?view@@YA?AUAnimated@@XZ"(ptr sret([24 x i8]) align 8 %ret) {
L0:
  %t0 = call ptr @"??0Animated@@QEAA@XZ"(ptr %ret)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %v28 = alloca [16 x i8], align 8
  call void @"?view@@YA?AUAnimated@@XZ"(ptr sret([24 x i8]) align 8 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v28, ptr align 8 %m0, i64 16, i1 false)
  %t0 = call double @"?size@?$Range@N@@QEBANXZ"(ptr %v28)
  %t1 = sitofp i32 10 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  %t4 = trunc i64 16 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0Animated@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$Range@N@@QEAA@NN@Z"(ptr %t0, double 0x3FF0000000000000, double 0x4012000000000000)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 3, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Animated@@QEAA@XZ" = comdat any

define linkonce_odr dso_local double @"?size@?$Range@N@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load double, ptr %t3, align 8
  %t5 = fsub double %t2, %t4
  ret double %t5
}

$"?size@?$Range@N@@QEBANXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Range@N@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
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

$"??0?$Range@N@@QEAA@NN@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


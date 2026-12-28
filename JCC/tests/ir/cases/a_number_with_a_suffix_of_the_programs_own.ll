target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  call void @"??__K_fdeg@ang_literals@@YA?AU?$ang@MUdegrees@@@@O@Z"(ptr sret([4 x i8]) align 4 %m0, double 0x4070E80000000000)
  call void @"??G?$ang@MUdegrees@@@@QEBA?AU0@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %v30)
  call void @"??__K_fdeg@ang_literals@@YA?AU?$ang@MUdegrees@@@@O@Z"(ptr sret([4 x i8]) align 4 %m1, double 0x402E000000000000)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v31, ptr align 4 %m1, i64 4, i1 false)
  %t0 = load float, ptr %v30, align 4
  %t1 = sitofp i32 10 to float
  %t2 = fmul float %t0, %t1
  %t3 = fptosi float %t2 to i32
  %t4 = load float, ptr %v31, align 4
  %t5 = fptosi float %t4 to i32
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t3, %t6
  %t8 = call i64 @"??__K_KiB@ang_literals@@YA_K_K@Z"(i64 4)
  %t9 = call i64 @"??__K_KiB@ang_literals@@YA_K_K@Z"(i64 16)
  %t10 = add i64 %t8, %t9
  %t11 = trunc i64 %t10 to i32
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t7, %t12
  ret i32 %t13
}

define linkonce_odr dso_local void @"??__K_fdeg@ang_literals@@YA?AU?$ang@MUdegrees@@@@O@Z"(ptr sret([4 x i8]) align 4 %ret, double %a0) comdat {
L0:
  %v24 = alloca double, align 8
  store double %a0, ptr %v24, align 8
  %t0 = load double, ptr %v24, align 8
  %t1 = fptrunc double %t0 to float
  %t2 = call ptr @"??0?$ang@MUdegrees@@@@QEAA@M@Z"(ptr %ret, float %t1)
  ret void
}

$"??__K_fdeg@ang_literals@@YA?AU?$ang@MUdegrees@@@@O@Z" = comdat any

define linkonce_odr dso_local void @"??G?$ang@MUdegrees@@@@QEBA?AU0@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = fneg float %t1
  %t3 = call ptr @"??0?$ang@MUdegrees@@@@QEAA@M@Z"(ptr %ret, float %t2)
  ret void
}

$"??G?$ang@MUdegrees@@@@QEBA?AU0@XZ" = comdat any

define linkonce_odr dso_local i64 @"??__K_KiB@ang_literals@@YA_K_K@Z"(i64 %a0) comdat {
L0:
  %v26 = alloca i64, align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = load i64, ptr %v26, align 8
  %t1 = sext i32 1024 to i64
  %t2 = mul i64 %t0, %t1
  ret i64 %t2
}

$"??__K_KiB@ang_literals@@YA_K_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$ang@MUdegrees@@@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v17, align 4
  store float %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$ang@MUdegrees@@@@QEAA@M@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)


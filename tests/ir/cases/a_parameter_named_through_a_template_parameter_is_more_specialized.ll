target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v27, align 8
  call void @"??$Add@UPointItem@@@Inst@@QEAAXN@Z"(ptr %v27, double 0x4000000000000000)
  call void @"??$Add@UPointItem@@H@Inst@@QEAAXH@Z"(ptr %v27, i32 3)
  %t1 = load double, ptr %v27, align 8
  %t2 = fptosi double %t1 to i32
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$Add@UPointItem@@@Inst@@QEAAXN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v18, align 8
  %t0 = load double, ptr %v18, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %t1, align 8
  %t3 = fadd double %t2, %t0
  store double %t3, ptr %t1, align 8
  ret void
}

$"??$Add@UPointItem@@@Inst@@QEAAXN@Z" = comdat any

define linkonce_odr dso_local void @"??$Add@UPointItem@@H@Inst@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = sitofp i32 %t1 to double
  call void @"??$Add@UPointItem@@@Inst@@QEAAXN@Z"(ptr %t0, double %t2)
  ret void
}

$"??$Add@UPointItem@@H@Inst@@QEAAXH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


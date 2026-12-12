target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  call void @"??$Init@URange@@UBVH@@@Base@@QEAAXAEBURange@@AEBUBVH@@H@Z"(ptr %v56, ptr %m0, ptr %m1, i32 4)
  %t0 = load i32, ptr %v56, align 4
  ret i32 %t0
}

define weak_odr dso_local dllexport void @"??$Init@URange@@UBVH@@@Base@@QEAAXAEBURange@@AEBUBVH@@H@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  store i32 %a2, ptr %v39, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v39, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

$"??$Init@URange@@UBVH@@@Base@@QEAAXAEBURange@@AEBUBVH@@H@Z" = comdat any

define weak_odr dso_local dllexport void @"??$Init@UParticles@@UBVH@@@Base@@QEAAXAEBUParticles@@AEBUBVH@@H@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  store i32 %a2, ptr %v39, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v39, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

$"??$Init@UParticles@@UBVH@@@Base@@QEAAXAEBUParticles@@AEBUBVH@@H@Z" = comdat any

define weak_odr dso_local dllexport void @"??$Init@URange@@@Base@@QEAAXAEBURange@@M@Z"(ptr %this, ptr %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  store float %a1, ptr %v44, align 4
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load float, ptr %v44, align 4
  %t3 = fptosi float %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

$"??$Init@URange@@@Base@@QEAAXAEBURange@@M@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


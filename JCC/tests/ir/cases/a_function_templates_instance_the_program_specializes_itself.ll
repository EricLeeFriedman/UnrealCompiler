target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?r1@@YAHXZ"() {
L0:
  %t0 = call float @"??$Abs@M@@YAMM@Z"(float 0x3FF0000000000000)
  %t1 = call float @"??$Abs@M@@YAMM@Z"(float 0x3FF0000000000000)
  %t2 = sitofp i32 10 to float
  %t3 = fmul float %t1, %t2
  %t4 = fadd float %t0, %t3
  %t5 = fptosi float %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?r2@@YAHXZ"() {
L0:
  %t0 = call float @"??$F@M@G@@SAMM@Z"(float 0x3FF0000000000000)
  %t1 = sitofp i32 100 to float
  %t2 = fmul float %t0, %t1
  %t3 = call float @"??$F@M@G@@SAMM@Z"(float 0x3FF0000000000000)
  %t4 = sitofp i32 1000 to float
  %t5 = fmul float %t3, %t4
  %t6 = fadd float %t2, %t5
  %t7 = fptosi float %t6 to i32
  ret i32 %t7
}

define dso_local i32 @"?r3@@YAHXZ"() {
L0:
  %v47 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$M@H@G@@QEAAHH@Z"(ptr %v47, i32 1)
  %t1 = mul nsw i32 %t0, 10000
  ret i32 %t1
}

define dso_local i32 @"?r4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$F@H@H@N@@SAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"??$F@H@H@N@@SAHH@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 1000000
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?r1@@YAHXZ"()
  %t1 = call i32 @"?r2@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?r3@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?r4@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local float @"??$Abs@M@@YAMM@Z"(float %a0) comdat {
L0:
  %v15 = alloca float, align 4
  store float %a0, ptr %v15, align 4
  %t0 = load float, ptr %v15, align 4
  %t1 = sitofp i32 2 to float
  %t2 = fmul float %t0, %t1
  ret float %t2
}

$"??$Abs@M@@YAMM@Z" = comdat any

define linkonce_odr dso_local float @"??$F@M@G@@SAMM@Z"(float %a0) comdat {
L0:
  %v27 = alloca float, align 4
  store float %a0, ptr %v27, align 4
  %t0 = load float, ptr %v27, align 4
  %t1 = sitofp i32 3 to float
  %t2 = fmul float %t0, %t1
  ret float %t2
}

$"??$F@M@G@@SAMM@Z" = comdat any

define linkonce_odr dso_local i32 @"??$M@H@G@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

$"??$M@H@G@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$F@H@H@N@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = mul nsw i32 %t0, 7
  ret i32 %t1
}

$"??$F@H@H@N@@SAHH@Z" = comdat any


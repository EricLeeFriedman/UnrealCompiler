target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$Make@H@C@@SAHHM@Z"(i32 2, float 0x4014000000000000)
  %t1 = call i32 @"?Plain@C@@SAHHH@Z"(i32 4, i32 3)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?Member@C@@QEAAHHH@Z"(ptr %v27, i32 1, i32 3)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$Make@H@C@@SAHHM@Z"(i32 %a0, float %a1) comdat {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca float, align 4
  store i32 %a0, ptr %v14, align 4
  store float %a1, ptr %v15, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load float, ptr %v15, align 4
  %t2 = sitofp i32 10 to float
  %t3 = fmul float %t1, %t2
  %t4 = fptosi float %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  ret i32 %t5
}

$"??$Make@H@C@@SAHHM@Z" = comdat any

define linkonce_odr dso_local i32 @"?Plain@C@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = load i32, ptr %v19, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

$"?Plain@C@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Member@C@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v22, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?Member@C@@QEAAHHH@Z" = comdat any


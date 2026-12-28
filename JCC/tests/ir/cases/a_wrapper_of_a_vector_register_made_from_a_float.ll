target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call float @"?make@@YAMMM@Z"(float 0x4000000000000000, float 0x400C000000000000)
  %t1 = fptosi float %t0 to i32
  ret i32 %t1
}

define internal float @"?make@@YAMMM@Z"(float %a0, float %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v22 = alloca float, align 4
  %v23 = alloca float, align 4
  %v25 = alloca [16 x i8], align 16
  store float %a0, ptr %v22, align 4
  store float %a1, ptr %v23, align 4
  %t0 = load float, ptr %v22, align 4
  %t1 = load float, ptr %v23, align 4
  %t2 = fmul float %t0, %t1
  store float %t2, ptr %m0, align 4
  %t3 = call ptr @"??0Scalar@@QEAA@AEBM@Z"(ptr %v25, ptr %m0)
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v25, i64 %t5
  %t7 = load float, ptr %t6, align 4
  ret float %t7
}

define linkonce_odr dso_local ptr @"??0Scalar@@QEAA@AEBM@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store float %t3, ptr %t7, align 4
  %t8 = load ptr, ptr %v18, align 8
  %t9 = load float, ptr %t8, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  store float %t9, ptr %t13, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0Scalar@@QEAA@AEBM@Z" = comdat any


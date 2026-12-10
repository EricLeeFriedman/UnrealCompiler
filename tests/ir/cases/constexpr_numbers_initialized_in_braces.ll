target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?twice@@YAMM@Z"(float %a0) {
L0:
  %v17 = alloca float, align 4
  store float %a0, ptr %v17, align 4
  %t0 = load float, ptr %v17, align 4
  %t1 = sitofp i32 2 to float
  %t2 = fmul float %t0, %t1
  ret float %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call float @"?twice@@YAMM@Z"(float 0x3FD0000000000000)
  %t1 = sitofp i32 100 to float
  %t2 = fmul float %t0, %t1
  %t3 = fptosi float %t2 to i32
  %t4 = add nsw i32 32, %t3
  %t5 = sitofp i32 1000 to double
  %t6 = fmul double 0x3FF8000000000000, %t5
  %t7 = fptosi double %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  %t9 = sitofp i32 10000 to float
  %t10 = fmul float 0x3FE0000000000000, %t9
  %t11 = fptosi float %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}


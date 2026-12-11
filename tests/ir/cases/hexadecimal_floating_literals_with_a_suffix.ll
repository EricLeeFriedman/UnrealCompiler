target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca float, align 4
  %v13 = alloca double, align 8
  %v14 = alloca float, align 4
  %t0 = fmul float 0x3E70000000000000, 0x4170000000000000
  store float %t0, ptr %v12, align 4
  store double 0x4008000000000000, ptr %v13, align 8
  store float 0x4024000000000000, ptr %v14, align 4
  %t1 = load float, ptr %v12, align 4
  %t2 = fptosi float %t1 to i32
  %t3 = load double, ptr %v13, align 8
  %t4 = fptosi double %t3 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load float, ptr %v14, align 4
  %t8 = fptosi float %t7 to i32
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}


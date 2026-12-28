target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?run_radius@@YAMM@Z"(float %a0) {
L0:
  %v15 = alloca float, align 4
  store float %a0, ptr %v15, align 4
  %t0 = load float, ptr %v15, align 4
  %t1 = sitofp i32 0 to float
  %t2 = fcmp ole float %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = shl i32 1, 5
  %t4 = sdiv i32 100, %t3
  %t5 = sitofp i32 %t4 to float
  br label %L3
L2:
  %t6 = load float, ptr %v15, align 4
  %t7 = sitofp i32 2 to float
  %t8 = fmul float %t6, %t7
  br label %L3
L3:
  %t9 = phi float [ %t5, %L1 ], [ %t8, %L2 ]
  ret float %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sitofp i32 0 to float
  %t1 = call float @"?run_radius@@YAMM@Z"(float %t0)
  %t2 = fptosi float %t1 to i32
  %t3 = sitofp i32 4 to float
  %t4 = call float @"?run_radius@@YAMM@Z"(float %t3)
  %t5 = fptosi float %t4 to i32
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t2, %t6
  %t8 = and i32 240, 60
  %t9 = xor i32 1, 3
  %t10 = or i32 %t8, %t9
  %t11 = sitofp i32 %t10 to double
  %t12 = fptosi double %t11 to i32
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t7, %t13
  %t15 = ashr i32 7, 1
  %t16 = srem i32 %t15, 2
  %t17 = sitofp i32 %t16 to float
  %t18 = fptosi float %t17 to i32
  %t19 = mul nsw i32 %t18, 1000000
  %t20 = add nsw i32 %t14, %t19
  ret i32 %t20
}


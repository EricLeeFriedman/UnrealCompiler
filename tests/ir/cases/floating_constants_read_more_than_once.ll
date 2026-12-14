target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?First@@3PADA" = dso_local global [1 x i8] zeroinitializer, align 1

@"?one@@3NC" = dso_local global double 0x3FF0000000000000, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t1 = add nsw i32 1, %t0
  %t2 = fneg double 0x3FF8000000000000
  %t3 = fpext float 0x3FD0000000000000 to double
  %t4 = fadd double %t2, %t3
  %t5 = sitofp i32 100 to double
  %t6 = fmul double %t4, %t5
  %t7 = fptosi double %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t1, %t8
  %t10 = sitofp i32 2 to float
  %t11 = fmul float 0x3FE0000000000000, %t10
  %t12 = load atomic volatile double, ptr @"?one@@3NC" acquire, align 8
  %t13 = fpext float %t11 to double
  %t14 = fmul double %t13, %t12
  %t15 = fptosi double %t14 to i32
  %t16 = mul nsw i32 %t15, 100000
  %t17 = add nsw i32 %t9, %t16
  %t18 = trunc i64 1 to i32
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}


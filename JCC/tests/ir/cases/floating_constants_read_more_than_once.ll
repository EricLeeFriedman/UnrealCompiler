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
  %t2 = sitofp i32 100 to double
  %t3 = fmul double 0xBFF4000000000000, %t2
  %t4 = fptosi double %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t1, %t5
  %t7 = load atomic volatile double, ptr @"?one@@3NC" acquire, align 8
  %t8 = fpext float 0x3FF0000000000000 to double
  %t9 = fmul double %t8, %t7
  %t10 = fptosi double %t9 to i32
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t6, %t11
  %t13 = trunc i64 1 to i32
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}


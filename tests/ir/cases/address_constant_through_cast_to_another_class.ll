target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?value@@3NA" = dso_local global double 0x3FF0000000000000, align 8

@"?pair_storage@@3PAHA" = dso_local global [2 x i32] [i32 3, i32 4], align 4

@"?as_member@@3PEANEA" = dso_local global <{ ptr }> <{ ptr @"?value@@3NA" }>, align 8

@"?second@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?pair_storage@@3PAHA", i64 4) }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?as_member@@3PEANEA", align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fcmp oeq double %t1, 0x3FF0000000000000
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr @"?second@@3PEAHEA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 4
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t7 = phi i32 [ 7, %L3 ], [ 1, %L4 ]
  ret i32 %t7
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?DefaultConfig@WithConfig@@2UCfg@@B" = dso_local constant [4 x i8] c"\03\00\00\00", align 4

define dso_local ptr @"?with@@YAPEBUCfg@@XZ"() {
L0:
  %t0 = call ptr @"??$GetDefaultConfig@XX$00@?$Builder@UWithConfig@@@@SAPEBUCfg@@XZ"()
  ret ptr %t0
}

define dso_local ptr @"?without@@YAPEBUCfg@@XZ"() {
L0:
  %t0 = call ptr @"??$GetDefaultConfig@XX$0A@@?$Builder@UWithoutConfig@@@@SAPEAUCfg@@XZ"()
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul i32 0, 10
  %t1 = add i32 1, %t0
  %t2 = call ptr @"?with@@YAPEBUCfg@@XZ"()
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  %t6 = call ptr @"?without@@YAPEBUCfg@@XZ"()
  %t7 = icmp eq ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t9 = add nsw i32 %t5, %t8
  %t10 = mul nsw i32 7, 10000
  %t11 = add nsw i32 %t9, %t10
  %t12 = mul nsw i32 9, 100000
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??$GetDefaultConfig@XX$00@?$Builder@UWithConfig@@@@SAPEBUCfg@@XZ"() comdat {
L0:
  ret ptr @"?DefaultConfig@WithConfig@@2UCfg@@B"
}

$"??$GetDefaultConfig@XX$00@?$Builder@UWithConfig@@@@SAPEBUCfg@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$GetDefaultConfig@XX$0A@@?$Builder@UWithoutConfig@@@@SAPEAUCfg@@XZ"() comdat {
L0:
  ret ptr null
}

$"??$GetDefaultConfig@XX$0A@@?$Builder@UWithoutConfig@@@@SAPEAUCfg@@XZ" = comdat any


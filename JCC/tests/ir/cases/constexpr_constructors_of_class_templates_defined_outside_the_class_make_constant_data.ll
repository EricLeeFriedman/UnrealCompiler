target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Invalid@@3U?$Vec@N@@B" = comdat any

@"?Invalid@@3U?$Vec@N@@B" = linkonce_odr dso_local constant [24 x i8] c"\AD\DF\8C\C73\F9\EFG\AD\DF\8C\C73\F9\EFG\AD\DF\8C\C73\F9\EFG", comdat, align 8

$"?Up@@3U?$Vec@M@@B" = comdat any

@"?Up@@3U?$Vec@M@@B" = linkonce_odr dso_local constant [12 x i8] c"\00\00\00\00\00\00\00\00\00\00\80?", comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?Invalid@@3U?$Vec@N@@B", i64 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fcmp ogt double %t1, 0x47D2CED32A16A1B1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?Up@@3U?$Vec@M@@B", i64 %t5
  %t7 = load float, ptr %t6, align 4
  %t8 = fcmp oeq float %t7, 0x3FF0000000000000
  br i1 %t8, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t10 = add nsw i32 %t3, %t9
  ret i32 %t10
}


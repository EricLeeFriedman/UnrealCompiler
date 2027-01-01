target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?kk@@3HB" = dso_local dllexport constant i32 3, align 4

@"?d@N@@3NB" = dso_local dllexport constant double 0x3FF8000000000000, align 8

@"?c@N@@3HB" = dso_local dllexport constant i32 7, align 4

@"?big@@3UBig@@B" = dso_local dllexport constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@"?arr@@3QBHB" = dso_local dllexport constant [3 x i32] [i32 1, i32 2, i32 3], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = add nsw i32 3, 7
  %t1 = getelementptr inbounds i8, ptr @"?big@@3UBig@@B", i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?arr@@3QBHB", i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}


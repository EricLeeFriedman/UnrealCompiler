target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?P2@@3UAS@@B" = internal constant [16 x i8] c")\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?P3@@3UAS@@B" = internal constant [16 x i8] c"\8D\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i64, ptr @"?P2@@3UAS@@B", align 8
  %t1 = load i64, ptr @"?P3@@3UAS@@B", align 8
  %t2 = sext i32 1000 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = add i64 %t0, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}


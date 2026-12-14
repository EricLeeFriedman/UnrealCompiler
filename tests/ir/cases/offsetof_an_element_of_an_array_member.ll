target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?first@@3_KA" = dso_local global i64 24, align 8

@"?deep@@3_KA" = dso_local global i64 180, align 8

@"?by_constant@@3_KA" = dso_local global i64 192, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i64, ptr @"?first@@3_KA", align 8
  %t1 = load i64, ptr @"?deep@@3_KA", align 8
  %t2 = sext i32 1000 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = add i64 %t0, %t3
  %t5 = load i64, ptr @"?by_constant@@3_KA", align 8
  %t6 = sext i32 1000000 to i64
  %t7 = mul i64 %t5, %t6
  %t8 = add i64 %t4, %t7
  %t9 = trunc i64 %t8 to i32
  ret i32 %t9
}


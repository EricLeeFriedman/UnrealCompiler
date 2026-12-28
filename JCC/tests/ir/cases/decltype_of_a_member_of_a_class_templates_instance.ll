target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca double, align 8
  store double 0x4004000000000000, ptr %v39, align 8
  %t0 = call i32 @"?Get@?$Triplet@N@@SAHXZ"()
  %t1 = trunc i64 1 to i32
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = load double, ptr %v39, align 8
  %t5 = sitofp i32 2 to double
  %t6 = fmul double %t4, %t5
  %t7 = fptosi double %t6 to i32
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t3, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?Get@?$Triplet@N@@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?Get@?$Triplet@N@@SAHXZ" = comdat any


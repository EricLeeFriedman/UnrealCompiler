target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?through_using@@3R6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"twice" }>, align 8

@"?plain@@3P6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"twice" }>, align 8

@"?local_copy@?A0x74C3D617@@3R6AHH@ZEA" = internal global <{ ptr }> <{ ptr @"twice" }>, align 8

define dso_local i32 @"twice"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca ptr, align 8
  store ptr @"twice", ptr %v24, align 8
  %t0 = load atomic volatile ptr, ptr @"?through_using@@3R6AHH@ZEA" acquire, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr @"?plain@@3P6AHH@ZEA", align 8
  %t3 = call i32 %t2(i32 10)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load atomic volatile ptr, ptr @"?local_copy@?A0x74C3D617@@3R6AHH@ZEA" acquire, align 8
  %t7 = call i32 %t6(i32 100)
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr %v24, align 8
  %t10 = call i32 %t9(i32 1000)
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}


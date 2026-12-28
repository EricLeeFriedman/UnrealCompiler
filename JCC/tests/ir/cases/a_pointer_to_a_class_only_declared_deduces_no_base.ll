target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$isR@UKnown@@@@YA_NPEAU?$Re@UKnown@@@@@Z"(ptr null)
  %t1 = call zeroext i1 (...) @"?isR@@YA_NZZ"(ptr null)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 (...) @"?isR@@YA_NZZ"(ptr null)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = add nsw i32 %t9, 5
  ret i32 %t10
}

define internal zeroext i1 @"??$isR@UKnown@@@@YA_NPEAU?$Re@UKnown@@@@@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i1 true
}

define internal zeroext i1 @"?isR@@YA_NZZ"(...) {
L0:
  ret i1 false
}


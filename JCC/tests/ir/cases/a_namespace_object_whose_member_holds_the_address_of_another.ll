target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?u@@3TU@@A" = dso_local global <{ ptr }> <{ ptr @"?u@@3TU@@A" }>, align 8

@"?v@@3UV@@A" = dso_local global <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?v@@3UV@@A", i64 8), [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?u@@3TU@@A", align 8
  %t1 = icmp eq ptr %t0, @"?u@@3TU@@A"
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr @"?v@@3UV@@A", align 8
  %t5 = getelementptr inbounds i8, ptr @"?v@@3UV@@A", i64 8
  %t6 = icmp eq ptr %t4, %t5
  %t7 = zext i1 %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}


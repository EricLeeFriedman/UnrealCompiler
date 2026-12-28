target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca float, align 4
  %v16 = alloca [4 x i8], align 4
  store float 0x3AB5C87FA0000000, ptr %v12, align 4
  %t0 = load float, ptr %v12, align 4
  store float %t0, ptr %v16, align 4
  %t1 = load i32, ptr %v16, align 4
  %t2 = icmp eq i32 %t1, 363742205
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}


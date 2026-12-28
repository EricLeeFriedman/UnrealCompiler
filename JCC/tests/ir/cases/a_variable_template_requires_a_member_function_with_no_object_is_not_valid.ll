target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca i32, align 4
  store i32 0, ptr %v27, align 4
  %t0 = xor i1 false, true
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v27, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v27, align 4
  br label %L2
L2:
  %t3 = xor i1 false, true
  br i1 %t3, label %L3, label %L4
L3:
  %t4 = load i32, ptr %v27, align 4
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v27, align 4
  br label %L4
L4:
  br i1 true, label %L5, label %L6
L5:
  %t6 = load i32, ptr %v27, align 4
  %t7 = add nsw i32 %t6, 4
  store i32 %t7, ptr %v27, align 4
  br label %L6
L6:
  %t8 = load i32, ptr %v27, align 4
  ret i32 %t8
}


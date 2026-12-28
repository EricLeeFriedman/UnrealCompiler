target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca i32, align 4
  store i32 0, ptr %v34, align 4
  br i1 true, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v34, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v34, align 4
  br label %L2
L2:
  %t2 = xor i1 false, true
  br i1 %t2, label %L3, label %L4
L3:
  %t3 = load i32, ptr %v34, align 4
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %v34, align 4
  br label %L4
L4:
  br i1 true, label %L5, label %L6
L5:
  %t5 = load i32, ptr %v34, align 4
  %t6 = add nsw i32 %t5, 4
  store i32 %t6, ptr %v34, align 4
  br label %L6
L6:
  %t7 = xor i1 false, true
  br i1 %t7, label %L7, label %L8
L7:
  %t8 = load i32, ptr %v34, align 4
  %t9 = add nsw i32 %t8, 8
  store i32 %t9, ptr %v34, align 4
  br label %L8
L8:
  %t10 = load i32, ptr %v34, align 4
  ret i32 %t10
}


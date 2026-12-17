target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  store i32 0, ptr %v37, align 4
  br i1 false, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v37, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v37, align 4
  br label %L2
L2:
  br i1 true, label %L3, label %L4
L3:
  %t2 = load i32, ptr %v37, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v37, align 4
  br label %L4
L4:
  %t4 = load i32, ptr %v37, align 4
  ret i32 %t4
}


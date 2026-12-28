target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca i32, align 4
  store i32 0, ptr %v12, align 4
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v13, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  br label %L5
L6:
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr %v12, align 4
  br label %L5
L5:
  %t4 = load i32, ptr %v12, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v12, align 4
  br label %L3
L3:
  %t6 = load i32, ptr %v13, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v13, align 4
  br label %L1
L4:
  br label %L7
L8:
  %t8 = load i32, ptr %v12, align 4
  %t9 = add nsw i32 %t8, 1000
  store i32 %t9, ptr %v12, align 4
  br label %L7
L7:
  %t10 = load i32, ptr %v12, align 4
  %t11 = add nsw i32 %t10, 10
  store i32 %t11, ptr %v12, align 4
  %t12 = load i32, ptr %v12, align 4
  ret i32 %t12
}


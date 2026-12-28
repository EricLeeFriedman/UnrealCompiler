target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store i32 5, ptr %v12, align 4
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v13, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  br label %L3
L3:
  %t2 = load i32, ptr %v13, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v13, align 4
  br label %L1
L4:
  store i32 7, ptr %v14, align 4
  %t4 = load i32, ptr %v14, align 4
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L5, label %L6
L5:
  br label %L6
L6:
  store i32 2, ptr %v15, align 4
  %t6 = load i32, ptr %v15, align 4
  switch i32 %t6, label %L7 [
    i32 2, label %L8
  ]
L8:
  br label %L7
L7:
  store i32 9, ptr %v16, align 4
  %t7 = load i32, ptr %v12, align 4
  ret i32 %t7
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca i32, align 4
  store i32 0, ptr %v43, align 4
  br i1 true, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v43, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v43, align 4
  br label %L2
L2:
  br i1 false, label %L3, label %L4
L3:
  %t2 = load i32, ptr %v43, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v43, align 4
  br label %L4
L4:
  br i1 true, label %L5, label %L6
L5:
  %t4 = load i32, ptr %v43, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v43, align 4
  br label %L6
L6:
  br i1 true, label %L7, label %L8
L7:
  %t6 = load i32, ptr %v43, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %v43, align 4
  br label %L8
L8:
  br i1 false, label %L9, label %L10
L9:
  %t8 = load i32, ptr %v43, align 4
  %t9 = add nsw i32 %t8, 10000
  store i32 %t9, ptr %v43, align 4
  br label %L10
L10:
  br i1 true, label %L11, label %L12
L11:
  %t10 = load i32, ptr %v43, align 4
  %t11 = add nsw i32 %t10, 100000
  store i32 %t11, ptr %v43, align 4
  br label %L12
L12:
  br i1 false, label %L13, label %L14
L13:
  %t12 = load i32, ptr %v43, align 4
  %t13 = add nsw i32 %t12, 1000000
  store i32 %t13, ptr %v43, align 4
  br label %L14
L14:
  %t14 = load i32, ptr %v43, align 4
  ret i32 %t14
}


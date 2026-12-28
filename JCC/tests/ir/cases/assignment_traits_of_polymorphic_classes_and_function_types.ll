target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca i32, align 4
  store i32 0, ptr %v24, align 4
  br i1 true, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v24, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v24, align 4
  br label %L2
L2:
  br i1 true, label %L3, label %L4
L3:
  %t2 = load i32, ptr %v24, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v24, align 4
  br label %L4
L4:
  br i1 true, label %L5, label %L6
L5:
  %t4 = load i32, ptr %v24, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v24, align 4
  br label %L6
L6:
  br i1 false, label %L7, label %L8
L7:
  %t6 = load i32, ptr %v24, align 4
  %t7 = or i32 %t6, 8
  store i32 %t7, ptr %v24, align 4
  br label %L8
L8:
  br i1 false, label %L9, label %L10
L9:
  %t8 = load i32, ptr %v24, align 4
  %t9 = or i32 %t8, 16
  store i32 %t9, ptr %v24, align 4
  br label %L10
L10:
  br i1 false, label %L11, label %L12
L11:
  %t10 = load i32, ptr %v24, align 4
  %t11 = or i32 %t10, 32
  store i32 %t11, ptr %v24, align 4
  br label %L12
L12:
  br i1 false, label %L13, label %L14
L13:
  %t12 = load i32, ptr %v24, align 4
  %t13 = or i32 %t12, 64
  store i32 %t13, ptr %v24, align 4
  br label %L14
L14:
  br i1 false, label %L15, label %L16
L15:
  %t14 = load i32, ptr %v24, align 4
  %t15 = or i32 %t14, 128
  store i32 %t15, ptr %v24, align 4
  br label %L16
L16:
  %t16 = load i32, ptr %v24, align 4
  ret i32 %t16
}


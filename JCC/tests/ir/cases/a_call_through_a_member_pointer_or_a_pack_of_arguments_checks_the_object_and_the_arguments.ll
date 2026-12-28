target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  store i32 0, ptr %v37, align 4
  %t0 = xor i1 false, true
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v37, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v37, align 4
  br label %L2
L2:
  %t3 = xor i1 false, true
  br i1 %t3, label %L3, label %L4
L3:
  %t4 = load i32, ptr %v37, align 4
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v37, align 4
  br label %L4
L4:
  br i1 true, label %L5, label %L6
L5:
  %t6 = load i32, ptr %v37, align 4
  %t7 = add nsw i32 %t6, 4
  store i32 %t7, ptr %v37, align 4
  br label %L6
L6:
  br i1 true, label %L7, label %L8
L7:
  %t8 = load i32, ptr %v37, align 4
  %t9 = add nsw i32 %t8, 8
  store i32 %t9, ptr %v37, align 4
  br label %L8
L8:
  %t10 = xor i1 false, true
  br i1 %t10, label %L9, label %L10
L9:
  %t11 = load i32, ptr %v37, align 4
  %t12 = add nsw i32 %t11, 16
  store i32 %t12, ptr %v37, align 4
  br label %L10
L10:
  br i1 true, label %L11, label %L12
L11:
  %t13 = load i32, ptr %v37, align 4
  %t14 = add nsw i32 %t13, 32
  store i32 %t14, ptr %v37, align 4
  br label %L12
L12:
  %t15 = xor i1 false, true
  br i1 %t15, label %L13, label %L14
L13:
  %t16 = load i32, ptr %v37, align 4
  %t17 = add nsw i32 %t16, 64
  store i32 %t17, ptr %v37, align 4
  br label %L14
L14:
  br i1 true, label %L15, label %L16
L15:
  %t18 = load i32, ptr %v37, align 4
  %t19 = add nsw i32 %t18, 128
  store i32 %t19, ptr %v37, align 4
  br label %L16
L16:
  %t20 = load i32, ptr %v37, align 4
  ret i32 %t20
}


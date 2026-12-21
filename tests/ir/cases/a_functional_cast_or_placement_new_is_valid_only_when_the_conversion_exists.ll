target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  store i32 0, ptr %v33, align 4
  %t0 = xor i1 false, true
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v33, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v33, align 4
  br label %L2
L2:
  %t3 = xor i1 false, true
  br i1 %t3, label %L3, label %L4
L3:
  %t4 = load i32, ptr %v33, align 4
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v33, align 4
  br label %L4
L4:
  %t6 = xor i1 false, true
  br i1 %t6, label %L5, label %L6
L5:
  %t7 = load i32, ptr %v33, align 4
  %t8 = add nsw i32 %t7, 4
  store i32 %t8, ptr %v33, align 4
  br label %L6
L6:
  br i1 true, label %L7, label %L8
L7:
  %t9 = load i32, ptr %v33, align 4
  %t10 = add nsw i32 %t9, 8
  store i32 %t10, ptr %v33, align 4
  br label %L8
L8:
  br i1 true, label %L9, label %L10
L9:
  %t11 = load i32, ptr %v33, align 4
  %t12 = add nsw i32 %t11, 16
  store i32 %t12, ptr %v33, align 4
  br label %L10
L10:
  %t13 = xor i1 false, true
  br i1 %t13, label %L11, label %L12
L11:
  %t14 = load i32, ptr %v33, align 4
  %t15 = add nsw i32 %t14, 32
  store i32 %t15, ptr %v33, align 4
  br label %L12
L12:
  %t16 = xor i1 false, true
  br i1 %t16, label %L13, label %L14
L13:
  %t17 = load i32, ptr %v33, align 4
  %t18 = add nsw i32 %t17, 64
  store i32 %t18, ptr %v33, align 4
  br label %L14
L14:
  br i1 true, label %L15, label %L16
L15:
  %t19 = load i32, ptr %v33, align 4
  %t20 = add nsw i32 %t19, 128
  store i32 %t20, ptr %v33, align 4
  br label %L16
L16:
  %t21 = load i32, ptr %v33, align 4
  ret i32 %t21
}


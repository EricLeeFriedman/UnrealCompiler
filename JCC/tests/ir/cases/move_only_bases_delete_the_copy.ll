target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca i32, align 4
  store i32 0, ptr %v28, align 4
  %t0 = xor i1 false, true
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v28, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v28, align 4
  br label %L2
L2:
  %t3 = xor i1 false, true
  br i1 %t3, label %L3, label %L4
L3:
  %t4 = load i32, ptr %v28, align 4
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v28, align 4
  br label %L4
L4:
  %t6 = xor i1 false, true
  br i1 %t6, label %L5, label %L6
L5:
  %t7 = load i32, ptr %v28, align 4
  %t8 = add nsw i32 %t7, 4
  store i32 %t8, ptr %v28, align 4
  br label %L6
L6:
  %t9 = xor i1 false, true
  br i1 %t9, label %L7, label %L8
L7:
  %t10 = load i32, ptr %v28, align 4
  %t11 = add nsw i32 %t10, 8
  store i32 %t11, ptr %v28, align 4
  br label %L8
L8:
  %t12 = xor i1 false, true
  br i1 %t12, label %L9, label %L10
L9:
  %t13 = load i32, ptr %v28, align 4
  %t14 = add nsw i32 %t13, 16
  store i32 %t14, ptr %v28, align 4
  br label %L10
L10:
  br i1 true, label %L11, label %L12
L11:
  %t15 = load i32, ptr %v28, align 4
  %t16 = add nsw i32 %t15, 32
  store i32 %t16, ptr %v28, align 4
  br label %L12
L12:
  %t17 = xor i1 false, true
  br i1 %t17, label %L13, label %L14
L13:
  %t18 = load i32, ptr %v28, align 4
  %t19 = add nsw i32 %t18, 64
  store i32 %t19, ptr %v28, align 4
  br label %L14
L14:
  br i1 true, label %L15, label %L16
L15:
  %t20 = load i32, ptr %v28, align 4
  %t21 = add nsw i32 %t20, 128
  store i32 %t21, ptr %v28, align 4
  br label %L16
L16:
  br i1 true, label %L17, label %L18
L17:
  br label %L18
L18:
  %t22 = phi i1 [ false, %L16 ], [ true, %L17 ]
  br i1 %t22, label %L19, label %L20
L19:
  %t23 = load i32, ptr %v28, align 4
  %t24 = add nsw i32 %t23, 256
  store i32 %t24, ptr %v28, align 4
  br label %L20
L20:
  %t25 = load i32, ptr %v28, align 4
  %t26 = srem i32 %t25, 251
  ret i32 %t26
}


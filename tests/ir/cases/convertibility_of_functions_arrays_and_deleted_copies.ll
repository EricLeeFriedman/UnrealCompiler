target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca i32, align 4
  store i32 0, ptr %v23, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t1 = load i32, ptr %v23, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v23, align 4
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t4 = load i32, ptr %v23, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v23, align 4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t7 = load i32, ptr %v23, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v23, align 4
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t10 = load i32, ptr %v23, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v23, align 4
  br i1 true, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t13 = load i32, ptr %v23, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v23, align 4
  br i1 false, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ 32, %L16 ], [ 0, %L17 ]
  %t16 = load i32, ptr %v23, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v23, align 4
  br i1 false, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ 64, %L19 ], [ 0, %L20 ]
  %t19 = load i32, ptr %v23, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v23, align 4
  br i1 false, label %L22, label %L23
L22:
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ 128, %L22 ], [ 0, %L23 ]
  %t22 = load i32, ptr %v23, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v23, align 4
  br i1 false, label %L25, label %L26
L25:
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ 256, %L25 ], [ 0, %L26 ]
  %t25 = load i32, ptr %v23, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v23, align 4
  %t27 = load i32, ptr %v23, align 4
  ret i32 %t27
}


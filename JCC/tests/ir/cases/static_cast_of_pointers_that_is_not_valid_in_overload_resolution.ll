target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca i32, align 4
  store i32 0, ptr %v42, align 4
  %t0 = icmp eq i64 2, 2
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = load i32, ptr %v42, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v42, align 4
  %t4 = icmp eq i64 2, 2
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t6 = load i32, ptr %v42, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v42, align 4
  %t8 = icmp eq i64 1, 1
  br i1 %t8, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t10 = load i32, ptr %v42, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v42, align 4
  %t12 = icmp eq i64 1, 1
  br i1 %t12, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t13 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t14 = load i32, ptr %v42, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v42, align 4
  %t16 = icmp eq i64 1, 1
  br i1 %t16, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t17 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t18 = load i32, ptr %v42, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v42, align 4
  %t20 = icmp eq i64 2, 2
  br i1 %t20, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t21 = phi i32 [ 32, %L16 ], [ 0, %L17 ]
  %t22 = load i32, ptr %v42, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v42, align 4
  %t24 = icmp eq i64 2, 2
  br i1 %t24, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t25 = phi i32 [ 64, %L19 ], [ 0, %L20 ]
  %t26 = load i32, ptr %v42, align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr %v42, align 4
  %t28 = icmp eq i64 1, 1
  br i1 %t28, label %L22, label %L23
L22:
  br label %L24
L23:
  br label %L24
L24:
  %t29 = phi i32 [ 128, %L22 ], [ 0, %L23 ]
  %t30 = load i32, ptr %v42, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v42, align 4
  %t32 = load i32, ptr %v42, align 4
  ret i32 %t32
}


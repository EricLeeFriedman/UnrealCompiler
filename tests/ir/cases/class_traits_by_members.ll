target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = icmp ne i32 0, 0
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = icmp ne i32 0, 0
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  %t3 = icmp ne i32 1, 0
  %t4 = xor i1 %t3, true
  br label %L4
L4:
  %t5 = phi i1 [ true, %L2 ], [ %t4, %L3 ]
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 1
L6:
  %t6 = icmp ne i32 0, 0
  br i1 %t6, label %L8, label %L7
L7:
  %t7 = icmp ne i32 1, 0
  %t8 = xor i1 %t7, true
  br label %L8
L8:
  %t9 = phi i1 [ true, %L6 ], [ %t8, %L7 ]
  br i1 %t9, label %L10, label %L9
L9:
  %t10 = icmp ne i32 0, 0
  br label %L10
L10:
  %t11 = phi i1 [ true, %L8 ], [ %t10, %L9 ]
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 2
L12:
  %t12 = icmp ne i32 0, 0
  br i1 %t12, label %L14, label %L13
L13:
  %t13 = icmp ne i32 0, 0
  br label %L14
L14:
  %t14 = phi i1 [ true, %L12 ], [ %t13, %L13 ]
  br i1 %t14, label %L15, label %L16
L15:
  ret i32 3
L16:
  %t15 = icmp ne i32 1, 0
  %t16 = xor i1 %t15, true
  br i1 %t16, label %L18, label %L17
L17:
  %t17 = icmp ne i32 1, 0
  %t18 = xor i1 %t17, true
  br label %L18
L18:
  %t19 = phi i1 [ true, %L16 ], [ %t18, %L17 ]
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 4
L20:
  %t20 = icmp ne i32 1, 0
  %t21 = xor i1 %t20, true
  br i1 %t21, label %L22, label %L21
L21:
  %t22 = icmp ne i32 0, 0
  br label %L22
L22:
  %t23 = phi i1 [ true, %L20 ], [ %t22, %L21 ]
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 5
L24:
  %t24 = icmp ne i32 0, 0
  br i1 %t24, label %L26, label %L25
L25:
  %t25 = icmp ne i32 1, 0
  %t26 = xor i1 %t25, true
  br label %L26
L26:
  %t27 = phi i1 [ true, %L24 ], [ %t26, %L25 ]
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 6
L28:
  %t28 = icmp ne i32 1, 0
  %t29 = xor i1 %t28, true
  br i1 %t29, label %L29, label %L30
L29:
  ret i32 7
L30:
  %t30 = icmp ne i32 1, 0
  %t31 = xor i1 %t30, true
  br i1 %t31, label %L32, label %L31
L31:
  %t32 = icmp ne i32 1, 0
  %t33 = xor i1 %t32, true
  br label %L32
L32:
  %t34 = phi i1 [ true, %L30 ], [ %t33, %L31 ]
  br i1 %t34, label %L34, label %L33
L33:
  %t35 = icmp ne i32 0, 0
  br label %L34
L34:
  %t36 = phi i1 [ true, %L32 ], [ %t35, %L33 ]
  br i1 %t36, label %L36, label %L35
L35:
  %t37 = icmp ne i32 0, 0
  br label %L36
L36:
  %t38 = phi i1 [ true, %L34 ], [ %t37, %L35 ]
  br i1 %t38, label %L37, label %L38
L37:
  ret i32 8
L38:
  ret i32 0
}


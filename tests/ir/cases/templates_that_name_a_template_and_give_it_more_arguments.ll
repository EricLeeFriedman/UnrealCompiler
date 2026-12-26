target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = icmp ne i32 4, 4
  br i1 %t0, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t1 = icmp ne i32 4, 4
  br i1 %t1, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t2 = icmp ne i32 3, 3
  br i1 %t2, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t3 = icmp ne i32 4, 4
  br i1 %t3, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t4 = icmp ne i32 4, 4
  br i1 %t4, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t5 = icmp ne i32 4, 4
  br i1 %t5, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t6 = icmp ne i32 2, 2
  br i1 %t6, label %L14, label %L13
L13:
  %t7 = icmp ne i32 1, 1
  br label %L14
L14:
  %t8 = phi i1 [ true, %L12 ], [ %t7, %L13 ]
  br i1 %t8, label %L15, label %L16
L15:
  ret i32 7
L16:
  %t9 = icmp ne i32 2, 2
  br i1 %t9, label %L18, label %L17
L17:
  %t10 = icmp ne i32 2, 2
  br label %L18
L18:
  %t11 = phi i1 [ true, %L16 ], [ %t10, %L17 ]
  br i1 %t11, label %L20, label %L19
L19:
  %t12 = icmp ne i32 1, 1
  br label %L20
L20:
  %t13 = phi i1 [ true, %L18 ], [ %t12, %L19 ]
  br i1 %t13, label %L21, label %L22
L21:
  ret i32 8
L22:
  %t14 = icmp ne i32 4, 4
  br i1 %t14, label %L23, label %L24
L23:
  ret i32 9
L24:
  %t15 = icmp ne i32 4, 4
  br i1 %t15, label %L26, label %L25
L25:
  %t16 = icmp ne i32 4, 4
  br label %L26
L26:
  %t17 = phi i1 [ true, %L24 ], [ %t16, %L25 ]
  br i1 %t17, label %L28, label %L27
L27:
  %t18 = icmp ne i32 3, 3
  br label %L28
L28:
  %t19 = phi i1 [ true, %L26 ], [ %t18, %L27 ]
  br i1 %t19, label %L30, label %L29
L29:
  %t20 = icmp ne i32 4, 4
  br label %L30
L30:
  %t21 = phi i1 [ true, %L28 ], [ %t20, %L29 ]
  br i1 %t21, label %L31, label %L32
L31:
  ret i32 10
L32:
  ret i32 0
}


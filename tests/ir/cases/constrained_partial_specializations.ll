target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = icmp ne i32 1, 1
  br i1 %t0, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t1 = icmp ne i32 1, 1
  br i1 %t1, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t2 = icmp ne i32 1, 1
  br i1 %t2, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t3 = icmp ne i32 1, 1
  br i1 %t3, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t4 = icmp ne i32 2, 2
  br i1 %t4, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t5 = icmp ne i32 2, 2
  br i1 %t5, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t6 = icmp ne i32 1, 1
  br i1 %t6, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t7 = icmp ne i32 1, 1
  br i1 %t7, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t8 = icmp ne i32 1, 1
  br i1 %t8, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t9 = icmp ne i32 1, 1
  br i1 %t9, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t10 = icmp ne i32 1, 1
  br i1 %t10, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t11 = icmp ne i32 1, 1
  br i1 %t11, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t12 = icmp ne i32 2, 2
  br i1 %t12, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t13 = icmp ne i32 2, 2
  br i1 %t13, label %L27, label %L28
L27:
  ret i32 14
L28:
  %t14 = icmp ne i32 2, 2
  br i1 %t14, label %L29, label %L30
L29:
  ret i32 15
L30:
  ret i32 0
}


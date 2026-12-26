target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v365 = alloca i32, align 4
  store i32 0, ptr %v365, align 4
  %t0 = icmp ne i64 7605636712576281716, 7605636712576281716
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v365, align 4
  %t2 = or i32 %t1, 1
  store i32 %t2, ptr %v365, align 4
  br label %L2
L2:
  %t3 = icmp ne i64 6176948156074053762, 6176948156074053762
  br i1 %t3, label %L3, label %L4
L3:
  %t4 = load i32, ptr %v365, align 4
  %t5 = or i32 %t4, 2
  store i32 %t5, ptr %v365, align 4
  br label %L4
L4:
  %t6 = icmp ne i64 6652985623756516650, 6652985623756516650
  br i1 %t6, label %L5, label %L6
L5:
  %t7 = load i32, ptr %v365, align 4
  %t8 = or i32 %t7, 4
  store i32 %t8, ptr %v365, align 4
  br label %L6
L6:
  %t9 = icmp ne i64 6141671025894115736, 6141671025894115736
  br i1 %t9, label %L7, label %L8
L7:
  %t10 = load i32, ptr %v365, align 4
  %t11 = or i32 %t10, 8
  store i32 %t11, ptr %v365, align 4
  br label %L8
L8:
  %t12 = icmp ne i64 484029944075956493, 484029944075956493
  br i1 %t12, label %L9, label %L10
L9:
  %t13 = load i32, ptr %v365, align 4
  %t14 = or i32 %t13, 16
  store i32 %t14, ptr %v365, align 4
  br label %L10
L10:
  %t15 = icmp ne i64 23, 23
  br i1 %t15, label %L11, label %L12
L11:
  %t16 = load i32, ptr %v365, align 4
  %t17 = or i32 %t16, 32
  store i32 %t17, ptr %v365, align 4
  br label %L12
L12:
  %t18 = load i32, ptr %v365, align 4
  ret i32 %t18
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 0)
  %t1 = call i32 @"??$bit@$00@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 2)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 3)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$bit@$00@@YAHH@Z"(i32 4)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 5)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 6)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 7)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 8)
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"??$bit@$00@@YAHH@Z"(i32 9)
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 10)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"??$bit@$00@@YAHH@Z"(i32 11)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 12)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 13)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"??$bit@$00@@YAHH@Z"(i32 14)
  %t28 = add nsw i32 %t26, %t27
  %t29 = call i32 @"??$bit@$00@@YAHH@Z"(i32 15)
  %t30 = add nsw i32 %t28, %t29
  %t31 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 16)
  %t32 = add nsw i32 %t30, %t31
  %t33 = call i32 @"??$bit@$00@@YAHH@Z"(i32 17)
  %t34 = add nsw i32 %t32, %t33
  %t35 = call i32 @"??$bit@$00@@YAHH@Z"(i32 18)
  %t36 = add nsw i32 %t34, %t35
  %t37 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 19)
  %t38 = add nsw i32 %t36, %t37
  %t39 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 20)
  %t40 = add nsw i32 %t38, %t39
  %t41 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 21)
  %t42 = add nsw i32 %t40, %t41
  %t43 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 22)
  %t44 = add nsw i32 %t42, %t43
  %t45 = call i32 @"??$bit@$00@@YAHH@Z"(i32 23)
  %t46 = add nsw i32 %t44, %t45
  %t47 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 24)
  %t48 = add nsw i32 %t46, %t47
  %t49 = call i32 @"??$bit@$00@@YAHH@Z"(i32 25)
  %t50 = add nsw i32 %t48, %t49
  ret i32 %t50
}

define linkonce_odr dso_local i32 @"??$bit@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  br i1 false, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v60, align 4
  %t1 = shl i32 1, %t0
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

$"??$bit@$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bit@$00@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  br i1 true, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v60, align 4
  %t1 = shl i32 1, %t0
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

$"??$bit@$00@@YAHH@Z" = comdat any


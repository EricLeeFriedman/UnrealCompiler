target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

@"?q13@@3HA" = dso_local global i32 1, align 4

@"?q14@@3HA" = dso_local global i32 8, align 4

@"?q15@@3HA" = dso_local global i32 2, align 4

@"?q16@@3HA" = dso_local global i32 3, align 4

@"?q17@@3HA" = dso_local global i32 4, align 4

@"?q18@@3HA" = dso_local global i32 7, align 4

@"?q19@@3HA" = dso_local global i32 6, align 4

@"?q20@@3HA" = dso_local global i32 5, align 4

@"?q21@@3HA" = dso_local global i32 5, align 4

@"?q26@@3HA" = dso_local global i32 2, align 4

@"?q27@@3HA" = dso_local global i32 3, align 4

@"?q28@@3HA" = dso_local global i32 1, align 4

@"?p1@@3HA" = dso_local global i32 2, align 4

@"?p2@@3HA" = dso_local global i32 3, align 4

@"?p3@@3HA" = dso_local global i32 4, align 4

define dso_local i32 @"?two@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v83 = alloca i32, align 4
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v83, align 4
  store i32 %a1, ptr %v84, align 4
  ret i32 0
}

define dso_local void @"?none@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?p1@@3HA", align 4
  %t1 = icmp eq i32 %t0, 2
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr @"?p2@@3HA", align 4
  %t3 = icmp eq i32 %t2, 3
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load i32, ptr @"?p3@@3HA", align 4
  %t6 = icmp eq i32 %t5, 4
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  %t8 = load i32, ptr @"?q13@@3HA", align 4
  %t9 = icmp eq i32 %t8, 1
  br label %L6
L6:
  %t10 = phi i1 [ false, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L7, label %L8
L7:
  %t11 = load i32, ptr @"?q14@@3HA", align 4
  %t12 = icmp eq i32 %t11, 8
  br label %L8
L8:
  %t13 = phi i1 [ false, %L6 ], [ %t12, %L7 ]
  br i1 %t13, label %L9, label %L10
L9:
  %t14 = load i32, ptr @"?q15@@3HA", align 4
  %t15 = icmp eq i32 %t14, 2
  br label %L10
L10:
  %t16 = phi i1 [ false, %L8 ], [ %t15, %L9 ]
  br i1 %t16, label %L11, label %L12
L11:
  %t17 = load i32, ptr @"?q16@@3HA", align 4
  %t18 = icmp eq i32 %t17, 3
  br label %L12
L12:
  %t19 = phi i1 [ false, %L10 ], [ %t18, %L11 ]
  br i1 %t19, label %L13, label %L14
L13:
  %t20 = load i32, ptr @"?q17@@3HA", align 4
  %t21 = icmp eq i32 %t20, 4
  br label %L14
L14:
  %t22 = phi i1 [ false, %L12 ], [ %t21, %L13 ]
  br i1 %t22, label %L15, label %L16
L15:
  %t23 = load i32, ptr @"?q18@@3HA", align 4
  %t24 = icmp eq i32 %t23, 7
  br label %L16
L16:
  %t25 = phi i1 [ false, %L14 ], [ %t24, %L15 ]
  br i1 %t25, label %L17, label %L18
L17:
  %t26 = load i32, ptr @"?q19@@3HA", align 4
  %t27 = icmp eq i32 %t26, 6
  br label %L18
L18:
  %t28 = phi i1 [ false, %L16 ], [ %t27, %L17 ]
  br i1 %t28, label %L19, label %L20
L19:
  %t29 = load i32, ptr @"?q20@@3HA", align 4
  %t30 = icmp eq i32 %t29, 5
  br label %L20
L20:
  %t31 = phi i1 [ false, %L18 ], [ %t30, %L19 ]
  br i1 %t31, label %L21, label %L22
L21:
  %t32 = load i32, ptr @"?q21@@3HA", align 4
  %t33 = icmp eq i32 %t32, 5
  br label %L22
L22:
  %t34 = phi i1 [ false, %L20 ], [ %t33, %L21 ]
  br i1 %t34, label %L23, label %L24
L23:
  %t35 = load i32, ptr @"?q26@@3HA", align 4
  %t36 = icmp eq i32 %t35, 2
  br label %L24
L24:
  %t37 = phi i1 [ false, %L22 ], [ %t36, %L23 ]
  br i1 %t37, label %L25, label %L26
L25:
  %t38 = load i32, ptr @"?q27@@3HA", align 4
  %t39 = icmp eq i32 %t38, 3
  br label %L26
L26:
  %t40 = phi i1 [ false, %L24 ], [ %t39, %L25 ]
  br i1 %t40, label %L27, label %L28
L27:
  %t41 = load i32, ptr @"?q28@@3HA", align 4
  %t42 = icmp eq i32 %t41, 1
  br label %L28
L28:
  %t43 = phi i1 [ false, %L26 ], [ %t42, %L27 ]
  br i1 %t43, label %L29, label %L30
L29:
  br label %L31
L30:
  br label %L31
L31:
  %t44 = phi i32 [ 0, %L29 ], [ 1, %L30 ]
  ret i32 %t44
}


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$p_1@$0A@@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"??$p_1@$0A@@@YAHXZ"()
  %t3 = and i32 %t2, 1
  %t4 = add nsw i32 8, %t3
  %t5 = call i32 @"??$p_1@$00@@YAHXZ"()
  %t6 = and i32 %t5, 1
  %t7 = mul nsw i32 %t6, 2
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$p_1@$01@@YAHXZ"()
  %t10 = and i32 %t9, 1
  %t11 = mul nsw i32 %t10, 4
  %t12 = add nsw i32 %t8, %t11
  br label %L3
L3:
  %t13 = phi i32 [ 0, %L1 ], [ %t12, %L2 ]
  ret i32 %t13
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$p_2@$0A@@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"??$p_2@$0A@@@YAHXZ"()
  %t3 = and i32 %t2, 1
  %t4 = add nsw i32 8, %t3
  %t5 = call i32 @"??$p_2@$00@@YAHXZ"()
  %t6 = and i32 %t5, 1
  %t7 = mul nsw i32 %t6, 2
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$p_2@$01@@YAHXZ"()
  %t10 = and i32 %t9, 1
  %t11 = mul nsw i32 %t10, 4
  %t12 = add nsw i32 %t8, %t11
  br label %L3
L3:
  %t13 = phi i32 [ 0, %L1 ], [ %t12, %L2 ]
  ret i32 %t13
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$p_3@$0A@@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"??$p_3@$0A@@@YAHXZ"()
  %t3 = and i32 %t2, 1
  %t4 = add nsw i32 8, %t3
  %t5 = call i32 @"??$p_3@$00@@YAHXZ"()
  %t6 = and i32 %t5, 1
  %t7 = mul nsw i32 %t6, 2
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$p_3@$01@@YAHXZ"()
  %t10 = and i32 %t9, 1
  %t11 = mul nsw i32 %t10, 4
  %t12 = add nsw i32 %t8, %t11
  br label %L3
L3:
  %t13 = phi i32 [ 0, %L1 ], [ %t12, %L2 ]
  ret i32 %t13
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$p_4@$0A@@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"??$p_4@$0A@@@YAHXZ"()
  %t3 = and i32 %t2, 1
  %t4 = add nsw i32 8, %t3
  %t5 = call i32 @"??$p_4@$00@@YAHXZ"()
  %t6 = and i32 %t5, 1
  %t7 = mul nsw i32 %t6, 2
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$p_4@$01@@YAHXZ"()
  %t10 = and i32 %t9, 1
  %t11 = mul nsw i32 %t10, 4
  %t12 = add nsw i32 %t8, %t11
  br label %L3
L3:
  %t13 = phi i32 [ 0, %L1 ], [ %t12, %L2 ]
  ret i32 %t13
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$p_5@$0A@@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"??$p_5@$0A@@@YAHXZ"()
  %t3 = and i32 %t2, 1
  %t4 = add nsw i32 8, %t3
  %t5 = call i32 @"??$p_5@$00@@YAHXZ"()
  %t6 = and i32 %t5, 1
  %t7 = mul nsw i32 %t6, 2
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$p_5@$01@@YAHXZ"()
  %t10 = and i32 %t9, 1
  %t11 = mul nsw i32 %t10, 4
  %t12 = add nsw i32 %t8, %t11
  br label %L3
L3:
  %t13 = phi i32 [ 0, %L1 ], [ %t12, %L2 ]
  ret i32 %t13
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$p_6@$0A@@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"??$p_6@$0A@@@YAHXZ"()
  %t3 = and i32 %t2, 1
  %t4 = add nsw i32 8, %t3
  %t5 = call i32 @"??$p_6@$00@@YAHXZ"()
  %t6 = and i32 %t5, 1
  %t7 = mul nsw i32 %t6, 2
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$p_6@$01@@YAHXZ"()
  %t10 = and i32 %t9, 1
  %t11 = mul nsw i32 %t10, 4
  %t12 = add nsw i32 %t8, %t11
  br label %L3
L3:
  %t13 = phi i32 [ 0, %L1 ], [ %t12, %L2 ]
  ret i32 %t13
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$p_7@$0A@@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"??$p_7@$0A@@@YAHXZ"()
  %t3 = and i32 %t2, 1
  %t4 = add nsw i32 8, %t3
  %t5 = call i32 @"??$p_7@$00@@YAHXZ"()
  %t6 = and i32 %t5, 1
  %t7 = mul nsw i32 %t6, 2
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$p_7@$01@@YAHXZ"()
  %t10 = and i32 %t9, 1
  %t11 = mul nsw i32 %t10, 4
  %t12 = add nsw i32 %t8, %t11
  br label %L3
L3:
  %t13 = phi i32 [ 0, %L1 ], [ %t12, %L2 ]
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v217 = alloca i32, align 4
  store i32 0, ptr %v217, align 4
  %t0 = load i32, ptr %v217, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v217, align 4
  %t4 = load i32, ptr %v217, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v217, align 4
  %t8 = load i32, ptr %v217, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v217, align 4
  %t12 = load i32, ptr %v217, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v217, align 4
  %t16 = load i32, ptr %v217, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v217, align 4
  %t20 = load i32, ptr %v217, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v217, align 4
  %t24 = load i32, ptr %v217, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v217, align 4
  %t28 = load i32, ptr %v217, align 4
  %t29 = and i32 %t28, 2147483647
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"??$p_1@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_1@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_1@$00@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_1@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_1@$01@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_1@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_2@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_2@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_2@$00@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_2@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_2@$01@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_2@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_3@$0A@@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 3, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$p_3@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_3@$00@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 3, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$p_3@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_3@$01@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 3, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$p_3@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_4@$0A@@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 3, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$p_4@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_4@$00@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 3, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$p_4@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_4@$01@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 3, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$p_4@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_5@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_5@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_5@$00@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_5@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_5@$01@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_5@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_6@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_6@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_6@$00@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_6@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_6@$01@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_6@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_7@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_7@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_7@$00@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_7@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p_7@$01@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$p_7@$01@@YAHXZ" = comdat any

@"?i@@3HA" = external dso_local global i32, align 4

@"?ci@@3HB" = external dso_local global i32, align 4

@"?ai@@3PAHA" = external dso_local global [3 x i32], align 4


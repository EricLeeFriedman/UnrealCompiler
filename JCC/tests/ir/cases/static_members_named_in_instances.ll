target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?base@Ver@@2HA" = dso_local global i32 40, align 4

@"?count@Ver@@2HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$ver_of@H@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$ver_of@D@@YAHD@Z"(i8 99)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?mark@?$Prop@_J$02@@QEBAHH@Z"(ptr %v36, i32 1)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?mark@?$Prop@D$00@@QEBAHH@Z"(ptr %v37, i32 0)
  %t8 = mul nsw i32 %t7, 10000000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$flag_of@_J$02@@YAHAEBU?$Prop@_J$02@@@Z"(ptr %v36)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"??$flag_of@D$00@@YAHAEBU?$Prop@D$00@@@Z"(ptr %v37)
  %t13 = mul nsw i32 %t12, 3
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"??$ver_of@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr @"?count@Ver@@2HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?count@Ver@@2HA", align 4
  %t2 = load i32, ptr @"?base@Ver@@2HA", align 4
  %t3 = trunc i64 4 to i32
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr @"?count@Ver@@2HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$ver_of@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ver_of@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v25 = alloca i8, align 1
  store i8 %a0, ptr %v25, align 1
  %t0 = load i32, ptr @"?count@Ver@@2HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?count@Ver@@2HA", align 4
  %t2 = load i32, ptr @"?base@Ver@@2HA", align 4
  %t3 = trunc i64 1 to i32
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr @"?count@Ver@@2HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$ver_of@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?mark@?$Prop@_J$02@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = or i32 %t0, 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 256, %L1 ], [ 0, %L2 ]
  %t3 = or i32 %t1, %t2
  ret i32 %t3
}

$"?mark@?$Prop@_J$02@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?mark@?$Prop@D$00@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = or i32 %t0, 2
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 256, %L1 ], [ 0, %L2 ]
  %t3 = or i32 %t1, %t2
  ret i32 %t3
}

$"?mark@?$Prop@D$00@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$flag_of@_J$02@@YAHAEBU?$Prop@_J$02@@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t1 = add nsw i32 8, %t0
  ret i32 %t1
}

$"??$flag_of@_J$02@@YAHAEBU?$Prop@_J$02@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$flag_of@D$00@@YAHAEBU?$Prop@D$00@@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t1 = add nsw i32 2, %t0
  ret i32 %t1
}

$"??$flag_of@D$00@@YAHAEBU?$Prop@D$00@@@Z" = comdat any


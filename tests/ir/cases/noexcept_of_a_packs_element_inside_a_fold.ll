target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@@YAHHH@Z"(i32 1, i32 2)
  %t1 = call i32 @"??$f@H@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v15 = alloca i8, align 1
  %v16 = alloca i8, align 1
  %v17 = alloca i8, align 1
  %v18 = alloca i8, align 1
  store i32 %a0, ptr %v25, align 4
  store i32 %a1, ptr %v26, align 4
  br i1 true, label %L2, label %L1
L2:
  br label %L1
L1:
  %t0 = phi i1 [ false, %L0 ], [ true, %L2 ]
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v15, align 1
  br i1 true, label %L4, label %L3
L4:
  br i1 true, label %L5, label %L3
L5:
  br label %L3
L3:
  %t2 = phi i1 [ false, %L1 ], [ false, %L4 ], [ true, %L5 ]
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v16, align 1
  br i1 true, label %L6, label %L7
L7:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L3 ], [ true, %L7 ]
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %v17, align 1
  br i1 true, label %L9, label %L8
L9:
  br label %L8
L8:
  %t6 = phi i1 [ false, %L6 ], [ true, %L9 ]
  %t7 = zext i1 %t6 to i8
  store i8 %t7, ptr %v18, align 1
  %t8 = load i8, ptr %v15, align 1
  %t9 = trunc i8 %t8 to i1
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 1000
  %t12 = load i8, ptr %v16, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t11, %t15
  %t17 = load i8, ptr %v17, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t16, %t20
  %t22 = load i8, ptr %v18, align 1
  %t23 = trunc i8 %t22 to i1
  %t24 = zext i1 %t23 to i32
  %t25 = add nsw i32 %t21, %t24
  ret i32 %t25
}

$"??$f@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  %v15 = alloca i8, align 1
  %v16 = alloca i8, align 1
  %v17 = alloca i8, align 1
  %v18 = alloca i8, align 1
  store i32 %a0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = phi i1 [ true, %L0 ]
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v15, align 1
  br i1 true, label %L3, label %L2
L3:
  br label %L2
L2:
  %t2 = phi i1 [ false, %L1 ], [ true, %L3 ]
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v16, align 1
  br label %L4
L4:
  %t4 = phi i1 [ true, %L2 ]
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %v17, align 1
  br label %L5
L5:
  %t6 = phi i1 [ true, %L4 ]
  %t7 = zext i1 %t6 to i8
  store i8 %t7, ptr %v18, align 1
  %t8 = load i8, ptr %v15, align 1
  %t9 = trunc i8 %t8 to i1
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 1000
  %t12 = load i8, ptr %v16, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t11, %t15
  %t17 = load i8, ptr %v17, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t16, %t20
  %t22 = load i8, ptr %v18, align 1
  %t23 = trunc i8 %t22 to i1
  %t24 = zext i1 %t23 to i32
  %t25 = add nsw i32 %t21, %t24
  ret i32 %t25
}

$"??$f@H@@YAHH@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 100, %L1 ], [ 7, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 20, %L4 ], [ 100, %L5 ]
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v36, align 4
  store i32 0, ptr %v37, align 4
  br label %L7
L7:
  %t3 = load i32, ptr %v37, align 4
  %t4 = icmp slt i32 %t3, 3
  br i1 %t4, label %L8, label %L10
L8:
  %t5 = load i8, ptr %m0, align 1
  %t6 = call i32 @"??$deduce@HDJ@@YAHU?$Pack@HDJ@@@Z"(i8 %t5)
  %t7 = load i8, ptr %m1, align 1
  %t8 = call i32 @"??$deduce@HDJ@@YAHU?$Pack@HDJ@@@Z"(i8 %t7)
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$deduce@H@@YAHH@Z"(i32 5)
  %t11 = add nsw i32 %t9, %t10
  %t12 = load i32, ptr %v36, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v36, align 4
  br label %L9
L9:
  %t14 = load i32, ptr %v37, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v37, align 4
  br label %L7
L10:
  %t16 = load i32, ptr %v36, align 4
  %t17 = srem i32 %t16, 251
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$deduce@HDJ@@YAHU?$Pack@HDJ@@@Z"(i8 %a0) comdat {
L0:
  %v32 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v32, align 1
  %t0 = trunc i64 2 to i32
  %t1 = add nsw i32 2, %t0
  ret i32 %t1
}

$"??$deduce@HDJ@@YAHU?$Pack@HDJ@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduce@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 1
}

$"??$deduce@H@@YAHH@Z" = comdat any


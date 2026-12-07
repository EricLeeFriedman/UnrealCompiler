target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = call i64 @"?Clamp@M@@SA_J_JHH@Z"(i64 %t1, i32 0, i32 3)
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHH@Z"(i32 7)
  %t1 = call i32 @"?f@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = sub nsw i32 0, 4
  %t5 = call i32 @"?f@@YAHH@Z"(i32 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i64 @"?Clamp@M@@SA_J_JHH@Z"(i64 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v32 = alloca i64, align 8
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store i64 %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  store i32 %a2, ptr %v34, align 4
  %t0 = load i64, ptr %v32, align 8
  %t1 = load i32, ptr %v33, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = load i32, ptr %v34, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = call i64 @"??$Clamp@_J@M@@SA_J_J00@Z"(i64 %t0, i64 %t2, i64 %t4)
  %t6 = sext i32 2 to i64
  %t7 = mul nsw i64 %t5, %t6
  ret i64 %t7
}

$"?Clamp@M@@SA_J_JHH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$Clamp@_J@M@@SA_J_J00@Z"(i64 %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v19 = alloca i64, align 8
  %v20 = alloca i64, align 8
  %v21 = alloca i64, align 8
  store i64 %a0, ptr %v19, align 8
  store i64 %a1, ptr %v20, align 8
  store i64 %a2, ptr %v21, align 8
  %t0 = load i64, ptr %v19, align 8
  %t1 = load i64, ptr %v20, align 8
  %t2 = icmp slt i64 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  %t3 = load i64, ptr %v19, align 8
  %t4 = load i64, ptr %v21, align 8
  %t5 = icmp slt i64 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi ptr [ %v19, %L4 ], [ %v21, %L5 ]
  br label %L3
L3:
  %t7 = phi ptr [ %v20, %L1 ], [ %t6, %L6 ]
  %t8 = load i64, ptr %t7, align 8
  ret i64 %t8
}

$"??$Clamp@_J@M@@SA_J_J00@Z" = comdat any


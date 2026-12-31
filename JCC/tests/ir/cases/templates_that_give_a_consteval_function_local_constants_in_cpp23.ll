target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  store i32 1, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v26, align 4
  %t2 = load i32, ptr %v26, align 4
  call void @"??$add@H@@YAXAEAHH@Z"(ptr %v25, i32 %t2)
  %t3 = load i32, ptr %v26, align 4
  call void @"??$add@H@@YAXAEAHH@Z"(ptr %v25, i32 %t3)
  %t4 = load i32, ptr %v25, align 4
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$add@H@@YAXAEAHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i8, align 1
  store ptr %a0, ptr %v14, align 8
  store i32 %a1, ptr %v15, align 4
  store i32 5, ptr %v20, align 4
  store i32 7, ptr %v21, align 4
  store i32 3, ptr %v22, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v23, align 1
  %t1 = add nsw i32 10, 14
  %t2 = add nsw i32 %t1, 6
  %t3 = add nsw i32 %t2, 2
  %t4 = load ptr, ptr %v14, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr %v15, align 4
  %t8 = load ptr, ptr %v14, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  ret void
}

$"??$add@H@@YAXAEAHH@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHD@Z"(i8 %a0) {
L0:
  %v15 = alloca i8, align 1
  store i8 %a0, ptr %v15, align 1
  ret i32 1
}

define dso_local i32 @"?f1@@YAHH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  ret i32 2
}

define dso_local i32 @"?f2@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  ret i32 2
}

define dso_local i32 @"?f2@@YAHD@Z"(i8 %a0) {
L0:
  %v21 = alloca i8, align 1
  store i8 %a0, ptr %v21, align 1
  ret i32 1
}

define dso_local i32 @"?f6@@YAHI@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  ret i32 1
}

define dso_local i32 @"?f6@@YAHH@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca i32, align 4
  store i32 0, ptr %v28, align 4
  %t0 = call i32 @"?f1@@YAHD@Z"(i8 0)
  %t1 = load i32, ptr %v28, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v28, align 4
  %t3 = call i32 @"?f2@@YAHD@Z"(i8 0)
  %t4 = load i32, ptr %v28, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v28, align 4
  %t6 = call i32 @"?f6@@YAHI@Z"(i32 0)
  %t7 = load i32, ptr %v28, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v28, align 4
  %t9 = load i32, ptr %v28, align 4
  %t10 = add nsw i32 %t9, 4
  ret i32 %t10
}


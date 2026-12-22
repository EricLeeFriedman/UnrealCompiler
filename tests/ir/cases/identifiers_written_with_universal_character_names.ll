target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?café@@3HA" = dso_local global i32 3, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?über@@YAHH@Z"(i32 0)
  %t1 = call i32 @"?über@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?über@@YAHH@Z"(i32 2)
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr @"?café@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?über@@YAHH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}


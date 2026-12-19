target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?add@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v11 = alloca i32, align 4
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  store i32 %a1, ptr %v12, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = load i32, ptr %v12, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v14, align 4
  %t2 = call i32 @"?add@@YAHHH@Z"(i32 %t0, i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?add@@YAHHH@Z"(i32 1, i32 2)
  %t1 = call i32 @"?twice@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}


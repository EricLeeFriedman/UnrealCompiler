target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca [42 x i32], align 4
  store i32 42, ptr %v29, align 4
  %t0 = call i32 @"??$h@_K$0CK@@@YAHAEAY0CK@H@Z"(ptr %v30)
  %t1 = load i32, ptr %v29, align 4
  %t2 = call i32 @"??$f@H$0CK@@@YAHHAEAY0CK@H@Z"(i32 %t1, ptr %v30)
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v29, align 4
  %t5 = call i32 @"??$g@H$0CK@@@YAHAEAY0CK@HH@Z"(ptr %v30, i32 %t4)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$h@_K$0CK@@@YAHAEAY0CK@H@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = trunc i64 42 to i32
  ret i32 %t0
}

$"??$h@_K$0CK@@@YAHAEAY0CK@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H$0CK@@@YAHHAEAY0CK@H@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  store i32 %a0, ptr %v18, align 4
  store ptr %a1, ptr %v19, align 8
  ret i32 42
}

$"??$f@H$0CK@@@YAHHAEAY0CK@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H$0CK@@@YAHAEAY0CK@HH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = trunc i64 42 to i32
  ret i32 %t0
}

$"??$g@H$0CK@@@YAHAEAY0CK@HH@Z" = comdat any


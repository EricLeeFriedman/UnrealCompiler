target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?foo@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?bar@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  ret i32 %t0
}

define dso_local i32 @"?takes_function_pointer@@YAHP6AXXZ@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?takes_other_pointer@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 %t0(i32 2)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?takes_function_pointer@@YAHP6AXXZ@Z"(ptr @"?foo@@YAXXZ")
  %t1 = call i32 @"?takes_other_pointer@@YAHP6AHH@Z@Z"(ptr @"?bar@@YAHH@Z")
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$auto_parenthesised@H@@YAHH@Z"(i32 3)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$template_parenthesised@H@@YAHH@Z"(i32 4)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$auto_parenthesised@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  ret i32 %t0
}

$"??$auto_parenthesised@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$template_parenthesised@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  ret i32 %t0
}

$"??$template_parenthesised@H@@YAHH@Z" = comdat any


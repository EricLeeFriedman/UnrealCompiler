target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?manip@@YAHAEAU?$Out@D@@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$ins@D@@YAHAEAU?$Out@D@@P6AH0@Z@Z"(ptr %v33, ptr @"?manip@@YAHAEAU?$Out@D@@@Z")
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$ins@D@@YAHAEAU?$Out@D@@P6AH0@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call i32 %t0(ptr %t1)
  ret i32 %t2
}

$"??$ins@D@@YAHAEAU?$Out@D@@P6AH0@Z@Z" = comdat any


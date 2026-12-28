target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?g7@@YA@AEAUS@@@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 3, ptr %v29, align 4
  %t0 = call i32 @"??$g5@US@@@@YA?A_PAEAUS@@@Z"(ptr %v29)
  %t1 = call ptr @"??$g6@US@@@@YAAEA_PAEAUS@@@Z"(ptr %v29)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = call ptr @"?g7@@YA@AEAUS@@@Z"(ptr %v29)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$g8@US@@@@YA?A_PAEAUS@@@Z"(ptr %v29)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$g5@US@@@@YA?A_PAEAUS@@@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$g5@US@@@@YA?A_PAEAUS@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$g6@US@@@@YAAEA_PAEAUS@@@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  ret ptr %t0
}

$"??$g6@US@@@@YAAEA_PAEAUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g8@US@@@@YA?A_PAEAUS@@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  ret i32 1
}

$"??$g8@US@@@@YA?A_PAEAUS@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


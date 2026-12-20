target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v15 = alloca i8, align 1
  %v16 = alloca i12, align 2
  %t0 = trunc i32 5 to i8
  store i8 %t0, ptr %v15, align 1
  %t1 = trunc i32 7 to i12
  store i12 %t1, ptr %v16, align 2
  %t2 = load i8, ptr %v15, align 1
  %t3 = load i12, ptr %v16, align 2
  %t4 = sext i8 %t2 to i12
  %t5 = add i12 %t4, %t3
  %t6 = call i9 @"??$make@$08@@YAU?$_BitInt@$08@__clang@@XZ"()
  %t7 = sext i9 %t6 to i12
  %t8 = add i12 %t5, %t7
  %t9 = zext i12 %t8 to i32
  ret i32 %t9
}

define linkonce_odr dso_local i9 @"??$make@$08@@YAU?$_BitInt@$08@__clang@@XZ"() comdat {
L0:
  %t0 = trunc i32 3 to i9
  ret i9 %t0
}

$"??$make@$08@@YAU?$_BitInt@$08@__clang@@XZ" = comdat any


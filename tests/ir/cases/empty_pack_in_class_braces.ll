target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$f@$S@@YAHU?$seq@$S@@@Z"(i8 %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$f@$S@@YAHU?$seq@$S@@@Z"(i8 %a0) comdat {
L0:
  %v33 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v33, align 1
  %t0 = sext i32 3 to i64
  %t1 = add i64 0, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$f@$S@@YAHU?$seq@$S@@@Z" = comdat any


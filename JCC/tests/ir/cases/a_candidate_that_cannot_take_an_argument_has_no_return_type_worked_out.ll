target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca i32, align 4
  store i32 3, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = call i32 @"??$walk@$03H@?$Parser@H@@SA?A_PH@Z"(i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$walk@$03H@?$Parser@H@@SA?A_PH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v39 = alloca i32, align 4
  %v42 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = load i8, ptr %m0, align 1
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i32 @"??$move@$03Uterm@@H@?$Parser@H@@SA?A_PUtake@@Uterm@@H@Z"(i8 %t2, i8 %t1, i32 %t0)
  ret i32 %t3
}

$"??$walk@$03H@?$Parser@H@@SA?A_PH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$move@$03Uterm@@H@?$Parser@H@@SA?A_PUtake@@Uterm@@H@Z"(i8 %a0, i8 %a1, i32 %a2) comdat {
L0:
  %v24 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i32, align 4
  store i8 %a0, ptr %v24, align 1
  store i8 %a1, ptr %v25, align 1
  store i32 %a2, ptr %v26, align 4
  ret i32 4
}

$"??$move@$03Uterm@@H@?$Parser@H@@SA?A_PUtake@@Uterm@@H@Z" = comdat any


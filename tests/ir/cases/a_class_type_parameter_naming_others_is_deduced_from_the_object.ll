target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$f@H$2U?$A@H@@H0A@@@@YAHU?$B@$2U?$A@H@@H0A@@@@@Z"(i8 %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"??$f@D$2U?$A@D@@D0A@@@@YAHU?$B@$2U?$A@D@@D0A@@@@@Z"(i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$f@H$2U?$A@H@@H0A@@@@YAHU?$B@$2U?$A@H@@H0A@@@@@Z"(i8 %a0) comdat {
L0:
  %v22 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v22, align 1
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$f@H$2U?$A@H@@H0A@@@@YAHU?$B@$2U?$A@H@@H0A@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D$2U?$A@D@@D0A@@@@YAHU?$B@$2U?$A@D@@D0A@@@@@Z"(i8 %a0) comdat {
L0:
  %v22 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v22, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$f@D$2U?$A@D@@D0A@@@@YAHU?$B@$2U?$A@D@@D0A@@@@@Z" = comdat any


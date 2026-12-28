target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@H@@YAHH@Z"(i32 0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$all@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v57 = alloca i32, align 4
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = sub nsw i32 0, 1
  store i32 %t0, ptr %v60, align 4
  %t1 = sub nsw i32 0, 1
  store i32 %t1, ptr %v61, align 4
  %t2 = sub nsw i32 0, 1
  store i32 %t2, ptr %v62, align 4
  %t3 = load i32, ptr %v57, align 4
  %t4 = call i8 @"??$made@U?$One@$MH00@@H@@YA?AU?$One@$MH00@@H@Z"(i32 %t3)
  store i8 %t4, ptr %m0, align 1
  %t5 = load i8, ptr %m0, align 1
  %t6 = call i32 @"??$h@$MH00@@YAHU?$One@$MH00@@D@Z"(i8 %t5, i8 97)
  store i32 %t6, ptr %v62, align 4
  %t7 = load i32, ptr %v60, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr %v61, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v62, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

$"??$all@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i8 @"??$made@U?$One@$MH00@@H@@YA?AU?$One@$MH00@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$made@U?$One@$MH00@@H@@YA?AU?$One@$MH00@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@$MH00@@YAHU?$One@$MH00@@D@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca i8, align 1
  store i8 %a0, ptr %v42, align 1
  store i8 %a1, ptr %v43, align 1
  ret i32 5
}

$"??$h@$MH00@@YAHU?$One@$MH00@@D@Z" = comdat any


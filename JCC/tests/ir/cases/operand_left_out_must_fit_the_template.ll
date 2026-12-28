target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$either@XUCall@@$0A@@@YAHUCall@@H@Z"(i8 %t0, i32 0)
  %t2 = mul nsw i32 %t1, 100000
  %t3 = call i32 @"??$either@XH@@YAHHJ@Z"(i32 5, i32 0)
  %t4 = mul nsw i32 %t3, 10000
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i8, ptr %m1, align 1
  %t7 = call i32 @"??$either@DUCall@@@@YAHUCall@@J@Z"(i8 %t6, i32 0)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t5, %t8
  %t10 = load i8, ptr %m2, align 1
  %t11 = call i32 @"??$either@HUCall@@$0A@@@YAHUCall@@H@Z"(i8 %t10, i32 0)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  %t14 = load i8, ptr %m3, align 1
  %t15 = call i32 @"??$both@DUCall@@$0A@@@YAHUCall@@H@Z"(i8 %t14, i32 0)
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t13, %t16
  %t18 = call i32 @"??$both@DH@@YAHHJ@Z"(i32 5, i32 0)
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define linkonce_odr dso_local i32 @"??$either@XUCall@@$0A@@@YAHUCall@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca i32, align 4
  store i8 %a0, ptr %v38, align 1
  store i32 %a1, ptr %v39, align 4
  ret i32 1
}

$"??$either@XUCall@@$0A@@@YAHUCall@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$either@XH@@YAHHJ@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  store i32 %a1, ptr %v45, align 4
  ret i32 2
}

$"??$either@XH@@YAHHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$either@DUCall@@@@YAHUCall@@J@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v44 = alloca [1 x i8], align 1
  %v45 = alloca i32, align 4
  store i8 %a0, ptr %v44, align 1
  store i32 %a1, ptr %v45, align 4
  ret i32 2
}

$"??$either@DUCall@@@@YAHUCall@@J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$either@HUCall@@$0A@@@YAHUCall@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca i32, align 4
  store i8 %a0, ptr %v38, align 1
  store i32 %a1, ptr %v39, align 4
  ret i32 1
}

$"??$either@HUCall@@$0A@@@YAHUCall@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@DUCall@@$0A@@@YAHUCall@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v51 = alloca [1 x i8], align 1
  %v52 = alloca i32, align 4
  store i8 %a0, ptr %v51, align 1
  store i32 %a1, ptr %v52, align 4
  ret i32 3
}

$"??$both@DUCall@@$0A@@@YAHUCall@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@DH@@YAHHJ@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  store i32 %a1, ptr %v58, align 4
  ret i32 4
}

$"??$both@DH@@YAHHJ@Z" = comdat any


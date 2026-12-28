target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %t0 = trunc i32 0 to i8
  %t1 = call i32 @"??$chosen@USized@@@@YAHD@Z"(i8 %t0)
  %t2 = sext i8 97 to i32
  %t3 = call i32 @"??$chosen@UTwo@@@@YAHH@Z"(i32 %t2)
  %t4 = call i32 @"??$chosen@UTwo@@@@YAHH@Z"(i32 0)
  %t5 = call i32 @"??$chosen@UOne@@@@YAHJ@Z"(i32 0)
  %t6 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t5, i32 %t4, i32 %t3, i32 %t1)
  %t7 = call i32 @"??$chosen@UDefaulted@@@@YAHH@Z"(i32 0)
  %t8 = call i32 @"??$chosen@UAny@@@@YAHJ@Z"(i32 0)
  %t9 = sitofp i32 0 to float
  %t10 = call i32 @"??$chosen@UOf@@@@YAHM@Z"(float %t9)
  %t11 = call i32 @"??$chosen@UNumber@@@@YAHI@Z"(i32 0)
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t11, i32 %t10, i32 %t8, i32 %t7)
  %t13 = call i32 @"??$pack@UDefaulted@@@@YAHH@Z"(i32 0)
  %t14 = call i32 @"??$pack@UTwo@@@@YAHJ@Z"(i32 0)
  %t15 = call i32 @"??$pack@UOne@@U1@@@YAHH@Z"(i32 0)
  %t16 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t15, i32 %t14, i32 %t13)
  %t17 = load i8, ptr %m0, align 1
  %t18 = call i32 @"??$deduced@UDefaulted@@D@@YAHU?$Defaulted@DH@@@Z"(i8 %t17)
  %t19 = load i8, ptr %m1, align 1
  %t20 = call i32 @"??$deduced@UNumbers@@$04@@YAHU?$Numbers@$04$01@@@Z"(i8 %t19)
  %t21 = call i32 @"??$deduced@USizedBy@@D$06@@YAHPEAU?$SizedBy@D$06@@@Z"(ptr null)
  %t22 = load i8, ptr %m2, align 1
  %t23 = call i32 @"??$deduced@USizedBy@@D@@YAHU?$SizedBy@D$03@@@Z"(i8 %t22)
  %t24 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t23, i32 %t21, i32 %t20, i32 %t18)
  %t25 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 1, i32 0, i32 16, i32 0)
  %t26 = load i8, ptr %m3, align 1
  %t27 = call i32 @"??$again@UOne@@H@@YAHU?$One@H@@@Z"(i8 %t26)
  %t28 = call i32 @"??$apart@UOne@@@@YAHXZ"()
  %t29 = call i32 @"??$apart@UNumber@@@@YAHXZ"()
  %t30 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t29, i32 %t28, i32 %t27)
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$chosen@USized@@@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v69 = alloca i8, align 1
  store i8 %a0, ptr %v69, align 1
  ret i32 30
}

$"??$chosen@USized@@@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@UTwo@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  ret i32 10
}

$"??$chosen@UTwo@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@UOne@@@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  ret i32 20
}

$"??$chosen@UOne@@@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@UDefaulted@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  ret i32 10
}

$"??$chosen@UDefaulted@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@UAny@@@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  ret i32 20
}

$"??$chosen@UAny@@@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@UOf@@@@YAHM@Z"(float %a0) comdat {
L0:
  %v80 = alloca float, align 4
  store float %a0, ptr %v80, align 4
  ret i32 70
}

$"??$chosen@UOf@@@@YAHM@Z" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@UNumber@@@@YAHI@Z"(i32 %a0) comdat {
L0:
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  ret i32 50
}

$"??$chosen@UNumber@@@@YAHI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pack@UDefaulted@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$pack@UDefaulted@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pack@UTwo@@@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v91 = alloca i32, align 4
  store i32 %a0, ptr %v91, align 4
  %t0 = sext i32 10 to i64
  %t1 = add i64 %t0, 1
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$pack@UTwo@@@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pack@UOne@@U1@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$pack@UOne@@U1@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@UDefaulted@@D@@YAHU?$Defaulted@DH@@@Z"(i8 %a0) comdat {
L0:
  %v97 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v97, align 1
  ret i32 1
}

$"??$deduced@UDefaulted@@D@@YAHU?$Defaulted@DH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@UNumbers@@$04@@YAHU?$Numbers@$04$01@@@Z"(i8 %a0) comdat {
L0:
  %v111 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v111, align 1
  %t0 = add nsw i32 200, 5
  ret i32 %t0
}

$"??$deduced@UNumbers@@$04@@YAHU?$Numbers@$04$01@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@USizedBy@@D$06@@YAHPEAU?$SizedBy@D$06@@@Z"(ptr %a0) comdat {
L0:
  %v105 = alloca ptr, align 8
  store ptr %a0, ptr %v105, align 8
  %t0 = add nsw i32 100, 7
  ret i32 %t0
}

$"??$deduced@USizedBy@@D$06@@YAHPEAU?$SizedBy@D$06@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@USizedBy@@D@@YAHU?$SizedBy@D$03@@@Z"(i8 %a0) comdat {
L0:
  %v97 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v97, align 1
  ret i32 1
}

$"??$deduced@USizedBy@@D@@YAHU?$SizedBy@D$03@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$again@UOne@@H@@YAHU?$One@H@@@Z"(i8 %a0) comdat {
L0:
  %v148 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v148, align 1
  ret i32 3
}

$"??$again@UOne@@H@@YAHU?$One@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apart@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$apart@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$apart@UNumber@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$apart@UNumber@@@@YAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [13 x i8] c"%d %d %d %d \00", align 1

@.str.1 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.2 = private unnamed_addr constant [10 x i8] c"%d %d %d \00", align 1

@.str.3 = private unnamed_addr constant [13 x i8] c"%d %d %d %d \00", align 1

@.str.4 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.5 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

declare dso_local i32 @"printf"(ptr, ...)


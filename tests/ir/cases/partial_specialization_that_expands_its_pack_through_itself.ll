target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?name@@YAHH@Z"(i32 %a0) {
L0:
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  ret i32 1
}

define dso_local i32 @"?name@@YAHN@Z"(double %a0) {
L0:
  %v84 = alloca double, align 8
  store double %a0, ptr %v84, align 8
  ret i32 2
}

define dso_local i32 @"?name@@YAHUHole@@@Z"(i8 %a0) {
L0:
  %v86 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v86, align 1
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$name@U?$Pair@HN@@U?$Pair@NH@@@@YAHU?$List@U?$Pair@HN@@U?$Pair@NH@@@@@Z"(i8 %t0)
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t1)
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"??$name@NU?$List@H@@H@@YAHU?$List@NU?$List@H@@H@@@Z"(i8 %t3)
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t4)
  %t6 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 4, i32 1)
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 4)
  %t8 = load i8, ptr %m2, align 1
  %t9 = call i32 @"??$count@U?$List@HH@@U?$List@U?$List@H@@D@@@@YAHU?$List@U?$List@HH@@U?$List@U?$List@H@@D@@@@@Z"(i8 %t8)
  %t10 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t9)
  %t11 = load i8, ptr %m3, align 1
  %t12 = call i32 @"??$name@U?$List@H@@H@@YAHU?$List@U?$List@H@@H@@@Z"(i8 %t11)
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t12)
  %t14 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 2)
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$name@U?$Pair@HN@@U?$Pair@NH@@@@YAHU?$List@U?$Pair@HN@@U?$Pair@NH@@@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v94 = alloca [1 x i8], align 1
  %v97 = alloca i32, align 4
  store i8 %a0, ptr %v94, align 1
  store i32 0, ptr %v97, align 4
  %t0 = load i32, ptr %v97, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"??$name@HN@@YAHU?$Pair@HN@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v97, align 4
  %t5 = load i32, ptr %v97, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i8, ptr %m1, align 1
  %t8 = call i32 @"??$name@NH@@YAHU?$Pair@NH@@@Z"(i8 %t7)
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v97, align 4
  %t10 = load i32, ptr %v97, align 4
  ret i32 %t10
}

$"??$name@U?$Pair@HN@@U?$Pair@NH@@@@YAHU?$List@U?$Pair@HN@@U?$Pair@NH@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$name@NU?$List@H@@H@@YAHU?$List@NU?$List@H@@H@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v94 = alloca [1 x i8], align 1
  %v97 = alloca i32, align 4
  store i8 %a0, ptr %v94, align 1
  store i32 0, ptr %v97, align 4
  %t0 = load i32, ptr %v97, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?name@@YAHN@Z"(double 0.0)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v97, align 4
  %t4 = load i32, ptr %v97, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i8, ptr %m0, align 1
  %t7 = call i32 @"??$name@H@@YAHU?$List@H@@@Z"(i8 %t6)
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v97, align 4
  %t9 = load i32, ptr %v97, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = call i32 @"?name@@YAHH@Z"(i32 0)
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v97, align 4
  %t13 = load i32, ptr %v97, align 4
  ret i32 %t13
}

$"??$name@NU?$List@H@@H@@YAHU?$List@NU?$List@H@@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@U?$List@HH@@U?$List@U?$List@H@@D@@@@YAHU?$List@U?$List@HH@@U?$List@U?$List@H@@D@@@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v79 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v79, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$count@HH@@YAHU?$List@HH@@@Z"(i8 %t0)
  %t2 = add nsw i32 0, %t1
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"??$count@U?$List@H@@D@@YAHU?$List@U?$List@H@@D@@@Z"(i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  %t6 = add nsw i32 10, %t5
  ret i32 %t6
}

$"??$count@U?$List@HH@@U?$List@U?$List@H@@D@@@@YAHU?$List@U?$List@HH@@U?$List@U?$List@H@@D@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$name@U?$List@H@@H@@YAHU?$List@U?$List@H@@H@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v94 = alloca [1 x i8], align 1
  %v97 = alloca i32, align 4
  store i8 %a0, ptr %v94, align 1
  store i32 0, ptr %v97, align 4
  %t0 = load i32, ptr %v97, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"??$name@H@@YAHU?$List@H@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v97, align 4
  %t5 = load i32, ptr %v97, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = call i32 @"?name@@YAHH@Z"(i32 0)
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v97, align 4
  %t9 = load i32, ptr %v97, align 4
  ret i32 %t9
}

$"??$name@U?$List@H@@H@@YAHU?$List@U?$List@H@@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$name@HN@@YAHU?$Pair@HN@@@Z"(i8 %a0) comdat {
L0:
  %v90 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v90, align 1
  %t0 = call i32 @"?name@@YAHH@Z"(i32 0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?name@@YAHN@Z"(double 0.0)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$name@HN@@YAHU?$Pair@HN@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$name@NH@@YAHU?$Pair@NH@@@Z"(i8 %a0) comdat {
L0:
  %v90 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v90, align 1
  %t0 = call i32 @"?name@@YAHN@Z"(double 0.0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?name@@YAHH@Z"(i32 0)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$name@NH@@YAHU?$Pair@NH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$name@H@@YAHU?$List@H@@@Z"(i8 %a0) comdat {
L0:
  %v94 = alloca [1 x i8], align 1
  %v97 = alloca i32, align 4
  store i8 %a0, ptr %v94, align 1
  store i32 0, ptr %v97, align 4
  %t0 = load i32, ptr %v97, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?name@@YAHH@Z"(i32 0)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v97, align 4
  %t4 = load i32, ptr %v97, align 4
  ret i32 %t4
}

$"??$name@H@@YAHU?$List@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@HH@@YAHU?$List@HH@@@Z"(i8 %a0) comdat {
L0:
  %v79 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v79, align 1
  %t0 = call i32 @"??$count@H@@YAHH@Z"(i32 0)
  %t1 = add nsw i32 0, %t0
  %t2 = call i32 @"??$count@H@@YAHH@Z"(i32 0)
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 10, %t3
  ret i32 %t4
}

$"??$count@HH@@YAHU?$List@HH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@U?$List@H@@D@@YAHU?$List@U?$List@H@@D@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v79 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v79, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$count@H@@YAHU?$List@H@@@Z"(i8 %t0)
  %t2 = add nsw i32 0, %t1
  %t3 = call i32 @"??$count@D@@YAHD@Z"(i8 0)
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 10, %t4
  ret i32 %t5
}

$"??$count@U?$List@H@@D@@YAHU?$List@U?$List@H@@D@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  ret i32 1
}

$"??$count@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@H@@YAHU?$List@H@@@Z"(i8 %a0) comdat {
L0:
  %v79 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v79, align 1
  %t0 = call i32 @"??$count@H@@YAHH@Z"(i32 0)
  %t1 = add nsw i32 0, %t0
  %t2 = add nsw i32 10, %t1
  ret i32 %t2
}

$"??$count@H@@YAHU?$List@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v75 = alloca i8, align 1
  store i8 %a0, ptr %v75, align 1
  ret i32 1
}

$"??$count@D@@YAHD@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.2 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.6 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

declare dso_local i32 @"printf"(ptr, ...)


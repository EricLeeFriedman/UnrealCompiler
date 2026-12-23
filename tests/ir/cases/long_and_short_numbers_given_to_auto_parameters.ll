target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v94 = alloca i32, align 4
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 1, i32 3, i32 4, i32 3)
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 6, i32 7, i32 3, i32 4)
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 1, i32 3, i32 1, i32 4)
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 3, i32 1, i32 8)
  %t4 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 3, i32 1, i32 1)
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 4, i32 5, i32 9, i32 0)
  %t6 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 1, i32 3, i32 1)
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 1, i32 4, i32 3)
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 2, i32 1)
  %t9 = call i32 @"??$number@$MH01@@YAHPEAU?$Num@$MH01@@@Z"(ptr null)
  %t10 = call i32 @"??$number@$MJ01@@YAHPEAU?$Num@$MJ01@@@Z"(ptr null)
  %t11 = call i32 @"??$number@$M_J01@@YAHPEAU?$Num@$M_J01@@@Z"(ptr null)
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.9, i32 %t9, i32 %t10, i32 %t11)
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.10, i32 1, i32 2, i32 32, i32 32)
  %t14 = call i32 @"??$sizes@$MD01$MH01$M_J02@@YAHXZ"()
  %t15 = call i32 @"??$sizes@$M_J01$MF01@@YAHXZ"()
  %t16 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t14, i32 %t15)
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$number@$MH01@@YAHPEAU?$Num@$MH01@@@Z"(ptr %a0) comdat {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = mul nsw i32 1, 100
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$number@$MH01@@YAHPEAU?$Num@$MH01@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$number@$MJ01@@YAHPEAU?$Num@$MJ01@@@Z"(ptr %a0) comdat {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = mul nsw i32 3, 100
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$number@$MJ01@@YAHPEAU?$Num@$MJ01@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$number@$M_J01@@YAHPEAU?$Num@$M_J01@@@Z"(ptr %a0) comdat {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = mul nsw i32 5, 100
  %t1 = sext i32 %t0 to i64
  %t2 = add nsw i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$number@$M_J01@@YAHPEAU?$Num@$M_J01@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sizes@$MD01$MH01$M_J02@@YAHXZ"() comdat {
L0:
  %v92 = alloca i32, align 4
  store i32 0, ptr %v92, align 4
  %t0 = load i32, ptr %v92, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 1
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %v92, align 4
  %t5 = load i32, ptr %v92, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t7, 4
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %v92, align 4
  %t10 = load i32, ptr %v92, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = sext i32 %t11 to i64
  %t13 = add i64 %t12, 8
  %t14 = trunc i64 %t13 to i32
  store i32 %t14, ptr %v92, align 4
  %t15 = load i32, ptr %v92, align 4
  ret i32 %t15
}

$"??$sizes@$MD01$MH01$M_J02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sizes@$M_J01$MF01@@YAHXZ"() comdat {
L0:
  %v92 = alloca i32, align 4
  store i32 0, ptr %v92, align 4
  %t0 = load i32, ptr %v92, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 8
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %v92, align 4
  %t5 = load i32, ptr %v92, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t7, 2
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %v92, align 4
  %t10 = load i32, ptr %v92, align 4
  ret i32 %t10
}

$"??$sizes@$M_J01$MF01@@YAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.1 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.2 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.3 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.4 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.5 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.6 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.7 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.8 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.9 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.10 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.11 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

declare dso_local i32 @"printf"(ptr, ...)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca ptr, align 8
  store i32 10, ptr %v33, align 4
  store ptr @.str.0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call i32 @"??$?HDUTraits@@@@YAHPEBDAEBU?$Str@DUTraits@@@@@Z"(ptr %t0, ptr %v33)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"??$?HDUTraits@@@@YAHPEBDAEBU?$Str@DUTraits@@@@@Z"(ptr @.str.1, ptr %v33)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$?HDUTraits@@@@YAHDAEBU?$Str@DUTraits@@@@@Z"(i8 120, ptr %v33)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$?HDUTraits@@@@YAHPEBDAEBU?$Str@DUTraits@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

$"??$?HDUTraits@@@@YAHPEBDAEBU?$Str@DUTraits@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HDUTraits@@@@YAHDAEBU?$Str@DUTraits@@@@@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v20 = alloca i8, align 1
  %v21 = alloca ptr, align 8
  store i8 %a0, ptr %v20, align 1
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$?HDUTraits@@@@YAHDAEBU?$Str@DUTraits@@@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"ab\00", align 1


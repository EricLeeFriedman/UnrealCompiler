target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$at@D@@YAHH@Z"(i32 3)
  %t1 = call i32 @"??$at@_W@@YAHH@Z"(i32 2)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = trunc i64 6 to i32
  %t5 = mul nsw i32 %t4, 1000000
  %t6 = add nsw i32 %t3, %t5
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr @"??$TABLE@H@@3QBHB", i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$at@D@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @"??$TABLE@D@@3QBDB", i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

$"??$at@D@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$at@_W@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr @"??$TABLE@_W@@3QB_WB", i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = zext i16 %t4 to i32
  ret i32 %t5
}

$"??$at@_W@@YAHH@Z" = comdat any

$"??$TABLE@H@@3QBHB" = comdat any

@"??$TABLE@H@@3QBHB" = linkonce_odr dso_local constant [4 x i8] c"\00\00\00\00", comdat, align 4

$"??$TABLE@D@@3QBDB" = comdat any

@"??$TABLE@D@@3QBDB" = linkonce_odr dso_local constant [6 x i8] c"012345", comdat, align 1

$"??$TABLE@_W@@3QB_WB" = comdat any

@"??$TABLE@_W@@3QB_WB" = linkonce_odr dso_local constant [8 x i8] c"a\00b\00c\00d\00", comdat, align 2


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3PAPEAUD@@A" = dso_local global [13 x ptr] zeroinitializer, align 16

@"?carr@@3PAPEBHA" = dso_local global [3 x ptr] zeroinitializer, align 16

@"?members@@3PAPEQD@@HA" = dso_local global [2 x i32] [i32 -1, i32 -1], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i64 @"??$count_of@$$BY0N@PEAUD@@@@YA_KAEAY0N@QEAUD@@@Z"(ptr @"?arr@@3PAPEAUD@@A")
  %t1 = sext i32 100 to i64
  %t2 = mul i64 %t0, %t1
  %t3 = call i64 @"??$count_of@$$BY02PEBH@@YA_KAEAY02QEBH@Z"(ptr @"?carr@@3PAPEBHA")
  %t4 = sext i32 10 to i64
  %t5 = mul i64 %t3, %t4
  %t6 = add i64 %t2, %t5
  %t7 = call i64 @"??$count_of@$$BY01PEQD@@H@@YA_KAEAY01QEQD@@H@Z"(ptr @"?members@@3PAPEQD@@HA")
  %t8 = add i64 %t6, %t7
  %t9 = trunc i64 %t8 to i32
  ret i32 %t9
}

define linkonce_odr dso_local i64 @"??$count_of@$$BY0N@PEAUD@@@@YA_KAEAY0N@QEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = udiv i64 104, 8
  ret i64 %t0
}

$"??$count_of@$$BY0N@PEAUD@@@@YA_KAEAY0N@QEAUD@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$count_of@$$BY02PEBH@@YA_KAEAY02QEBH@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = udiv i64 24, 8
  ret i64 %t0
}

$"??$count_of@$$BY02PEBH@@YA_KAEAY02QEBH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$count_of@$$BY01PEQD@@H@@YA_KAEAY01QEQD@@H@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = udiv i64 8, 4
  ret i64 %t0
}

$"??$count_of@$$BY01PEQD@@H@@YA_KAEAY01QEQD@@H@Z" = comdat any


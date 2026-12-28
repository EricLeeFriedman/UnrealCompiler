target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$bar@HUset@@@@YAHAEBU?$X@U?$set@HX@@@@@Z"(ptr %v28)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$bar@DUset@@@@YAHAEBU?$X@U?$set@DX@@@@@Z"(ptr %v29)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$bar@HUset@@@@YAHAEBU?$X@U?$set@HX@@@@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$bar@HUset@@@@YAHAEBU?$X@U?$set@HX@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bar@DUset@@@@YAHAEBU?$X@U?$set@DX@@@@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$bar@DUset@@@@YAHAEBU?$X@U?$set@DX@@@@@Z" = comdat any


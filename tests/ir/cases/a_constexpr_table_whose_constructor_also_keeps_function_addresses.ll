target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Table@@3UBroad@@B" = comdat any

@"?Table@@3UBroad@@B" = linkonce_odr dso_local constant <{ [24 x i8], ptr, [24 x i8], ptr, [24 x i8] }> <{ [24 x i8] c"\01\01\00\00\01\01\00\00\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"??$Convert@_NH@@YA_NPEBXPEAX@Z", [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"??$Convert@HM@@YA_NPEBXPEAX@Z", [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, comdat, align 8

$"?OneFn@@3UScalar@@B" = comdat any

@"?OneFn@@3UScalar@@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @"?Plain@@YA_NH@Z", [8 x i8] c"\00\01\00\00\00\00\00\00" }>, comdat, align 8

$"?ManyFns@@3UGrid@@B" = comdat any

@"?ManyFns@@3UGrid@@B" = linkonce_odr dso_local constant <{ [32 x i8], ptr, [40 x i8] }> <{ [32 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"?Plain@@YA_NH@Z", [40 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\01\00\00\00\00\00" }>, comdat, align 8

define dso_local zeroext i1 @"?Plain@@YA_NH@Z"(i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  ret i1 true
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@_NH@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$f@H_N@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$f@MM@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$f@HM@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"??$others@H@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local zeroext i1 @"??$Convert@_NH@@YA_NPEBXPEAX@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = load ptr, ptr %v34, align 8
  store i32 %t3, ptr %t4, align 4
  ret i1 true
}

$"??$Convert@_NH@@YA_NPEBXPEAX@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Convert@HM@@YA_NPEBXPEAX@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sitofp i32 %t1 to float
  %t3 = load ptr, ptr %v34, align 8
  store float %t2, ptr %t3, align 4
  ret i1 true
}

$"??$Convert@HM@@YA_NPEBXPEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@_NH@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$f@_NH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$f@H_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@MM@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$f@MM@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@HM@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$f@HM@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$others@H@@YAHXZ"() comdat {
L0:
  %v76 = alloca i32, align 4
  store i32 0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v76, align 4
  %t2 = load i32, ptr %v76, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v76, align 4
  %t4 = load i32, ptr %v76, align 4
  ret i32 %t4
}

$"??$others@H@@YAHXZ" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?k@?$S@PEAD@@2HB" = comdat any

@"?k@?$S@PEAD@@2HB" = weak_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

$"?k@?$P@D@@2HB" = comdat any

@"?k@?$P@D@@2HB" = weak_odr dso_local constant [4 x i8] c"\08\00\00\00", comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$t@H@?$S@PEAD@@QEAAHH@Z"(ptr %v46, i32 1)
  %t1 = call i32 @"??$t@H@?$S@PEAH@@QEAAHH@Z"(ptr %v47, i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$q@H@?$S@PEAD@@SAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$q@H@?$S@PEAH@@SAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = mul nsw i32 7, 10000
  %t11 = add nsw i32 %t9, %t10
  %t12 = mul nsw i32 2, 100000
  %t13 = add nsw i32 %t11, %t12
  %t14 = mul nsw i32 8, 1000000
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 3, 10000000
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAD@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  ret i32 7
}

$"??$t@H@?$S@PEAD@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAH@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  ret i32 2
}

$"??$t@H@?$S@PEAH@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@H@?$S@PEAD@@SAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$q@H@?$S@PEAD@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@H@?$S@PEAH@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$q@H@?$S@PEAH@@SAHXZ" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca i32, align 4
  %v39 = alloca float, align 4
  %v40 = alloca i32, align 4
  store i32 0, ptr %v38, align 4
  %t0 = sitofp i32 0 to float
  store float %t0, ptr %v39, align 4
  %t1 = zext i1 true to i32
  %t2 = shl i32 %t1, 1
  %t3 = zext i1 false to i32
  %t4 = or i32 %t3, %t2
  %t5 = zext i1 false to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = shl i32 %t8, 3
  %t10 = or i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = shl i32 %t11, 4
  %t13 = or i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = shl i32 %t14, 5
  %t16 = or i32 %t13, %t15
  store i32 %t16, ptr %v40, align 4
  %t17 = load i32, ptr %v40, align 4
  %t18 = call i32 @"??$same@UDerived@@UOther@@@@YAHPEAUDerived@@PEAUOther@@@Z"(ptr %v36, ptr %v37)
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t17, %t19
  %t21 = call i32 @"??$same@UBase@@UDerived@@@@YAHPEAUBase@@PEAUDerived@@@Z"(ptr %v36, ptr %v36)
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t20, %t22
  %t24 = call i32 @"??$same@HM@@YAHPEAHPEAM@Z"(ptr %v38, ptr %v39)
  %t25 = mul nsw i32 %t24, 10000
  %t26 = add nsw i32 %t23, %t25
  ret i32 %t26
}

define linkonce_odr dso_local i32 @"??$same@UDerived@@UOther@@@@YAHPEAUDerived@@PEAUOther@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  ret i32 3
}

$"??$same@UDerived@@UOther@@@@YAHPEAUDerived@@PEAUOther@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@UBase@@UDerived@@@@YAHPEAUBase@@PEAUDerived@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v32, align 8
  %t2 = icmp eq ptr %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t3
}

$"??$same@UBase@@UDerived@@@@YAHPEAUBase@@PEAUDerived@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@HM@@YAHPEAHPEAM@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  ret i32 3
}

$"??$same@HM@@YAHPEAHPEAM@Z" = comdat any


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  %v52 = alloca i32, align 4
  %v53 = alloca ptr, align 8
  %v54 = alloca [1 x i8], align 1
  store i32 -1, ptr %v52, align 4
  store ptr null, ptr %v53, align 8
  %t0 = call i32 @"??$c_f@U?$c_v@H@@@@YAHAEBU?$c_v@H@@@Z"(ptr %v50)
  %t1 = call i32 @"??$c_g@PEQc_b@@H@@YAHPEBQEQc_b@@H@Z"(ptr %v52)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$c_g@PEAH@@YAHPEBQEAH@Z"(ptr %v53)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$c_g@D@@YAHPEAU?$c_w@HD@@@Z"(ptr %v54)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$c_h@U?$c_v@HH@@@@YAHAEBU?$c_v@HH@@@Z"(ptr %v51)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$c_f@U?$c_v@H@@@@YAHAEBU?$c_v@H@@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 3
}

$"??$c_f@U?$c_v@H@@@@YAHAEBU?$c_v@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_g@PEQc_b@@H@@YAHPEBQEQc_b@@H@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 5
}

$"??$c_g@PEQc_b@@H@@YAHPEBQEQc_b@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_g@PEAH@@YAHPEBQEAH@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 5
}

$"??$c_g@PEAH@@YAHPEBQEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_g@D@@YAHPEAU?$c_w@HD@@@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 4
}

$"??$c_g@D@@YAHPEAU?$c_w@HD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_h@U?$c_v@HH@@@@YAHAEBU?$c_v@HH@@@Z"(ptr %a0) comdat {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  ret i32 7
}

$"??$c_h@U?$c_v@HH@@@@YAHAEBU?$c_v@HH@@@Z" = comdat any


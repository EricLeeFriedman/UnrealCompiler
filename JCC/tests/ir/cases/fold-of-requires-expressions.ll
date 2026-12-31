target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  %t0 = call zeroext i1 @"??$all@HD@@YA_NXZ"()
  %t1 = call zeroext i1 @"??$all@HUS@@@@YA_NXZ"()
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"??$all@US@@H@@YA_NXZ"()
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t5, %t8
  %t10 = call i32 @"??$with_pack@HD$$ZHHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t11 = mul nsw i32 %t10, 8
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v41, align 4
  %t13 = load i32, ptr %v41, align 4
  %t14 = mul nsw i32 21, 100
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local zeroext i1 @"??$all@HD@@YA_NXZ"() comdat {
L0:
  br i1 true, label %L2, label %L1
L2:
  br i1 true, label %L3, label %L1
L3:
  br label %L1
L1:
  %t0 = phi i1 [ false, %L0 ], [ false, %L2 ], [ true, %L3 ]
  ret i1 %t0
}

$"??$all@HD@@YA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$all@HUS@@@@YA_NXZ"() comdat {
L0:
  br i1 true, label %L2, label %L1
L2:
  br i1 true, label %L3, label %L1
L3:
  br label %L1
L1:
  %t0 = phi i1 [ false, %L0 ], [ false, %L2 ], [ false, %L3 ]
  ret i1 %t0
}

$"??$all@HUS@@@@YA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$all@US@@H@@YA_NXZ"() comdat {
L0:
  br i1 true, label %L2, label %L1
L2:
  br i1 false, label %L3, label %L1
L3:
  br label %L1
L1:
  %t0 = phi i1 [ false, %L0 ], [ false, %L2 ], [ true, %L3 ]
  ret i1 %t0
}

$"??$all@US@@H@@YA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$with_pack@HD$$ZHHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  store i32 %a1, ptr %v44, align 4
  store i32 %a2, ptr %v45, align 4
  br i1 true, label %L2, label %L1
L2:
  br i1 true, label %L3, label %L1
L3:
  br label %L1
L1:
  %t0 = phi i1 [ false, %L0 ], [ false, %L2 ], [ true, %L3 ]
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

$"??$with_pack@HD$$ZHHH@@YAHHHH@Z" = comdat any


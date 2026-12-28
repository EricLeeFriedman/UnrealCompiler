target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$alike@UBox@@@@YA_NAEBU?$Keeps@UBox@@@@@Z"(ptr %v44)
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$taken@HUBox@@@@YAHU?$Keeps@UBox@@@@@Z"(i8 %t1)
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ %t2, %L1 ], [ 1, %L2 ]
  ret i32 %t3
}

define linkonce_odr dso_local zeroext i1 @"??$alike@UBox@@@@YA_NAEBU?$Keeps@UBox@@@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i1 true
}

$"??$alike@UBox@@@@YA_NAEBU?$Keeps@UBox@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$taken@HUBox@@@@YAHU?$Keeps@UBox@@@@@Z"(i8 %a0) comdat {
L0:
  %v40 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v40, align 1
  ret i32 0
}

$"??$taken@HUBox@@@@YAHU?$Keeps@UBox@@@@@Z" = comdat any


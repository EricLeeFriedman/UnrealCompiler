target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?called@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  %v78 = alloca [1 x i8], align 1
  %v79 = alloca [1 x i8], align 1
  %v80 = alloca [1 x i8], align 1
  %v81 = alloca [1 x i8], align 1
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$?8ULeft@@AEBURight@@@@YA_NAEBULeft@@AEBURight@@@Z"(ptr %v76, ptr %v77)
  %t1 = xor i1 %t0, true
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load i32, ptr @"?called@@3HA", align 4
  %t3 = icmp ne i32 %t2, 1
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t5 = call zeroext i1 @"??$?8UDerived@derived@@AEBUBase@1@@derived@@YA_NAEBUDerived@0@AEBUBase@0@@Z"(ptr %v78, ptr %v79)
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L6, label %L5
L5:
  %t7 = load i32, ptr @"?called@@3HA", align 4
  %t8 = icmp ne i32 %t7, 4
  br label %L6
L6:
  %t9 = phi i1 [ true, %L4 ], [ %t8, %L5 ]
  br i1 %t9, label %L7, label %L8
L7:
  ret i32 2
L8:
  %t10 = load i8, ptr %m0, align 1
  %t11 = call zeroext i1 @"??$?8U?$Holder@H@by_value@@UMember@1@@by_value@@YA_NAEAU?$Holder@H@0@UMember@0@@Z"(ptr %v80, i8 %t10)
  %t12 = xor i1 %t11, true
  br i1 %t12, label %L10, label %L9
L9:
  %t13 = load i32, ptr @"?called@@3HA", align 4
  %t14 = icmp ne i32 %t13, 6
  br label %L10
L10:
  %t15 = phi i1 [ true, %L8 ], [ %t14, %L9 ]
  br i1 %t15, label %L11, label %L12
L11:
  ret i32 3
L12:
  %t16 = call zeroext i1 @"??$?8UPlain@member_better@@@Member@member_better@@QEBA_NAEBUPlain@1@@Z"(ptr %v83, ptr %v82)
  %t17 = xor i1 %t16, true
  br i1 %t17, label %L14, label %L13
L13:
  %t18 = load i32, ptr @"?called@@3HA", align 4
  %t19 = icmp ne i32 %t18, 7
  br label %L14
L14:
  %t20 = phi i1 [ true, %L12 ], [ %t19, %L13 ]
  br i1 %t20, label %L15, label %L16
L15:
  ret i32 4
L16:
  ret i32 0
}

define linkonce_odr dso_local zeroext i1 @"??$?8ULeft@@AEBURight@@@@YA_NAEBULeft@@AEBURight@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v19, align 8
  store i32 1, ptr @"?called@@3HA", align 4
  ret i1 true
}

$"??$?8ULeft@@AEBURight@@@@YA_NAEBULeft@@AEBURight@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UDerived@derived@@AEBUBase@1@@derived@@YA_NAEBUDerived@0@AEBUBase@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  store i32 4, ptr @"?called@@3HA", align 4
  ret i1 true
}

$"??$?8UDerived@derived@@AEBUBase@1@@derived@@YA_NAEBUDerived@0@AEBUBase@0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8U?$Holder@H@by_value@@UMember@1@@by_value@@YA_NAEAU?$Holder@H@0@UMember@0@@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v56, align 8
  store i8 %a1, ptr %v57, align 1
  store i32 6, ptr @"?called@@3HA", align 4
  ret i1 true
}

$"??$?8U?$Holder@H@by_value@@UMember@1@@by_value@@YA_NAEAU?$Holder@H@0@UMember@0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UPlain@member_better@@@Member@member_better@@QEBA_NAEBUPlain@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v66, align 8
  store i32 7, ptr @"?called@@3HA", align 4
  ret i1 true
}

$"??$?8UPlain@member_better@@@Member@member_better@@QEBA_NAEBUPlain@1@@Z" = comdat any


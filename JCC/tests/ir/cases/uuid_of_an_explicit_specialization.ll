target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @_GUID_aaaaaaaa_2222_3333_4444_555555555555, align 4
  %t1 = icmp eq i32 %t0, 2863311530
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr @_GUID_bbbbbbbb_2222_3333_4444_555555555555, align 4
  %t3 = icmp eq i32 %t2, 3149642683
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = call i32 @"??$of@U?$Tagged@H@@@@YAKXZ"()
  %t6 = call i32 @"??$of@U?$Tagged@D@@@@YAKXZ"()
  %t7 = icmp ne i32 %t5, %t6
  br label %L4
L4:
  %t8 = phi i1 [ false, %L2 ], [ %t7, %L3 ]
  br i1 %t8, label %L5, label %L6
L5:
  %t9 = call i32 @"??$of@AEAU?$Tagged@D@@@@YAKXZ"()
  %t10 = icmp eq i32 %t9, 3149642683
  br label %L6
L6:
  %t11 = phi i1 [ false, %L4 ], [ %t10, %L5 ]
  %t12 = zext i1 %t11 to i32
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$of@U?$Tagged@H@@@@YAKXZ"() comdat {
L0:
  %t0 = load i32, ptr @_GUID_aaaaaaaa_2222_3333_4444_555555555555, align 4
  ret i32 %t0
}

$"??$of@U?$Tagged@H@@@@YAKXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@U?$Tagged@D@@@@YAKXZ"() comdat {
L0:
  %t0 = load i32, ptr @_GUID_bbbbbbbb_2222_3333_4444_555555555555, align 4
  ret i32 %t0
}

$"??$of@U?$Tagged@D@@@@YAKXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@AEAU?$Tagged@D@@@@YAKXZ"() comdat {
L0:
  %t0 = load i32, ptr @_GUID_bbbbbbbb_2222_3333_4444_555555555555, align 4
  ret i32 %t0
}

$"??$of@AEAU?$Tagged@D@@@@YAKXZ" = comdat any

$_GUID_aaaaaaaa_2222_3333_4444_555555555555 = comdat any

@_GUID_aaaaaaaa_2222_3333_4444_555555555555 = linkonce_odr dso_local constant { i32, i16, i16, [8 x i8] } { i32 -1431655766, i16 8738, i16 13107, [8 x i8] c"\44\44\55\55\55\55\55\55" }, comdat

$_GUID_bbbbbbbb_2222_3333_4444_555555555555 = comdat any

@_GUID_bbbbbbbb_2222_3333_4444_555555555555 = linkonce_odr dso_local constant { i32, i16, i16, [8 x i8] } { i32 -1145324613, i16 8738, i16 13107, [8 x i8] c"\44\44\55\55\55\55\55\55" }, comdat


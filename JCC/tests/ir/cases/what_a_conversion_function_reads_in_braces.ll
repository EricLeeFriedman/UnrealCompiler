target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$bits@UUnread@@@@YAHXZ"()
  %t1 = call i32 @"??$bits@UNested@@@@YAHXZ"()
  %t2 = mul nsw i32 3, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$bits@URead@@@@YAHXZ"()
  %t5 = mul nsw i32 7, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$bits@UFloating@@@@YAHXZ"()
  %t8 = mul nsw i32 11, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$bits@ULarge@@@@YAHXZ"()
  %t11 = mul nsw i32 13, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$bits@UUnread@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$made@UUnread@@_J@@YAHXZ"()
  %t1 = call i32 @"??$made@UUnread@@I@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$made@UUnread@@M@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$made@UUnread@@D@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$made@UUnread@@H@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$made@UUnread@@N@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

$"??$bits@UUnread@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UNested@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$made@UNested@@_J@@YAHXZ"()
  %t1 = call i32 @"??$made@UNested@@I@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$made@UNested@@M@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$made@UNested@@D@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$made@UNested@@H@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$made@UNested@@N@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

$"??$bits@UNested@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@URead@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$made@URead@@_J@@YAHXZ"()
  %t1 = call i32 @"??$made@URead@@I@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$made@URead@@M@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$made@URead@@D@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$made@URead@@H@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$made@URead@@N@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

$"??$bits@URead@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UFloating@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$made@UFloating@@_J@@YAHXZ"()
  %t1 = call i32 @"??$made@UFloating@@I@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$made@UFloating@@M@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$made@UFloating@@D@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$made@UFloating@@H@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$made@UFloating@@N@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

$"??$bits@UFloating@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@ULarge@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$made@ULarge@@_J@@YAHXZ"()
  %t1 = call i32 @"??$made@ULarge@@I@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$made@ULarge@@M@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$made@ULarge@@D@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$made@ULarge@@H@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$made@ULarge@@N@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

$"??$bits@ULarge@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UUnread@@_J@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UUnread@@_J@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UUnread@@I@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UUnread@@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UUnread@@M@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UUnread@@M@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UUnread@@D@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@UUnread@@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UUnread@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UUnread@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UUnread@@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UUnread@@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UNested@@_J@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UNested@@_J@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UNested@@I@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UNested@@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UNested@@M@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UNested@@M@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UNested@@D@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UNested@@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UNested@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UNested@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UNested@@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UNested@@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@URead@@_J@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@URead@@_J@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@URead@@I@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@URead@@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@URead@@M@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@URead@@M@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@URead@@D@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@URead@@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@URead@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@URead@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@URead@@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@URead@@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UFloating@@_J@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@UFloating@@_J@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UFloating@@I@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@UFloating@@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UFloating@@M@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UFloating@@M@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UFloating@@D@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@UFloating@@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UFloating@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@UFloating@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UFloating@@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@UFloating@@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@ULarge@@_J@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@ULarge@@_J@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@ULarge@@I@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@ULarge@@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@ULarge@@M@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@ULarge@@M@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@ULarge@@D@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@ULarge@@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@ULarge@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$made@ULarge@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@ULarge@@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$made@ULarge@@N@@YAHXZ" = comdat any


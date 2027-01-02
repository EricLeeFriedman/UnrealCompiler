target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v113 = alloca [1 x i8], align 1
  %v114 = alloca i32, align 4
  store i32 0, ptr %v114, align 4
  %t0 = call i32 @"??$foo@$0A@$S@@YAHXZ"()
  %t1 = call i32 @"??$foo@$00$S@@YAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$ba@H$S@@YAHH@Z"(i32 1)
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$ba@D$S@@YAHD@Z"(i8 99)
  %t8 = mul nsw i32 1000, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$bb@HH$$Z$S@@YAHHH@Z"(i32 1, i32 2)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"??$bc@H$S@@YAHH@Z"(i32 3)
  %t13 = add nsw i32 %t11, %t12
  %t14 = load i8, ptr %m0, align 1
  %t15 = call i32 @"??$bd@UY@@$S@@YAHUY@@@Z"(i8 %t14)
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 (...) @"??$bd@H@@YAHZZ"(i32 3)
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"??$f@$S@?$Cl@UY@@$S@@SAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"??$ts@$01@@YAHXZ"()
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"??$au@$S@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"??$pp@H$S@@YAHAEAH@Z"(ptr %v114)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"??$rr@$S@@YAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  ret i32 %t28
}

define linkonce_odr dso_local i32 @"??$foo@$0A@$S@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$foo@$0A@$S@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$foo@$00$S@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$foo@$00$S@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ba@H$S@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$ba@H$S@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ba@D$S@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v39 = alloca i8, align 1
  store i8 %a0, ptr %v39, align 1
  ret i32 2
}

$"??$ba@D$S@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bb@HH$$Z$S@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v116 = alloca i32, align 4
  %v117 = alloca i32, align 4
  store i32 %a0, ptr %v116, align 4
  store i32 %a1, ptr %v117, align 4
  ret i32 3
}

$"??$bb@HH$$Z$S@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bc@H$S@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = sext i32 4 to i64
  %t1 = add i64 %t0, 0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$bc@H$S@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bd@UY@@$S@@YAHUY@@@Z"(i8 %a0) comdat {
L0:
  %v54 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v54, align 1
  ret i32 4
}

$"??$bd@UY@@$S@@YAHUY@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bd@H@@YAHZZ"(...) comdat {
L0:
  ret i32 5
}

$"??$bd@H@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$S@?$Cl@UY@@$S@@SAHXZ"() comdat {
L0:
  %t0 = add i64 0, 0
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??$f@$S@?$Cl@UY@@$S@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ts@$01@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$ts@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$au@$S@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 0 to i32
  ret i32 %t0
}

$"??$au@$S@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pp@H$S@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v106 = alloca ptr, align 8
  store ptr %a0, ptr %v106, align 8
  ret i32 9
}

$"??$pp@H$S@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$rr@$S@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 0 to i32
  ret i32 %t0
}

$"??$rr@$S@@YAHXZ" = comdat any


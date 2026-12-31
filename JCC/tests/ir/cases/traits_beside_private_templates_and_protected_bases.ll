target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

@"?said@n2@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  call void @"??$ps@UA@n0@@@n0@@YAXXZ"()
  call void @"??$ps@UB@n0@@@n0@@YAXXZ"()
  call void @"??$ps@UC@n0@@@n0@@YAXXZ"()
  call void @"??$ps@UD@n0@@@n0@@YAXXZ"()
  call void @"??$ps@UE@n0@@@n0@@YAXXZ"()
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  call void @"??$ps@UA@n1@@UB@2@UC@2@UD@2@UE@2@UF@2@UG@2@UH@2@UI@2@UJ@2@@n1@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  call void @"??$ps@VA@n2@@VB@2@UC@2@UD@2@UE@2@UF@2@VG@2@UH@2@UI@2@VJ@2@UK@2@UL@2@UM@2@UN@2@UO@2@VP@2@UQ@2@@n2@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v223 = alloca i32, align 4
  store i32 7, ptr %v223, align 4
  %t0 = load i32, ptr %v223, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v223, align 4
  %t4 = load i32, ptr %v223, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v223, align 4
  %t8 = load i32, ptr %v223, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v223, align 4
  %t12 = load i32, ptr %v223, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v223, align 4
  %t16 = load i32, ptr %v223, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v223, align 4
  %t20 = load i32, ptr %v223, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n2@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v223, align 4
  %t24 = load i32, ptr %v223, align 4
  ret i32 %t24
}

define linkonce_odr dso_local void @"??$ps@UA@n0@@@n0@@YAXXZ"() comdat {
L0:
  call void @"??$p@UA@n0@@U12@@n0@@YAXXZ"()
  call void @"??$p@UA@n0@@$$CBU12@@n0@@YAXXZ"()
  call void @"??$p@UA@n0@@AEAU12@@n0@@YAXXZ"()
  call void @"??$p@UA@n0@@AEBU12@@n0@@YAXXZ"()
  call void @"??$p@UA@n0@@AECU12@@n0@@YAXXZ"()
  call void @"??$p@UA@n0@@$$CCU12@@n0@@YAXXZ"()
  call void @"??$p@UA@n0@@AEDU12@@n0@@YAXXZ"()
  %t0 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$ps@UA@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@UB@n0@@@n0@@YAXXZ"() comdat {
L0:
  call void @"??$p@UB@n0@@U12@@n0@@YAXXZ"()
  call void @"??$p@UB@n0@@$$CBU12@@n0@@YAXXZ"()
  call void @"??$p@UB@n0@@AEAU12@@n0@@YAXXZ"()
  call void @"??$p@UB@n0@@AEBU12@@n0@@YAXXZ"()
  call void @"??$p@UB@n0@@AECU12@@n0@@YAXXZ"()
  call void @"??$p@UB@n0@@$$CCU12@@n0@@YAXXZ"()
  call void @"??$p@UB@n0@@AEDU12@@n0@@YAXXZ"()
  %t0 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$ps@UB@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@UC@n0@@@n0@@YAXXZ"() comdat {
L0:
  call void @"??$p@UC@n0@@U12@@n0@@YAXXZ"()
  call void @"??$p@UC@n0@@$$CBU12@@n0@@YAXXZ"()
  call void @"??$p@UC@n0@@AEAU12@@n0@@YAXXZ"()
  call void @"??$p@UC@n0@@AEBU12@@n0@@YAXXZ"()
  call void @"??$p@UC@n0@@AECU12@@n0@@YAXXZ"()
  call void @"??$p@UC@n0@@$$CCU12@@n0@@YAXXZ"()
  call void @"??$p@UC@n0@@AEDU12@@n0@@YAXXZ"()
  %t0 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$ps@UC@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@UD@n0@@@n0@@YAXXZ"() comdat {
L0:
  call void @"??$p@UD@n0@@U12@@n0@@YAXXZ"()
  call void @"??$p@UD@n0@@$$CBU12@@n0@@YAXXZ"()
  call void @"??$p@UD@n0@@AEAU12@@n0@@YAXXZ"()
  call void @"??$p@UD@n0@@AEBU12@@n0@@YAXXZ"()
  call void @"??$p@UD@n0@@AECU12@@n0@@YAXXZ"()
  call void @"??$p@UD@n0@@$$CCU12@@n0@@YAXXZ"()
  call void @"??$p@UD@n0@@AEDU12@@n0@@YAXXZ"()
  %t0 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$ps@UD@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@UE@n0@@@n0@@YAXXZ"() comdat {
L0:
  call void @"??$p@UE@n0@@U12@@n0@@YAXXZ"()
  call void @"??$p@UE@n0@@$$CBU12@@n0@@YAXXZ"()
  call void @"??$p@UE@n0@@AEAU12@@n0@@YAXXZ"()
  call void @"??$p@UE@n0@@AEBU12@@n0@@YAXXZ"()
  call void @"??$p@UE@n0@@AECU12@@n0@@YAXXZ"()
  call void @"??$p@UE@n0@@$$CCU12@@n0@@YAXXZ"()
  call void @"??$p@UE@n0@@AEDU12@@n0@@YAXXZ"()
  %t0 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$ps@UE@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@UA@n1@@UB@2@UC@2@UD@2@UE@2@UF@2@UG@2@UH@2@UI@2@UJ@2@@n1@@YAXXZ"() comdat {
L0:
  call void @"??$p@UA@n1@@@n1@@YAXXZ"()
  call void @"??$p@UB@n1@@@n1@@YAXXZ"()
  call void @"??$p@UC@n1@@@n1@@YAXXZ"()
  call void @"??$p@UD@n1@@@n1@@YAXXZ"()
  call void @"??$p@UE@n1@@@n1@@YAXXZ"()
  call void @"??$p@UF@n1@@@n1@@YAXXZ"()
  call void @"??$p@UG@n1@@@n1@@YAXXZ"()
  call void @"??$p@UH@n1@@@n1@@YAXXZ"()
  call void @"??$p@UI@n1@@@n1@@YAXXZ"()
  call void @"??$p@UJ@n1@@@n1@@YAXXZ"()
  ret void
}

$"??$ps@UA@n1@@UB@2@UC@2@UD@2@UE@2@UF@2@UG@2@UH@2@UI@2@UJ@2@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@VA@n2@@VB@2@UC@2@UD@2@UE@2@UF@2@VG@2@UH@2@UI@2@VJ@2@UK@2@UL@2@UM@2@UN@2@UO@2@VP@2@UQ@2@@n2@@YAXXZ"() comdat {
L0:
  call void @"??$p@VA@n2@@@n2@@YAXXZ"()
  call void @"??$p@VB@n2@@@n2@@YAXXZ"()
  call void @"??$p@UC@n2@@@n2@@YAXXZ"()
  call void @"??$p@UD@n2@@@n2@@YAXXZ"()
  call void @"??$p@UE@n2@@@n2@@YAXXZ"()
  call void @"??$p@UF@n2@@@n2@@YAXXZ"()
  call void @"??$p@VG@n2@@@n2@@YAXXZ"()
  call void @"??$p@UH@n2@@@n2@@YAXXZ"()
  call void @"??$p@UI@n2@@@n2@@YAXXZ"()
  call void @"??$p@VJ@n2@@@n2@@YAXXZ"()
  call void @"??$p@UK@n2@@@n2@@YAXXZ"()
  call void @"??$p@UL@n2@@@n2@@YAXXZ"()
  call void @"??$p@UM@n2@@@n2@@YAXXZ"()
  call void @"??$p@UN@n2@@@n2@@YAXXZ"()
  call void @"??$p@UO@n2@@@n2@@YAXXZ"()
  call void @"??$p@VP@n2@@@n2@@YAXXZ"()
  call void @"??$p@UQ@n2@@@n2@@YAXXZ"()
  ret void
}

$"??$ps@VA@n2@@VB@2@UC@2@UD@2@UE@2@UF@2@VG@2@UH@2@UI@2@VJ@2@UK@2@UL@2@UM@2@UN@2@UO@2@VP@2@UQ@2@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n0@@U12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UA@n0@@U12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n0@@$$CBU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UA@n0@@$$CBU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n0@@AEAU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA@n0@@AEAU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n0@@AEBU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA@n0@@AEBU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n0@@AECU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA@n0@@AECU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n0@@$$CCU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UA@n0@@$$CCU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n0@@AEDU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA@n0@@AEDU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v18, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v18, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n0@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n0@@U12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UB@n0@@U12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n0@@$$CBU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB@n0@@$$CBU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n0@@AEAU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UB@n0@@AEAU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n0@@AEBU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UB@n0@@AEBU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n0@@AECU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UB@n0@@AECU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n0@@$$CCU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB@n0@@$$CCU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n0@@AEDU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UB@n0@@AEDU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n0@@U12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC@n0@@U12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n0@@$$CBU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC@n0@@$$CBU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n0@@AEAU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC@n0@@AEAU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n0@@AEBU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC@n0@@AEBU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n0@@AECU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC@n0@@AECU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n0@@$$CCU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC@n0@@$$CCU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n0@@AEDU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC@n0@@AEDU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n0@@U12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UD@n0@@U12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n0@@$$CBU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UD@n0@@$$CBU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n0@@AEAU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UD@n0@@AEAU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n0@@AEBU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UD@n0@@AEBU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n0@@AECU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UD@n0@@AECU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n0@@$$CCU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UD@n0@@$$CCU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n0@@AEDU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UD@n0@@AEDU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n0@@U12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UE@n0@@U12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n0@@$$CBU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UE@n0@@$$CBU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n0@@AEAU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UE@n0@@AEAU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n0@@AEBU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UE@n0@@AEBU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n0@@AECU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UE@n0@@AECU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n0@@$$CCU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UE@n0@@$$CCU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n0@@AEDU12@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UE@n0@@AEDU12@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  ret void
}

$"??$p@UB@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UD@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UE@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UF@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UG@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  ret void
}

$"??$p@UG@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UH@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UH@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UI@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UI@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UJ@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UJ@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@VA@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@VA@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@VB@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@VB@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UD@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UE@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UF@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@VG@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@VG@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UH@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UH@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UI@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UI@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@VJ@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@VJ@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UK@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UK@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UL@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UL@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UM@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UM@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UN@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UN@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UO@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UO@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@VP@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@VP@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UQ@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UQ@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v225 = alloca i8, align 1
  %v226 = alloca i8, align 1
  %v227 = alloca i8, align 1
  %v228 = alloca i8, align 1
  %v229 = alloca i8, align 1
  store ptr %a0, ptr %v18, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v225, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v226, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v227, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v228, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v229, align 1
  br label %L1
L1:
  %t5 = load ptr, ptr %v18, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = load ptr, ptr %v18, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 1
  store ptr %t10, ptr %v18, align 8
  %t11 = load i8, ptr %t9, align 1
  %t12 = sext i8 %t11 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t12)
  br label %L1
L3:
  %t13 = load i8, ptr %v225, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t15)
  %t16 = load i8, ptr %v226, align 1
  %t17 = trunc i8 %t16 to i1
  %t18 = zext i1 %t17 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t18)
  %t19 = load i8, ptr %v227, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t21)
  %t22 = load i8, ptr %v228, align 1
  %t23 = trunc i8 %t22 to i1
  %t24 = zext i1 %t23 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t24)
  %t25 = load i8, ptr %v229, align 1
  %t26 = trunc i8 %t25 to i1
  %t27 = zext i1 %t26 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t27)
  ret i32 0
}

$"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z" = comdat any

define internal void @"?say@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr @"?said@n0@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v15, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n0@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6, i1 zeroext %a7, i1 zeroext %a8, i1 zeroext %a9, i1 zeroext %a10, i1 zeroext %a11, i1 zeroext %a12) comdat {
L0:
  %v74 = alloca ptr, align 8
  %v225 = alloca i8, align 1
  %v226 = alloca i8, align 1
  %v227 = alloca i8, align 1
  %v228 = alloca i8, align 1
  %v229 = alloca i8, align 1
  %v230 = alloca i8, align 1
  %v231 = alloca i8, align 1
  %v232 = alloca i8, align 1
  %v233 = alloca i8, align 1
  %v234 = alloca i8, align 1
  %v235 = alloca i8, align 1
  %v236 = alloca i8, align 1
  store ptr %a0, ptr %v74, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v225, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v226, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v227, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v228, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v229, align 1
  %t5 = zext i1 %a6 to i8
  store i8 %t5, ptr %v230, align 1
  %t6 = zext i1 %a7 to i8
  store i8 %t6, ptr %v231, align 1
  %t7 = zext i1 %a8 to i8
  store i8 %t7, ptr %v232, align 1
  %t8 = zext i1 %a9 to i8
  store i8 %t8, ptr %v233, align 1
  %t9 = zext i1 %a10 to i8
  store i8 %t9, ptr %v234, align 1
  %t10 = zext i1 %a11 to i8
  store i8 %t10, ptr %v235, align 1
  %t11 = zext i1 %a12 to i8
  store i8 %t11, ptr %v236, align 1
  br label %L1
L1:
  %t12 = load ptr, ptr %v74, align 8
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = icmp ne i32 %t14, 0
  br i1 %t15, label %L2, label %L3
L2:
  %t16 = load ptr, ptr %v74, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 1
  store ptr %t17, ptr %v74, align 8
  %t18 = load i8, ptr %t16, align 1
  %t19 = sext i8 %t18 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t19)
  br label %L1
L3:
  %t20 = load i8, ptr %v225, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t22)
  %t23 = load i8, ptr %v226, align 1
  %t24 = trunc i8 %t23 to i1
  %t25 = zext i1 %t24 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t25)
  %t26 = load i8, ptr %v227, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = zext i1 %t27 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t28)
  %t29 = load i8, ptr %v228, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t31)
  %t32 = load i8, ptr %v229, align 1
  %t33 = trunc i8 %t32 to i1
  %t34 = zext i1 %t33 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t34)
  %t35 = load i8, ptr %v230, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t37)
  %t38 = load i8, ptr %v231, align 1
  %t39 = trunc i8 %t38 to i1
  %t40 = zext i1 %t39 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t40)
  %t41 = load i8, ptr %v232, align 1
  %t42 = trunc i8 %t41 to i1
  %t43 = zext i1 %t42 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t43)
  %t44 = load i8, ptr %v233, align 1
  %t45 = trunc i8 %t44 to i1
  %t46 = zext i1 %t45 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t46)
  %t47 = load i8, ptr %v234, align 1
  %t48 = trunc i8 %t47 to i1
  %t49 = zext i1 %t48 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t49)
  %t50 = load i8, ptr %v235, align 1
  %t51 = trunc i8 %t50 to i1
  %t52 = zext i1 %t51 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t52)
  %t53 = load i8, ptr %v236, align 1
  %t54 = trunc i8 %t53 to i1
  %t55 = zext i1 %t54 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t55)
  ret i32 0
}

$"??$printf@_N_N_N_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6, i1 zeroext %a7, i1 zeroext %a8) comdat {
L0:
  %v74 = alloca ptr, align 8
  %v225 = alloca i8, align 1
  %v226 = alloca i8, align 1
  %v227 = alloca i8, align 1
  %v228 = alloca i8, align 1
  %v229 = alloca i8, align 1
  %v230 = alloca i8, align 1
  %v231 = alloca i8, align 1
  %v232 = alloca i8, align 1
  store ptr %a0, ptr %v74, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v225, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v226, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v227, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v228, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v229, align 1
  %t5 = zext i1 %a6 to i8
  store i8 %t5, ptr %v230, align 1
  %t6 = zext i1 %a7 to i8
  store i8 %t6, ptr %v231, align 1
  %t7 = zext i1 %a8 to i8
  store i8 %t7, ptr %v232, align 1
  br label %L1
L1:
  %t8 = load ptr, ptr %v74, align 8
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = load ptr, ptr %v74, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 1
  store ptr %t13, ptr %v74, align 8
  %t14 = load i8, ptr %t12, align 1
  %t15 = sext i8 %t14 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t15)
  br label %L1
L3:
  %t16 = load i8, ptr %v225, align 1
  %t17 = trunc i8 %t16 to i1
  %t18 = zext i1 %t17 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t18)
  %t19 = load i8, ptr %v226, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t21)
  %t22 = load i8, ptr %v227, align 1
  %t23 = trunc i8 %t22 to i1
  %t24 = zext i1 %t23 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t24)
  %t25 = load i8, ptr %v228, align 1
  %t26 = trunc i8 %t25 to i1
  %t27 = zext i1 %t26 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t27)
  %t28 = load i8, ptr %v229, align 1
  %t29 = trunc i8 %t28 to i1
  %t30 = zext i1 %t29 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t30)
  %t31 = load i8, ptr %v230, align 1
  %t32 = trunc i8 %t31 to i1
  %t33 = zext i1 %t32 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t33)
  %t34 = load i8, ptr %v231, align 1
  %t35 = trunc i8 %t34 to i1
  %t36 = zext i1 %t35 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t36)
  %t37 = load i8, ptr %v232, align 1
  %t38 = trunc i8 %t37 to i1
  %t39 = zext i1 %t38 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t39)
  ret i32 0
}

$"??$printf@_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N1111111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6) comdat {
L0:
  %v162 = alloca ptr, align 8
  %v225 = alloca i8, align 1
  %v226 = alloca i8, align 1
  %v227 = alloca i8, align 1
  %v228 = alloca i8, align 1
  %v229 = alloca i8, align 1
  %v230 = alloca i8, align 1
  store ptr %a0, ptr %v162, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v225, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v226, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v227, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v228, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v229, align 1
  %t5 = zext i1 %a6 to i8
  store i8 %t5, ptr %v230, align 1
  br label %L1
L1:
  %t6 = load ptr, ptr %v162, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L2, label %L3
L2:
  %t10 = load ptr, ptr %v162, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 1
  store ptr %t11, ptr %v162, align 8
  %t12 = load i8, ptr %t10, align 1
  %t13 = sext i8 %t12 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t13)
  br label %L1
L3:
  %t14 = load i8, ptr %v225, align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = zext i1 %t15 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t16)
  %t17 = load i8, ptr %v226, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = zext i1 %t18 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t19)
  %t20 = load i8, ptr %v227, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t22)
  %t23 = load i8, ptr %v228, align 1
  %t24 = trunc i8 %t23 to i1
  %t25 = zext i1 %t24 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t25)
  %t26 = load i8, ptr %v229, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = zext i1 %t27 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t28)
  %t29 = load i8, ptr %v230, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t31)
  ret i32 0
}

$"??$printf@_N_N_N_N_N_N@n2@@YAHPEBD_N11111@Z" = comdat any

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v71, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v159 = alloca i32, align 4
  store i32 %a0, ptr %v159, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v159, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.1 = private unnamed_addr constant [12 x i8] c"%d%d%d%d%d \00", align 1

@.str.2 = private unnamed_addr constant [26 x i8] c"%d%d%d%d%d%d%d%d%d%d%d%d \00", align 1

@.str.3 = private unnamed_addr constant [18 x i8] c"%d%d%d%d%d%d%d%d \00", align 1

@.str.4 = private unnamed_addr constant [14 x i8] c"%d%d%d%d%d%d \00", align 1


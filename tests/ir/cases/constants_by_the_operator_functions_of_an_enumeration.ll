target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?t8@n0@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v65 = alloca i32, align 4
  store i32 7, ptr %v65, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v65, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v65, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v65, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v65, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v65, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v65, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v65, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v65, align 4
  %t12 = call i32 @"?t10@n0@@YAHXZ"()
  %t13 = load i32, ptr %v65, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v65, align 4
  %t15 = call i32 @"?t5@n0@@YAHXZ"()
  %t16 = load i32, ptr %v65, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v65, align 4
  %t18 = call i32 @"?t6@n0@@YAHXZ"()
  %t19 = load i32, ptr %v65, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v65, align 4
  %t21 = call i32 @"?t7@n0@@YAHXZ"()
  %t22 = load i32, ptr %v65, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v65, align 4
  %t24 = call i32 @"?t9@n0@@YAHXZ"()
  %t25 = load i32, ptr %v65, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v65, align 4
  %t27 = load i32, ptr %v65, align 4
  %t28 = and i32 %t27, 2147483647
  ret i32 %t28
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$0EN@@n0@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  store i32 %a1, ptr %v62, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v62, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@$0EN@@n0@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %v34 = alloca i32, align 4
  %t0 = call i32 @"??Un0@@YA?AW4VC@0@W410@0@Z"(i32 1, i32 4)
  store i32 %t0, ptr %v34, align 4
  %t1 = load i32, ptr %v34, align 4
  ret i32 %t1
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$q@$00@n0@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t10@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$00@n0@@SAHXZ"()
  %t1 = call i32 @"?h@?$S@$00@n0@@SAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?h@?$S@$0A@@n0@@SAHXZ"()
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$08@n0@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %v55 = alloca [77 x i32], align 4
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 308, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  switch i32 77, label %L3 [
    i32 77, label %L2
  ]
L2:
  ret i32 1
L3:
  ret i32 0
L1:
  unreachable
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$0CB@@n0@@SAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?h@?$S@$0EN@@n0@@SAHXZ"() comdat {
L0:
  ret i32 77
}

$"?h@?$S@$0EN@@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$0EN@@n0@@YAHXZ"() comdat {
L0:
  ret i32 77
}

$"??$g@$0EN@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??Un0@@YA?AW4VC@0@W410@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  ret i32 77
}

$"??Un0@@YA?AW4VC@0@W410@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@$00@n0@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?h@?$S@$0EN@@n0@@SAHXZ"()
  ret i32 %t0
}

$"??$q@$00@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@?$S@$00@n0@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?h@?$S@$00@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@?$S@$0A@@n0@@SAHXZ"() comdat {
L0:
  ret i32 0
}

$"?h@?$S@$0A@@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@?$S@$08@n0@@SAHXZ"() comdat {
L0:
  ret i32 9
}

$"?h@?$S@$08@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@?$S@$0CB@@n0@@SAHXZ"() comdat {
L0:
  ret i32 33
}

$"?h@?$S@$0CB@@n0@@SAHXZ" = comdat any


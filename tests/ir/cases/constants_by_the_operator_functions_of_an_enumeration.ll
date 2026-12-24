target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v98 = alloca i32, align 4
  store i32 7, ptr %v98, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v98, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v98, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v98, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v98, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v98, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v98, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v98, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v98, align 4
  %t12 = call i32 @"?t10@n0@@YAHXZ"()
  %t13 = load i32, ptr %v98, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v98, align 4
  %t15 = call i32 @"?t5@n0@@YAHXZ"()
  %t16 = load i32, ptr %v98, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v98, align 4
  %t18 = call i32 @"?t6@n0@@YAHXZ"()
  %t19 = load i32, ptr %v98, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v98, align 4
  %t21 = call i32 @"?t7@n0@@YAHXZ"()
  %t22 = load i32, ptr %v98, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v98, align 4
  %t24 = call i32 @"?t8@n0@@YAHXZ"()
  %t25 = load i32, ptr %v98, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v98, align 4
  %t27 = call i32 @"?t9@n0@@YAHXZ"()
  %t28 = load i32, ptr %v98, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v98, align 4
  %t30 = call i32 @"?t11@n0@@YAHXZ"()
  %t31 = load i32, ptr %v98, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v98, align 4
  %t33 = call i32 @"?t12@n0@@YAHXZ"()
  %t34 = load i32, ptr %v98, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v98, align 4
  %t36 = call i32 @"?t13@n0@@YAHXZ"()
  %t37 = load i32, ptr %v98, align 4
  %t38 = call i32 @"?add@@YAIIH@Z"(i32 %t37, i32 %t36)
  store i32 %t38, ptr %v98, align 4
  %t39 = call i32 @"?t14@n0@@YAHXZ"()
  %t40 = load i32, ptr %v98, align 4
  %t41 = call i32 @"?add@@YAIIH@Z"(i32 %t40, i32 %t39)
  store i32 %t41, ptr %v98, align 4
  %t42 = call i32 @"?t15@n0@@YAHXZ"()
  %t43 = load i32, ptr %v98, align 4
  %t44 = call i32 @"?add@@YAIIH@Z"(i32 %t43, i32 %t42)
  store i32 %t44, ptr %v98, align 4
  %t45 = call i32 @"?t16@n0@@YAHXZ"()
  %t46 = load i32, ptr %v98, align 4
  %t47 = call i32 @"?add@@YAIIH@Z"(i32 %t46, i32 %t45)
  store i32 %t47, ptr %v98, align 4
  %t48 = call i32 @"?t17@n0@@YAHXZ"()
  %t49 = load i32, ptr %v98, align 4
  %t50 = call i32 @"?add@@YAIIH@Z"(i32 %t49, i32 %t48)
  store i32 %t50, ptr %v98, align 4
  %t51 = load i32, ptr %v98, align 4
  %t52 = and i32 %t51, 2147483647
  ret i32 %t52
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$0EN@@n0@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  %t0 = load i32, ptr %v94, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v95, align 4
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

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  ret i32 77
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$0CB@@n0@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t11@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$08@n0@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t12@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$08@n0@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = mul nsw i32 9, 10
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 %t3, 9
  ret i32 %t4
}

define internal i32 @"?t13@n0@@YAHXZ"() {
L0:
  %v73 = alloca [44 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v73, i64 40
  %t1 = trunc i32 300 to i16
  %t2 = load i16, ptr %t0, align 1
  %t3 = and i16 %t2, -512
  %t4 = and i16 %t1, 511
  %t5 = shl i16 %t4, 0
  %t6 = or i16 %t3, %t5
  store i16 %t6, ptr %t0, align 1
  %t7 = sext i32 10 to i64
  %t8 = mul i64 36, %t7
  %t9 = getelementptr inbounds i8, ptr %v73, i64 40
  %t10 = load i16, ptr %t9, align 1
  %t11 = trunc i16 %t10 to i9
  %t12 = sext i9 %t11 to i32
  %t13 = icmp eq i32 %t12, 300
  %t14 = zext i1 %t13 to i64
  %t15 = add i64 %t8, %t14
  %t16 = trunc i64 %t15 to i32
  ret i32 %t16
}

define internal i32 @"?t14@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@?$Tw@$00@n0@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t15@n0@@YAHXZ"() {
L0:
  ret i32 9
}

define internal i32 @"?t16@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$0CB@@n0@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t17@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$0A@@n0@@SAHXZ"()
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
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

define linkonce_odr dso_local i32 @"?g@?$Tw@$00@n0@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?h@?$S@$08@n0@@SAHXZ"()
  ret i32 %t0
}

$"?g@?$Tw@$00@n0@@SAHXZ" = comdat any


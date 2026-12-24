target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??Un1@@YA?AW4Layer@0@W410@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v140 = alloca i32, align 4
  %v141 = alloca i32, align 4
  store i32 %a0, ptr %v140, align 4
  store i32 %a1, ptr %v141, align 4
  %t0 = load i32, ptr %v140, align 4
  %t1 = load i32, ptr %v141, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v165 = alloca i32, align 4
  store i32 7, ptr %v165, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v165, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v165, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v165, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v165, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v165, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v165, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v165, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v165, align 4
  %t12 = call i32 @"?t10@n0@@YAHXZ"()
  %t13 = load i32, ptr %v165, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v165, align 4
  %t15 = call i32 @"?t5@n0@@YAHXZ"()
  %t16 = load i32, ptr %v165, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v165, align 4
  %t18 = call i32 @"?t6@n0@@YAHXZ"()
  %t19 = load i32, ptr %v165, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v165, align 4
  %t21 = call i32 @"?t7@n0@@YAHXZ"()
  %t22 = load i32, ptr %v165, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v165, align 4
  %t24 = call i32 @"?t8@n0@@YAHXZ"()
  %t25 = load i32, ptr %v165, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v165, align 4
  %t27 = call i32 @"?t9@n0@@YAHXZ"()
  %t28 = load i32, ptr %v165, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v165, align 4
  %t30 = call i32 @"?t11@n0@@YAHXZ"()
  %t31 = load i32, ptr %v165, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v165, align 4
  %t33 = call i32 @"?t12@n0@@YAHXZ"()
  %t34 = load i32, ptr %v165, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v165, align 4
  %t36 = call i32 @"?t13@n0@@YAHXZ"()
  %t37 = load i32, ptr %v165, align 4
  %t38 = call i32 @"?add@@YAIIH@Z"(i32 %t37, i32 %t36)
  store i32 %t38, ptr %v165, align 4
  %t39 = call i32 @"?t14@n0@@YAHXZ"()
  %t40 = load i32, ptr %v165, align 4
  %t41 = call i32 @"?add@@YAIIH@Z"(i32 %t40, i32 %t39)
  store i32 %t41, ptr %v165, align 4
  %t42 = call i32 @"?t15@n0@@YAHXZ"()
  %t43 = load i32, ptr %v165, align 4
  %t44 = call i32 @"?add@@YAIIH@Z"(i32 %t43, i32 %t42)
  store i32 %t44, ptr %v165, align 4
  %t45 = call i32 @"?t16@n0@@YAHXZ"()
  %t46 = load i32, ptr %v165, align 4
  %t47 = call i32 @"?add@@YAIIH@Z"(i32 %t46, i32 %t45)
  store i32 %t47, ptr %v165, align 4
  %t48 = call i32 @"?t17@n0@@YAHXZ"()
  %t49 = load i32, ptr %v165, align 4
  %t50 = call i32 @"?add@@YAIIH@Z"(i32 %t49, i32 %t48)
  store i32 %t50, ptr %v165, align 4
  %t51 = call i32 @"?t1@n1@@YAHXZ"()
  %t52 = load i32, ptr %v165, align 4
  %t53 = call i32 @"?add@@YAIIH@Z"(i32 %t52, i32 %t51)
  store i32 %t53, ptr %v165, align 4
  %t54 = call i32 @"?t2@n1@@YAHXZ"()
  %t55 = load i32, ptr %v165, align 4
  %t56 = call i32 @"?add@@YAIIH@Z"(i32 %t55, i32 %t54)
  store i32 %t56, ptr %v165, align 4
  %t57 = call i32 @"?t3@n1@@YAHXZ"()
  %t58 = load i32, ptr %v165, align 4
  %t59 = call i32 @"?add@@YAIIH@Z"(i32 %t58, i32 %t57)
  store i32 %t59, ptr %v165, align 4
  %t60 = call i32 @"?t4@n1@@YAHXZ"()
  %t61 = load i32, ptr %v165, align 4
  %t62 = call i32 @"?add@@YAIIH@Z"(i32 %t61, i32 %t60)
  store i32 %t62, ptr %v165, align 4
  %t63 = call i32 @"?t5@n1@@YAHXZ"()
  %t64 = load i32, ptr %v165, align 4
  %t65 = call i32 @"?add@@YAIIH@Z"(i32 %t64, i32 %t63)
  store i32 %t65, ptr %v165, align 4
  %t66 = call i32 @"?t6@n1@@YAHXZ"()
  %t67 = load i32, ptr %v165, align 4
  %t68 = call i32 @"?add@@YAIIH@Z"(i32 %t67, i32 %t66)
  store i32 %t68, ptr %v165, align 4
  %t69 = call i32 @"?t7@n1@@YAHXZ"()
  %t70 = load i32, ptr %v165, align 4
  %t71 = call i32 @"?add@@YAIIH@Z"(i32 %t70, i32 %t69)
  store i32 %t71, ptr %v165, align 4
  %t72 = load i32, ptr %v165, align 4
  %t73 = and i32 %t72, 2147483647
  ret i32 %t73
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@?$S@$0EN@@n0@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v161 = alloca i32, align 4
  %v162 = alloca i32, align 4
  store i32 %a0, ptr %v161, align 4
  store i32 %a1, ptr %v162, align 4
  %t0 = load i32, ptr %v161, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v162, align 4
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

define internal i32 @"?t1@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@?$R@$0?0@n1@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t2@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@?$R@$0DH@@n1@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t3@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@?$I@$0?5@n1@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t4@n1@@YAHXZ"() {
L0:
  %v131 = alloca [4 x i8], align 4
  %t0 = call i32 @"??Hn1@@YA?AU?$W@W4E@n1@@@0@W4E@0@0@Z"(i32 5, i32 5)
  store i32 %t0, ptr %v131, align 4
  %t1 = call i32 @"??B?$W@W4E@n1@@@n1@@QEBA?AW4E@1@XZ"(ptr %v131)
  ret i32 %t1
}

define internal i32 @"?t5@n1@@YAHXZ"() {
L0:
  %v133 = alloca [55 x i32], align 4
  %t0 = trunc i64 220 to i32
  ret i32 %t0
}

define internal i32 @"?t6@n1@@YAHXZ"() {
L0:
  %v147 = alloca [4 x i8], align 4
  store i32 7, ptr %v147, align 4
  %t0 = load i32, ptr %v147, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 0
  ret i32 %t2
}

define internal i32 @"?t7@n1@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 90, 100
  %t1 = add nsw i32 %t0, 91
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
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

define linkonce_odr dso_local i32 @"?f@?$R@$0?0@n1@@SAHXZ"() comdat {
L0:
  ret i32 4294967295
}

$"?f@?$R@$0?0@n1@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$R@$0DH@@n1@@SAHXZ"() comdat {
L0:
  ret i32 55
}

$"?f@?$R@$0DH@@n1@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@$0?5@n1@@SAHXZ"() comdat {
L0:
  ret i32 4294967290
}

$"?f@?$I@$0?5@n1@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??Hn1@@YA?AU?$W@W4E@n1@@@0@W4E@0@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v106 = alloca i32, align 4
  %v107 = alloca i32, align 4
  store i32 %a0, ptr %v106, align 4
  store i32 %a1, ptr %v107, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v106, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v107, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %m0, align 4
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

$"??Hn1@@YA?AU?$W@W4E@n1@@@0@W4E@0@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??B?$W@W4E@n1@@@n1@@QEBA?AW4E@1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??B?$W@W4E@n1@@@n1@@QEBA?AW4E@1@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@a@n0@@YAHZZ"(...) {
L0:
  ret i32 1
}

define dso_local i32 @"?f@b@n0@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  ret i32 2
}

define dso_local i32 @"?f@c@b@n0@@YAHN@Z"(double %a0) {
L0:
  %v19 = alloca double, align 8
  store double %a0, ptr %v19, align 8
  ret i32 3
}

define dso_local i32 @"?f@d@c@b@n0@@YAHD@Z"(i8 %a0) {
L0:
  %v22 = alloca i8, align 1
  store i8 %a0, ptr %v22, align 1
  ret i32 4
}

define dso_local i32 @"?u@j@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@PEAH@j@n0@@YAHPEAH@Z"(ptr null)
  ret i32 %t0
}

define dso_local i32 @"?f@m@n1@@YAHH@Z"(i32 %a0) {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  ret i32 1
}

define dso_local i32 @"?f@n@n1@@YAHJ@Z"(i32 %a0) {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  ret i32 3
}

define dso_local i32 @"?u1@o@n@n1@@YAHXZ"() {
L0:
  %t0 = sext i32 1000 to i64
  %t1 = mul i64 2, %t0
  %t2 = call i32 @"?f@n@n1@@YAHJ@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t1, %t4
  %t6 = mul nsw i32 4, 10
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t5, %t7
  %t9 = sext i32 32 to i64
  %t10 = icmp eq i64 32, %t9
  %t11 = zext i1 %t10 to i64
  %t12 = add i64 %t8, %t11
  %t13 = trunc i64 %t12 to i32
  ret i32 %t13
}

define dso_local i32 @"?u2@p@o@n@n1@@YAHXZ"() {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = call i32 @"?f@n@n1@@YAHJ@Z"(i32 1)
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?f@a@n2@@YAHD@Z"(i8 %a0) {
L0:
  %v88 = alloca i8, align 1
  store i8 %a0, ptr %v88, align 1
  ret i32 1
}

define dso_local i32 @"?g@a@n2@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?f@b@n2@@YAHN@Z"(double %a0) {
L0:
  %v94 = alloca double, align 8
  store double %a0, ptr %v94, align 8
  ret i32 3
}

define dso_local i32 @"?f@n2@@YAHI@Z"(i32 %a0) {
L0:
  %v100 = alloca i32, align 4
  store i32 %a0, ptr %v100, align 4
  ret i32 6
}

define dso_local i32 @"?f@n3@@YAHZZ"(...) {
L0:
  ret i32 1
}

define dso_local i32 @"?t1@a@n3@@YAHPEAUS@12@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v141 = alloca ptr, align 8
  store ptr %a0, ptr %v141, align 8
  %t0 = load ptr, ptr %v141, align 8
  %t1 = call i32 (...) @"?f@n3@@YAHZZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"?f@a@n3@@YAHUS@12@@Z"(i8 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t2, %t6
  %t8 = load ptr, ptr %v141, align 8
  %t9 = call i32 @"??$g@PEAUS@a@n3@@@n3@@YAHPEAUS@a@0@@Z"(ptr %t8)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr %v141, align 8
  %t13 = load i8, ptr %m1, align 1
  %t14 = call i32 @"?g@a@n3@@YAHUS@12@@Z"(i8 %t13)
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define dso_local i32 @"?u2@a@n3@@YAHXZ"() {
L0:
  %v144 = alloca [1 x i8], align 1
  %t0 = call i32 @"?t1@a@n3@@YAHPEAUS@12@@Z"(ptr %v144)
  ret i32 %t0
}

define dso_local i32 @"?f@a@n4@@YAHUS@12@@Z"(i8 %a0) {
L0:
  %v150 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v150, align 1
  ret i32 1
}

define dso_local i32 @"?g@n4@@YAHUS@a@1@@Z"(i8 %a0) {
L0:
  %v154 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v154, align 1
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v181 = alloca i32, align 4
  store i32 7, ptr %v181, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v181, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v181, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v181, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v181, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v181, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v181, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v181, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v181, align 4
  %t12 = call i32 @"?t1@n1@@YAHXZ"()
  %t13 = load i32, ptr %v181, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v181, align 4
  %t15 = call i32 @"?t2@n1@@YAHXZ"()
  %t16 = load i32, ptr %v181, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v181, align 4
  %t18 = call i32 @"?t1@n2@@YAHXZ"()
  %t19 = load i32, ptr %v181, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v181, align 4
  %t21 = call i32 @"?t2@n2@@YAHXZ"()
  %t22 = load i32, ptr %v181, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v181, align 4
  %t24 = call i32 @"?t3@n2@@YAHXZ"()
  %t25 = load i32, ptr %v181, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v181, align 4
  %t27 = call i32 @"?t4@n2@@YAHXZ"()
  %t28 = load i32, ptr %v181, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v181, align 4
  %t30 = call i32 @"?t5@n2@@YAHXZ"()
  %t31 = load i32, ptr %v181, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v181, align 4
  %t33 = call i32 @"?t2@n3@@YAHXZ"()
  %t34 = load i32, ptr %v181, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v181, align 4
  %t36 = call i32 @"?t1@n4@@YAHXZ"()
  %t37 = load i32, ptr %v181, align 4
  %t38 = call i32 @"?add@@YAIIH@Z"(i32 %t37, i32 %t36)
  store i32 %t38, ptr %v181, align 4
  %t39 = load i32, ptr %v181, align 4
  %t40 = and i32 %t39, 2147483647
  ret i32 %t40
}

define linkonce_odr dso_local i32 @"??$f@PEAH@j@n0@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  ret i32 8
}

$"??$f@PEAH@j@n0@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@a@n3@@YAHUS@12@@Z"(i8 %a0) comdat {
L0:
  %v137 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v137, align 1
  ret i32 3
}

$"?f@a@n3@@YAHUS@12@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@PEAUS@a@n3@@@n3@@YAHPEAUS@a@0@@Z"(ptr %a0) comdat {
L0:
  %v131 = alloca ptr, align 8
  store ptr %a0, ptr %v131, align 8
  ret i32 2
}

$"??$g@PEAUS@a@n3@@@n3@@YAHPEAUS@a@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@a@n3@@YAHUS@12@@Z"(i8 %a0) comdat {
L0:
  %v139 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v139, align 1
  ret i32 4
}

$"?g@a@n3@@YAHUS@12@@Z" = comdat any

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@d@c@b@n0@@YAHD@Z"(i8 120)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?f@c@b@n0@@YAHN@Z"(double 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f@b@n0@@YAHH@Z"(i32 1)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i32 %a1, ptr %v178, align 4
  %t0 = load i32, ptr %v177, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v178, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@g@e@n0@@YAHPEAH@Z"(ptr null)
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 6
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"?f@a@n0@@YAHZZ"(i32 1)
  ret i32 %t0
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?u@j@n0@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$f@PEAH@j@n0@@YAHPEAH@Z"(ptr null)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f@b@n0@@YAHH@Z"(i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$f@H@l@k@n0@@YAHPEAH@Z"(ptr null)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal i32 @"?t1@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?u1@o@n@n1@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t2@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?u2@p@o@n@n1@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t1@n2@@YAHXZ"() {
L0:
  %t0 = trunc i32 3 to i8
  %t1 = call i32 @"?f@a@n2@@YAHD@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"?t2@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@b@n2@@YAHN@Z"(double 0x3FF0000000000000)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?f@a@n2@@YAHD@Z"(i8 99)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t3@n2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 (...) @"?g@a@n2@@YAHZZ"(i32 1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"?g@b@n2@@YAHUU@12@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"?t4@n2@@YAHXZ"() {
L0:
  %v126 = alloca [1 x i8], align 1
  %v127 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v126, i8 0, i64 1, i1 false)
  store i8 99, ptr %v126, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v127, i8 0, i64 8, i1 false)
  store double 0x3FF0000000000000, ptr %v127, align 8
  %t0 = call i32 @"?f@?$H@D@n2@@QEAAHXZ"(ptr %v126)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?g@?$H@D@n2@@QEAAHXZ"(ptr %v126)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?g@?$H@N@n2@@QEAAHXZ"(ptr %v127)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?t5@n2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 (...) @"?g@a@n2@@YAHZZ"(i8 %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 (...) @"?g@a@n2@@YAHZZ"(i32 1)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"?t2@n3@@YAHXZ"() {
L0:
  %t0 = call i32 @"?u2@a@n3@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t1@n4@@YAHXZ"() {
L0:
  %v175 = alloca [1 x i8], align 1
  %v176 = alloca [1 x i8], align 1
  %t0 = call i32 @"?s@?$M@UB@n4@@@n4@@QEAAHXZ"(ptr %v175)
  %t1 = mul nsw i32 %t0, 2
  %t2 = call i32 @"?s@?$M@UE@n4@@@n4@@QEAAHXZ"(ptr %v176)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@H@g@e@n0@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 5
}

$"??$f@H@g@e@n0@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@l@k@n0@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  ret i32 9
}

$"??$f@H@l@k@n0@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@b@n2@@YAHUU@12@@Z"(i8 %a0) comdat {
L0:
  %v98 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v98, align 1
  ret i32 5
}

$"?g@b@n2@@YAHUU@12@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$H@D@n2@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = call i32 @"?f@a@n2@@YAHD@Z"(i8 %t1)
  ret i32 %t2
}

$"?f@?$H@D@n2@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$H@D@n2@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = call i32 @"?f@a@n2@@YAHD@Z"(i8 %t1)
  ret i32 %t2
}

$"?g@?$H@D@n2@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$H@N@n2@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = call i32 @"?f@b@n2@@YAHN@Z"(double %t1)
  ret i32 %t2
}

$"?g@?$H@N@n2@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?s@?$M@UB@n4@@@n4@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?f@a@n4@@YAHUS@12@@Z"(i8 %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i8, ptr %m1, align 1
  %t5 = call i32 @"?f@B@n4@@QEAAHUR@a@2@@Z"(ptr %t3, i8 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t2, %t6
  %t8 = load i8, ptr %m2, align 1
  %t9 = call i32 @"?g@n4@@YAHUS@a@1@@Z"(i8 %t8)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  %t12 = call i32 @"?g@B@n4@@SAHH@Z"(i32 7)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

$"?s@?$M@UB@n4@@@n4@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?s@?$M@UE@n4@@@n4@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?f@a@n4@@YAHUS@12@@Z"(i8 %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i8, ptr %m1, align 1
  %t5 = call i32 @"?f@B@n4@@QEAAHUR@a@2@@Z"(ptr %t3, i8 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t2, %t6
  %t8 = load i8, ptr %m2, align 1
  %t9 = call i32 @"?g@n4@@YAHUS@a@1@@Z"(i8 %t8)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  %t12 = call i32 @"?g@B@n4@@SAHH@Z"(i32 7)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

$"?s@?$M@UE@n4@@@n4@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@B@n4@@QEAAHUR@a@2@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v160 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v160, align 1
  ret i32 4
}

$"?f@B@n4@@QEAAHUR@a@2@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@B@n4@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v162 = alloca i32, align 4
  store i32 %a0, ptr %v162, align 4
  ret i32 5
}

$"?g@B@n4@@SAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


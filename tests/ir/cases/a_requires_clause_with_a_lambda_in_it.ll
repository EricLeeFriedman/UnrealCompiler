target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@D@n0@@YAHD@Z"(i8 99)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$f@H@n0@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@D@n1@@YAHD@Z"(i8 99)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$f@H@n1@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@D@n2@@YAHD@Z"(i8 99)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$f@H@n2@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@D@n3@@YAHD@Z"(i8 99)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$f@H@n3@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca i32, align 4
  store i32 0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v55, align 4
  %t4 = load i32, ptr %v55, align 4
  %t5 = mul nsw i32 %t4, 7
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v55, align 4
  %t8 = load i32, ptr %v55, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v55, align 4
  %t12 = load i32, ptr %v55, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v55, align 4
  %t16 = load i32, ptr %v55, align 4
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$f@D@n0@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v14 = alloca i8, align 1
  store i8 %a0, ptr %v14, align 1
  ret i32 5
}

$"??$f@D@n0@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  ret i32 6
}

$"??$f@H@n0@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@n1@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v25 = alloca i8, align 1
  store i8 %a0, ptr %v25, align 1
  ret i32 5
}

$"??$f@D@n1@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n1@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  ret i32 6
}

$"??$f@H@n1@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@n2@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v35 = alloca i8, align 1
  store i8 %a0, ptr %v35, align 1
  ret i32 5
}

$"??$f@D@n2@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n2@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  ret i32 6
}

$"??$f@H@n2@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@n3@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v45 = alloca i8, align 1
  store i8 %a0, ptr %v45, align 1
  ret i32 5
}

$"??$f@D@n3@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n3@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  ret i32 6
}

$"??$f@H@n3@@YAHH@Z" = comdat any


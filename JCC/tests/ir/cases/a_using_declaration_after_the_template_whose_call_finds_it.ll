target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$h1@H@S@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$h2@UB@@@S@@YAHUB@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$h3@UB@@@S@@YAHUB@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$h4@UB@@@S@@YAHUB@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t1@@YAHXZ"()
  %t1 = call i32 @"?t2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?t3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?t4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$h1@H@S@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?g@R@@YAHUB@@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$h1@H@S@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h2@UB@@@S@@YAHUB@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?g@R@@YAHUB@@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$h2@UB@@@S@@YAHUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h3@UB@@@S@@YAHUB@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v31, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?k@R@@YAHUB@@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$h3@UB@@@S@@YAHUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h4@UB@@@S@@YAHUB@@@Z"(i8 %a0) comdat {
L0:
  %v35 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v35, align 1
  %t0 = call i32 @"?k2@R@@YAHAEBUB@@@Z"(ptr %v35)
  ret i32 %t0
}

$"??$h4@UB@@@S@@YAHUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@R@@YAHUB@@@Z"(i8 %a0) comdat {
L0:
  %v14 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v14, align 1
  ret i32 14
}

$"?g@R@@YAHUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?k@R@@YAHUB@@@Z"(i8 %a0) comdat {
L0:
  %v16 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v16, align 1
  ret i32 15
}

$"?k@R@@YAHUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?k2@R@@YAHAEBUB@@@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret i32 16
}

$"?k2@R@@YAHAEBUB@@@Z" = comdat any


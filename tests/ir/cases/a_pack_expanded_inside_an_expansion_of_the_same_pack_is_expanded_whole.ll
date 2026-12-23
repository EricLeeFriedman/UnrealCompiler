target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  store i32 %a1, ptr %v46, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v46, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?g@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  store i32 %a1, ptr %v49, align 4
  store i32 %a2, ptr %v50, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v49, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v50, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?more@@YAHXZ"() {
L0:
  %v119 = alloca [12 x i8], align 4
  %v120 = alloca i32, align 4
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 3
  store i32 %t1, ptr %v119, align 4
  %t2 = getelementptr inbounds i8, ptr %v119, i64 4
  %t3 = mul nsw i32 4, 10
  %t4 = add nsw i32 %t3, 3
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v119, i64 8
  %t6 = mul nsw i32 5, 10
  %t7 = add nsw i32 %t6, 3
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %v119, i64 4
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %v120, align 4
  %t10 = call i32 @"??$applied@HH@@YAHHH@Z"(i32 1, i32 2)
  %t11 = load i32, ptr %v120, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  %t14 = trunc i64 12 to i32
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"??$f@FD@?$two_packs@DH@@SAHXZ"()
  %t17 = mul nsw i32 %t16, 3
  %t18 = add nsw i32 %t15, %t17
  %t19 = mul nsw i32 79, 5
  %t20 = add nsw i32 %t18, %t19
  %t21 = mul nsw i32 6020, 7
  %t22 = add nsw i32 %t20, %t21
  ret i32 %t22
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v122 = alloca [8 x i8], align 4
  %v123 = alloca ptr, align 8
  %t0 = getelementptr inbounds i8, ptr %v122, i64 4
  store ptr %v122, ptr %v123, align 8
  %t1 = trunc i64 8 to i32
  %t2 = mul nsw i32 %t1, 10000
  %t3 = load ptr, ptr %v123, align 8
  %t4 = call i32 @"?count@?$pair@DU?$list@DH@@@@QEAAHXZ"(ptr %t3)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t2, %t5
  %t7 = mul nsw i32 5, 100
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$folded@DHF@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"?more@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 13
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$applied@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v125 = alloca i32, align 4
  %v126 = alloca i32, align 4
  store i32 %a0, ptr %v125, align 4
  store i32 %a1, ptr %v126, align 4
  %t0 = load i32, ptr %v125, align 4
  %t1 = load i32, ptr %v125, align 4
  %t2 = load i32, ptr %v126, align 4
  %t3 = call i32 @"?g@@YAHHHH@Z"(i32 %t0, i32 %t1, i32 %t2)
  %t4 = load i32, ptr %v126, align 4
  %t5 = load i32, ptr %v125, align 4
  %t6 = load i32, ptr %v126, align 4
  %t7 = call i32 @"?g@@YAHHHH@Z"(i32 %t4, i32 %t5, i32 %t6)
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

$"??$applied@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@FD@?$two_packs@DH@@SAHXZ"() comdat {
L0:
  ret i32 534
}

$"??$f@FD@?$two_packs@DH@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@?$pair@DU?$list@DH@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?count@?$pair@DU?$list@DH@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$folded@DHF@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 4, 4
  %t1 = add nsw i32 4, %t0
  ret i32 %t1
}

$"??$folded@DHF@@YAHXZ" = comdat any


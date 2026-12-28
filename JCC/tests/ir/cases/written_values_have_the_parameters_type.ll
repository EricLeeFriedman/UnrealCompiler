target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca i32, align 4
  store i32 7, ptr %v40, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v40, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v40, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v40, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v40, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v40, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v40, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v40, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v40, align 4
  %t12 = load i32, ptr %v40, align 4
  %t13 = and i32 %t12, 2147483647
  ret i32 %t13
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$foo@$04@n0@@YAHH@Z"(i32 6)
  %t1 = call i32 @"??$foo@$04@n0@@YAHJ@Z"(i32 6)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v37, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$ub@$0EB@@n0@@YAHXZ"()
  %t1 = call i32 @"??$ub@$0GB@@n0@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$bb@$00@n0@@YAH_N@Z"(i1 zeroext false)
  %t1 = call i32 @"??$bb@$0A@@n0@@YAH_N@Z"(i1 zeroext true)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %t0 = trunc i32 1 to i16
  %t1 = call i32 @"??$tv@F$04@n0@@YAHF@Z"(i16 %t0)
  %t2 = sext i32 1 to i64
  %t3 = call i32 @"??$tv@_J$0GB@@n0@@YAH_J@Z"(i64 %t2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$foo@$04@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = add nsw i32 1, 5
  ret i32 %t0
}

$"??$foo@$04@n0@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$foo@$04@n0@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = add nsw i32 100, 5
  ret i32 %t0
}

$"??$foo@$04@n0@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ub@$0EB@@n0@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  %t1 = zext i8 65 to i32
  %t2 = add nsw i32 %t1, %t0
  ret i32 %t2
}

$"??$ub@$0EB@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ub@$0GB@@n0@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  %t1 = zext i8 97 to i32
  %t2 = add nsw i32 %t1, %t0
  ret i32 %t2
}

$"??$ub@$0GB@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bb@$00@n0@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v24 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v24, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  %t1 = load i8, ptr %v24, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ %t3, %L2 ]
  ret i32 %t4
}

$"??$bb@$00@n0@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bb@$0A@@n0@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v24 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v24, align 1
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  %t1 = load i8, ptr %v24, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ %t3, %L2 ]
  ret i32 %t4
}

$"??$bb@$0A@@n0@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tv@F$04@n0@@YAHF@Z"(i16 %a0) comdat {
L0:
  %v29 = alloca i16, align 2
  store i16 %a0, ptr %v29, align 2
  %t0 = trunc i64 2 to i32
  %t1 = sext i16 5 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$tv@F$04@n0@@YAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tv@_J$0GB@@n0@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v29 = alloca i64, align 8
  store i64 %a0, ptr %v29, align 8
  %t0 = trunc i64 8 to i32
  %t1 = trunc i64 97 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$tv@_J$0GB@@n0@@YAH_J@Z" = comdat any


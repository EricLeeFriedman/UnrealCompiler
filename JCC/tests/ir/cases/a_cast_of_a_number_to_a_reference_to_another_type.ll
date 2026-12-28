target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?rnd@@YAHXZ"() {
L0:
  ret i32 499
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i8 @"??$get@C@@YACXZ"()
  %t1 = call i8 @"??$get@E@@YAEXZ"()
  %t2 = zext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = sext i8 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"??$get@_N@@YA_NXZ"()
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$get2@H@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 10000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i8 @"??$get@C@@YACXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?rnd@@YAHXZ"()
  %t1 = trunc i32 %t0 to i8
  store i8 %t1, ptr %m0, align 1
  %t2 = load i8, ptr %m0, align 1
  ret i8 %t2
}

$"??$get@C@@YACXZ" = comdat any

define linkonce_odr dso_local i8 @"??$get@E@@YAEXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?rnd@@YAHXZ"()
  %t1 = trunc i32 %t0 to i8
  store i8 %t1, ptr %m0, align 1
  %t2 = load i8, ptr %m0, align 1
  ret i8 %t2
}

$"??$get@E@@YAEXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$get@_N@@YA_NXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?rnd@@YAHXZ"()
  %t1 = trunc i32 %t0 to i8
  %t2 = icmp ne i8 %t1, 0
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %m0, align 1
  %t4 = load i8, ptr %m0, align 1
  %t5 = trunc i8 %t4 to i1
  ret i1 %t5
}

$"??$get@_N@@YA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get2@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"?rnd@@YAHXZ"()
  %t1 = trunc i32 %t0 to i8
  %t2 = zext i8 %t1 to i32
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??$get2@H@@YAHXZ" = comdat any

